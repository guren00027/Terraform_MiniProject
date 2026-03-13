import json
from services.user_service import create_user

def lambda_handler(event, context):

    body = json.loads(event["body"])

    user = {
        "id": int(body["id"]),
        "username": body["username"],
        "email": body["email"]
    }

    create_user(user)

    return {
        "statusCode": 200,
        "body": json.dumps({"message": "User created"})
    }