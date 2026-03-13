import boto3
import os

dynamodb = boto3.resource("dynamodb")
table = dynamodb.Table(os.environ["TABLE_NAME"])


def create_user(user):
    table.put_item(Item=user)


def get_user(user_id):

    response = table.get_item(Key={"id": int(user_id)})
    return response.get("Item")

def delete_user(user_id):

    table.delete_item(Key={"id": int(user_id)})

def update_user(user):

    table.put_item(Item=user)