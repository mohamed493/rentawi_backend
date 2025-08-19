import logging
from typing import Any
from fcm_django.models import FCMDevice
from rentawi.models.dashboard_notifications import DashboardNotification
from rentawi.models.notification import Notification
from rentawi.models.user import User
from django.db.models.query import QuerySet
from firebase_admin.messaging import Message as FCMessage
from firebase_admin.messaging import Notification as FCMNotification


def get_user_devices(user: User) -> QuerySet[FCMDevice]:
    """
    return all the user devices
    """
    return FCMDevice.objects.filter(user=user)


def get_or_create_user_device(
    user: User, device_id: str, registration_token: str
) -> FCMDevice:
    """
    return the last user devices
    """
    devices = get_user_devices(user)
    devices.update(active=False)
    user_device, created = FCMDevice.objects.get_or_create(
        user=user, device_id=device_id, registration_id=registration_token
    )
    user_device.active = True
    user_device.save()
    return user_device


def get_active_user_device(user: User) -> FCMDevice:
    try:

        return FCMDevice.objects.get(user=user, active=True)

    except Exception as e:

        logger = logging.getLogger(__name__)
        logger.error(f"Error sending push notification: {e}")


def send_push_notification(user: User, title: str, body: str) -> Any:
    try:
        user_device = get_active_user_device(user)
        user_device.send_message(
            FCMessage(notification=FCMNotification(title=title, body=body))
        )
        user_device.active = True
        user_device.save()
    except Exception as e:

        return False  # Indicate failure due to exception


# def send_push_notification(user: User, title: str, message) -> Any:
#     try:
#         user_device = get_active_user_device(user)
#         if user.allow_notifications:
#             user_device.send_message(
#                 FCMessage(notification=FCMNotification(
#                     title=title, body=message))
#             )
#         user_device.active = True
#         user_device.save()
#     except:
#         return True


def create_and_send_notification(sender, receiver, type, title, message):
    # create a notfication
    notification = Notification.objects.create(
        sender=sender,
        receiver=receiver,
        type=type,
        title=title,
        body=message
    )
    send_push_notification(notification.receiver, notification.title, message)

# web


def create_and_send_notification_admin(title, message):
    # create a notfication
    user = User.objects.get(name='admin')
    notification = DashboardNotification.objects.create(
        title=title,
        body=message
    )
    send_push_notification(user, title, message)
