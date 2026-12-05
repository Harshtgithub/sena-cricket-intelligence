from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from .sample_data import PLAYERS, TEAMS, VENUES

app = FastAPI(
    title="SENA Analytics API",
    description="Prototype analytics service. Demo records are illustrative and must not be treated as real cricket data.",
    version="0.1.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/health")
def health():
    return {"service": "sena-analytics", "status": "ok", "mode": "demo"}

@app.get("/players")
def players():
    return {"items": PLAYERS, "notice": "Illustrative demo data; not real player statistics."}

@app.get("/teams")
def teams():
    return {"items": TEAMS, "notice": "Illustrative demo data."}

@app.get("/venues")
def venues():
    return {"items": VENUES, "notice": "Illustrative demo data."}

@app.get("/players/{player_id}/scouting")
def player_scouting(player_id: str):
    player = next((item for item in PLAYERS if item["id"] == player_id), None)
    if player is None:
        return {"error": "Player not found"}
    return {
        "player": player,
        "findings": [],
        "confidence": "not_assessed",
        "notice": "No validated ball-by-ball dataset is connected. Do not infer strengths or weaknesses from demo values."
    }

@app.get("/matches/{match_id}/opposition-report")
def opposition_report(match_id: str):
    return {
        "match_id": match_id,
        "status": "demo",
        "sections": {
            "player_intelligence": [],
            "team_intelligence": [],
            "conditions": [],
            "tactical_recommendations": []
        },
        "confidence": "not_assessed",
        "notice": "Connect validated match and conditions data before generating evidence-based recommendations."
    }
