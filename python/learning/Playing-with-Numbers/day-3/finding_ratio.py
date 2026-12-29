print('''                               Aptitude: Ratios                            ''')

# Ratios Cross Multiplication Formulae:
'''
ax +or- k / bx +or- k = c/d => (k(c - d)) / (cb - da)
'''

# Problem 1

print(
'''
Problem 1:
A = 2 * x
B = 3 * x
(2 * x + 15) / (3 * x + 15) = 7 / 8
16 * x + 120 = 21 * x + 105
x * (21 - 16) = 120 - 105
x = 15 / 5 = 3
'''
)

x = ((8 * 15) - (7 * 15)) // ((7*3) - (8*2))
A = 2 * x
B = 3 * x
sum = A + B

print(x)
print(A)
print(B)
print(sum)

# Problem 2

print(
'''
Problem 2:
A = 2 * x
B = 3 * x
C = 5 * x
# 40 students increased in each class, ratio becomes 4 : 5 : 7
A = B => 2 * x + 40 / 3 * x + 40 = 4 / 5 --> (1), and
B = x => 3 * x + 40 / 5 * x + 40 = 5 / 7 --> (2)
From 1st expression: 10 * x + 200 = 12 * x + 160
From 2nd expression: x = (40(7 - 5)) / ((5 * 5) - (7 * 3))
'''
)
# A = B --> 1
x = ((5 * 40) - (4 * 40)) // ((4 * 3) - (5 * 2))
A = 2 * x
B = 3 * x
C = 5 * x
print(x, A, B, C)
sum1 = A + B + C
print(sum1)
x = (40 * (7 - 5)) // ((5 * 5) - (7 * 3))
A = 2 * x
B = 3 * x
C = 5 * x
print(x, A, B, C)
sum2 = A + B + C
print(sum2)
print(sum1 == sum2)

# Problem 3

print(
'''
Problem 3:
the ratio of Incomes: A : B = 3*x : 4*x
the ratio of expenditure: A : B  = 2*x : 3*x
Savings = Income - Expenditure
Both of them saved 60000 Rupees each
A's Savings = 3*x - 2*y = 60000 --> 1
B's Savings = 4*x - 3*y = 60000 --> 2
1st equation: multiple by 3, and
2ng equation: multiple by 2
Then,
9*x - 6*y = 180000 --> 3
8*x - 6*y = 120000 --> 4

change the signs of 4th equation and subtracting equation 4 from equation 3:
x = 60000
y = 60000
'''
)

x = 60000
y = 60000

A_Income = 3 * 60000
print(A_Income)
B_Income = 4 * 60000
print(B_Income)

A_Expenditure = 2 * 60000
print(A_Expenditure)
B_Expenditure = 3 * 60000
print(B_Expenditure)

A_Savings = A_Income - A_Expenditure
print(A_Savings)
B_Savings = B_Income - B_Expenditure
print(B_Savings)

# Problem 4

print(
'''
Problem 4:
Incomes of A : B = 5*p : 3*p
Expenditures of A : B : C = 8*x : 5*x : 2*x
C spends 2000 rupees and B saves 700 rupees, then A savings ?
C's Expenditure is;
C = 2000,
2 * x  = 2000
x = 1000
'''
)

x = 1000
# B saves 700 rupees
B_sav = 700
# B's Expenditure
B_exp = 5 * x
# A's Expenditure
A_exp = 8 * x
# B_sav = B_inc - B_exp
B_inc = B_exp + B_sav
# Expected output: B_inc = 5700
print(B_inc)
# B's Income = 3 * part
# 3 * p = B_inc
p = B_inc // 3
# Expected output: x = 1900
print(p)
# A's income
A_inc = 5 * p
# Expected output: 9500
print(A_inc)
A_sav = A_inc - A_exp
#Expected output: 1500 rupees
print(A_sav)

# Problem 5

print(
'''
Problem 5:
A bag contain 275 coints in denominations (1 rupee, 50 paise, 25 paise) --> ratio 5*x : 4*x : 3*x, no of 50 paise coins is:
A : B : C --> 1 rupee = 100 paise : 50 paise : 25 paise --> 5*x // 100 + 4*x // 50 + 3*x // 25 = 275
lCM(100,50,25) = 2^2 * 5^2, 2 * 5^2, 5^2 = 2^2 * 5^2 = 100
Multiply numerator and denominator on lhs such that the denomiator should get 100:
5*x + 8*x + 12*x = 27500
25*x = 27500
x = 27500 // 25 = 1100
4*x // 50 = 4 * 1100 // 50 = 88
'''
)

total_coins = 275

# Denominations in paise: 100, 50, 25
_1_rupee = 100 # in paise
_50_paise = 50 # in paise
_25_paise = 25 # in paise

# ratios: 5*x, 4*x, 3*x
r1, r2, r3 = 5, 4, 3

# Converting equation into coefficients
# 1st coefficient denominator is 100 so no multiplication to numerator, then
a = r1
# 2nd coefficient denomiator is 50 so multiply by 100 in numerator, then
b = r2 * (_1_rupee // _50_paise)
# 3rd coefficient denomiator is 25 so multiply by 100 in numerator, them
c = r3 * (_1_rupee // _25_paise)

print(a)
print(b)
print(c)

total = a + b + c

# calculating x which is common multiplier:

x = (total_coins * _1_rupee) // total
print(x)

A = (r1 * x) // _1_rupee
B = (r2 * x) // _50_paise
C = (r3 * x) // _25_paise

print(A, B, C)

print("Number of 50 paise coings are: ", B)
