from fastapi import APIRouter, UploadFile, File, Form
from utils.func import open_api_call
import requests
import os

router = APIRouter()

@router.get("/v1/chat", tags=["Chatbot API"])
async def chat(prompt: str):
    try:
        resp = open_api_call(prompt)
        return {"status": "success", "message": resp}
    except Exception as e:
        return {"status": "error", "message": str(e)}

@router.post("/v1/chat/image", tags=["Chatbot API"])
async def chat_image(file: UploadFile = File(...), prompt: str = Form(None)):
    try:
        # Save the uploaded image temporarily
        temp_path = f"temp_{file.filename}"
        with open(temp_path, "wb") as f:
            f.write(await file.read())

        # Use Replicate BLIP for image captioning
        with open(temp_path, "rb") as img_f:
            response = requests.post(
                "https://clip-as-service-replicate.hf.space/run/predict",
                files={"file": img_f},
            )
        os.remove(temp_path)
        if response.status_code == 200:
            caption = response.json().get("caption", "No description found.")
        else:
            caption = "Could not analyze image."

        # Combine caption and prompt
        if prompt:
            full_prompt = f"Image description: {caption}\nUser question: {prompt}"
        else:
            full_prompt = f"Describe this image: {caption}"
        resp = open_api_call(full_prompt)
        return {"status": "success", "message": resp, "caption": caption}
    except Exception as e:
        return {"status": "error", "message": str(e)}