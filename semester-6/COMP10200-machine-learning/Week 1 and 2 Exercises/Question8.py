import random

def getRandomTuple(l):
    first = random.randint(0, len(l) - 1)
    second = random.randint(0, len(l) - 1)
    while (first == second):
        second = random.randint(0, len(l) - 1)
    return l[first], l[second]

var1, var2 = getRandomTuple([1,2,3,4,5])
print(var1)
print(var2)