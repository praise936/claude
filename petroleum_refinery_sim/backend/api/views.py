from rest_framework.decorators import api_view
from rest_framework.response import Response
import random

@api_view(['GET'])
def get_refinery_data(request):
    return Response({
        'crude_oil': {
            'temperature': random.randint(20, 400),
            'pressure': random.randint(1, 20),
            'flow_rate': random.randint(50, 200)
        },
        'products': {
            'gasoline': random.randint(20, 40),
            'diesel': random.randint(25, 35),
            'kerosene': random.randint(10, 20),
            'naphtha': random.randint(5, 15),
            'fuel_oil': random.randint(15, 25),
            'bitumen': random.randint(5, 10)
        },
        'tower_temperatures': {
            'top': random.randint(100, 150),
            'middle_upper': random.randint(150, 200),
            'middle': random.randint(200, 250),
            'middle_lower': random.randint(250, 300),
            'bottom': random.randint(300, 400)
        }
    })

@api_view(['GET'])
def get_process_status(request):
    return Response({
        'status': 'running',
        'efficiency': random.randint(85, 98),
        'uptime': random.randint(95, 100)
    })
