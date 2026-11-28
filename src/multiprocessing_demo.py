import multiprocessing
import time
def calculate_square(number):
    print("Square of", number, "=", number * number)
if __name__ == "__main__":
    numbers = [2, 3, 4, 5]
    processes = []
    for number in numbers:
        process = multiprocessing.Process(
            target=calculate_square,
            args=(number,)
        )

        processes.append(process)
        process.start()

    for process in processes:
        process.join()

    print("All calculations completed")
