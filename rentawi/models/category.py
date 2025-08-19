from rentawi.utils.image_name import ChangeImageName
from .abstracts import TimeStampedModel
from django.db import models


class Category(TimeStampedModel):
    """database table for categories"""

    title = models.CharField(max_length=256)
    title_ar = models.CharField(max_length=256,blank=True, null=True)
    image = models.ImageField(upload_to=ChangeImageName("categories"))

    class Meta:
        verbose_name = "Category"
        verbose_name_plural = "Categories"
    
    def save(self, *args, **kwargs):
        if not self.title_ar:
            self.title_ar = self.title
        super(Category, self).save(*args, **kwargs)

    def __str__(self) -> str:
        return f"{self.title}: {self.title_ar}"
