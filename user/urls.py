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
from user import views
from django.conf import settings
from django.conf.urls.static import static
from django.contrib.auth import views as auth_views

urlpatterns = [
	path('about', views.about, name='about'),
    path('home', views.home, name='home'),
	path('contact', views.contact, name='contact'),
	path('register', views.register, name='register'),
	path('login', views.login, name='login'),
    path('logout', views.logout, name='logout'),
    path('clogout', views.clogout, name='clogout'),
    path('feedback', views.feedback, name='feedback'),
    path('query', views.query, name='query'),
    path('any_query', views.any_query, name='any_query'),
    path('password', views.password, name='password'),
    path('apply_job/<int:id>', views.apply_job, name='apply_job'),
    path('answer/<int:id>', views.answer, name='answer'),
    path('job', views.job, name='job'),
    path('company', views.company, name='company'),
    path('companylogin', views.companylogin, name='companylogin'),
    path('answer/<int:id>', views.answer, name='answer'),
    path('project', views.project, name='project'),
    path('all_queries', views.all_queries, name='all_queries'),
    path('all_answers/<int:id>', views.all_answers, name='all_answers'),
    path('project_details/<int:id>', views.project_details, name='project_details'),
    path('query_details/<int:id>', views.query_details, name='query_details'),
    path('job_details/<int:id>', views.job_details, name='job_details'),
    path('upload_project', views.upload_project, name='upload_project'),
    path('password_reset/$', auth_views.PasswordResetView.as_view(), name='password_reset'),
    path('password_reset/done/$', auth_views.PasswordResetDoneView.as_view(), name='password_reset_done'),
    path('password-reset-confirm/<uidb64>/<token>/',auth_views.PasswordResetConfirmView.as_view(), name='password_reset_confirm'),
    path('reset/done/$', auth_views.PasswordResetCompleteView.as_view(), name='password_reset_complete'),
]+ static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
