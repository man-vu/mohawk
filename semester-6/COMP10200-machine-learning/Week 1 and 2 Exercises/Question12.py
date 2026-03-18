def fixLength(l, n, c):
    if type(l) is list and type(n) is int and type(c) is bool:
        if (len(l) < n):
            return l[:] + [0] * (n - len(l)) if c == True else [0] * (n - len(l)) + l[:]
        else:
            return l[:n]
    else:
        return "error"

a = fixLength([1,2,3,4,5], 8, False)
print(a)
b = fixLength([1,2,3,4,5], 2, False)
print(b)