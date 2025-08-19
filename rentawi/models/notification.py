from django.db import models
from rentawi.models.user import User
from .abstracts import TimeStampedModel


class TYPE(models.TextChoices):
    Order = "Order", "Order"
    Rate = "Rate", "Rate"
    Others = "Others", "Others"
    Updates = "Updates", "Updates"
    chat = "Chat", "Chat"


class Notification(TimeStampedModel):
    sender = models.ForeignKey(
        User, on_delete=models.DO_NOTHING, related_name="sender")
    receiver = models.ForeignKey(
        User, on_delete=models.DO_NOTHING, related_name="receiver"
    )
    title = models.CharField(max_length=256, null=True, blank=True)
    body = models.TextField(max_length=256, null=True, blank=True)
    type = models.CharField(
        max_length=20, choices=TYPE.choices, default=TYPE.Others)

    class Meta:
        constraints = [
            models.CheckConstraint(
                name="%(app_label)s_%(class)s_type_valid",
                check=models.Q(
                    type__in=TYPE.values,
                ),
            )
        ]

    def __str__(self) -> str:
        return self.title
