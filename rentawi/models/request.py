from django.db import models
from .order import ORDER_STATUS, Order
from .abstracts import TimeStampedModel
from django.contrib.auth import get_user_model


class REQUEST_STATUS(models.TextChoices):
    ACCEPTED = "ACCEPTED", "ACCEPTED"
    DECLINED = "DECLINED", "DECLINED"
    PENDING = "PENDING", "PENDING"


class UserRequest(TimeStampedModel):
    """database table for requests"""

    order = models.OneToOneField(
        Order, on_delete=models.CASCADE,)
    from_user = models.ForeignKey(
        get_user_model(), on_delete=models.CASCADE, related_name="from_user"
    )
    to_user = models.ForeignKey(
        get_user_model(), on_delete=models.CASCADE, related_name="to_user"
    )
    request_status = models.CharField(
        max_length=20, choices=ORDER_STATUS.choices, default=ORDER_STATUS.pending
    )

    class Meta:
        constraints = [
            models.CheckConstraint(
                name="%(app_label)s_%(class)s_type_valid",
                check=models.Q(
                    request_status__in=ORDER_STATUS.values,
                ),
            )
        ]

    def __str__(self) -> str:
        return f"{self.from_user.email} request {self.order.items.first()} from {self.to_user.email}"
