def foo(l, index):
    if (type(l) is list):
        result = l[:]
        for i in range(len(result)):
            if i == index:
                result[i] *= 2
        return result
    else: 
        return "error"

a = foo([], 1)
print(a)