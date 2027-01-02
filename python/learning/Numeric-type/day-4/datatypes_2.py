'''
Numeric datatypes --> int, float, complex
boolean --> True/False
'''

#boolean --> Validation and checking cases
password = True
print(type(password))

# Convert the above case --> other types --> int, flaot, complex
a = int(password)
print(a)
print(type(a))
b = float()
c = complex(password)
print(b,c)
d = bool(password)
print(d)

# task:
print(12 + 1.3 + True + 5 + 3j)

# int, flaot, bool, complex can perform arthematic operations

print(True * 45)
print(False * -1 + 37)

# Follow Bodmas Rules --> Brackets, Division, Multiplication, Addition, Subtraction

# Sequence Types --> Lists, Strings, Tuples, Sets, FrozenSets, Mapping (Dict)

# Sequence is a collection of objects (same/ different)

# Lists --> Collection of elements which can be Mutable, Ordered, Heterogenous Sequence type.
# We will enclose it in square brackerts, we sep by commas

subjects = [1, "mysql", 2, "python", 3, "aptitude"]
print(subjects)
print(type(subjects))
print(len(subjects)) # len() which returns the no.of items in a collection
print(subjects[0])  # indexing starts at 0 and ends at len(obj)-1
# Mutable --> we can modify the elements in the collection
subjects[0] = "fastapi"
print(subjects)

# typecasting on lists:

subjects = ['1', "mysql", '2', "python", '3', "aptitude"]
print(type(subjects))
# print(subjects[6]) String index out of range: IndexError
'''
Raises TypeError: for the bellow program lines
print(int(subjects))
print(float(subjects))
print(complex(subjects))
'''
print(bool(subjects))
print(int(subjects[0]))
print(type(bool(subjects)))
print(subjects[0])

# Strings --> Sequence of Unicode characters, where we use single, double, tiple quotes
# Strings are indexed, Ordered, Immutable sequence
name = 'Vuda Deck Hub '' which is beside VMRDA'
# name[13] = 'and'
# print(name) # TypeError: 'str' object does not support item assignment
place = "Visakhapatnam""andhra pradesh"
pin_code = '''530003''' # Numeric String

print(name[4])
print(type(int(pin_code)))
print(int(pin_code))
print(type(bool(place)))
print(bool(place))
print(type(float(pin_code)))
print(float(pin_code))
print('Welcome to ' + name)

# Tuples --> It is an Indexed, Ordered, Immutable sequence, we use parenthesis
# to denote the data..
data = ('1', '23.5', "wav1.file")
print(data)
print(type(data))
print(int(data[0]))
print(data[0])

# data[0] = 23.5 # TypeError: 'tuple' object does not support item assignment

# Conversion of tuple to int results to type error

# Conversion of each index to specific type

data = ("wav1.file", "wav2.file", "wav3.file", "wav.4.file")
print(type(data))
print(bool(data))
print(data)
data = ('1', '', '2', '3', '4',None)
print(data)
print(bool(int(data[0])))
print(bool(data[1]))
print(float(data[2]))
print(complex(float(data[3])))
print(complex(data[4]))
print(bool(data[5]))

# Lists Negative indexing:

data = [
        "melody.mp4",
        "automation.mp4",
        "wav1.mp3",
        "smile.mp4",
        "aot.mp4",
        "rainy.mp3",
        "sunny.mp3",
        "blackpink.mp4",
        "breakdown.mp3",
        "samurai.mp3",
        "fearless.mp3"
       ]
print(data)
print(len(data))
print(data[-1])
print(data[-2])
print(data[-3])
print(data[-4])

print(
    '''
       End of the program; 
    '''
    )
