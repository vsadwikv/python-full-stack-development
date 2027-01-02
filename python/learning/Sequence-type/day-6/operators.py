# Comparision operators (Relational Operators)
# <, >, <=, >=, ==, != result is always gives a boolean

print(0.1 > 0)
print(0.102 < 0.012)

name = 'Sadwik'
profit = 0
investment = 100000
loss = 200000

print(investment < loss)
print(loss > investment)


# Assignment Operators --> These operators help us to assign, update the values.
# =, +=, -=, /=, *=, /=, %=, //=, **=

a, b, c = 'v', ' sadwik ', 'v'
a, b, c = b, c, a
print(a, b, c)

a = 1
b = 2
c = 3
print(a + b)
print(b + c)
print(c + a)

#print(a = b) # result in TypeError

a += 1
b += 2
c += 3

print(a)
print(b)
print(c)

# polymorphism: 1 thing having multiple forms.
'''
# number -> addition
# strings -> concatenation
# lists/tuples -> merging
'''

name = 'Sadwik varma'
surname = 'vemanamandi'

print(name < surname)
print(' ' < '!')

print(ord('A')) # --> ASCII values for capital letters --> 65 - 90
print(ord('a')) # --> ASCII values for small letters --> 97 - 122
print(ord('0')) # --> symbols or digits

# Logical Operators --> can be used on 2 or more conditions exceptional like single codition with not (codition)
# and, or, not
# and --> needs all the conditions to be satisfied
# or --> any one candition to be satisfied..

college = 'GITAM'
city = 'Visakhapatnam'
print(college<city or college > city)
age = 25
eligibility = True

# vote = age > 18 and eligibility = True # raise an SyntaxError expression can't be assigned to variable
# print(vote)

# Membership Operators -> Check for the existance in the collection

print('24' in '245') # Numeric strings

print(2 in [1, 2, 32])

print('id' in {
        'id': 'A271022',
        'name': 'V Sadwik V',
        'city': 'Vizag'
    })


# input formatting --> taking the input from the user and display the output in the machine terminal after computations has completed.

name = input('Enter your name: ')
blood_group = input('Enter your blood group: ')
internal_problems = input('are you willing to donate your blood to the blood bank of india trust: {type yes or no}: ')
blood_donation = ['eligible','ineligible']
number = int(input('Enter a valid number: '))
print(type(number))
print(number)

celsius = float(input("Enter the celsius temperature: "))
farenheit = (9 * celsius / 5) + 32
print(farenheit)
