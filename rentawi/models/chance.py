from rentawi.utils.image_name import ChangeImageName
from .abstracts import TimeStampedModel
from django.db import models
from rentawi.models.user import User


class Chance(TimeStampedModel):
    """database table for chances"""

    name = models.CharField(max_length=256)
    description = models.TextField()
    users = models.ManyToManyField(User)
    count = models.IntegerField(default=1)
    verified = models.BooleanField(default=False)

    def __str__(self) -> str:
        return self.name


class ChanceImage(TimeStampedModel):
    """database model to save chances images"""

    chance = models.ForeignKey(Chance, on_delete=models.CASCADE)
    image = models.ImageField(upload_to=ChangeImageName("chances"))

    def __str__(self) -> str:
        return self.chance.name
