import random

def generateSixDistinctDigits():
    a = [None] * 6
    for i in range(len(a)):
        while (True):
            x = random.randint(1,9)
            try: 
                a.index(x)
            except ValueError:
                a[i] = x
                break
    return ''.join(map(str, a))

n = generateSixDistinctDigits()
print(n)
            
        
