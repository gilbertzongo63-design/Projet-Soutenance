from pydantic import BaseModel


class HealthResponse(BaseModel):
    status: str
    service: str


class PredictionResponse(BaseModel):
    item_name: str
    category: str
    confidence: float
    disposal_bin: str
    ocr_text: str | None = None
    recommendation: str
    source: str = "mock"
