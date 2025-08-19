from datetime import timedelta
from celery import Celery
import os
from celery.schedules import crontab

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "rent.settings")
app = Celery("rent", broker='redis://127.0.0.1:6379',
             include=['rentawi.utils.tasks'])

app.config_from_object("django.conf:settings", namespace="CELERY")
app.conf.beat_schedule = {
    'send-notifications': {
        'task': 'rentawi.utils.tasks.send_notifications',
        'schedule': timedelta(days=1),
    },
    'check-expired-orders': {
        'task': 'rentawi.utils.task.check_expired_orders',
        'schedule': crontab(hour=0, minute=0),  # Run daily at midnight TODO
    },
}
app.autodiscover_tasks()


# from celery import Celery

# app = Celery('rent',
#              broker='redis://127.0.0.1:6379',

#              include=['rent.tasks'])

# # Optional configuration, see the application user guide.
# app.conf.update(
#     result_expires=3600,
# )

# if __name__ == '__main__':
#     app.start()


# from datetime import timedelta
# from celery import Celery

# app = Celery('rent',   broker='redis://127.0.0.1:6379', include=['rent.tasks'])

# app.conf.beat_schedule = {
#     'my-task': {
#         'task': 'rent.tasks.my_task',
#         'schedule': timedelta(minutes=1),
#     },
# }
