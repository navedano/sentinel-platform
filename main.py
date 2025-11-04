import os
from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello_world():
    """A simple 'Hello World' endpoint."""
    # The 'PORT' env var is set automatically by Cloud Run.
    port = os.environ.get('PORT', 8080)
    return f"Hello, Sentinel! I am running on port {port}."

if __name__ == "__main__":
    app.run(debug=True, host='0.0.0.0', port=int(os.environ.get('PORT', 8080)))