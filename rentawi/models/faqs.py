from .abstracts import TimeStampedModel
from django.db import models


class FAQ(TimeStampedModel):
    """database table for FAQs"""

    question = models.CharField(max_length=256)
    answer = models.TextField()

    class Meta:
        verbose_name = "FAQ"
        verbose_name_plural = "FAQs"

    def __str__(self) -> str:
        return self.question
