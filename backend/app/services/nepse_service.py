from app.schemas.stock import StockResponse


class NepseService:

    def get_stock(self, symbol: str) -> StockResponse:
        symbol = symbol.upper()

        return StockResponse(
            symbol=symbol,
            company_name="Shikhar Insurance Co. Ltd.",
            ltp=608.60,
            change=3.40,
            change_percent=0.56,
            volume=152340,
        )


nepse_service = NepseService()