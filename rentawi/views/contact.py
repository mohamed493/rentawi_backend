from rest_framework import generics, status, permissions
from rest_framework.response import Response
from rentawi.serializers.contact import ContactSerializer


class AddContactView(generics.GenericAPIView):
    serializer_class = ContactSerializer
    permission_classes = [
        permissions.AllowAny,
    ]

    def post(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        serializer.save()
        return Response(status=status.HTTP_201_CREATED)
