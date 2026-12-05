from pydantic import BaseModel, Field

class PlayerSummary(BaseModel):
    player: str
    runs: int = Field(ge=0)
    balls_faced: int = Field(ge=0)
    dismissals: int = Field(ge=0)
    sample_label: str = "illustrative demo sample"

    @property
    def strike_rate(self) -> float | None:
        if self.balls_faced == 0:
            return None
        return round(self.runs * 100 / self.balls_faced, 2)

    @property
    def average(self) -> float | None:
        if self.dismissals == 0:
            return None
        return round(self.runs / self.dismissals, 2)
