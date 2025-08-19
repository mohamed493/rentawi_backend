from rest_framework import generics, status
from rest_framework.response import Response
from rentawi.models.user import User
from rentawi.serializers.notification import NotificationSerializer
from rentawi.models.notification import Notification
from rentawi.utils.notification import create_and_send_notification, send_push_notification


class UserNotification(generics.GenericAPIView):
    serializer_class = NotificationSerializer

    def get(self, request, *args, **kwargs):
        try:
            queryset = Notification.objects.filter(
                receiver=request.user
            ).select_related("receiver", "sender").order_by('-created_at')
        except:
            return Response(
                "no available Notifications!", status=status.HTTP_404_NOT_FOUND
            )
        serializer = NotificationSerializer(queryset, many=True)
        return Response(serializer.data)

    def post(self, request, *args, **kwargs):
        serializer = NotificationSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            send_push_notification(
                serializer.validated_data['receiver'], serializer.validated_data['title'], serializer.validated_data['body'])
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
