from dotenv import load_dotenv
import os

load_dotenv()

APP_NAME = os.getenv("APP_NAME", "NEPSE Portfolio API")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")