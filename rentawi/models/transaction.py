from django.db import models
from django.utils.translation import gettext_lazy as _
from .wallet import Wallet
from django.utils import timezone
class Transaction(models.Model):
    TRANSACTION_TYPES = [
        ('credit', _('Credit')),
        ('debit', _('Debit')),
    ]

    PAYMENT_METHODS = [
        ('visa', _('Visa')),
        ('mastercard', _('Mastercard')),
        ('amex', _('American Express')),
        ('discover', _('Discover')),
        ('paypal', _('PayPal')),
        # Add other payment methods here
    ]

    wallet = models.ForeignKey(Wallet, on_delete=models.CASCADE, related_name='transactions')
    transaction_type = models.CharField(max_length=10, choices=TRANSACTION_TYPES)
    payment_method = models.CharField(max_length=20, choices=PAYMENT_METHODS)
    amount = models.FloatField()
    created_at = models.DateTimeField(default=timezone.now)
    def __str__(self):
        return f"{self.transaction_type} - {self.amount}"