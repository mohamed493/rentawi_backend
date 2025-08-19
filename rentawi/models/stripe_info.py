from .abstracts import TimeStampedModel
from django.db import models
from django.contrib.auth import get_user_model


class StripeCardInfo(TimeStampedModel):
    """
    save stripe card info and tokens
    """

    user = models.ForeignKey(get_user_model(), on_delete=models.CASCADE)
    payment_method_id = models.CharField(max_length=256)
    brand = models.CharField(max_length=100)
    last_4 = models.IntegerField()
    exp_year = models.IntegerField()
    exp_month = models.IntegerField()
    is_default = models.BooleanField(default=False)

    def __str__(self) -> str:
        return self.user.email
