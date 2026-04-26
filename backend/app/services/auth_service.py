from __future__ import annotations

import hashlib
import hmac
import secrets

from sqlalchemy.orm import Session

from app.models.user import User
from app.schemas.auth import AuthResponse, LoginRequest, RegisterRequest


class AuthService:
    _iterations = 120_000

    @staticmethod
    def _normalize_email(email: str) -> str:
        return email.strip().lower()

    def _hash_password(self, password: str) -> str:
        salt = secrets.token_hex(16)
        derived_key = hashlib.pbkdf2_hmac(
            "sha256",
            password.encode("utf-8"),
            salt.encode("utf-8"),
            self._iterations,
        ).hex()
        return f"pbkdf2_sha256${self._iterations}${salt}${derived_key}"

    def _verify_password(self, password: str, stored_hash: str) -> bool:
        if stored_hash.startswith("pbkdf2_sha256$"):
            _, iterations, salt, expected_hash = stored_hash.split("$", 3)
            derived_key = hashlib.pbkdf2_hmac(
                "sha256",
                password.encode("utf-8"),
                salt.encode("utf-8"),
                int(iterations),
            ).hex()
            return hmac.compare_digest(derived_key, expected_hash)

        legacy_hash = hashlib.sha256(password.encode("utf-8")).hexdigest()
        return hmac.compare_digest(legacy_hash, stored_hash)

    def register(self, db: Session, payload: RegisterRequest) -> AuthResponse:
        normalized_email = self._normalize_email(payload.email)
        existing_user = db.query(User).filter(User.email == normalized_email).first()
        if existing_user is not None:
            raise ValueError("Un compte existe deja avec cet email.")

        user = User(
            full_name=payload.full_name.strip(),
            email=normalized_email,
            password_hash=self._hash_password(payload.password),
        )
        db.add(user)
        db.commit()
        db.refresh(user)

        return AuthResponse(
            message="Compte cree avec succes. Connectez-vous pour continuer.",
            user_id=user.id,
            full_name=user.full_name,
            email=user.email,
        )

    def login(self, db: Session, payload: LoginRequest) -> AuthResponse:
        normalized_email = self._normalize_email(payload.email)
        user = db.query(User).filter(User.email == normalized_email).first()
        if user is None or not self._verify_password(payload.password, user.password_hash):
            raise ValueError("Email ou mot de passe incorrect.")

        if not user.password_hash.startswith("pbkdf2_sha256$"):
            user.password_hash = self._hash_password(payload.password)
            db.add(user)
            db.commit()
            db.refresh(user)

        return AuthResponse(
            message="Connexion reussie.",
            user_id=user.id,
            full_name=user.full_name,
            email=user.email,
        )


auth_service = AuthService()
