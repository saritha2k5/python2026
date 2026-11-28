import threading
import time
def download_file(file_name):
    print("Downloading:", file_name)
    time.sleep(2)
    print("Completed:", file_name)

thread1 = threading.Thread(
    target=download_file,
    args=("File1.pdf",)
)

thread2 = threading.Thread(
    target=download_file,
    args=("File2.pdf",)
)

thread1.start()
thread2.start()

thread1.join()
thread2.join()

print("All downloads completed")
