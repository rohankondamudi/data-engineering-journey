scores = [35, 80, 52, 91, 47]

scores.append(66)

print(scores[0])
print(scores[-1])

for mark in scores:
    if mark >= 50:
        print(mark)

total = 0

for mark in scores:
    total += mark

print(round(total/len(scores),2))

marks = {"Anu": 78,"Kiran": 45,"Sita": 91}
marks["Ravi"] = 62
marks["Kiran"] = 55

for mark in marks:
    print(mark, marks[mark])

best_mark = 0
best_name = ""

for mark in marks:
    if marks[mark] > best_mark:
        best_name = mark
        best_mark = marks[mark]
    
print(best_name, best_mark)

def average(numbers):
    total = 0
    for number in numbers:
        total += number
    return round(total/len(numbers),2)

def topper(marks):
    top_mark = 0
    best_name = ""
    for mark in marks:
        if marks[mark] > top_mark:
            top_mark = marks[mark]
            best_name = mark
    return best_name

def passed(marks, cutoff):
    names = []
    for name, mark in marks.items():
        if mark >= cutoff:
            names.append(name)
    return names

scores = {"Anu": 72, "Kiran": 64, "Sita": 90}
print(average(scores.values()))
print(topper(scores))
print(passed(scores, 70))

bills = [("Ravi", 250), ("Anu", 400), ("Ravi", 150)]
totals = {}

bills.append(("Sita", 300))
bills.append(("Anu", 100))

for name, amount in bills:
    if name in totals:
        totals[name] += amount
    else:
        totals[name] = amount

print(totals)