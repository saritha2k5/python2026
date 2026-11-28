import time
def execution_time(func):
    def wrapper():
        start = time.time()
        func()
        end = time.time()
        print("Execution time:", round(end - start, 2), "seconds")
    return wrapper
@execution_time
def generate_report():
    print("Generating employee report...")
    time.sleep(2)
    print("Report generated successfully")
generate_report()



def log_execution(func):

    def wrapper():

        print("Function execution started")

        # Execute the original function
        func()

        print("Function execution completed")

    return wrapper


@log_execution
def login():
    print("User logged in")


@log_execution
def logout():
    print("User logged out")


# Calling the decorated functions
login()

#print()

logout()
