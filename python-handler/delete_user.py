import json
from services.user_service import delete_user

def lambda_handler(event, context):

    user_id = event["pathParameters"]["id"]

    delete_user(user_id)

    return {
        "statusCode": 200,
        "body": json.dumps({"message": "User deleted"})
    }