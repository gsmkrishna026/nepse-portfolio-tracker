from fastapi import FastAPI

from app.config import APP_NAME, APP_VERSION
from app.routers.stock import router as stock_router
from app.routers.market import router as market_router

app = FastAPI(
    title=APP_NAME,
    version=APP_VERSION,
    description="Backend API for NEPSE Portfolio Tracker",
)


@app.get("/")
async def root():
    return {
        "status": "ok",
        "service": APP_NAME,
        "version": APP_VERSION,
    }


@app.get("/health")
async def health():
    return {
        "healthy": True,
    }


app.include_router(stock_router)
app.include_router(market_router)