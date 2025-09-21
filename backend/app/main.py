from fastapi import FastAPI

app = FastAPI(title="Medical Coding Tool")

@app.get("/")
def read_root():
    return {"message": "Medical Coding Tool API"}