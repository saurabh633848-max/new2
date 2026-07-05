import os

def lambda_handler(event, context):
    return {
        "statusCode": 200,
        "url": os.environ.get("url"),
        "env": os.environ.get("env")
    }