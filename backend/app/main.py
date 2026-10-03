"""
MandiMitra — FastAPI Backend
Phase 0: Minimal foundation. Only /api/health is implemented.
Business endpoints (crops, mandis, prices, compare, transport) will be added in Phase 1+.
"""

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import datetime

app = FastAPI(
    title="MandiMitra API",
    description=(
        "Backend API for MandiMitra \u2014 an SIH prototype for farmer "
        "market price discovery and comparison. Uses simulated/demo data."
    ),
    version="0.1.0",
    docs_url="/docs",
    redoc_url="/redoc",
)

# Allow cross-origin requests from the Flutter Web frontend during development.
# Restrict origins appropriately before production deployment.
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/api/health", tags=["System"])
def health_check():
    """
    Health check endpoint.
    Returns a success response so the frontend / CI can verify the backend is running.
    """
    return {
        "status": "ok",
        "service": "MandiMitra API",
        "version": "0.1.0",
        "phase": "Phase 0 \u2014 Foundation",
        "data_mode": "demo",
        "timestamp": datetime.datetime.utcnow().isoformat() + "Z",
        "note": (
            "This is an SIH prototype using simulated/demo market data. "
            "It is not live mandi data."
        ),
    }
