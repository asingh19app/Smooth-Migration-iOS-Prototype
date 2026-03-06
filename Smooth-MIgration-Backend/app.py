#Import Flask and request handling and allow swift app to call this backend
from flask import Flask, request, jsonify
from flask_cors import CORS
from chat_agent import generate_onboarding_reply

#create flask app instance
app = Flask(__name__)

#allow Swift mobile app to make HTTP requests to this Flask backend
CORS(app)

#create a route for Post /chat
@app.route("/chat", methods=["POST"])
def chat():
    # get user input from JSON
    data = request.json
    user_input = data.get("message", "")

    #ai logic
    try:
        payload = generate_onboarding_reply(user_input)
    except Exception as e:
        print("Gemini error:", e)
        payload = {
            "reply": "Sorry, something went wrong. Please try again.",
            "category": None,
            "action": None
        }

    #return a JSON response
    return jsonify(payload)


#run flask server
if __name__ == "__main__":
    app.run(port=5000)
    