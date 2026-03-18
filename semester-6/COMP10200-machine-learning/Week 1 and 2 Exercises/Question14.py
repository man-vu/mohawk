def replaceCopy(a,b,i):
    if type(a) is list and type(b) is list and type(i) is int and i < len(a):
        m = a[:]
        n = b[:]

        m[i:i + len(b)] = b
    
        if len(m) > len(a):
            m[len(a):] = []

        return m 

result = replaceCopy([1,2,3,4], [7,8,9], 3)
print(result)
result1 = replaceCopy([1, 2, 3, 4], [0, 0], 1)
print(result1)
result2 = replaceCopy([1, 2, 3, 4], [0, 0, 0, 0], 1)
print(result2)