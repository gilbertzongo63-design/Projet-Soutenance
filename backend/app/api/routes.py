from fastapi import APIRouter, Depends, File, HTTPException, UploadFile
from sqlalchemy.orm import Session

from app.db.session import get_db
from app.schemas.auth import AuthResponse, LoginRequest, RegisterRequest
from app.schemas.prediction import HealthResponse, PredictionResponse
from app.services.auth_service import auth_service
from app.services.prediction_service import prediction_service

router = APIRouter(tags=["eco-recycle"])
ALLOWED_IMAGE_EXTENSIONS = (".jpg", ".jpeg", ".png", ".webp", ".bmp")


@router.get("/health", response_model=HealthResponse)
def health_check() -> HealthResponse:
    return HealthResponse(status="ok", service="backend")


@router.get("/prediction/mock", response_model=PredictionResponse)
def mock_prediction() -> PredictionResponse:
    return PredictionResponse(
        item_name="Bouteille plastique PET",
        category="recyclable",
        confidence=0.98,
        disposal_bin="bac jaune",
        ocr_text="PET 1",
        recommendation="Rincer legerement puis deposer dans le bac jaune.",
        source="mock",
    )


@router.post("/auth/register", response_model=AuthResponse)
def register(
    payload: RegisterRequest,
    db: Session = Depends(get_db),
) -> AuthResponse:
    try:
        return auth_service.register(db, payload)
    except ValueError as error:
        raise HTTPException(status_code=400, detail=str(error)) from error


@router.post("/auth/login", response_model=AuthResponse)
def login(
    payload: LoginRequest,
    db: Session = Depends(get_db),
) -> AuthResponse:
    try:
        return auth_service.login(db, payload)
    except ValueError as error:
        raise HTTPException(status_code=401, detail=str(error)) from error


@router.post("/predict", response_model=PredictionResponse)
async def predict_image(file: UploadFile = File(...)) -> PredictionResponse:
    filename = file.filename or "upload.jpg"
    has_image_content_type = bool(file.content_type and file.content_type.startswith("image/"))
    has_image_extension = filename.lower().endswith(ALLOWED_IMAGE_EXTENSIONS)

    if not has_image_content_type and not has_image_extension:
        raise HTTPException(
            status_code=400,
            detail="Veuillez envoyer un fichier image valide.",
        )

    file_bytes = await file.read()
    if not file_bytes:
        raise HTTPException(status_code=400, detail="Le fichier image est vide.")

    try:
        return prediction_service.predict_from_image(
            file_bytes=file_bytes,
            filename=filename,
            content_type=file.content_type,
        )
    except ValueError as error:
        raise HTTPException(status_code=400, detail=str(error)) from error
