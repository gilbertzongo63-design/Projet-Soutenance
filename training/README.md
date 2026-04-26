# Training IA

Ce dossier est reserve aux experimentations et entrainements en notebooks `.ipynb`.

## Organisation

- `notebooks/train_trashnet_classifier.ipynb` : classification des dechets recyclables
- `notebooks/train_taco_detector.ipynb` : detection d'objets/dechets en scene reelle
- `configs/` : futurs fichiers YAML ou JSON d'hyperparametres
- `outputs/` : futurs poids de modeles exportes

## Sources de donnees

- `../trashnet-master`
- `../TACO-master`

## Recommandation

Gardez l'entrainement dans les notebooks pour la soutenance, puis exportez les modeles vers `training/outputs/` afin que le backend puisse les charger.

## Sorties attendues

Apres execution des notebooks, vous obtenez dans `training/outputs/` :

- `trashnet_classifier.pt`
- `trashnet_classifier_metadata.json`
- `trashnet_classifier_splits.json`
- `taco_detector.pt`
- `taco_detector_metadata.json`
- `taco_detector_splits.json`

Le backend FastAPI est deja prepare pour charger directement le couple :

- `trashnet_classifier.pt`
- `trashnet_classifier_metadata.json`

Les fichiers `*_splits.json` sont utiles pour la soutenance afin de montrer clairement quelles donnees appartiennent aux jeux d'entrainement, validation et test.

## Installation rapide

Depuis la racine du projet:

```powershell
.\install_dependencies.ps1
```

Cela installe les bibliotheques necessaires pour:

- les notebooks Jupyter
- l'entrainement PyTorch
- le backend FastAPI

Pour presenter clairement l'installation de `torch`, `torchvision`, `jupyter`, `fastapi` et des autres bibliotheques, consultez aussi:

```text
INSTALLATION.md
```
