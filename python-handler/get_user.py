import json
from services.user_service import get_user_by_id, get_all_users

HEADERS = {"Content-Type": "application/json"}

def lambda_handler(event, context):

    method = event.get("requestContext", {}).get("http", {}).get("method") or event.get("httpMethod")

    if method != "GET":
        return {"statusCode": 405, "headers": HEADERS, "body": json.dumps({"error": "Method not allowed"})}

    path_params = event.get("pathParameters") or {}

    claims = event.get("requestContext", {}).get("authorizer", {}).get("jwt", {}).get("claims", {})
    groups = claims.get("cognito:groups", "")

    # GET /users/{id}
    if "id" in path_params and path_params["id"] is not None:
        try:
            user_id = int(path_params["id"])
        except (ValueError, TypeError):
            return {"statusCode": 400, "headers": HEADERS, "body": json.dumps({"error": "Invalid ID format"})}

        user = get_user_by_id(user_id)

        if not user:
            return {"statusCode": 404, "headers": HEADERS, "body": json.dumps({"error": "User not found"})}

        return {"statusCode": 200, "headers": HEADERS, "body": json.dumps(user)}

    # GET /users (admin only)
    if "admin" not in groups:
        return {
            "statusCode": 403,
            "headers": HEADERS,
            "body": json.dumps({"error": "Admin access required"})
        }

    users = get_all_users()

    return {"statusCode": 200, "headers": HEADERS, "body": json.dumps(users)}