a = int(input('Enter a: '))
b = int(input('Enter b: '))

m = max([a,b])
n = min([a,b])

def gcd(a, b):
    if b == 0:
        return a
    return gcd(b, a % b)

result = gcd(m, n)
print(result)
