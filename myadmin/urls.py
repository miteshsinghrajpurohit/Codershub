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
from myadmin import views

urlpatterns = [
    path('homepage', views.homepage, name='homepage'),
    path('myform', views.myform, name='myform'),
    path('addtechnology', views.addtechnology, name='addtechnology'),
    path('mytable', views.mytable, name='mytable'),
    path('alltechnology', views.alltechnology, name='alltechnology'),
    path('delete_tech/<int:id>', views.delete_tech, name='delete_tech'),
    path('edit_tech/<int:id>', views.edit_tech, name='edit_tech'),
    path('update_tech/<int:id>', views.update_tech, name='update_tech'),
    path('addsubtechnology', views.addsubtechnology, name='addsubtechnology'),
    path('allsubtechnology', views.allsubtechnology, name='allsubtechnology'),
    path('delete_subtech/<int:id>', views.delete_subtech, name='delete_subtech'),
    path('edit_subtech/<int:id>', views.edit_subtech, name='edit_subtech'),
    path('update_subtech/<int:id>', views.update_subtech, name='update_subtech'),
    path('user', views.user, name='user'),
    path('companies', views.companies, name='companies'),
    path('projects', views.projects, name='projects'),
    path('report_user', views.report_user, name='report_user'),
    path('report_companies', views.report_companies, name='report_companies'),
    path('report_projects', views.report_projects, name='report_projects'),
    path('feedback', views.feedback, name='feedback'),
    path('logout', views.logout, name='logout'),
    path('login', views.login, name='login'),
    path('export_users_xls/', views.export_users_xls, name='export_users_xls'),
    path('export_company_xls/', views.export_company_xls, name='export_company_xls'),
    path('export_project_xls/', views.export_project_xls, name='export_project_xls'),
]
    






