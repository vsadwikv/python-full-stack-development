# Datatypes --> Built-in datatypes --> Numeric datatypes, Boolean datatypes
# None type, Sequences (Collections) --> Strings, Lists, Tuples, Sets, Dictionaries
#(Mapping)
# Python by default allows type(Implicit)

# Numeric --> int, float, complex
# integer --> fixed quantity or no decimal for a number integer typically start 0 to 9 remaining are combinations --> base 10

number = 10
age = 18
print(age)
print(type(age))

# flaot --> which contain some decimal in a number for exampel real world scenarios we have mesurements, for temperature, for

weight = 55.5
litres = 23.4
print(weight)
print(type(litres))

# complex --> real and imaginary

# Invalid Complex notation in python: c = 1 + 5i

# Valid Complex notation ins python: c = 53 + 22j
# in python j is used for complex number notation for imaginary.

c = 3 + 2j;
# c = 5 - j # for complex notation
c = 5 - 0j
print(c)
print(type(c))

# Boolean --> Validations True / False

isvalid = True
isnotvalid = False

print(isnotvalid)

print(type(True))

# Typecaseting --> Converting one type to another type
# int --> float, complex, bool
# Every built in datatype is a built in function.

# For Integer
number = 10
print(number)
print(int(number))
print(type(int(number)))
decimal = float(number)
print(decimal)
print(type(int(decimal)))
iscomplex = complex(number) # Converting the number to complex
print(iscomplex)
print(type(iscomplex))
isvalid = bool(iscomplex)
print(isvalid)
print(type(isvalid))
print(type(complex(decimal)))
