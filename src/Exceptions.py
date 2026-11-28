class InvalidSalaryError(Exception):
    pass

class InvalidAgeError(Exception):
    pass
def calculate_salary(salary):
    if salary <= 0:
        raise InvalidSalaryError("Salary must be greater than zero")
    print("Employee salary:", salary)

def calculate_age(age):
    if age <= 0:
        raise InvalidAgeError("Age must be a positive integer")
    print("Employee age:", age)
try:
    calculate_salary(-5000)
except InvalidSalaryError as error:
    print("Error:", error)
try:
    calculate_age(-25)
except InvalidAgeError as error:
    print("Error:",   error)
    
