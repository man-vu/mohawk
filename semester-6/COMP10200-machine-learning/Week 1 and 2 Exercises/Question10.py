import random

def deleteNonEmptySlice(l):
    if type(l) is list and len(l) > 0:
        result = l[:]
        length = random.randint(1, len(result))
        startIndex = random.randint(0, len(result) - length)
        result[startIndex: startIndex + length] = []
        return result

r = deleteNonEmptySlice([1,2,3,5,8,9])
print(r)