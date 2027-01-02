# Sets, FrozenSets and Mapping (Dictionaries)
# Sets --> A Set is a Unique Collection of similar or disimilar elements.
# We use set() to create a set.. Whenwe start inserting the elements --> {}
# by separating commas. A Set is an unordered collection, Mutable, Unindexed

data = set()
print(data)
print(type(data))
print(len(data))

data = set(('1', '2', '2', '1'))
print('-'*80)
courses = {'python development', 'java development', 'sql development', 'powerbi', 'data analytics'}
print(type(courses))
print(courses)
print('-'*80)

# TypeCasting or TypeConversion --> set --> int, float, bool, str, list, tuple...

print(bool(data))
print('-'*80)
data = {1, 3, 4, 4, 3, 1}
print(str(data))

data = list(data)
print(type(data))
print(data)

data = tuple(data)
print(type(data))
print(data)

data = set(list(tuple(data)))

print(data)
print(type(data))
print(len(data))
print('-'*80)

courses = {'python development', 'java development', 'sql development', 'powerbi', 'data analytics'}
print(type(len(courses)))

print(list(courses))

data = set({1, 2, 3, 5, 5, 4, 3, 2, 1, 0})
print(type(data))
print(data)
print(len(data))

# FrozenSet --> Frozen Sets are immutable, Unindexed, Unordered, Immutable, Unique values.

new_set = frozenset()
print(new_set)
print(type(new_set))
print(len(new_set))
# Mapping objects (Dictionaries) --> Ordered, Mutable Collected, we have key-value pairs,
# keys must be unique and indexed by keys
# Values can be duplicate
user = {}
print(type(user))
print(len(user))

user = {
        'u_id': 'CGVI0318',
        'u_name': 'Sadwik Varma',
        'u_batch': 10,
        'branch': 'Codegnan',
        'location': 'Visakhapatnam',
        'city': 'Visakhapatnam'
        }
print(type(user))
user['city'] = ''
print(user)
print(user)
print(user['u_id'], user['u_name'])

# Type Casting for dictionary --> bool, set, list, tuple, str, frozenset, dictionary, ..
print(bool(user))
l = list(user)
print(type(l))
print(l)
s = set(user)
print(type(s))
print(s)
t = tuple(user)
print(type(t))
print(t)
fs = frozenset(user)
print(type(fs))
print(fs)

# Comments --> Single line comments --> #
# Multi line comments (Doct String) --> triple single quotes

# Operators --> Operators perform operations over operands
# Arithmetic Operators --> +, -, *, / -> (float division), // -> (flooring division) , % -> (modulus), ** -> (Exponential)
# Comparision Operators (Relational Operators) --> 
# Assignment Operators
# Logical Operators --> and, or, not
# Identity Operators --> is, is not
# Membership Operators --> in not in
# Bitwise Operators -- xor, <<, >>

price = 45
quantity = 2
print(quantity * price)
print(45 / 2) # output will always result in decimal or float
print(45 // 2) # output will always result in integer or floor
print(45 % 2) # output will result the remainder
print(45 ** 2) # it will result the product value by exponential calculation
