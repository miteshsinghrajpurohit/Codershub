from django.shortcuts import render, redirect,HttpResponse
from django.contrib import auth
from myadmin.forms import TechnologyForm, SubtechnologyForm
from myadmin.models import Technology, Subtechnology, Profile, Company, Feedback, Project
from django.contrib.auth.models import User
import xlwt
import datetime

def index(request):
   return render(request,'myadmin/login.html')

def homepage(request):
   return render(request,'myadmin/dashboard.html')

def myform(request):
   return render(request,'myadmin/form.html')

#Technology
def addtechnology(request):
   if request.method == 'POST':
      obj = TechnologyForm(request.POST)
      if obj.is_valid():
         obj.save()
         return redirect('/myadmin/alltechnology')
   else:
      obj = TechnologyForm()
   return render(request, 'myadmin/add_technology.html')

def alltechnology(request):
   result = Technology.objects.all()
   context = {'result':result}
   return render(request,'myadmin/all_technology.html', context)

def delete_tech(request, id):
   row = Technology.objects.get(id=id)
   row.delete()
   return redirect('/myadmin/alltechnology')

def edit_tech(request, id):
   technology = Technology.objects.get(id=id)
   context = {'row':technology}
   return render(request, 'myadmin/edit_technology.html', context)


def update_tech(request, id):
   technology = Technology.objects.get(id=id)
   
   if request.method == 'POST':
      obj = TechnologyForm(request.POST, instance=technology)
      if obj.is_valid():
         obj.save()
         return redirect('/myadmin/alltechnology')

   
def mytable(request):
   return render(request,'myadmin/table.html')

#subtechnology
def addsubtechnology(request):
   technology = Technology.objects.all()

   if request.method == 'POST':
      obj = SubtechnologyForm(request.POST)
      if obj.is_valid():
         obj.save()
         return redirect('/myadmin/allsubtechnology')
   else:
      obj = SubtechnologyForm()
   
   context = {'result': technology, 'form':obj}
   return render(request, 'myadmin/add_subtechnology.html', context)
   

def allsubtechnology(request):
   result = Subtechnology.objects.all()
   context = {'result':result}
   return render(request,'myadmin/all_subtechnology.html', context)

def edit_subtech(request, id):
   technology = Technology.objects.all()
   
   subtechnology = Subtechnology.objects.get(id=id)
   context = {'row':subtechnology, 'result': technology}
   return render(request, 'myadmin/edit_subtech.html', context)

def update_subtech(request, id):
   subtechnology = Subtechnology.objects.get(id=id)
   
   if request.method == 'POST':
      obj = SubtechnologyForm(request.POST, instance=subtechnology)
      if obj.is_valid():
         obj.save()
         return redirect('/myadmin/allsubtechnology')

def delete_subtech(request, id):
   row = Subtechnology.objects.get(id=id)
   row.delete()
   return redirect('/myadmin/allsubtechnology')

def user(request):
   result = Profile.objects.all()
   context = {'result':result}
   return render(request,'myadmin/user1.html', context)

def companies(request):
   result = Company.objects.all()
   context = {'result':result}
   return render(request,'myadmin/companies.html', context)

def projects(request):
    project = Project.objects.all()
    context = {'result':project}
    return render(request,'myadmin/projects.html', context)

def feedback(request):
   result = Feedback.objects.all()
   context = {'result':result}
   return render(request,'myadmin/feedback.html', context)

