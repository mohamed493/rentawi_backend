import logging
from celery import shared_task
from rentawi.models import Product, Notification, User, TYPE
from rentawi.models.order import Order
from rentawi.models.request import UserRequest
from rentawi.serializers.user import UserSerializer

from rentawi.utils.notification import send_push_notification
from django.utils import timezone
from datetime import timedelta


@shared_task
def send_notifications():
    expired_products = Product.objects.filter(available_to__lt=timezone.now())
    logging.warning(f"==============================>{expired_products}")

    admin_user = User.objects.filter(is_superuser=True, is_active=True).first()
    if not admin_user:
        return
    notification_data = {
        'sender': admin_user,
        'type': TYPE.Updates,
        'title': 'Update product availability',
    }
    for product in expired_products:
        notification_data['receiver'] = product.owner
        notification_data['title'] = f'Update product availability {product.name}'
        notification = Notification.objects.create(**notification_data)
        send_push_notification(notification.receiver,
                               notification.type, notification.title)
    return (UserSerializer(admin_user).data,)


def check_expired_orders():
    expired_orders = UserRequest.objects.filter(
        status='Pending', created_at__lte=timezone.now() - timedelta(days=3))
    admin_user = User.objects.filter(is_superuser=True, is_active=True).first()

    notification_data = {
        'sender': admin_user,
        'type': TYPE.Updates,
        'title': 'Update product availability',
    }
    for order in expired_orders:
        notification_data['receiver'] = order.owner
        notification_data['title'] = f'please accept order with {order.id} or it will be rejected automatically within 24 hours '
        notification = Notification.objects.create(**notification_data)
        send_push_notification(notification.receiver,
                               notification.type, notification.title)

        order.request_status = 'Expired'
        order.save()
