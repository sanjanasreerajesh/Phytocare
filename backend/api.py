from fastapi import FastAPI, File, UploadFile
from ultralytics import YOLO
from PIL import Image
import io

app = FastAPI(title="Plant Doctor AI")

# Load trained model
model = YOLO("best.pt")

@app.get("/")
def home():
    return {
        "status": "online",
        "message": "Plant Doctor AI is running"
    }


@app.post("/diagnose")
async def diagnose(file: UploadFile = File(...)):

    # Read uploaded image
    image_bytes = await file.read()
    image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    # Run YOLO
    results = model.predict(
        source=image,
        conf=0.25,
        imgsz=640,
        verbose=False
    )

    detections = []

    for result in results:
        for box in result.boxes:

            class_id = int(box.cls[0])
            confidence = float(box.conf[0])

            detections.append({
                "disease": model.names[class_id],
                "confidence": round(confidence, 4),
                "confidence_percent": round(confidence * 100, 2),
                "box": [round(float(x), 2) for x in box.xyxy[0]]
            })

    # Sort highest confidence first
    detections.sort(
        key=lambda x: x["confidence"],
        reverse=True
    )

    if detections:
        best = detections[0]

        return {
            "success": True,
            "disease": best["disease"],
            "confidence": best["confidence"],
            "confidence_percent": best["confidence_percent"],
            "detections": detections
        }

    return {
        "success": False,
        "disease": "No disease detected",
        "confidence": 0,
        "confidence_percent": 0,
        "detections": []
    }
