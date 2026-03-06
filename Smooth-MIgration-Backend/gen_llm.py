import os
import google.generativeai as genai
from dotenv import load_dotenv

#load GOOGLE_API_KEY from .env
load_dotenv()
genai.configure(api_key=os.getenv("GOOGLE_API_KEY"))

#List all the models and their suported methods 
models = genai.list_models()

for model in models:
    print(f"Name: {model.name}")
    print(f"Supported generation methods {model.supported_generation_methods}")
    print("-" * 50)