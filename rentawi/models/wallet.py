from django.utils import timezone
from django.db import models
from rentawi.models.abstracts import TimeStampedModel
from rentawi.models.user import User
from django.contrib import admin

from django.utils import timezone
class Wallet(TimeStampedModel):
    user = models.OneToOneField(User, on_delete=models.CASCADE)

    @property
    def available_balance(self):
        credits = self.transactions.filter(
            transaction_type='credit',
            created_at__lte=timezone.now() - timezone.timedelta(days=15)
        ).aggregate(total=models.Sum('amount'))['total'] or 0
        debits = self.transactions.filter(transaction_type='debit').aggregate(total=models.Sum('amount'))['total'] or 0
        return credits - debits

    @property
    def total_balance(self):
        credits = self.transactions.filter(
            transaction_type='credit',
        ).aggregate(total=models.Sum('amount'))['total'] or 0
        debits = self.transactions.filter(transaction_type='debit').aggregate(total=models.Sum('amount'))['total'] or 0

        return credits - debits
    @property
    def suspended_balance(self):
        return self.total_balance - self.available_balance
    
    
    def __str__(self) -> str:
        return self.user.email








