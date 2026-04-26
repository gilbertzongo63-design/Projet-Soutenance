# Backend FastAPI

Ce dossier contient le backend de l'application, separe du frontend Flutter.

## Structure

- `app/main.py` : point d'entree FastAPI
- `app/api/routes.py` : routes HTTP
- `app/core/config.py` : configuration applicative
- `app/schemas/prediction.py` : schemas de reponse

## Lancement local

```bash
uvicorn app.main:app --reload
```

## Installation rapide

Depuis la racine du projet, vous pouvez installer les bibliotheques Python et Flutter avec:

```powershell
.\install_dependencies.ps1
```

Le script:

- cree un environnement virtuel Python
- installe les dependances backend + notebooks
- lance `flutter pub get` dans `mobile/` si Flutter est disponible
- rappelle l'installation systeme de Tesseract OCR

Pour une explication detaillee des bibliotheques comme `torch`, `torchvision`, `fastapi`, `jupyter`, etc., consultez aussi:

```text
INSTALLATION.md
```

## Test rapide de l'upload

```bash
curl -X POST "http://127.0.0.1:8000/api/predict" -F "file=@C:/chemin/vers/image.jpg"
```

## Modele exporte depuis le notebook

Le backend sait maintenant relire le bundle exporte par le notebook TrashNet:

- `training/outputs/trashnet_classifier.pt`
- `training/outputs/trashnet_classifier_metadata.json`

Le notebook exporte:

- les classes
- les splits `train / validation / test`
- les metriques finales
- les consignes de tri par classe
- les parametres de pretraitement

Une fois le notebook execute, FastAPI utilisera ce modele automatiquement. Sinon, il retombera sur l'heuristique de secours.

## Test avec Flutter

L'application Flutter appelle par defaut:

```text
http://127.0.0.1:8000/api/prediction/mock
```

Pour Android Emulator, utilisez plutot:

```bash
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

Pour Flutter Web ou Windows Desktop, `127.0.0.1` convient en general si le backend tourne localement.

Le scanner Flutter ouvre maintenant un selecteur d'image puis envoie le fichier a `POST /api/predict`.

## Suite prevue

- connexion PostgreSQL
- endpoint OCR Tesseract
- endpoint prediction PyTorch
- stockage des historiques de scan
