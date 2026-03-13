import json
from services.user_service import get_user

def lambda_handler(event, context):

    user_id = event["pathParameters"]["id"]

    user = get_user(user_id)

    return {
        "statusCode": 200,
        "body": json.dumps(user)
    }