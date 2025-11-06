from django.shortcuts import render,redirect
from .models import *
from django.db.models import Q
from django.contrib import messages
from datetime import date,datetime,timedelta
from django.contrib.auth import authenticate
from django.utils.timezone import now
from django.contrib.auth import logout
from django.http import JsonResponse
# Create your views here.
def index(request):
    return render(request,'index.html')
def admin_index(request):
    return render(request,'master/index.html')    
def log(request):
    return render(request,'login.html')
def s_about(request):
    return render(request,'student/about.html')
def p_about(request):
    return render(request,'parent/about.html')    
def about(request):
    return render(request,'about.html')  

def add_batch(request):
    if request.method == "POST":
        obj = Batch()
        obj.academic_year = request.POST['academic_year']
        obj.save()
        return redirect('add_batch')

    if request.method == "GET" and request.GET.get('batch_id'):
        batch_id = request.GET.get('batch_id')
        try:
            obj = Batch.objects.get(batch_id=batch_id)
            obj.delete()
        except Batch.DoesNotExist:
            pass  # Handle missing batch ID gracefully

    batches = Batch.objects.all()
    return render(request, 'master/add_batch.html', {'batches': batches})


def add_semester(request):
    if request.method == "POST":
        obj = Semester()
        obj.semester_number = request.POST['semester']
        academic_year = request.POST['batch']
        
        
        batches = Batch.objects.filter(academic_year=academic_year)
        
        if batches.exists():
            
            obj.batch = batches.first() 
            
            
            for batch in batches:
                obj = Semester()
                obj.semester_number = request.POST['semester']
                obj.batch = batch
                obj.save()
              
                pass

        else:
            messages.add_message(request, messages.ERROR, 'No batches found for this academic year.')
            return redirect('add_semester')
        
        obj.save()
        return redirect('add_semester')
    
    if request.method == "GET" and request.GET.get('semester_id'):
        semester_id = request.GET.get('semester_id')
        try:
            obj = Semester.objects.get(semester_id=semester_id)
            obj.delete()
            messages.add_message(request, messages.INFO, 'Semester deleted successfully.')
        except Semester.DoesNotExist:
            messages.add_message(request, messages.ERROR, 'Semester not found.') 
    
    semesters = Semester.objects.all()
    batches = Batch.objects.all()
    return render(request, 'master/add_semester.html', {'batches': batches, 'semesters': semesters})


def add_course(request):
    if request.method == "POST":
        obj = Course()
        obj.name = request.POST['name']
        obj.save()
        messages.add_message(request, messages.INFO, 'course added successfully.')
        return redirect('add_course') 


    if request.method == "GET" and request.GET.get('course_id'):
        course_id = request.GET.get('course_id')
        try:
            obj = Course.objects.get(course_id=course_id)
            obj.delete()
            messages.add_message(request, messages.INFO, 'course deleted successfully.')
        except Batch.DoesNotExist:
            messages.add_message(request, messages.ERROR, 'course not found.') 
    
    courses = Course.objects.all()
    return render(request, 'master/add_course.html', {'courses': courses})



