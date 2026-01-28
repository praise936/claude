@echo off
setlocal enabledelayedexpansion

echo Creating Petroleum Refinery Simulation Project...

REM Create project structure
mkdir petroleum_refinery_sim
cd petroleum_refinery_sim

REM Create backend directory
mkdir backend
cd backend

REM Create Django project files
echo Creating Django backend...

REM Create requirements.txt
(
echo Django==4.2.7
echo djangorestframework==3.14.0
echo django-cors-headers==4.3.0
) > requirements.txt

REM Create manage.py
(
echo #!/usr/bin/env python
echo import os
echo import sys
echo.
echo if __name__ == '__main__':
echo     os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'refinery.settings'^)
echo     try:
echo         from django.core.management import execute_from_command_line
echo     except ImportError as exc:
echo         raise ImportError^(
echo             "Couldn't import Django. Are you sure it's installed and "
echo             "available on your PYTHONPATH environment variable? Did you "
echo             "forget to activate a virtual environment?"
echo         ^) from exc
echo     execute_from_command_line^(sys.argv^)
) > manage.py

REM Create refinery directory
mkdir refinery
cd refinery

REM Create __init__.py
type nul > __init__.py

REM Create settings.py
(
echo from pathlib import Path
echo.
echo BASE_DIR = Path^(__file__^).resolve^(^).parent.parent
echo.
echo SECRET_KEY = 'django-insecure-petroleum-refinery-simulation-key-2024'
echo.
echo DEBUG = True
echo.
echo ALLOWED_HOSTS = ['*']
echo.
echo INSTALLED_APPS = [
echo     'django.contrib.admin',
echo     'django.contrib.auth',
echo     'django.contrib.contenttypes',
echo     'django.contrib.sessions',
echo     'django.contrib.messages',
echo     'django.contrib.staticfiles',
echo     'rest_framework',
echo     'corsheaders',
echo     'api',
echo ]
echo.
echo MIDDLEWARE = [
echo     'django.middleware.security.SecurityMiddleware',
echo     'django.contrib.sessions.middleware.SessionMiddleware',
echo     'corsheaders.middleware.CorsMiddleware',
echo     'django.middleware.common.CommonMiddleware',
echo     'django.middleware.csrf.CsrfViewMiddleware',
echo     'django.contrib.auth.middleware.AuthenticationMiddleware',
echo     'django.contrib.messages.middleware.MessageMiddleware',
echo     'django.middleware.clickjacking.XFrameOptionsMiddleware',
echo ]
echo.
echo ROOT_URLCONF = 'refinery.urls'
echo.
echo TEMPLATES = [
echo     {
echo         'BACKEND': 'django.template.backends.django.DjangoTemplates',
echo         'DIRS': [],
echo         'APP_DIRS': True,
echo         'OPTIONS': {
echo             'context_processors': [
echo                 'django.template.context_processors.debug',
echo                 'django.template.context_processors.request',
echo                 'django.contrib.auth.context_processors.auth',
echo                 'django.contrib.messages.context_processors.messages',
echo             ],
echo         },
echo     },
echo ]
echo.
echo WSGI_APPLICATION = 'refinery.wsgi.application'
echo.
echo DATABASES = {
echo     'default': {
echo         'ENGINE': 'django.db.backends.sqlite3',
echo         'NAME': BASE_DIR / 'db.sqlite3',
echo     }
echo }
echo.
echo AUTH_PASSWORD_VALIDATORS = [
echo     {'NAME': 'django.contrib.auth.password_validation.UserAttributeSimilarityValidator'},
echo     {'NAME': 'django.contrib.auth.password_validation.MinimumLengthValidator'},
echo     {'NAME': 'django.contrib.auth.password_validation.CommonPasswordValidator'},
echo     {'NAME': 'django.contrib.auth.password_validation.NumericPasswordValidator'},
echo ]
echo.
echo LANGUAGE_CODE = 'en-us'
echo TIME_ZONE = 'UTC'
echo USE_I18N = True
echo USE_TZ = True
echo.
echo STATIC_URL = 'static/'
echo.
echo DEFAULT_AUTO_FIELD = 'django.db.models.BigAutoField'
echo.
echo CORS_ALLOW_ALL_ORIGINS = True
) > settings.py

REM Create urls.py
(
echo from django.contrib import admin
echo from django.urls import path, include
echo.
echo urlpatterns = [
echo     path^('admin/', admin.site.urls^),
echo     path^('api/', include^('api.urls'^)^),
echo ]
) > urls.py

REM Create wsgi.py
(
echo import os
echo from django.core.wsgi import get_wsgi_application
echo.
echo os.environ.setdefault^('DJANGO_SETTINGS_MODULE', 'refinery.settings'^)
echo application = get_wsgi_application^(^)
) > wsgi.py

