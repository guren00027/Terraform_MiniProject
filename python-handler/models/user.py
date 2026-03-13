class User:
    def __init__(self, user_id: int, user_name: str, email: str):
        self.id = int(user_id)
        self.user_name = user_name
        self.email = email

    def to_item(self) -> dict:
        return {
            "ID": self.id,
            "UserName": self.user_name,
            "Email": self.email
        }

    @staticmethod
    def from_item(item: dict) -> "User":
        return User(
            user_id=int(item["ID"]),
            user_name=item["UserName"],
            email=item["Email"]
        )