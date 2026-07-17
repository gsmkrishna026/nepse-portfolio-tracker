from fastapi import APIRouter

from app.services.nepse_service import nepse_service

router = APIRouter(
    prefix="/api/v1",
    tags=["Market"],
)


@router.get("/market-summary")
async def market_summary():
    return nepse_service.get_market_summary()


@router.get("/top-gainers")
async def top_gainers():
    return nepse_service.get_top_gainers()


@router.get("/top-losers")
async def top_losers():
    return nepse_service.get_top_losers()


@router.get("/most-traded")
async def most_traded():
    return nepse_service.get_most_traded()