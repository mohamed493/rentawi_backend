from django.db import models
from rentawi.models.user import User
from .abstracts import TimeStampedModel


class DashboardNotification(TimeStampedModel):
    title = models.CharField(max_length=256, null=True, blank=True)
    body = models.TextField(max_length=2048, null=True, blank=True)

    def __str__(self) -> str:
        return self.title

    # def save(self, *args, **kwargs):
    #     # Your custom actions here before saving
    #     # For example, you can print a message, update some related models, etc.

    #     # Call the original save method to save the object to the database
    #     user = User.objects.get(name='admin')
    #     create_and_send_notification_admin(user, self.title, self.body)
    #     super().save(*args, **kwargs)

    #     # Your custom actions here after saving
