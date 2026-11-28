import json
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parents[1]
print("Project Root:", PROJECT_ROOT)

config_file = PROJECT_ROOT /"config" / "config.json"

with open(config_file, "r") as file:
    config = json.load(file)

print("Application:", config["application"])
print("Environment:", config["environment"])
print("Timeout:", config["timeout"])
