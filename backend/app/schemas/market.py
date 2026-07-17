from pydantic import BaseModel


class MarketSummaryResponse(BaseModel):
    nepse_index: float
    change: float
    change_percent: float
    turnover: float
    volume: int


class MarketMoverResponse(BaseModel):
    symbol: str
    company_name: str
    ltp: float
    change_percent: float