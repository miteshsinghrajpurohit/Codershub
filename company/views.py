from django.shortcuts import render, redirect
from myadmin.forms import JobForm
from myadmin.models import Job, Apply_Job

def homepage(request):
	return render(request,'company/dashboard.html')

def newjob(request):
	if request.method == 'POST':
		obj = JobForm(request.POST)
		print(obj)
		if obj.is_valid():
			newobj = obj.save(commit=False)
			newobj.user = request.user
			newobj.save()
			return redirect('/company/alljob')
			
	else:
		obj = JobForm()
	return render(request, 'company/addnew_jobs.html')

def addnew_jobs(request):
	return render(request, 'company/addnew_jobs.html')

def alljob(request):
	user = request.user
	jobs = Job.objects.filter(user=user)
	context = {'result':jobs}
	return render(request,'company/all_jobs.html', context)

def delete_job(request, id):
	row = Job.objects.get(id=id)
	row.delete()
	return redirect('/company/alljob')

def edit_job(request, id):
	job = Job.objects.get(id=id)
	context = {'row':job}
	return render(request, 'company/edit_job.html', context)


def update_job(request, id):
	job = Job.objects.get(id=id)
	
	if request.method == 'POST':
		obj = JobForm(request.POST, instance=job)
		if obj.is_valid():
			obj.save()
			return redirect('/company/alljob')


def feedback(request):
	return render(request,'company/feedback.html')

def inquirey(request):
	return render(request,'company/inquirey.html')

def register(request):
	return render(request,'company/register.html')

def all_application(request):
	jobs = Apply_Job.objects.all()
	context = {'result':jobs}
	return render(request,'company/all_application.html', context)



