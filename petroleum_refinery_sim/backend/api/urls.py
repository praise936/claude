from django.urls import path
from . import views

urlpatterns = [
    path('refinery-data/', views.get_refinery_data, name='refinery-data'),
    path('process-status/', views.get_process_status, name='process-status'),
]
