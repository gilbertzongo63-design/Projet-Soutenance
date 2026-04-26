from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.api.routes import router
from app.core.config import settings
from app.db.session import Base, engine
from app.models.user import User

app = FastAPI(
    title=settings.app_name,
    version="0.1.0",
    description=(
        "API de reconnaissance intelligente de dechets et d'objets recyclables "
        "basee sur la vision par ordinateur et l'OCR."
    ),
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(router, prefix="/api")


@app.on_event("startup")
def on_startup() -> None:
    User
    Base.metadata.create_all(bind=engine)


@app.get("/")
def read_root() -> dict[str, str]:
    return {
        "message": "EcoRecycle API operationnelle",
        "environment": settings.app_env,
    }