def login(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        user = auth.authenticate(username=username, password=password)
        if user is None:
            return redirect('/myadmin/login')
        else:
            auth.login(request, user)
            return redirect('/myadmin/homepage')
    else:
        context = {}
        return render(request, 'myadmin/login.html', context)

def logout(request):
    auth.logout(request)
    return redirect('/myadmin/login')

#------------------ Report --------------

def report_user(request):
   if request.method =='POST':
      from_date = request.POST['from_date']
      to_date   = request.POST['to_date']
      result = Profile.objects.filter(date__gte=from_date,date__lte=to_date)
      request.session['from_date'] = from_date
      request.session['to_date'] = to_date
      if result.exists():
         context = {'user':result,'f':from_date,'t':to_date} 
      else:
         context = {'user':None} 
   else:
      context = {'user':Profile.objects.all()}
   return render(request,'myadmin/report_user.html', context)

def report_companies(request):
   if request.method =='POST':
      from_date = request.POST['from_date']
      to_date   = request.POST['to_date']
      result = Company.objects.filter(date__gte=from_date,date__lte=to_date)
      request.session['from_date'] = from_date
      request.session['to_date'] = to_date
      if result.exists():
         context = {'company':result,'f':from_date,'t':to_date} 
      else:
         context = {'company':None} 
   else:
      context = {'company':Company.objects.all()}
   return render(request,'myadmin/report_companies.html', context)

def report_projects(request):
   if request.method =='POST':
      from_date = request.POST['from_date']
      to_date   = request.POST['to_date']
      result = Project.objects.filter(date__gte=from_date,date__lte=to_date)
      request.session['from_date'] = from_date
      request.session['to_date'] = to_date
      if result.exists():
         context = {'project':result,'f':from_date,'t':to_date} 
      else:
         context = {'project':None} 
   else:
      context = {'project':Project.objects.all()}
   return render(request,'myadmin/report_projects.html', context)


def export_users_xls(request): 
   from_date = request.session['from_date']
   to_date   = request.session['to_date']

   response = HttpResponse(content_type='application/ms-excel')
   response['Content-Disposition'] = 'attachment; filename="users.xls"'

   wb = xlwt.Workbook(encoding='utf-8')
   ws = wb.add_sheet('Users')
   ws.col(10).width = int(14*260)
   ws.col(6).width = int(14*260)
   ws.col(5).width = int(25*260)

    # Sheet header, first row
   row_num = 0

   font_style = xlwt.XFStyle()
   font_style.font.bold = True

   columns = ['Id','First Name','Last Name','Email','contact','address','dob','gender','state','city','date']

   for col_num in range(len(columns)):
      ws.write(row_num, col_num, columns[col_num], font_style)

   # Sheet body, remaining rows
   font_style = xlwt.XFStyle()
   date_style = xlwt.easyxf(num_format_str='YYYY/MM/DD')

   rows = Profile.objects.filter(date__gte=from_date,date__lte=to_date).values_list('user__id','user__first_name','user__first_name','user__email','contact','address','dob','gender','state','city','date')
   for row in rows:
      row_num += 1
      for col_num in range(len(row)):
         if isinstance(row[col_num], datetime.date):
            ws.write(row_num, col_num, row[col_num], date_style)
         else:
            ws.write(row_num, col_num, row[col_num], font_style)

   wb.save(response)
   return response

def export_company_xls(request): 
    from_date = request.session['from_date']
    to_date   = request.session['to_date']

    response = HttpResponse(content_type='application/ms-excel')
    response['Content-Disposition'] = 'attachment; filename="users.xls"'

    wb = xlwt.Workbook(encoding='utf-8')
    ws = wb.add_sheet('Users')
    ws.col(10).width = int(14*260)

    # Sheet header, first row
    row_num = 0

    font_style = xlwt.XFStyle()
    font_style.font.bold = True

    columns = ['Id','Firts Name','Last Name','email','Contact','ed','Website','Location','About','Comp_type','Date']

    for col_num in range(len(columns)):
        ws.write(row_num, col_num, columns[col_num], font_style)

    # Sheet body, remaining rows
    font_style = xlwt.XFStyle()
    date_style = xlwt.easyxf(num_format_str='YYYY/MM/DD')

    rows = Company.objects.filter(date__gte=from_date,date__lte=to_date).values_list('user__id','user__first_name','user__last_name','user__email','contact','ed','website','location','about','comp_type','date')
    for row in rows:
         row_num += 1
         for col_num in range(len(row)):
            if isinstance(row[col_num], datetime.date):
                ws.write(row_num, col_num, row[col_num], date_style)
            else:
                ws.write(row_num, col_num, row[col_num], font_style)

    wb.save(response)
    return response

def export_project_xls(request): 
    from_date = request.session['from_date']
    to_date   = request.session['to_date']

    response = HttpResponse(content_type='application/ms-excel')
    response['Content-Disposition'] = 'attachment; filename="users.xls"'

    wb = xlwt.Workbook(encoding='utf-8')
    ws = wb.add_sheet('Users')
    ws.col(7).width = int(14*260)

    # Sheet header, first row
    row_num = 0

    font_style = xlwt.XFStyle()
    font_style.font.bold = True
    

    columns = ['Id','UserName','title','abstract','description','dbname','tools','date']
    

    for col_num in range(len(columns)):
        ws.write(row_num, col_num, columns[col_num], font_style)

    # Sheet body, remaining rows
    font_style = xlwt.XFStyle()
    date_style = xlwt.easyxf(num_format_str='YYYY/MM/DD')

    rows = Project.objects.filter(date__gte=from_date,date__lte=to_date).values_list('user__id','user__username','title','abstract','description','dbname','tools','date')
    for row in rows:
        row_num += 1
        for col_num in range(len(row)):
            if isinstance(row[col_num], datetime.date):
                ws.write(row_num, col_num, row[col_num], date_style)
            else:
                ws.write(row_num, col_num, row[col_num], font_style)

    wb.save(response)
    return response