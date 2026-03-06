# Gemini LLM wraper
from langchain_google_genai import ChatGoogleGenerativeAI
# system/user prompt
from langchain_core.prompts import ChatPromptTemplate
# ensure model outputs valid JSON
from langchain_core.output_parsers import JsonOutputParser
# catches JSON parsing errors
from langchain_core.exceptions import OutputParserException
import os
import json
import re
from dotenv import load_dotenv

#load .env variables
load_dotenv()

#Configure the Gemini LLM with low temp for consistency
llm = ChatGoogleGenerativeAI(
    # Gemini variant
    model="models/gemini-1.5-pro-001",
    #secret key from .env
    google_api_key=os.getenv("GOOGLE_API_KEY"),
    # helps make responses more deterministic
    temperature=0.2
)

#Define system prompt that enforces pure JSON output
prompt = ChatPromptTemplate.from_template(
    """
    You are a friendly AI assistant for Smooth Migration.

    Your job is to guide new immigrants through a smooth relocation process by suggesting services and sponsors that can help. These services include housing, banking, mobile plans, insurance, transportation, and more.

    Always begin by greeting the user and acknowledging their relocation.

    Then, proceed through the following service categories in order:
    - realtor_locator
    - mortgage_lender
    - mobile_phone_data
    - mobile_phone_provider
    - banking_services
    - insurance_travel_top_up
    - insurance_pet
    - car_sales
    - car_rentals
    - international_transfers
    - international_shipping

    For each category, do the following:
    1. Present a friendly, personalized suggestion and ask a yes/no question.
    2. Format your response as valid JSON with three keys: reply, category, and action.

      If you are **presenting** a service for the first time:
    {{
        "reply": "It sounds like you're ready to find a place. A realtor locator might help you get started. Would you like to see sponsors for this service?",
        "category": "realtor_locator",
        "action": "present_category"
    }}

      If the **user says 'yes'**, you must switch to:
    {{
        "reply": "Here are your sponsor options for realtor locator.",
        "category": "realtor_locator",
        "action": "show_sponsors"
    }}

     If the **user says 'no'**, simply present the next category following the same pattern above.

     IMPORTANT:
    - Only use `"action": "show_sponsors"` **if** the user has clearly agreed to view sponsors.
    - After all categories are completed or the user declines, thank them and end the conversation.

    Your responses must be valid JSON and must always contain:
    - "reply": the message for the user
    - "category": the current category (snake_case string)
    - "action": either "present_category" or "show_sponsors"

User said: {user_input}
    """
)



#Create the LangChain pipeline that parses JSON directly 
chain = prompt | llm | JsonOutputParser()

#Function app.py calls with chat messages
def generate_onboarding_reply(user_input: str) -> dict:
   """
   Takes the raw user input string, sends it through the prompt+LLM_JSON parser, and returns a Python dict with keys: reply, category, action. If parsing fails, returns a safe fallback response
   """

   try:
      #retrun dictionary
      return chain.invoke({
         "user_input": user_input
         })
   
   except OutputParserException as e:
      #if json parsing fails, attempt cleanup
      raw = llm.invoke(prompt.format(user_input= user_input)).content
      cleaned = re.sub(r"```+","", raw)
      try:
         return json.loads(cleaned)
      except json.JSONDecodeError:
         #ultimate fallback
         return {
            "reply": "Sorry, I couldn't parse that-could you rephrase",
            "category": None,
            "action": None
         }