def login_action(request):
    if request.method == 'POST':
        u = request.POST.get("username")
        p = request.POST.get("password")
        
        obj = authenticate(username=u, password=p)
        
        if obj is not None:
            if obj.is_superuser:
                request.session['aname'] = u
                request.session['slogid'] = obj.id
                return redirect('admin_home') 
            else:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log')  
        else:
            try:
                obj1 = Login.objects.get(username=u, password=p)

                if obj1.Usertype == "Teacher":
                    request.session['tname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('teacher_home') 

                elif obj1.Usertype == "Parent":
                    request.session['pname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('parent_home') 
                
                elif obj1.Usertype == "Student":
                    request.session['sname'] = u
                    request.session['slogid'] = obj1.login_id
                    return redirect('student_home') 


                else:
                    messages.add_message(request, messages.INFO, 'Invalid User.')
                    return redirect('log') 
            except Login.DoesNotExist:
                messages.add_message(request, messages.INFO, 'Invalid User.')
                return redirect('log') 

    return render(request, 'login.html')





def teacher_action(request):
    if request.method == 'POST':
        username = request.POST.get("username")
        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }
        
        if not data["username_exists"]:
            password = request.POST.get("password")
            
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password 
            tbl1.Usertype = "Teacher"
            tbl1.save()
            
            obj = Login.objects.get(username=username)
            
            w = TeacherRegister()
            w.login = obj
            w.Name = request.POST.get("name")
            w.phone_number = request.POST.get("phone_number")
            w.Email = request.POST.get("email")
            w.Address = request.POST.get("address")
            w.Subject = request.POST.get("subject")
            w.save()
            
            messages.add_message(request, messages.INFO, 'Staff registered successfully.')
            return redirect('teacher_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('teacher_action')
    return render(request, 'master/teacher_reg.html')

from django.http import JsonResponse

def get_students(request):
    batch_id = request.GET.get('batch_id')
    course_id = request.GET.get('course_id')

    students = StudentRegister.objects.filter(batch_id=batch_id, course_id=course_id)
    student_data = [{"student_id": student.student_id, "name": student.Name} for student in students]

    return JsonResponse({"students": student_data})


def parent_action(request):
    if request.method == 'POST':
        student_id = request.POST.get("student") 
        username = request.POST.get("username")

        try:
            student = StudentRegister.objects.get(student_id=student_id)  
        except StudentRegister.DoesNotExist:
            student = None

        # Check if the username exists
        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }

        if not data["username_exists"]:
            password = request.POST.get("password")
            confirm_password = request.POST.get("confirm_password")

            # Password and confirm password check
            if password != confirm_password:
                messages.add_message(request, messages.INFO, 'Passwords do not match.')
                return redirect('parent_action')

            # Save login data
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password
            tbl1.Usertype = "Parent"
            tbl1.save()

            # Create parent record
            obj = Login.objects.get(username=username)
            p = ParentRegister()
            p.login = obj
            p.Name = request.POST.get("name")
            p.phone_number = request.POST.get("phone_number")
            p.Email = request.POST.get("email")
            p.Address = request.POST.get("address")
            p.student = student
            p.save()

            messages.add_message(request, messages.INFO, 'Parent registered successfully.')
            return redirect('parent_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('parent_action')

    # Fetch all data
    students = StudentRegister.objects.all()
    batches = Batch.objects.all()
    semesters = Semester.objects.all()
    courses = Course.objects.all()

    return render(request, 'teacher/add_parents.html', {'students': students, 'batches': batches, 'semesters': semesters, 'courses': courses})



from django.http import JsonResponse
from .models import StudentRegister
def get_students(request):
    batch_id = request.GET.get('batch_id')
    course_id = request.GET.get('course_id')

    # Filter students based on batch and course
    students = StudentRegister.objects.filter(batch_id=batch_id, course_id=course_id)

    # Prepare data to send back to frontend
    students_data = [{"student_id": student.student_id, "Name": student.Name} for student in students]

    return JsonResponse({"students": students_data})

def student_action(request):
    if request.method == 'POST':
        batch_id = request.POST.get("batch")  
        semester_id = request.POST.get("semester")  
        course_id = request.POST.get("course") 
        username = request.POST.get("username")

        try:
            b = Batch.objects.get(batch_id=batch_id)  
        except Batch.DoesNotExist:
            b = None

        try:
            sem = Semester.objects.get(semester_id=semester_id) 
        except Semester.DoesNotExist:
            sem = None

        try:
            c = Course.objects.get(course_id=course_id) 
        except Course.DoesNotExist:
            c = None

        data = {
            'username_exists': Login.objects.filter(username=username).exists(),
            'error': "Username Already Exists"
        }

        if not data["username_exists"]:
            password = request.POST.get("password")
            
            tbl1 = Login()
            tbl1.username = username
            tbl1.password = password 
            tbl1.Usertype = "Student"
            tbl1.save()
            
            obj = Login.objects.get(username=username)
            
            w = StudentRegister()
            w.login = obj
            w.Name = request.POST.get("name")
            w.phone_number = request.POST.get("phone_number")
            w.Email = request.POST.get("email")
            w.Address = request.POST.get("address")
            w.batch = b
            w.semester = sem
            w.course = c  
            w.save()
            
            messages.add_message(request, messages.INFO, 'Student registered successfully.')
            return redirect('student_action')
        else:
            messages.add_message(request, messages.INFO, 'Username already exists. Sorry, registration failed.')
            return redirect('student_action')

    batches = Batch.objects.all()
    semesters = Semester.objects.all()
    courses = Course.objects.all()
    
    return render(request, 'teacher/add_student.html', {'batches': batches, 'semesters': semesters, 'courses': courses})

def logout_view(request):
    logout(request)  
    request.session.delete()
    return redirect('log') 

def admin_home(request):
    if 'aname' in request.session:
        return render(request, 'master/index.html')
    else:
        return redirect('log')


def teacher_home(request):
    if 'tname' in request.session:
        try:
            data = TeacherRegister.objects.get(login_id=request.session['slogid'])
            request.session['teacher_id'] = data.teacher_id
            return render(request, 'teacher/index.html')
        except TeacherRegister.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Teacher not found.')
            return redirect('log')
    else:
        return redirect('log')


def student_home(request):
    if 'sname' in request.session:
        try:
            data = StudentRegister.objects.get(login_id=request.session['slogid'])
            request.session['student_id'] = data.student_id
            return render(request, 'student/index.html')
        except StudentRegister.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Student not found.')
            return redirect('log')
    else:
        return redirect('log')

def student_list(request):
    data=StudentRegister.objects.all()
    return render(request,'teacher/student_list.html',{'data':data})

def sdelete(request):
    obj = StudentRegister.objects.get(student_id=request.GET.get('student_id'))
    obj.delete()
    return redirect('student_list')              


def parent_home(request):
    if 'pname' in request.session:
        try:
            data = ParentRegister.objects.get(login_id=request.session['slogid'])
            request.session['parent_id'] = data.parent_id
            return render(request, 'parent/index.html')
        except ParentRegister.DoesNotExist:
            messages.add_message(request, messages.INFO, 'Parent not found.')
            return redirect('log')
    else:
        return redirect('log')
    











from django.shortcuts import render, redirect
from django.contrib import messages
from .models import Attendance, Batch, Semester, Course, StudentRegister
from django.utils.dateparse import parse_date
from django.http import HttpResponse

def mark_attendance(request):
    students = []  # Default empty list for students
    selected_batch = selected_semester = selected_course = None

    if request.method == 'POST':
        batch_id = request.POST.get('batch')
        semester_id = request.POST.get('semester')
        course_id = request.POST.get('course')
        date = request.POST.get('date')

        if batch_id and semester_id and course_id:
            students = StudentRegister.objects.filter(batch_id=batch_id, course_id=course_id)
            selected_batch = batch_id
            selected_semester = semester_id
            selected_course = course_id

        if 'submit_attendance' in request.POST:
            if not date:
                messages.error(request, "Date is required.")
                return redirect('mark_attendance')

            for student in students:
                status = request.POST.get(f'status_{student.student_id}', 'Absent')
                Attendance.objects.create(
                    student=student,
                    batch_id=batch_id,
                    semester_id=semester_id,
                    course_id=course_id,
                    date=parse_date(date),
                    status=status
                )

            messages.success(request, 'Attendance marked successfully.')
            return redirect('mark_attendance')

    return render(request, 'teacher/add_attendance.html', {
        'batches': Batch.objects.all(),
        'semesters': Semester.objects.all(),
        'courses': Course.objects.all(),
        'students': students,
        'selected_batch': selected_batch,
        'selected_semester': selected_semester,
        'selected_course': selected_course
    })





def student_complaint(request):
    if 'sname' not in request.session:
        return redirect('log') 
    try:
        student = StudentRegister.objects.get(login_id=request.session['slogid'])
    except StudentRegister.DoesNotExist:
        messages.error(request, "Student not found.")
        return redirect('log')

    if request.method == 'POST':
        complaint_text = request.POST.get("complaint")
        if complaint_text:
            Complaint.objects.create(
             complaint=complaint_text,  
             student=student,            
             replay=None                
)
            messages.success(request, 'complaint submitted successfully!')
            return redirect('student_complaint') 
        else:
            messages.error(request, 'complaint cannot be empty!')

    data = Complaint.objects.filter(student=student)
    return render(request,'student/complaint.html', {'data': data})


def student_view_complaint(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            complaint_id = request.POST.get('complaint_id')
            replay = request.POST.get('replay')
            
            Complaint.objects.filter(complaint_id=complaint_id).update(replay=replay)
            messages.success(request, 'Replay submitted successfully.')
            return redirect('student_view_complaint') 
            
        else:
            data = Complaint.objects.all() 
            return render(request,'master/view_student_complaint.html', {'data': data})
    else:
        return redirect('student_home')



def parent_complaint(request):
    if 'pname' not in request.session:
        return redirect('log') 
    try:
        parent = ParentRegister.objects.get(login_id=request.session['slogid'])
    except ParentRegister.DoesNotExist:
        messages.error(request, "Parent not found.")
        return redirect('log')

    if request.method == 'POST':
        complaint_text = request.POST.get("complaint")
        if complaint_text:
            ParentComplaint.objects.create(
             complaint=complaint_text,  
             parent=parent,            
             replay=None                
)
            messages.success(request, 'complaint submitted successfully!')
            return redirect('parent_complaint') 
        else:
            messages.error(request, 'complaint cannot be empty!')

    data = ParentComplaint.objects.filter(parent=parent)
    return render(request,'parent/complaint.html', {'data': data})


def parent_view_complaint(request):
    if 'aname' in request.session:
        if request.method == 'POST':
            complaint_id = request.POST.get('complaint_id')
            replay = request.POST.get('replay')
            
            ParentComplaint.objects.filter(complaint_id=complaint_id).update(replay=replay)
            messages.success(request, 'Replay submitted successfully.')
            return redirect('parent_view_complaint') 
            
        else:
            data = ParentComplaint.objects.all() 
            return render(request,'master/parent_view_complaint.html', {'data': data})
    else:
        return redirect('parent_home')


def student_profile(request):
    if 'sname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = StudentRegister.objects.get(student_id=request.POST.get("student"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('student_profile')
        except StudentRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('student_profile')

    data = StudentRegister.objects.get(student_id=request.session['student_id'])
    return render(request,'student/profile.html', {"data": data})    


def teacher_profile(request):
    if 'tname' not in request.session:
        return redirect('log')
    if request.method == 'POST':
        try:
            obj = TeacherRegister.objects.get(teacher_id=request.POST.get("teacher"))
            obj.Name = request.POST.get("Name")
            obj.Email = request.POST.get("Email")
            obj.phone_number = request.POST.get("phone_number")
            obj.Address = request.POST.get("Address")
            obj.Subject=request.POST.get("Subject")
            obj.save()
            messages.success(request, 'Updated successfully..')
            return redirect('teacher_profile')
        except TeacherRegister.DoesNotExist:
            messages.error(request, 'User not found')
            return redirect('teacher_profile')

    data = TeacherRegister.objects.get(teacher_id=request.session['teacher_id'])
    return render(request,'teacher/profile.html', {"data": data}) 




















def student_attendance(request):
    
    try:
        student = StudentRegister.objects.get(login_id=request.session['slogid'])
    except StudentRegister.DoesNotExist:
        return render(request, 'student/attendance.html', {'message': 'Student not found'})

    
    attendance_records = Attendance.objects.filter(student=student)
    
    start_date = request.GET.get('start_date')
    end_date = request.GET.get('end_date')

   
    if start_date and end_date:
        try:
            start_date = datetime.strptime(start_date, '%Y-%m-%d').date()
            end_date = datetime.strptime(end_date, '%Y-%m-%d').date()
            attendance_records = attendance_records.filter(date__range=[start_date, end_date])
        except ValueError:
           
            attendance_records = []
            message = "Invalid date format. Please use YYYY-MM-DD."
            return render(request, 'student/attendance.html', {'attendance_records': attendance_records, 'message': message})

    
    return render(request, 'student/attendance.html', {
        'attendance_records': attendance_records
    })



def view_student_attendance(request):
    try:
       
        parent = ParentRegister.objects.get(login_id=request.session['slogid'])
    except ParentRegister.DoesNotExist:
        return render(request, 'parent/attendance.html', {'message': 'Parent not found'})

   
    student = parent.student 

    if student:
       
        attendance_records = Attendance.objects.filter(student=student).order_by('-date')
    else:
        attendance_records = []
    start_date = request.GET.get('start_date')
    end_date = request.GET.get('end_date')

   
    if start_date and end_date:
        try:
            start_date = datetime.strptime(start_date, '%Y-%m-%d').date()
            end_date = datetime.strptime(end_date, '%Y-%m-%d').date()
            attendance_records = attendance_records.filter(date__range=[start_date, end_date])
        except ValueError:
           
            attendance_records = []
            message = "Invalid date format. Please use YYYY-MM-DD."
            return render(request, 'parent/attendance.html', {'attendance_records': attendance_records, 'message': message})

    return render(request, 'parent/attendance.html', {'attendance_records': attendance_records, 'student': student})


def attendance_record(request):
    batches = Batch.objects.all()
    semesters = Semester.objects.all()
    courses = Course.objects.all()
    
   
    selected_batch = request.GET.get('batch', None)
    selected_semester = request.GET.get('semester', None)
    selected_course = request.GET.get('course', None)
    
    attendance_filter = {}
    if selected_batch:
        attendance_filter['batch_id'] = selected_batch
    if selected_semester:
        attendance_filter['semester_id'] = selected_semester
    if selected_course:
        attendance_filter['course_id'] = selected_course

   
    attendance_records = Attendance.objects.filter(**attendance_filter)
    
    return render(request, 'teacher/attendance_record.html', {
        'attendance_records': attendance_records,
        'batches': batches,
        'semesters': semesters,
        'courses': courses,
        'selected_batch': selected_batch,
        'selected_semester': selected_semester,
        'selected_course': selected_course
    })

def teacher_list(request):
   
    teachers = TeacherRegister.objects.all()
    
    context = {
        'data': teachers
    }
    return render(request, 'master/teacher_list.html', context)


def tdelete(request):
    obj = ParentRegister.objects.get(teacher_id=request.GET.get('teacher_id'))
    obj.delete()
    return redirect('teacher_list')              


def parent_list(request):
    # Fetch all ParentRegister data, including related student data
    data = ParentRegister.objects.select_related('student__batch', 'student__semester', 'student__course').all()

    return render(request, 'teacher/parents_list.html', {'data': data})


def delete_parent(request):
    parent_id = request.GET.get('parent_id')

    if parent_id:
        try:
            parent = ParentRegister.objects.get(parent_id=parent_id)
            parent.delete()
            messages.success(request, 'Parent deleted successfully.')
        except ParentRegister.DoesNotExist:
            messages.error(request, 'Parent not found.')

    return redirect('parent_list')