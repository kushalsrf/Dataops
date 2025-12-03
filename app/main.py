from fastapi import FastAPI
import os
import time

app = FastAPI(title="CodeOps Sample App")

@app.get("/health")
def health():
    return {"status": "ok", "uptime": time.time()}

@app.get("/hello")
def hello():
    return {"message": "hello from CodeOps sample app"}