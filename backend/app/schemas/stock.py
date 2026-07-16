from pydantic import BaseModel


class StockResponse(BaseModel):
    symbol: str
    company_name: str
    ltp: float
    change: float
    change_percent: float
    volume: int