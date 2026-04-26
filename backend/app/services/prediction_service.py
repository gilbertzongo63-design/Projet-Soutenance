from __future__ import annotations

import json
from io import BytesIO
from pathlib import Path

import torch
from PIL import Image, UnidentifiedImageError
from torch import nn
from torchvision import models, transforms

from app.core.config import settings
from app.schemas.prediction import PredictionResponse


class PredictionService:
    def __init__(self) -> None:
        self._device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
        self._trashnet_model: nn.Module | None = None
        self._trashnet_metadata: dict | None = None
        self._trashnet_error: str | None = None
        self._load_trashnet_bundle()

    def predict_from_image(
        self,
        *,
        file_bytes: bytes,
        filename: str,
        content_type: str | None,
    ) -> PredictionResponse:
        normalized_name = filename.lower()

        try:
            image = Image.open(BytesIO(file_bytes)).convert("RGB")
        except UnidentifiedImageError as error:
            raise ValueError("Le fichier envoye n'est pas une image exploitable.") from error

        model_prediction = self._predict_with_trashnet_model(image)
        if model_prediction is not None:
            return model_prediction

        width, height = image.size
        pixels = list(image.resize((32, 32)).getdata())
        avg_red = sum(pixel[0] for pixel in pixels) / len(pixels)
        avg_green = sum(pixel[1] for pixel in pixels) / len(pixels)
        avg_blue = sum(pixel[2] for pixel in pixels) / len(pixels)

        if "plastic" in normalized_name or avg_blue > avg_red and avg_blue > avg_green:
            return PredictionResponse(
                item_name="Bouteille plastique PET",
                category="recyclable",
                confidence=0.88,
                disposal_bin="bac jaune",
                ocr_text="PET 1",
                recommendation="Rincer legerement puis deposer dans le bac jaune.",
                source="fallback_heuristic",
            )

        if "cardboard" in normalized_name or "pizza" in normalized_name or avg_red > 150:
            return PredictionResponse(
                item_name="Carton souille",
                category="non_recyclable",
                confidence=0.81,
                disposal_bin="bac noir",
                ocr_text=None,
                recommendation="Le carton souille ne doit pas aller dans le tri recyclable.",
                source="fallback_heuristic",
            )

        return PredictionResponse(
            item_name=f"Objet analyse ({width}x{height})",
            category="recyclable",
            confidence=0.67,
            disposal_bin="bac jaune",
            ocr_text=content_type or "image",
            recommendation=(
                "Prediction de secours en attendant l'integration du modele PyTorch. "
                "Verifiez visuellement avant validation."
            ),
            source="fallback_heuristic",
        )

    def _load_trashnet_bundle(self) -> None:
        weights_path = Path(settings.model_trashnet_path).resolve()
        metadata_path = Path(settings.model_trashnet_metadata_path).resolve()

        if not weights_path.exists() or not metadata_path.exists():
            self._trashnet_error = "Bundle TrashNet absent"
            return

        try:
            metadata = json.loads(metadata_path.read_text(encoding="utf-8"))
            classes = metadata["classes"]
            model = models.resnet18(weights=None)
            model.fc = nn.Linear(model.fc.in_features, len(classes))
            state_dict = torch.load(weights_path, map_location=self._device)
            model.load_state_dict(state_dict)
            model.eval()
            model.to(self._device)
            self._trashnet_metadata = metadata
            self._trashnet_model = model
            self._trashnet_error = None
        except Exception as error:  # pragma: no cover - defensive startup fallback
            self._trashnet_error = str(error)
            self._trashnet_model = None
            self._trashnet_metadata = None

    def _predict_with_trashnet_model(self, image: Image.Image) -> PredictionResponse | None:
        if self._trashnet_model is None or self._trashnet_metadata is None:
            return None

        input_size = self._trashnet_metadata.get("input_size", [224, 224])
        normalization = self._trashnet_metadata.get(
            "normalization",
            {
                "mean": [0.485, 0.456, 0.406],
                "std": [0.229, 0.224, 0.225],
            },
        )
        transform = transforms.Compose(
            [
                transforms.Resize((input_size[0], input_size[1])),
                transforms.ToTensor(),
                transforms.Normalize(
                    mean=normalization["mean"],
                    std=normalization["std"],
                ),
            ]
        )

        tensor = transform(image).unsqueeze(0).to(self._device)
        with torch.no_grad():
            logits = self._trashnet_model(tensor)
            probabilities = torch.softmax(logits, dim=1)
            confidence, predicted_index = probabilities.max(dim=1)

        class_name = self._trashnet_metadata["classes"][predicted_index.item()]
        class_config = self._trashnet_metadata.get("class_config", {}).get(class_name, {})

        return PredictionResponse(
            item_name=class_config.get("display_name", class_name.replace("_", " ").title()),
            category=class_config.get("category", "recyclable"),
            confidence=round(confidence.item(), 4),
            disposal_bin=class_config.get("disposal_bin", "bac jaune"),
            ocr_text=None,
            recommendation=class_config.get(
                "recommendation",
                "Prediction issue du modele TrashNet exporte depuis le notebook.",
            ),
            source="trashnet_model",
        )


prediction_service = PredictionService()