REM Create asgi.py
(
echo import os
echo from django.core.asgi import get_asgi_application
echo.
echo os.environ.setdefault^('DJANGO_SETTINGS_MODULE', 'refinery.settings'^)
echo application = get_asgi_application^(^)
) > asgi.py

cd ..

REM Create api app
mkdir api
cd api

type nul > __init__.py

REM Create models.py
(
echo from django.db import models
echo.
echo # Models for petroleum refinery simulation
) > models.py

REM Create views.py
(
echo from rest_framework.decorators import api_view
echo from rest_framework.response import Response
echo import random
echo.
echo @api_view^(['GET']^)
echo def get_refinery_data^(request^):
echo     return Response^({
echo         'crude_oil': {
echo             'temperature': random.randint^(20, 400^),
echo             'pressure': random.randint^(1, 20^),
echo             'flow_rate': random.randint^(50, 200^)
echo         },
echo         'products': {
echo             'gasoline': random.randint^(20, 40^),
echo             'diesel': random.randint^(25, 35^),
echo             'kerosene': random.randint^(10, 20^),
echo             'naphtha': random.randint^(5, 15^),
echo             'fuel_oil': random.randint^(15, 25^),
echo             'bitumen': random.randint^(5, 10^)
echo         },
echo         'tower_temperatures': {
echo             'top': random.randint^(100, 150^),
echo             'middle_upper': random.randint^(150, 200^),
echo             'middle': random.randint^(200, 250^),
echo             'middle_lower': random.randint^(250, 300^),
echo             'bottom': random.randint^(300, 400^)
echo         }
echo     }^)
echo.
echo @api_view^(['GET']^)
echo def get_process_status^(request^):
echo     return Response^({
echo         'status': 'running',
echo         'efficiency': random.randint^(85, 98^),
echo         'uptime': random.randint^(95, 100^)
echo     }^)
) > views.py

REM Create urls.py
(
echo from django.urls import path
echo from . import views
echo.
echo urlpatterns = [
echo     path^('refinery-data/', views.get_refinery_data, name='refinery-data'^),
echo     path^('process-status/', views.get_process_status, name='process-status'^),
echo ]
) > urls.py

REM Create admin.py
(
echo from django.contrib import admin
) > admin.py

REM Create apps.py
(
echo from django.apps import AppConfig
echo.
echo class ApiConfig^(AppConfig^):
echo     default_auto_field = 'django.db.models.BigAutoField'
echo     name = 'api'
) > apps.py

REM Create tests.py
(
echo from django.test import TestCase
) > tests.py

cd ..\..

REM Create frontend
echo Creating React frontend...
call npm create vite@latest frontend -- --template react

cd frontend

REM Wait for npm to finish
timeout /t 2 /nobreak > nul

REM Create additional frontend files
cd src

REM Delete default files and create new ones
del App.css 2>nul
del App.jsx 2>nul
del index.css 2>nul

REM Create index.css
(
echo * {
echo   margin: 0;
echo   padding: 0;
echo   box-sizing: border-box;
echo }
echo.
echo body {
echo   font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
echo   background: linear-gradient^(135deg, #0a0e27 0%%, #1a1f3a 100%%^);
echo   color: #ffffff;
echo   overflow-x: hidden;
echo }
echo.
echo #root {
echo   width: 100%%;
echo   min-height: 100vh;
echo }
) > index.css

