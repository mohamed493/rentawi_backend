from .abstracts import TimeStampedModel

from rentawi.models.user import User

from rentawi.models.product import Product

from django.db import models


class Affiliate(TimeStampedModel):
    affiliater = models.ForeignKey(User, on_delete=models.CASCADE)
    product = models.ForeignKey(Product, on_delete=models.CASCADE)
    referral_code = models.CharField(max_length=12, unique=True)
    def __str__(self) -> str:
        return self.referral_code