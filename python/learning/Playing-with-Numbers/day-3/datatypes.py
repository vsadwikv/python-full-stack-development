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

# float --> which contain some decimal in a number for exampel real world scenarios we have mesurements, for temperature, for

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
decimal_number = 10.32
print(decimal_number)
print(int(decimal_number))
print(type(int(decimal_number)))
number = int(decimal_number)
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

# For Float
integer_number = 55
print(float(integer_number))
print(type(float(integer_number)))
number = int(integer_number)
print(type(number))
print(type(bool(number)), type(int(decimal_number)))
complex_number = complex(float(integer_number))
print(complex_number)
print(bool(complex_number))
print(type(bool(complex_number)))

# For Complex
decimal_number = 3.14
e_power_notation = 1.23e-4
complex_number = complex(decimal_number, e_power_notation)
print(complex_number)
number = 2.4e+2
print(complex(int(number)))
print(type(number))
print(complex(bool(number))) # since bool of anything value is 1 when we type convert it into complex the result will come as 1 + 0j
print(float(int(e_power_notation)))

# For boolean
enabled = False
print(enabled)
print(type(enabled))
print(int(enabled))
print(float(int(enabled)))
enabled = True
print(int(bool(enabled)))
# int(bool(True)) = 1, int(bool(False)) = 0

