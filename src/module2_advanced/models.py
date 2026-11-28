

from dataclasses import dataclass
@dataclass
class Employee:
    employee_id: int
    name: str
    department: str


employee = Employee(101, "Ravi", "Testing")

print(employee)
print(employee.name)
