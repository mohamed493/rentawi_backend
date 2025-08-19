
from rentawi.models import CollectMoneyRequest
from rest_framework import generics, status


from rest_framework import status
from rest_framework.response import Response
from rentawi.serializers.collect_money import CollectMoneyRequestCreateSerializer

from rest_framework import generics, status, permissions


class CollectMoneyRequestAPIView(generics.GenericAPIView):
    serializer_class = CollectMoneyRequestCreateSerializer
    permission_classes = [permissions.IsAuthenticated]

    def post(self, request, *args, **kwargs):
        serializer = CollectMoneyRequestCreateSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save(user=request.user)

            return Response(serializer.data, status=status.HTTP_201_CREATED)

        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)
