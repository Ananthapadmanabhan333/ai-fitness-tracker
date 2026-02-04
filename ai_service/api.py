from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

class TextRequest(BaseModel):
    text: str

@app.get("/")
def home():
    return {"status": "AI service running"}

@app.post("/classify")
def classify(req: TextRequest):
    text = req.text.lower()

    if "run" in text or "cardio" in text:
        goal = "endurance"
    elif "muscle" in text or "strength" in text:
        goal = "strength"
    else:
        goal = "hybrid"

    return {"goal_type": goal}
