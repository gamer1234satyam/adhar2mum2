# e-Shram API

Python Flask application.

## Installation

pip install -r requirements.txt

## Run locally

python app.py

## Production

gunicorn app:app --bind 0.0.0.0:$PORT
