import numpy as np
import time

names = set()

def enterNames():
    for i in range(5):
        while True:
            name = input("Enter name: ")
            if not name:
                print("Name can't be empty")
            elif (name.strip().capitalize() in names) is False:
                names.add(name.strip().capitalize())
                break
            else:
                print ("Name already entered")
    return np.sort(np.array(list(names)))

r = enterNames()

array = np.arange(len(r) * 9).reshape(len(r), 9).astype(float)

for i, row in enumerate(array):
    print(r[i] + "'s turn. Press enter 10 times quickly.")
    for j, col in enumerate(row):
        input()
        time1 = time.time()
        input()
        time2 = time.time()
        array[i,j] = float(time2 - time1)


averages = array.mean(axis=1)
min = array.min(axis=1)
max = array.max(axis=1)


print(r)
print("Mean times: " + str(averages))
print("Fastest average time: " + str(round(averages.min(),3)) + " by " + r[averages.argmin()])
print("Slowest average time: " + str(round(averages.max(),3)) + " by " + r[averages.argmax()])
print("Fastest Single Time: " + str(round(max.min(),3)) + " by " + r[max.argmin()])
print("Slowest Single Time: " + str(round(max.max(),3)) + " by " + r[max.argmax()])

print(r)
np.set_printoptions(precision=3)
print(array)
