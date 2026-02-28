from django import forms
from myadmin.models import Technology, Subtechnology, Contact, Postquery, Project, Job, Apply_Job, Answer


class TechnologyForm(forms.ModelForm):
	class Meta:
		model = Technology
		fields = '__all__'


class SubtechnologyForm(forms.ModelForm):
	class Meta:
		model = Subtechnology
		fields = '__all__'


class InquiryForm(forms.ModelForm):
	class Meta:
		model = Contact
		fields = '__all__'

class PostqueryForm(forms.ModelForm):
	class Meta:
		model = Postquery
		fields = '__all__'
		exclude =('user',)

class AnswerForm(forms.ModelForm):
	class Meta:
		model = Answer
		fields = '__all__'
		exclude =('user','postquery_id')

class ProjectForm(forms.ModelForm):
	class Meta:
		model = Project
		fields = '__all__'
		exclude = ['user']

class JobForm(forms.ModelForm):
	class Meta:
		model = Job
		fields = '__all__'
		exclude = ['user']


class Apply_JobForm(forms.ModelForm):
	class Meta:
		model = Apply_Job
		fields = '__all__'
		exclude = ['user','job']

