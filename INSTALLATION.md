# Installation des bibliotheques

Ce document permet d'expliquer clairement a un jury ou a un encadreur quelles bibliotheques sont necessaires au projet, a quoi elles servent, et comment les installer.

## 1. Installation automatique

Depuis la racine du projet, lancez:

```powershell
.\install_dependencies.ps1
```

Ce script installe automatiquement:

- les bibliotheques Python pour le backend
- les bibliotheques Python pour les notebooks et l'entrainement
- les dependances Flutter du frontend

## 2. Bibliotheques principales du projet

### Vision par ordinateur et IA

- `torch` : framework principal pour entrainer et charger les modeles de deep learning
- `torchvision` : modeles pre-entraines, transformations d'images et outils de vision
- `Pillow` : lecture et traitement des images
- `numpy` : calcul scientifique et manipulation de tableaux
- `matplotlib` : affichage des courbes et visualisation des donnees
- `seaborn` : visualisations statistiques plus lisibles

### Notebooks et experimentation

- `jupyter` : environnement notebook
- `notebook` : execution et affichage des fichiers `.ipynb`
- `ipykernel` : noyau Python pour Jupyter
- `pandas` : manipulation des tableaux de donnees

### Backend FastAPI

- `fastapi` : creation de l'API backend
- `uvicorn` : serveur ASGI pour executer FastAPI
- `python-multipart` : gestion de l'upload de fichiers image
- `pydantic-settings` : gestion de la configuration via `.env`
- `sqlalchemy` : base pour la couche base de donnees
- `psycopg[binary]` : connexion PostgreSQL

### OCR et utilitaires

- `pytesseract` : interface Python vers Tesseract OCR
- `requests` : appels HTTP
- `graphviz` : visualisation de graphes si necessaire
- `Cython` : acceleration ou compatibilite de certains packages

## 3. Installation manuelle de toutes les bibliotheques Python

Si vous ne voulez pas utiliser le script automatique:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip setuptools wheel
python -m pip install -r requirements-python.txt
```

## 4. Installation manuelle des bibliotheques importantes

Si vous voulez presenter les commandes package par package:

```powershell
pip install torch torchvision
pip install fastapi "uvicorn[standard]" python-multipart pydantic-settings
pip install Pillow numpy pandas matplotlib seaborn
pip install jupyter notebook ipykernel
pip install sqlalchemy "psycopg[binary]" requests pytesseract graphviz Cython
```

## 5. Installation de Tesseract OCR sur Windows

`pytesseract` seul ne suffit pas. Il faut aussi installer le logiciel systeme Tesseract:

```powershell
winget install UB-Mannheim.TesseractOCR
```

Ensuite, le backend peut utiliser par exemple:

```text
C:\Program Files\Tesseract-OCR\tesseract.exe
```

## 6. Installation des dependances Flutter

Depuis le dossier `mobile/`:

```powershell
flutter pub get
```

Les principales dependances Flutter du projet sont:

- `http` : communication avec le backend FastAPI
- `file_picker` : selection d'image pour l'upload

## 7. Verification simple apres installation

### Backend

```powershell
cd backend
..\.venv\Scripts\python.exe -m uvicorn app.main:app --reload
```

Puis verifier:

```text
http://127.0.0.1:8000/docs
```

### Notebooks

```powershell
.\.venv\Scripts\python.exe -m notebook
```

### Flutter

```powershell
cd mobile
flutter analyze
flutter run
```
