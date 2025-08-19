from rentawi.utils.image_name import ChangeImageName
from .abstracts import TimeStampedModel
from django.db import models
from django.utils.html import mark_safe


class Banner(TimeStampedModel):
    """database table for banners"""

    title = models.CharField(max_length=256)
    image = models.ImageField(upload_to=ChangeImageName("banners"))

    class Meta:
        verbose_name = "banner"
        verbose_name_plural = "banners"

    def __str__(self) -> str:
        return self.title

    def img_preview(self):  # new
        return mark_safe(f'<img src = "{self.image.url}" width = "300"/>')
