from transformers import AutoTokenizer, AutoModelForCausalLM
import torch

MODEL_NAME = "mistralai/Mistral-7B-Instruct-v0.2"

# Load tokenizer
tokenizer = AutoTokenizer.from_pretrained(MODEL_NAME)

# Load model (CPU-safe, Windows-safe)
model = AutoModelForCausalLM.from_pretrained(
    MODEL_NAME,
    torch_dtype=torch.float32,   # CPU compatible
    device_map="auto"
)

def classify_goal(text: str) -> str:
    prompt = f"""
You are a fitness AI assistant.

Classify the user's goal into one category:
- strength
- endurance
- hybrid

User goal: "{text}"

Respond with only one word.
"""

    inputs = tokenizer(prompt, return_tensors="pt")

    with torch.no_grad():
        outputs = model.generate(
            **inputs,
            max_new_tokens=5,
            do_sample=False
        )

    response = tokenizer.decode(outputs[0], skip_special_tokens=True).lower()

    if "strength" in response:
        return "strength"
    elif "endurance" in response:
        return "endurance"
    else:
        return "hybrid"
