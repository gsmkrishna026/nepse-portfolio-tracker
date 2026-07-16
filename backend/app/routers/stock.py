from fastapi import APIRouter, HTTPException

from app.services.nepse_service import nepse_service

router = APIRouter(
    prefix="/api/v1/stock",
    tags=["Stock"],
)


@router.get("/{symbol}")
async def get_stock(symbol: str):

    stock = nepse_service.get_stock(symbol)

    if stock is None:
        raise HTTPException(
            status_code=404,
            detail="Stock not found",
        )

    return stock