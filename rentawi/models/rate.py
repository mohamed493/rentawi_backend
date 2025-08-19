from rentawi.models.order import Order
from rentawi.utils.image_name import ChangeImageName
from .abstracts import TimeStampedModel
from django.db import models
from rentawi.models import User, Product


class Rate(TimeStampedModel):
    """database table for rates"""

    creator = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name="creator")
    message = models.TextField()
    rate = models.DecimalField(max_digits=2, decimal_places=1)
    product = models.ForeignKey(
        Product, on_delete=models.CASCADE, blank=True, null=True, related_name="product_rates")
    order = models.ForeignKey(
        Order, on_delete=models.CASCADE, blank=True, null=True, related_name="order_rates")
    user = models.ForeignKey(
        User, on_delete=models.CASCADE, blank=True, null=True)
    image = models.ImageField(
        upload_to=ChangeImageName("rates"), blank=True, null=True)

    def __str__(self) -> str:
        return str(self.rate)
