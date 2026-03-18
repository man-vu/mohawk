import random

def returnRandomSelectedItem(l):
    if type(l) is list and len(l) > 0:
        return l[random.randint(0,len(l) - 1)]  
    return None

def nonEmptySlice(l):
    if type(l) is list and len(l) > 0:
        length = random.randint(1, len(l))
        startIndex = random.randint(0, len(l) - length)
        return l[startIndex: startIndex + length]

a = nonEmptySlice([1,2,3])
print(a)
        