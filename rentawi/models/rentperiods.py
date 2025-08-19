from django.db import models
from django.contrib.auth import get_user_model

from rentawi.models.product import Product


class RentPeriod(models.Model):
    """Model to represent rent periods for products"""

    product = models.ForeignKey(
        Product, on_delete=models.CASCADE, related_name="rent_periods")
    start_date = models.DateTimeField()
    end_date = models.DateTimeField()
    renter = models.ForeignKey(
        get_user_model(),
        on_delete=models.CASCADE,
        related_name="rent_periods",
    )

    def __str__(self):
        start_date_str = self.start_date.strftime("%Y-%m-%d")
        end_date_str = self.end_date.strftime("%Y-%m-%d")
        return f"{self.product.name} from - {start_date_str} to {end_date_str}"