REM Create App.jsx with embedded code
(
echo import { useState, useEffect } from 'react';
echo import './App.css';
echo.
echo function App^(^) {
echo   const [refineryData, setRefineryData] = useState^(null^);
echo   const [processStatus, setProcessStatus] = useState^(null^);
echo   const [isRunning, setIsRunning] = useState^(true^);
echo   const [flowAnimation, setFlowAnimation] = useState^(0^);
echo.
echo   useEffect^(^(^) =^> {
echo     const fetchData = async ^(^) =^> {
echo       if ^(!isRunning^) return;
echo       try {
echo         const [refineryRes, statusRes] = await Promise.all^([
echo           fetch^('http://localhost:8000/api/refinery-data/'^),
echo           fetch^('http://localhost:8000/api/process-status/'^)
echo         ]^);
echo         const refineryData = await refineryRes.json^(^);
echo         const statusData = await statusRes.json^(^);
echo         setRefineryData^(refineryData^);
echo         setProcessStatus^(statusData^);
echo       } catch ^(error^) {
echo         console.error^('Error fetching data:', error^);
echo       }
echo     };
echo.
echo     fetchData^(^);
echo     const interval = setInterval^(fetchData, 2000^);
echo     return ^(^) =^> clearInterval^(interval^);
echo   }, [isRunning]^);
echo.
echo   useEffect^(^(^) =^> {
echo     if ^(!isRunning^) return;
echo     const animInterval = setInterval^(^(^) =^> {
echo       setFlowAnimation^(prev =^> ^(prev + 1^) %% 100^);
echo     }, 50^);
echo     return ^(^) =^> clearInterval^(animInterval^);
echo   }, [isRunning]^);
echo.
echo   if ^(!refineryData ^|^| ^!processStatus^) {
echo     return ^(
echo       ^<div className="loading-container"^>
echo         ^<div className="loading-spinner"^>^</div^>
echo         ^<p^>Initializing Refinery Simulation...^</p^>
echo       ^</div^>
echo     ^);
echo   }
echo.
echo   return ^(
echo     ^<div className="app"^>
echo       ^<header className="header"^>
echo         ^<div className="header-content"^>
echo           ^<h1^>⚗️ Petroleum Refinery Simulation^</h1^>
echo           ^<p^>Real-time Fractional Distillation Process^</p^>
echo         ^</div^>
echo         ^<div className="controls"^>
echo           ^<button 
echo             className={`control-btn ${isRunning ? 'stop' : 'start'}`}
echo             onClick={^(^) =^> setIsRunning^(^!isRunning^)}
echo           ^>
echo             {isRunning ? '⏸ Pause' : '▶ Start'}
echo           ^</button^>
echo           ^<div className="status-indicator"^>
echo             ^<span className={`status-dot ${processStatus.status}`}^>^</span^>
echo             {processStatus.status.toUpperCase^(^)}
echo           ^</div^>
echo         ^</div^>
echo       ^</header^>
echo.
echo       ^<main className="main-content"^>
echo         ^<div className="stats-grid"^>
echo           ^<div className="stat-card"^>
echo             ^<h3^>🌡️ Temperature^</h3^>
echo             ^<p className="stat-value"^>{refineryData.crude_oil.temperature}°C^</p^>
echo           ^</div^>
echo           ^<div className="stat-card"^>
echo             ^<h3^>📊 Pressure^</h3^>
echo             ^<p className="stat-value"^>{refineryData.crude_oil.pressure} bar^</p^>
echo           ^</div^>
echo           ^<div className="stat-card"^>
echo             ^<h3^>💧 Flow Rate^</h3^>
echo             ^<p className="stat-value"^>{refineryData.crude_oil.flow_rate} L/min^</p^>
echo           ^</div^>
echo           ^<div className="stat-card"^>
echo             ^<h3^>⚡ Efficiency^</h3^>
echo             ^<p className="stat-value"^>{processStatus.efficiency}%%^</p^>
echo           ^</div^>
echo         ^</div^>
echo.
echo         ^<div className="refinery-container"^>
echo           ^<div className="crude-input"^>
echo             ^<div className="input-tank"^>
echo               ^<div className="tank-label"^>Crude Oil Input^</div^>
echo               ^<div className="liquid crude" style={{height: '70%%'}}^>^</div^>
echo             ^</div^>
echo             ^<div className={`pipe horizontal ${isRunning ? 'flowing' : ''}`}^>
echo               {isRunning ^&^& ^<div className="flow-particle" style={{left: `${flowAnimation}%%`}}^>^</div^>}
echo             ^</div^>
echo           ^</div^>
echo.
echo           ^<div className="furnace"^>
echo             ^<div className="furnace-body"^>
echo               ^<div className="flame"^>🔥^</div^>
echo               ^<div className="furnace-label"^>Furnace^</div^>
echo               ^<div className="temp-display"^>{refineryData.crude_oil.temperature}°C^</div^>
echo             ^</div^>
echo             ^<div className={`pipe vertical ${isRunning ? 'flowing' : ''}`}^>
echo               {isRunning ^&^& ^<div className="flow-particle vertical" style={{top: `${flowAnimation}%%`}}^>^</div^>}
echo             ^</div^>
echo           ^</div^>
echo.
echo           ^<div className="distillation-tower"^>
echo             ^<div className="tower"^>
echo               ^<div className="tower-label"^>Fractional Distillation Tower^</div^>
echo               
echo               ^<div className="fraction gasoline"^>
echo                 ^<div className="fraction-label"^>
echo                   ^<span^>Gasoline^</span^>
echo                   ^<span className="temp"^>{refineryData.tower_temperatures.top}°C^</span^>
echo                 ^</div^>
echo                 ^<div className={`pipe output ${isRunning ? 'flowing' : ''}`}^>
echo                   {isRunning ^&^& ^<div className="flow-particle"^>^</div^>}
echo                 ^</div^>
echo                 ^<div className="output-tank gasoline-tank"^>
echo                   ^<div className="liquid gasoline" style={{height: `${refineryData.products.gasoline * 2}%%`}}^>^</div^>
echo                   ^<div className="tank-label"^>{refineryData.products.gasoline}%%^</div^>
echo                 ^</div^>
echo               ^</div^>
echo.
echo               ^<div className="fraction naphtha"^>
echo                 ^<div className="fraction-label"^>
echo                   ^<span^>Naphtha^</span^>
echo                   ^<span className="temp"^>{refineryData.tower_temperatures.middle_upper}°C^</span^>
echo                 ^</div^>
echo                 ^<div className={`pipe output ${isRunning ? 'flowing' : ''}`}^>
echo                   {isRunning ^&^& ^<div className="flow-particle"^>^</div^>}
echo                 ^</div^>
echo                 ^<div className="output-tank naphtha-tank"^>
echo                   ^<div className="liquid naphtha" style={{height: `${refineryData.products.naphtha * 2}%%`}}^>^</div^>
echo                   ^<div className="tank-label"^>{refineryData.products.naphtha}%%^</div^>
echo                 ^</div^>
echo               ^</div^>
echo.
echo               ^<div className="fraction kerosene"^>
echo                 ^<div className="fraction-label"^>
echo                   ^<span^>Kerosene^</span^>
echo                   ^<span className="temp"^>{refineryData.tower_temperatures.middle}°C^</span^>
echo                 ^</div^>
echo                 ^<div className={`pipe output ${isRunning ? 'flowing' : ''}`}^>
echo                   {isRunning ^&^& ^<div className="flow-particle"^>^</div^>}
echo                 ^</div^>
echo                 ^<div className="output-tank kerosene-tank"^>
echo                   ^<div className="liquid kerosene" style={{height: `${refineryData.products.kerosene * 2}%%`}}^>^</div^>
echo                   ^<div className="tank-label"^>{refineryData.products.kerosene}%%^</div^>
echo                 ^</div^>
echo               ^</div^>
echo.
echo               ^<div className="fraction diesel"^>
echo                 ^<div className="fraction-label"^>
echo                   ^<span^>Diesel^</span^>
echo                   ^<span className="temp"^>{refineryData.tower_temperatures.middle_lower}°C^</span^>
echo                 ^</div^>
echo                 ^<div className={`pipe output ${isRunning ? 'flowing' : ''}`}^>
echo                   {isRunning ^&^& ^<div className="flow-particle"^>^</div^>}
echo                 ^</div^>
echo                 ^<div className="output-tank diesel-tank"^>
echo                   ^<div className="liquid diesel" style={{height: `${refineryData.products.diesel * 2}%%`}}^>^</div^>
echo                   ^<div className="tank-label"^>{refineryData.products.diesel}%%^</div^>
echo                 ^</div^>
echo               ^</div^>
echo.
echo               ^<div className="fraction fuel-oil"^>
echo                 ^<div className="fraction-label"^>
echo                   ^<span^>Fuel Oil^</span^>
echo                   ^<span className="temp"^>{refineryData.tower_temperatures.bottom}°C^</span^>
echo                 ^</div^>
echo                 ^<div className={`pipe output ${isRunning ? 'flowing' : ''}`}^>
echo                   {isRunning ^&^& ^<div className="flow-particle"^>^</div^>}
echo                 ^</div^>
echo                 ^<div className="output-tank fuel-oil-tank"^>
echo                   ^<div className="liquid fuel-oil" style={{height: `${refineryData.products.fuel_oil * 2}%%`}}^>^</div^>
echo                   ^<div className="tank-label"^>{refineryData.products.fuel_oil}%%^</div^>
echo                 ^</div^>
echo               ^</div^>
echo.
echo               ^<div className="fraction bitumen"^>
echo                 ^<div className="fraction-label"^>
echo                   ^<span^>Bitumen^</span^>
echo                   ^<span className="temp"^>^>350°C^</span^>
echo                 ^</div^>
echo                 ^<div className={`pipe output bottom ${isRunning ? 'flowing' : ''}`}^>
echo                   {isRunning ^&^& ^<div className="flow-particle"^>^</div^>}
echo                 ^</div^>
echo                 ^<div className="output-tank bitumen-tank"^>
echo                   ^<div className="liquid bitumen" style={{height: `${refineryData.products.bitumen * 2}%%`}}^>^</div^>
echo                   ^<div className="tank-label"^>{refineryData.products.bitumen}%%^</div^>
echo                 ^</div^>
echo               ^</div^>
echo             ^</div^>
echo           ^</div^>
echo         ^</div^>
echo.
echo         ^<div className="products-summary"^>
echo           ^<h2^>Product Distribution^</h2^>
echo           ^<div className="products-grid"^>
echo             {Object.entries^(refineryData.products^).map^([key, value]^) =^> ^(
echo               ^<div key={key} className="product-card"^>
echo                 ^<div className="product-name"^>{key.replace^('_', ' '^).toUpperCase^(^)}^</div^>
echo                 ^<div className="product-bar"^>
echo                   ^<div className={`product-fill ${key}`} style={{width: `${value * 2}%%`}}^>^</div^>
echo                 ^</div^>
echo                 ^<div className="product-value"^>{value}%%^</div^>
echo               ^</div^>
echo             ^)^)}
echo           ^</div^>
echo         ^</div^>
echo       ^</main^>
echo     ^</div^>
echo   ^);
echo }
echo.
echo export default App;
) > App.jsx

