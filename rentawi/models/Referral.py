
from django.db import models
from rentawi.models import User


class Referral(models.Model):
    referrer = models.ForeignKey(
        User, on_delete=models.CASCADE, related_name="referrer")
    recipient = models.ForeignKey(
        User, related_name='referrals_received', on_delete=models.CASCADE, blank=True, null=True)
    referral_code = models.CharField(max_length=20, unique=True)
    expired = models.BooleanField(default=False)

    def __str__(self):
        return self.referral_code
