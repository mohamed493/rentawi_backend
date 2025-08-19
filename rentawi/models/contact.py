from .abstracts import TimeStampedModel
from django.db import models
from phonenumber_field.modelfields import PhoneNumberField


class Contact(TimeStampedModel):
    """database table for contact"""

    username = models.CharField(max_length=256)
    email = models.EmailField()
    phone = PhoneNumberField(null=True, blank=True)
    subject = models.CharField(max_length=256, blank=True, null=True)
    description = models.TextField(blank=True, null=True)

    def __str__(self) -> str:
        return f"{self.username}: {self.subject}"
