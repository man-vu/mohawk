def enterNumber():
    while True:
        try:
            inp = int(input("Enter a number: "))
            return inp
        except ValueError:
            print("Not a valid value... Please try again")

n = enterNumber()

check = True
for i in range(2, int(n / 2) + 1):
    if n % i == 0:
        check = False
        break

if check is False: 
    print("Not a prime number")
else:
    print("A prime number")
    

