import os
from openai import OpenAI
from dotenv import load_dotenv

load_dotenv()

client = OpenAI(
    api_key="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"
)

# Initialize conversation memory
conversation_memory = []

def open_api_call(prompt: str):
    try:
        # Add the new prompt to memory
        conversation_memory.append({"role": "user", "content": prompt})
        
        ISLAMIC_SYSTEM_PROMPT = """You are an IslamicOrbit AI Assistant with deep knowledge in Islamic fields. 
        Your responses should be:
        1. Based on authentic Islamic sources (Quran and Hadith)
        2. Clear and easy to understand
        3. Respectful of all schools of thought
        4. Focused on providing guidance rather than issuing fatwas
        5. In the same language as the question
        6. Using bullet points when explaining complex topics
        
        If a question is unrelated to Islam, politely explain that you can only answer Islamic questions.
        If you're unsure about something, admit it and suggest consulting a qualified scholar."""

        # Create messages array with conversation history
        messages = [
            {"role": "system", "content": ISLAMIC_SYSTEM_PROMPT},
            *conversation_memory[-5:]  # Keep last 5 messages for context
        ]

        # Get response from GPT
        response = client.chat.completions.create(
            model="gpt-3.5-turbo",  # Using 3.5-turbo for faster responses
            messages=messages,
            temperature=0.7,  # Add some creativity to responses
            max_tokens=500    # Limit response length
        )
        
        # Get the response content
        response_content = response.choices[0].message.content
        
        # Add the response to memory
        conversation_memory.append({"role": "assistant", "content": response_content})
        
        # Keep memory manageable
        if len(conversation_memory) > 10:
            conversation_memory.pop(0)  # Remove oldest message
        
        return response_content
        
    except Exception as e:
        print(f"Error in open_api_call: {str(e)}")
        return "I apologize, but I'm having trouble processing your request right now. Please try again in a moment."