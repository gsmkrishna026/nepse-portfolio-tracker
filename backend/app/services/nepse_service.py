from app.schemas.stock import StockResponse
from app.schemas.market import (
    MarketSummaryResponse,
    MarketMoverResponse,
)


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

    def get_market_summary(self) -> MarketSummaryResponse:
        return MarketSummaryResponse(
            nepse_index=2958.40,
            change=22.50,
            change_percent=0.76,
            turnover=8456789123.45,
            volume=12345678,
        )

    def get_top_gainers(self) -> list[MarketMoverResponse]:
        return [
            MarketMoverResponse(
                symbol="SICL",
                company_name="Shikhar Insurance Co. Ltd.",
                ltp=608.60,
                change_percent=8.45,
            ),
            MarketMoverResponse(
                symbol="NABIL",
                company_name="Nabil Bank Ltd.",
                ltp=1245.00,
                change_percent=6.22,
            ),
            MarketMoverResponse(
                symbol="NICA",
                company_name="NIC Asia Bank Ltd.",
                ltp=742.30,
                change_percent=5.84,
            ),
            MarketMoverResponse(
                symbol="CHCL",
                company_name="Chilime Hydropower Co. Ltd.",
                ltp=534.80,
                change_percent=4.91,
            ),
            MarketMoverResponse(
                symbol="SHIVM",
                company_name="Shivam Cements Ltd.",
                ltp=501.20,
                change_percent=4.33,
            ),
        ]

    def get_top_losers(self) -> list[MarketMoverResponse]:
        return [
            MarketMoverResponse(
                symbol="NTC",
                company_name="Nepal Telecom",
                ltp=845.50,
                change_percent=-4.75,
            ),
            MarketMoverResponse(
                symbol="NLIC",
                company_name="Nepal Life Insurance Co. Ltd.",
                ltp=612.40,
                change_percent=-3.91,
            ),
            MarketMoverResponse(
                symbol="UPPER",
                company_name="Upper Tamakoshi Hydropower Ltd.",
                ltp=285.20,
                change_percent=-3.40,
            ),
            MarketMoverResponse(
                symbol="NIFRA",
                company_name="Nepal Infrastructure Bank Ltd.",
                ltp=312.10,
                change_percent=-2.88,
            ),
            MarketMoverResponse(
                symbol="GBIME",
                company_name="Global IME Bank Ltd.",
                ltp=398.70,
                change_percent=-2.54,
            ),
        ]

    def get_most_traded(self) -> list[MarketMoverResponse]:
        return [
            MarketMoverResponse(
                symbol="NABIL",
                company_name="Nabil Bank Ltd.",
                ltp=1245.00,
                change_percent=1.25,
            ),
            MarketMoverResponse(
                symbol="SICL",
                company_name="Shikhar Insurance Co. Ltd.",
                ltp=608.60,
                change_percent=0.56,
            ),
            MarketMoverResponse(
                symbol="SHIVM",
                company_name="Shivam Cements Ltd.",
                ltp=501.20,
                change_percent=2.34,
            ),
            MarketMoverResponse(
                symbol="CHCL",
                company_name="Chilime Hydropower Co. Ltd.",
                ltp=534.80,
                change_percent=0.94,
            ),
            MarketMoverResponse(
                symbol="NICA",
                company_name="NIC Asia Bank Ltd.",
                ltp=742.30,
                change_percent=1.84,
            ),
        ]


nepse_service = NepseService()