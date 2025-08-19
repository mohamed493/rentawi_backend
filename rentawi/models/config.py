from django.db import models

class Configuration(models.Model):
    key = models.CharField(max_length=100, unique=True)
    value = models.DecimalField(max_digits=5, decimal_places=2)

    def __str__(self):
        return self.key
