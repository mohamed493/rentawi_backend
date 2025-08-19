from .abstracts import TimeStampedModel
from django.db import models


class More(TimeStampedModel):
    """database table for Mores"""

    about_us = models.TextField()
    about_us_ar = models.TextField(blank=True, null=True)
    privacy_and_terms = models.TextField()

    def save(self, *args, **kwargs):
        if not self.about_us_ar:
            self.about_us_ar = self.about_us
        super(More, self).save(*args, **kwargs)

    def __str__(self) -> str:
        return str(self.id)
