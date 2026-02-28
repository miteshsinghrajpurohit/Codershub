from django.db import models
from django.contrib.auth.models import User

class Technology(models.Model):
    tech_name = models.CharField(max_length=100, null=False, blank=False)

    class Meta:
        db_table = 'technologies'

    def __str__(self):
        return self.tech_name


class Subtechnology(models.Model):
    subtech_name = models.CharField(max_length=100, null=False, blank=False)
    technology = models.ForeignKey(Technology, on_delete=models.CASCADE)

    class Meta:
        db_table = 'subtechnologies'

    def __str__(self):
        return self.subtech_name

class Profile(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='profile')
    contact = models.CharField(max_length=15, null=True)
    dob = models.DateField(null=True)
    gender = models.CharField(max_length=10,  null=True)
    address = models.TextField(null=True)
    state = models.CharField(max_length=20, null=True)
    city = models.CharField(max_length=20, null=True)
    date  = models.DateField(auto_now_add=True)
    class Meta:
        db_table = 'profile'

    def __str__(self):
        return self.user

class Company(models.Model):
    user = models.OneToOneField(User, on_delete=models.CASCADE, related_name='comp')
    contact = models.CharField(max_length=15, null=True)
    ed = models.DateField(null=True)
    website = models.CharField(max_length=10,  null=True)
    location = models.TextField(null=True)
    about = models.TextField(null=True)
    comp_type = models.CharField(max_length=20, null=True)
    date  = models.DateField(auto_now_add=True)
    
    class Meta:
        db_table = 'company'

    def __str__(self):
        return self.user

class Contact(models.Model):
    name = models.CharField(max_length=30)
    email = models.EmailField()
    contact = models.CharField(max_length=15)
    message = models.TextField()
    inq_date = models.DateField(auto_now_add=True)

    class Meta:
        db_table = 'inquiry'

class Postquery(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='pquery')
    technology = models.ForeignKey(Technology, on_delete=models.CASCADE, related_name='ptech')
    subtechnology = models.ForeignKey(Subtechnology, on_delete=models.CASCADE, related_name='stech')
    title = models.CharField(max_length=100, null=True)
    description = models.TextField(null=True)
    image = models.ImageField(upload_to='uploads/')
    date = models.DateField(auto_now_add=True)
    
    class Meta:
        db_table = 'postquery'

    def __str__(self):
        return self.user

class Answer(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='queryans', null=True)
    postquery = models.ForeignKey(Postquery, on_delete=models.CASCADE, null=True)
    description = models.TextField(null=True)
    date = models.DateField(auto_now_add=True)
    
    class Meta:
        db_table = 'answer'


class Feedback(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, null=True)
    rating = models.CharField(max_length=30)
    message = models.TextField()
    date = models.DateField(auto_now_add=True)

    class Meta:
        db_table = 'feedback'


class Project(models.Model):
    title = models.CharField(max_length=254)
    abstract = models.TextField()
    description = models.TextField()
    technology = models.ForeignKey(Technology, on_delete=models.CASCADE)
    subtechnology = models.ForeignKey(Subtechnology, on_delete=models.CASCADE)
    user = models.ForeignKey(User, on_delete=models.CASCADE, null=True)
    dbname = models.CharField(max_length=20)
    tools = models.CharField(max_length=100)
    pdoc = models.FileField(upload_to='uploads/')
    pzip = models.FileField(upload_to='uploads/')
    date  = models.DateField(auto_now_add=True)
    

    class Meta:
        db_table = 'project'

    def __str__(self):
        return self.title

class Job(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, null=True)
    title = models.CharField(max_length=254, null=True)
    description = models.TextField()
    job_type = models.CharField(max_length=254, null=True)
    vacancy = models.CharField(max_length=254)
    min_salary = models.CharField(max_length=254)
    max_salary = models.CharField(max_length=254)
    exp_from = models.CharField(max_length=254)
    exp_to = models.CharField(max_length=254)
    date = models.DateField(auto_now_add=True)

    class Meta:
        db_table = 'job'

    def __str__(self):
        return self.title


class Apply_Job(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, null=True)
    job = models.ForeignKey(Job, on_delete=models.CASCADE, null=True)
    about = models.TextField()
    resume = models.FileField(upload_to='uploads/')
    date = models.DateField(auto_now_add=True)

    class Meta:
        db_table = 'apply_job'

    def __str__(self):
        return self.user
