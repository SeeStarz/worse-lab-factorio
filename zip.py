#!/bin/python3

import json
from subprocess import run

with open("src/info.json", "r") as file:
    contents = json.load(file)
    name = contents["name"]
    version = contents["version"]

target_name = f"{name}_{version}"
run(["rm", target_name+".zip"])
run(["cp", "-r", "src", target_name])
run(["zip", "-r", target_name+".zip", target_name])
run(["rm", "-r", target_name])
