def insertCopy(a,b,i):
    if type(a) is list and type(b) is list and type(i) is int and i < len(a):
        m = a[:]
        n = b[:]
        m[i:i] = b

        return m 

result = insertCopy([1,2,3,4], [7,8,9], 3)
print(result)