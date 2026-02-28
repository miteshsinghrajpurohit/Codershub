"""hub URL Configuration

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/3.1/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path,include
from company import views

urlpatterns = [
path('homepage', views.homepage, name='homepage'),
path('newjob', views.newjob, name='newjob'),
path('alljob', views.alljob, name='alljob'),
path('delete_job/<int:id>', views.delete_job, name='delete_job'),
path('edit_job/<int:id>', views.edit_job, name='edit_job'),
path('update_job/<int:id>', views.update_job, name='update_job'),
path('feedback', views.feedback, name='feedback'),
path('inquirey', views.inquirey, name='inquirey'),
path('all_application', views.all_application, name='all_application'),
path('addnew_jobs', views.addnew_jobs, name='addnew_jobs'),
]
    
