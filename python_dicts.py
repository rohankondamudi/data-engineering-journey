# Python practice: working with a list of dictionaries (Dec 29)
# Rows from an API or a CSV often look like this. Each exercise matches a SQL idea.
# Run with:  python3 python_dicts_practice.py

employees = [
    {"name": "Asha",  "dept": "Data",  "salary": 62000, "city": "Hyderabad"},
    {"name": "Ravi",  "dept": "Data",  "salary": 55000, "city": "Bengaluru"},
    {"name": "Meena", "dept": "Web",   "salary": 48000, "city": "Hyderabad"},
    {"name": "Kiran", "dept": "Web",   "salary": 51000, "city": "Chennai"},
    {"name": "Sai",   "dept": "Cloud", "salary": 70000, "city": "Bengaluru"},
    {"name": "Divya", "dept": "Cloud", "salary": 66000, "city": "Hyderabad"},
]

# Exercise 1: print every name
for e in employees:
    print(e["name"])
# Output:
# Asha
# Ravi
# Meena
# Kiran
# Sai
# Divya

# Exercise 2: people in Hyderabad (like WHERE city = 'Hyderabad')
for e in employees:
    if e["city"] == "Hyderabad":
        print(e["name"])
# Output:
# Asha
# Meena
# Divya
# One-line version (list comprehension):
# print([e["name"] for e in employees if e["city"] == "Hyderabad"])  ->  ['Asha', 'Meena', 'Divya']

# Exercise 3: total salary (like SUM(salary))
total = 0
for e in employees:
    total = total + e["salary"]
print(total)
# Output: 352000
# Shortcut: sum(e["salary"] for e in employees)

# Exercise 4: total salary per department (like GROUP BY dept)
# totals.get(dept, 0) reads the department's box, or 0 if the box doesn't exist yet
totals = {}
for e in employees:
    totals[e["dept"]] = totals.get(e["dept"], 0) + e["salary"]
print(totals)
# Output: {'Data': 117000, 'Web': 99000, 'Cloud': 136000}

# Warm-up: sort by name A to Z (lambda e: e["name"] = a one-line function returning the name)
for e in sorted(employees, key=lambda e: e["name"]):
    print(e["name"])
# Output:
# Asha
# Divya
# Kiran
# Meena
# Ravi
# Sai

# Exercise 5: sort by salary, highest first (like ORDER BY salary DESC)
for e in sorted(employees, key=lambda e: e["salary"], reverse=True):
    print(e["name"], e["salary"])
# Output:
# Sai 70000
# Divya 66000
# Asha 62000
# Ravi 55000
# Kiran 51000
# Meena 48000

# Exercise 6: highest-paid person per department (like ROW_NUMBER() = 1 per dept)
top = {}
for e in employees:
    if e["dept"] not in top or e["salary"] > top[e["dept"]]["salary"]:
        top[e["dept"]] = e

for dept, person in top.items():
    print(dept, "is", person["name"])
# Output:
# Data is Asha
# Web is Kiran
# Cloud is Sai

# Mistake to remember: inside "for t in top.items()", using e instead of t printed the
# last person from the earlier loop three times. Use the loop's own variable, and unpack
# pairs with "for dept, person in top.items()".