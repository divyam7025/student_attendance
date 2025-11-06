from django.db import models

# Create your models here.
class Login(models.Model):
    login_id=models.AutoField(primary_key=True)
    username=models.CharField(max_length=50)
    password=models.TextField()
    Usertype=models.CharField(max_length=50)

    
class TeacherRegister(models.Model):
    teacher_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()
    Subject = models.CharField(max_length=50)

  

class Batch(models.Model):
    batch_id=models.AutoField(primary_key=True)
    academic_year = models.CharField(max_length=9)

class Semester(models.Model):
    semester_id=models.AutoField(primary_key=True)
    batch = models.ForeignKey(Batch, on_delete=models.CASCADE)
    semester_number = models.IntegerField()    

class Course(models.Model):
    course_id = models.AutoField(primary_key=True)
    name = models.CharField(max_length=100, unique=True)

class StudentRegister(models.Model):
    student_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    batch=models.ForeignKey(Batch, on_delete=models.CASCADE)
    semester=models.ForeignKey(Semester, on_delete=models.CASCADE)
    course=models.ForeignKey(Course, on_delete=models.CASCADE)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()  


class ParentRegister(models.Model):
    parent_id=models.AutoField(primary_key=True)
    login=models.ForeignKey(Login,on_delete=models.CASCADE)
    Name=models.CharField(max_length=50)
    student=models.ForeignKey(StudentRegister, on_delete=models.CASCADE)
    phone_number=models.BigIntegerField(null=True)
    Email=models.EmailField(max_length=50)
    Address=models.TextField()    


class Attendance(models.Model):
    attendance_id=models.AutoField(primary_key=True)
    student = models.ForeignKey(StudentRegister, on_delete=models.CASCADE)
    batch=models.ForeignKey(Batch, on_delete=models.CASCADE)
    semester=models.ForeignKey(Semester, on_delete=models.CASCADE)
    course=models.ForeignKey(Course, on_delete=models.CASCADE)
    date = models.DateField()
    status = models.CharField(
        max_length=10,
        choices=[('Present', 'Present'), ('Absent', 'Absent')],
        default='Absent'
    )    
# class Attendance(models.Model):
#     attendance_id=models.AutoField(primary_key=True)
#     student = models.ForeignKey(StudentRegister, on_delete=models.CASCADE)
#     batch=models.ForeignKey(Batch, on_delete=models.CASCADE)
#     semester=models.ForeignKey(Semester, on_delete=models.CASCADE)
#     course=models.ForeignKey(Course, on_delete=models.CASCADE)
#     date = models.DateField()
#     status = models.CharField(
#         max_length=10,
#         choices=[('Present', 'Present'), ('Absent', 'Absent')],
#         default='Absent'
#     )    

class Complaint(models.Model):
    complaint_id=models.AutoField(primary_key=True)
    student = models.ForeignKey(StudentRegister, on_delete=models.CASCADE)
    complaint=models.TextField()
    replay=models.TextField(null=True)

class ParentComplaint(models.Model):
    complaint_id=models.AutoField(primary_key=True)
    parent = models.ForeignKey(ParentRegister, on_delete=models.CASCADE)
    complaint=models.TextField()
    replay=models.TextField(null=True)     