from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "EcoRecycle API"
    app_env: str = "development"
    database_url: str = "sqlite:///./ecorecycle.db"
    tesseract_cmd: str = r"C:\Program Files\Tesseract-OCR\tesseract.exe"
    model_trashnet_path: str = "../training/outputs/trashnet_classifier.pt"
    model_trashnet_metadata_path: str = "../training/outputs/trashnet_classifier_metadata.json"
    model_taco_path: str = "../training/outputs/taco_detector.pt"
    model_taco_metadata_path: str = "../training/outputs/taco_detector_metadata.json"

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )


settings = Settings()
