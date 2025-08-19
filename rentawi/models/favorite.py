from .abstracts import TimeStampedModel
from django.db import models
from rentawi.models.user import User
from rentawi.models.product import Product
from django.db.models.signals import post_save


class Favorite(TimeStampedModel):
    """database table for favorites"""

    product = models.ManyToManyField(Product, related_name="user_favorite")
    user = models.OneToOneField(User, on_delete=models.CASCADE)

    def __str__(self) -> str:
        return self.user.email


def create_favorite(sender, **kwargs):
    """create a function to create a favorite just create a user"""
    if kwargs["created"]:
        Favorite.objects.create(user=kwargs["instance"])


post_save.connect(create_favorite, sender=User)