REM Create App.css (Part 1)
(
echo .app {
echo   min-height: 100vh;
echo   background: linear-gradient^(135deg, #0a0e27 0%%, #1a1f3a 100%%^);
echo }
echo.
echo .header {
echo   background: linear-gradient^(135deg, #1e2a4a 0%%, #2d3a5c 100%%^);
echo   padding: 2rem;
echo   box-shadow: 0 4px 20px rgba^(0, 0, 0, 0.3^);
echo   display: flex;
echo   justify-content: space-between;
echo   align-items: center;
echo   border-bottom: 2px solid #00d4ff;
echo }
echo.
echo .header-content h1 {
echo   font-size: 2.5rem;
echo   margin-bottom: 0.5rem;
echo   background: linear-gradient^(135deg, #00d4ff, #7b2ff7^);
echo   -webkit-background-clip: text;
echo   -webkit-text-fill-color: transparent;
echo   background-clip: text;
echo }
echo.
echo .header-content p {
echo   color: #a0aec0;
echo   font-size: 1.1rem;
echo }
echo.
echo .controls {
echo   display: flex;
echo   gap: 1rem;
echo   align-items: center;
echo }
echo.
echo .control-btn {
echo   padding: 0.8rem 1.5rem;
echo   font-size: 1rem;
echo   border: none;
echo   border-radius: 8px;
echo   cursor: pointer;
echo   transition: all 0.3s ease;
echo   font-weight: 600;
echo }
echo.
echo .control-btn.start {
echo   background: linear-gradient^(135deg, #00d4ff, #0099cc^);
echo   color: white;
echo }
echo.
echo .control-btn.stop {
echo   background: linear-gradient^(135deg, #ff6b6b, #cc5555^);
echo   color: white;
echo }
echo.
echo .control-btn:hover {
echo   transform: translateY^(-2px^);
echo   box-shadow: 0 8px 20px rgba^(0, 212, 255, 0.4^);
echo }
echo.
echo .status-indicator {
echo   display: flex;
echo   align-items: center;
echo   gap: 0.5rem;
echo   background: rgba^(255, 255, 255, 0.1^);
echo   padding: 0.6rem 1.2rem;
echo   border-radius: 20px;
echo   font-weight: 600;
echo }
echo.
echo .status-dot {
echo   width: 12px;
echo   height: 12px;
echo   border-radius: 50%%;
echo   animation: pulse 2s infinite;
echo }
echo.
echo .status-dot.running {
echo   background: #00ff88;
echo   box-shadow: 0 0 10px #00ff88;
echo }
echo.
echo .status-dot.stopped {
echo   background: #ff6b6b;
echo }
echo.
echo @keyframes pulse {
echo   0%%, 100%% { opacity: 1; }
echo   50%% { opacity: 0.5; }
echo }
echo.
echo .main-content {
echo   padding: 2rem;
echo }
echo.
echo .stats-grid {
echo   display: grid;
echo   grid-template-columns: repeat^(auto-fit, minmax^(200px, 1fr^)^);
echo   gap: 1.5rem;
echo   margin-bottom: 2rem;
echo }
echo.
echo .stat-card {
echo   background: linear-gradient^(135deg, #1e2a4a, #2d3a5c^);
echo   padding: 1.5rem;
echo   border-radius: 12px;
echo   box-shadow: 0 4px 15px rgba^(0, 0, 0, 0.3^);
echo   border: 1px solid rgba^(0, 212, 255, 0.2^);
echo   transition: transform 0.3s ease;
echo }
echo.
echo .stat-card:hover {
echo   transform: translateY^(-5px^);
echo   box-shadow: 0 8px 25px rgba^(0, 212, 255, 0.3^);
echo }
echo.
echo .stat-card h3 {
echo   color: #a0aec0;
echo   font-size: 0.9rem;
echo   margin-bottom: 0.5rem;
echo }
echo.
echo .stat-value {
echo   font-size: 2rem;
echo   font-weight: bold;
echo   background: linear-gradient^(135deg, #00d4ff, #7b2ff7^);
echo   -webkit-background-clip: text;
echo   -webkit-text-fill-color: transparent;
echo   background-clip: text;
echo }
echo.
echo .refinery-container {
echo   display: flex;
echo   justify-content: space-between;
echo   align-items: center;
echo   gap: 2rem;
echo   margin: 3rem 0;
echo   padding: 2rem;
echo   background: rgba^(30, 42, 74, 0.5^);
echo   border-radius: 20px;
echo   border: 2px solid rgba^(0, 212, 255, 0.2^);
echo }
echo.
echo .crude-input {
echo   display: flex;
echo   flex-direction: column;
echo   align-items: center;
echo   gap: 1rem;
echo }
echo.
echo .input-tank {
echo   width: 120px;
echo   height: 200px;
echo   background: linear-gradient^(135deg, #2d3a5c, #1e2a4a^);
echo   border: 3px solid #00d4ff;
echo   border-radius: 10px;
echo   position: relative;
echo   overflow: hidden;
echo   box-shadow: 0 0 20px rgba^(0, 212, 255, 0.3^);
echo }
echo.
echo .tank-label {
echo   position: absolute;
echo   top: 10px;
echo   left: 50%%;
echo   transform: translateX^(-50%%^);
echo   font-size: 0.75rem;
echo   font-weight: 600;
echo   color: #00d4ff;
echo   z-index: 10;
echo   text-align: center;
echo }
echo.
echo .liquid {
echo   position: absolute;
echo   bottom: 0;
echo   left: 0;
echo   right: 0;
echo   transition: height 0.5s ease;
echo }
echo.
echo .liquid.crude {
echo   background: linear-gradient^(180deg, #1a1a1a, #000000^);
echo   animation: bubble 3s infinite;
echo }
echo.
echo @keyframes bubble {
echo   0%%, 100%% { opacity: 0.9; }
echo   50%% { opacity: 1; }
echo }
echo.
echo .pipe {
echo   background: linear-gradient^(135deg, #4a5568, #2d3748^);
echo   border: 2px solid #00d4ff;
echo   position: relative;
echo   box-shadow: 0 0 15px rgba^(0, 212, 255, 0.3^);
echo }
echo.
echo .pipe.horizontal {
echo   width: 150px;
echo   height: 20px;
echo   border-radius: 10px;
echo }
echo.
echo .pipe.vertical {
echo   width: 20px;
echo   height: 100px;
echo   border-radius: 10px;
echo }
echo.
echo .pipe.output {
echo   width: 80px;
echo   height: 15px;
echo   border-radius: 8px;
echo }
echo.
echo .pipe.output.bottom {
echo   width: 15px;
echo   height: 60px;
echo }
echo.
echo .pipe.flowing {
echo   background: linear-gradient^(135deg, #00d4ff, #0099cc^);
echo   animation: glow 2s infinite;
echo }
echo.
echo @keyframes glow {
echo   0%%, 100%% { box-shadow: 0 0 10px rgba^(0, 212, 255, 0.
3^); }
echo   50%% { box-shadow: 0 0 20px rgba^(0, 212, 255, 0.6^); }
echo }
echo.
echo .flow-particle {
echo   position: absolute;
echo   width: 10px;
echo   height: 10px;
echo   background: #fff;
echo   border-radius: 50%%;
echo   box-shadow: 0 0 10px #00d4ff;
echo   top: 50%%;
echo   transform: translateY^(-50%%^);
echo   animation: flow 2s linear infinite;
echo }
echo.
echo .flow-particle.vertical {
echo   left: 50%%;
echo   transform: translateX^(-50%%^);
echo   top: 0;
echo }
echo.
echo @keyframes flow {
echo   0%% { opacity: 0; }
echo   50%% { opacity: 1; }
echo   100%% { opacity: 0; }
echo }
echo.
echo .furnace {
echo   display: flex;
echo   flex-direction: column;
echo   align-items: center;
echo   gap: 1rem;
echo }
echo.
echo .furnace-body {
echo   width: 150px;
echo   height: 150px;
echo   background: linear-gradient^(135deg, #ff6b6b, #cc5555^);
echo   border: 3px solid #ff4444;
echo   border-radius: 15px;
echo   display: flex;
echo   flex-direction: column;
echo   align-items: center;
echo   justify-content: center;
echo   position: relative;
echo   box-shadow: 0 0 30px rgba^(255, 107, 107, 0.5^);
echo   animation: furnace-heat 2s infinite;
echo }
echo.
echo @keyframes furnace-heat {
echo   0%%, 100%% { box-shadow: 0 0 20px rgba^(255, 107, 107, 0.5^); }
echo   50%% { box-shadow: 0 0 40px rgba^(255, 107, 107, 0.8^); }
echo }
echo.
echo .flame {
echo   font-size: 3rem;
echo   animation: flicker 1s infinite;
echo }
echo.
echo @keyframes flicker {
echo   0%%, 100%% { transform: scale^(1^); }
echo   50%% { transform: scale^(1.1^); }
echo }
echo.
echo .furnace-label {
echo   font-size: 0.9rem;
echo   font-weight: 600;
echo   color: #fff;
echo   margin-top: 0.5rem;
echo }
echo.
echo .temp-display {
echo   position: absolute;
echo   bottom: 10px;
echo   font-size: 1.2rem;
echo   font-weight: bold;
echo   color: #fff;
echo }
echo.
echo .distillation-tower {
echo   flex: 1;
echo }
echo.
echo .tower {
echo   background: linear-gradient^(135deg, #2d3a5c, #1e2a4a^);
echo   border: 3px solid #00d4ff;
echo   border-radius: 20px;
echo   padding: 2rem;
echo   position: relative;
echo   box-shadow: 0 0 30px rgba^(0, 212, 255, 0.3^);
echo }
echo.
echo .tower-label {
echo   position: absolute;
echo   top: -15px;
echo   left: 50%%;
echo   transform: translateX^(-50%%^);
echo   background: linear-gradient^(135deg, #00d4ff, #0099cc^);
echo   padding: 0.5rem 1.5rem;
echo   border-radius: 20px;
echo   font-weight: 600;
echo   font-size: 0.9rem;
echo }
echo.
echo .fraction {
echo   display: flex;
echo   align-items: center;
echo   gap: 1rem;
echo   margin: 1.5rem 0;
echo   padding: 1rem;
echo   background: rgba^(0, 0, 0, 0.2^);
echo   border-radius: 10px;
echo   border-left: 4px solid;
echo }
echo.
echo .fraction.gasoline { border-color: #ff6b9d; }
echo .fraction.naphtha { border-color: #ffd93d; }
echo .fraction.kerosene { border-color: #6bcf7f; }
echo .fraction.diesel { border-color: #4ecdc4; }
echo .fraction.fuel-oil { border-color: #95a5a6; }
echo .fraction.bitumen { border-color: #34495e; }
echo.
echo .fraction-label {
echo   flex: 1;
echo   display: flex;
echo   justify-content: space-between;
echo   align-items: center;
echo   font-weight: 600;
echo }
echo.
echo .fraction-label .temp {
echo   color: #00d4ff;
echo   font-size: 0.85rem;
echo }
echo.
echo .output-tank {
echo   width: 80px;
echo   height: 100px;
echo   background: linear-gradient^(135deg, #2d3a5c, #1e2a4a^);
echo   border: 2px solid;
echo   border-radius: 8px;
echo   position: relative;
echo   overflow: hidden;
echo }
echo.
echo .output-tank.gasoline-tank { border-color: #ff6b9d; }
echo .output-tank.naphtha-tank { border-color: #ffd93d; }
echo .output-tank.kerosene-tank { border-color: #6bcf7f; }
echo .output-tank.diesel-tank { border-color: #4ecdc4; }
echo .output-tank.fuel-oil-tank { border-color: #95a5a6; }
echo .output-tank.bitumen-tank { border-color: #34495e; }
echo.
echo .liquid.gasoline { background: linear-gradient^(180deg, #ff6b9d, #ff4081^); }
echo .liquid.naphtha { background: linear-gradient^(180deg, #ffd93d, #ffb300^); }
echo .liquid.kerosene { background: linear-gradient^(180deg, #6bcf7f, #4caf50^); }
echo .liquid.diesel { background: linear-gradient^(180deg, #4ecdc4, #26a69a^); }
echo .liquid.fuel-oil { background: linear-gradient^(180deg, #95a5a6, #7f8c8d^); }
echo .liquid.bitumen { background: linear-gradient^(180deg, #34495e, #2c3e50^); }
echo.
echo .output-tank .tank-label {
echo   bottom: 10px;
echo   top: auto;
echo   font-size: 1rem;
echo   font-weight: bold;
echo }
echo.
echo .products-summary {
echo   background: linear-gradient^(135deg, #1e2a4a, #2d3a5c^);
echo   padding: 2rem;
echo   border-radius: 15px;
echo   border: 2px solid rgba^(0, 212, 255, 0.3^);
echo }
echo.
echo .products-summary h2 {
echo   text-align: center;
echo   margin-bottom: 2rem;
echo   background: linear-gradient^(135deg, #00d4ff, #7b2ff7^);
echo   -webkit-background-clip: text;
echo   -webkit-text-fill-color: transparent;
echo   background-clip: text;
echo }
echo.
echo .products-grid {
echo   display: grid;
echo   grid-template-columns: repeat^(auto-fit, minmax^(250px, 1fr^)^);
echo   gap: 1.5rem;
echo }
echo.
echo .product-card {
echo   background: rgba^(0, 0, 0, 0.3^);
echo   padding: 1.5rem;
echo   border-radius: 10px;
echo   border-left: 4px solid;
echo }
echo.
echo .product-card:nth-child^(1^) { border-color: #ff6b9d; }
echo .product-card:nth-child^(2^) { border-color: #4ecdc4; }
echo .product-card:nth-child^(3^) { border-color: #6bcf7f; }
echo .product-card:nth-child^(4^) { border-color: #ffd93d; }
echo .product-card:nth-child^(5^) { border-color: #95a5a6; }
echo .product-card:nth-child^(6^) { border-color: #34495e; }
echo.
echo .product-name {
echo   font-size: 0.9rem;
echo   font-weight: 600;
echo   margin-bottom: 0.8rem;
echo   color: #a0aec0;
echo }
echo.
echo .product-bar {
echo   height: 8px;
echo   background: rgba^(255, 255, 255, 0.1^);
echo   border-radius: 4px;
echo   overflow: hidden;
echo   margin-bottom: 0.5rem;
echo }
echo.
echo .product-fill {
echo   height: 100%%;
echo   transition: width 0.5s ease;
echo   border-radius: 4px;
echo }
echo.
echo .product-fill.gasoline { background: linear-gradient^(90deg, #ff6b9d, #ff4081^); }
echo .product-fill.diesel { background: linear-gradient^(90deg, #4ecdc4, #26a69a^); }
echo .product-fill.kerosene { background: linear-gradient^(90deg, #6bcf7f, #4caf50^); }
echo .product-fill.naphtha { background: linear-gradient^(90deg, #ffd93d, #ffb300^); }
echo .product-fill.fuel_oil { background: linear-gradient^(90deg, #95a5a6, #7f8c8d^); }
echo .product-fill.bitumen { background: linear-gradient^(90deg, #34495e, #2c3e50^); }
echo.
echo .product-value {
echo   font-size: 1.5rem;
echo   font-weight: bold;
echo   text-align: right;
echo   background: linear-gradient^(135deg, #00d4ff, #7b2ff7^);
echo   -webkit-background-clip: text;
echo   -webkit-text-fill-color: transparent;
echo   background-clip: text;
echo }
echo.
echo .loading-container {
echo   display: flex;
echo   flex-direction: column;
echo   align-items: center;
echo   justify-content: center;
echo   height: 100vh;
echo   gap: 2rem;
echo }
echo.
echo .loading-spinner {
echo   width: 80px;
echo   height: 80px;
echo   border: 8px solid rgba^(0, 212, 255, 0.1^);
echo   border-top: 8px solid #00d4ff;
echo   border-radius: 50%%;
echo   animation: spin 1s linear infinite;
echo }
echo.
echo @keyframes spin {
echo   0%% { transform: rotate^(0deg^); }
echo   100%% { transform: rotate^(360deg^); }
echo }
echo.
echo .loading-container p {
echo   font-size: 1.2rem;
echo   color: #00d4ff;
echo }
echo.
echo @media ^(max-width: 1200px^) {
echo   .refinery-container {
echo     flex-direction: column;
echo   }
echo }
echo.
echo @media ^(max-width: 768px^) {
echo   .header {
echo     flex-direction: column;
echo     gap: 1.5rem;
echo   }
echo
echo   .stats-grid {
echo     grid-template-columns: repeat^(2, 1fr^);
echo   }
echo
echo   .products-grid {
echo     grid-template-columns: 1fr;
echo   }
echo }
) > App.css
cd ....
REM Create setup script
(
echo @echo off
echo echo Setting up backend...
echo cd backend
echo python -m venv venv
echo call venv\Scripts\activate.bat
echo pip install -r requirements.txt
echo python manage.py migrate
echo echo.
echo echo Backend setup complete!
echo echo.
echo echo Setting up frontend...
echo cd ..\frontend
echo call npm install
echo echo.
echo echo Setup complete!
echo echo.
echo echo To run the application:
echo echo 1. Backend: cd backend ^&^& venv\Scripts\activate ^&^& python manage.py runserver
echo echo 2. Frontend: cd frontend ^&^& npm run dev
echo cd ..
echo pause
) > setup.bat
echo.
echo ========================================
echo Project structure created successfully!
echo ========================================
echo.
echo Next steps:
echo 1. Run setup.bat to install dependencies
echo 2. Start backend: cd backend ^&^& python manage.py runserver
echo 3. Start frontend: cd frontend ^&^& npm run dev
echo.
pause