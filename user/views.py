from django.shortcuts import render, redirect
from django.http import HttpResponse
from django.contrib.auth.models import User
from django.contrib import messages
from myadmin.models import Profile, Technology, Subtechnology, Company, Project, Job, Postquery, Answer
from django.contrib import auth
from myadmin.forms import InquiryForm, PostqueryForm, ProjectForm, Apply_JobForm, AnswerForm
from user.forms import FeedbackForm


def about(request):
	return render(request,'user/about.html')

def home(request):
    return render(request,'user/home.html')

def project(request):
    project = Project.objects.all()
    context = {'result':project}
    return render(request,'user/project.html', context)

def all_queries(request):
    postquery = Postquery.objects.all()
    context = {'result':postquery}
    return render(request,'user/all_queries.html', context)

def all_answers(request, id):
    answer = Answer.objects.all()
    context = {'result':answer}
    return render(request,'user/all_answers.html', context)

def query_details(request, id):
    postquery = Postquery.objects.get(id=id)
    context = {'row':postquery}
    return render(request,'user/query_details.html', context)

def project_details(request, id):
    project = Project.objects.get(id=id)
    context = {'row':project}
    return render(request,'user/project_details.html', context)

def job_details(request, id):
    job = Job.objects.get(id=id)
    context = {'row':job}
    return render(request,'user/job_details.html', context)

def upload_project(request):
    if request.method == 'POST':
        obj = ProjectForm(request.POST, request.FILES)
        print(obj)
        if obj.is_valid():
            newobj = obj.save(commit=False)
            newobj.user = request.user
            newobj.save()
    else:
        obj = ProjectForm()

    technologies = Technology.objects.all()
    subtechnologies = Subtechnology.objects.all()
    context = {'tech': technologies, 'subtech': subtechnologies, 'form': obj}
    return render(request, 'user/upload_project.html', context)

def company(request):
    if request.method == 'POST':
        fname = request.POST['fname']
        lname = request.POST['lname']
        email = request.POST['email']
        username = request.POST['username']
        password = request.POST['password']
        cpassword = request.POST['cpassword']

        ed = request.POST['ed']
        location = request.POST['location']
        website = request.POST['website']
        contact = request.POST['contact']
        about = request.POST['about']
        comp_type = request.POST['comp_type']

        print(request.POST)
    

        if password == cpassword:
            user = User.objects.create_user(username=username, first_name=fname, last_name=lname, email=email, password=password)
            
            try:
                user.save()
                company = Company.objects.create(ed=ed,location=location,website=website,contact=contact,about=about,comp_type=comp_type,user=user)
                company.save()
                print(company)
                messages.success(request, 'You have Successfully Registered')    
            except:
                 messages.error(request, 'Error Occured in Registration')

        else:
            messages.error(request, 'password & Confirm password not matched')

    else:
        pass
    return render(request, 'user/company.html')


def contact(request):
    if request.method == 'POST':
        form = InquiryForm(request.POST)
        if form.is_valid():
            form.save()
            messages.success(request, 'Inquiry has been sent Successfully')
        else:
            pass
    else:
        form = InquiryForm()
        print(form)
    context = {'form': form}
    return render(request, 'user/contact.html', context)

def register(request):
    if request.method == 'POST':
        fname = request.POST['fname']
        lname = request.POST['lname']
        email = request.POST['email']
        username = request.POST['username']
        password = request.POST['password']
        cpassword = request.POST['cpassword']

        dob = request.POST['dob']
        contact = request.POST['contact']
        gender = request.POST['gender']
        address = request.POST['address']
        state = request.POST['state']
        city = request.POST['city']

        print(request.POST)
    

        if password == cpassword:
            user = User.objects.create_user(username=username, first_name=fname, last_name=lname, email=email, password=password)
            
            try:
                user.save()
                profile = Profile.objects.create(dob=dob,contact=contact,gender=gender,address=address,state=state,city=city,user=user)
                profile.save()
                messages.success(request, 'You have Successfully Registered')    
            except:
                 messages.error(request, 'Error Occured in Registration')

        else:
            messages.error(request, 'password & Confirm password not matched')

    else:
        pass

    return render(request, 'user/register.html')

def login(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        user = auth.authenticate(username=username, password=password)
        if user is None:
            return redirect(login)
        else:
            auth.login(request, user)
            return redirect('/user/home')
    else:
        context = {}
        return render(request, 'user/login.html', context)


def logout(request):
    auth.logout(request)
    return redirect('/user/login')

def clogout(request):
    auth.logout(request)
    return redirect('/user/companylogin')


def feedback(request):
    if request.method == 'POST':
        form = FeedbackForm(request.POST)
        print(form)
        if form.is_valid():
            feedback = form.save(commit=False)
            feedback.user =request.user
            try:
                feedback.save()
                messages.success(request, 'Feedback Submitted Successfully..')
                return redirect('feedback')
            except:
                messages.error(request, 'Error Occured in Feedback')
                return redirect('feedback')
        else:
            context = {'form': form}
            return render(request, 'user/feedback.html', context)
    else:
        form = FeedbackForm()
    context = {'form': form}
    return render(request, 'user/feedback.html', context)


def query(request):
    if request.method == 'POST':
        print(request.POST)
        print(request.FILES)
        obj = PostqueryForm(request.POST, request.FILES)
        if obj.is_valid():
            print(1)
            newobj = obj.save(commit=False)
            newobj.user = request.user
            newobj.save()
    else:
        pass
    technologies = Technology.objects.all()
    subtechnologies = Subtechnology.objects.all()
    context = {'tech':technologies, 'subtech':subtechnologies}
    return render(request, 'user/query.html',context)

def any_query(request):
	return render(request, 'user/any_query.html')

def password(request):
	return render(request, 'user/password.html')

def apply_job(request, id):
    if request.method == 'POST':
        print(id)
        obj = Apply_JobForm(request.POST, request.FILES)
        print(obj)
        if obj.is_valid():
            newobj = obj.save(commit=False)
            user = request.user
            newobj.user_id = user.id
            newobj.job_id = id
            newobj.save()
            return redirect('/user/home')
    else:
        obj = Apply_JobForm()
    context = {'form':obj}
    return render(request, 'user/apply_job.html')


def job(request):
    job = Job.objects.all()
    context = {'result':job}
    return render(request,'user/job.html', context)

def answer(request, id):
    if request.method == 'POST':
        user = request.user
        user_id = user.id
        postquery_id = id
        description = request.POST['description']

        ans = Answer.objects.create(description=description,postquery_id=postquery_id,user_id=user_id)
        ans.save()
    else:
        pass
    return render(request, 'user/answer.html')


def companylogin(request):
    if request.method == 'POST':
        username = request.POST['username']
        password = request.POST['password']
        user = auth.authenticate(username=username, password=password)
        if user is None:
            return redirect(login)
        else:
            auth.login(request, user)
            return redirect('/company/homepage')
    else:
        pass

    return render(request, 'user/companylogin.html')