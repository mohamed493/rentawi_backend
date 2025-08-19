from django.db import models
from django.core.exceptions import ValidationError
from rentawi.models.user import User


class CollectMoneyRequest(models.Model):
    user = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name="collectMoneyRequseter")
    full_name = models.CharField(max_length=100)
    ban_number = models.CharField(max_length=100)
    bank_name = models.CharField(max_length=100)
    amount = models.DecimalField(max_digits=10, decimal_places=2)

    def clean(self):
        if self.amount < 300:
            raise ValidationError("Amount must be more than 300.")

    def save(self, *args, **kwargs):
        self.full_clean()
        super().save(*args, **kwargs)

    def __str__(self):
        return self.full_name
