# Calculator App — Flutter

A sleek iOS-style calculator built with Flutter. This project teaches you about GridView layouts, state management for complex logic, and building reusable widget builder methods — all in a single file.

---

## What Does This App Do?

- Full arithmetic: Addition, Subtraction, Multiplication, Division
- Percentage (`%`) button
- Toggle positive/negative (`+/-`)
- Backspace (`⌫`) to delete last digit
- Decimal point support
- Division by zero error handling
- Smart number formatting (shows `3` instead of `3.0`)
- Expression preview above the main display

---

## Screenshots

```
┌─────────────────────────┐
│                         │
│           25 × 4 =      │ ← Expression preview
│                100      │ ← Main display (large)
│                         │
├──────┬──────┬─────┬─────┤
│  C   │  +/- │  %  │  ÷  │
├──────┼──────┼─────┼─────┤
│  7   │   8  │  9  │  ×  │
├──────┼──────┼─────┼─────┤
│  4   │   5  │  6  │  -  │
├──────┼──────┼─────┼─────┤
│  1   │   2  │  3  │  +  │
├────────────┬─────┼─────┤
│     0      │  ⌫  │  =  │
└────────────┴─────┴─────┘
```

---

## Flutter Concepts Explained

### 1. Single-File Architecture

This entire app lives in one file (`main.dart`). For simple apps, this is perfectly fine. As apps grow, you split into multiple files. The calculator logic and UI are separated into methods within the same class.

---

### 2. State Variables — Managing Calculator Logic

The calculator needs to remember several things at once:

```dart
class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';          // What the user sees
  String _expression = '';         // The expression preview (e.g., "25 × 4 =")
  double _firstOperand = 0;        // The first number (25 in "25 × 4")
  String _operator = '';           // The operation (+, -, ×, ÷)
  bool _shouldResetDisplay = false; // Whether the next digit starts fresh
}
```

This shows how state isn't always just a list of items — sometimes it's multiple variables working together.

---

### 3. Method Decomposition — One Method, One Job

Instead of putting all logic in one giant function, we break it down:

```dart
void _onButton(String value) {
  if (value == 'C')           _clear();
  else if (value == '⌫')     _backspace();
  else if (value == '%')      _percentage();
  else if (isOperator(value)) _setOperator(value);
  else if (value == '=')      _calculate();
  else                        _inputNumber(value);
}
```

Each method handles ONE thing. This makes debugging much easier.

---

### 4. `switch` Statement for Operator Logic

```dart
switch (_operator) {
  case '+':
    result = _firstOperand + secondOperand;
  case '-':
    result = _firstOperand - secondOperand;
  case '×':
    result = _firstOperand * secondOperand;
  case '÷':
    result = _firstOperand / secondOperand;
}
```

The `switch` statement is cleaner than many `if/else if` blocks when matching a single variable to multiple values.

---

### 5. Helper Methods That Return Widgets

Instead of building all buttons inline, we create a helper method:

```dart
Widget _buildButton(String label) {
  return ElevatedButton(
    onPressed: () => _onButton(label),
    child: Text(label),
  );
}
```

Then we call it multiple times:
```dart
_buildButton('7')
_buildButton('8')
_buildButton('9')
```

This follows the **DRY principle** (Don't Repeat Yourself). Any change to button styling only needs to happen in one place.

---

### 6. `FittedBox` — Auto-Scaling Text

When the display number is very long, we don't want it to overflow. `FittedBox` automatically shrinks the text to fit:

```dart
FittedBox(
  fit: BoxFit.scaleDown,
  child: Text(
    _display,
    style: TextStyle(fontSize: 72), // Tries to be 72, shrinks if needed
  ),
)
```

---

### 7. `Expanded` with `flex` — Proportional Sizing

The `0` button is twice as wide as other buttons. We achieve this with the `flex` property:

```dart
Row(
  children: [
    Expanded(
      flex: 2,          // Takes 2 parts of the available space
      child: _buildButton('0'),
    ),
    Expanded(
      flex: 1,          // Takes 1 part (half the width of 0)
      child: _buildButton('⌫'),
    ),
    Expanded(
      flex: 1,
      child: _buildButton('='),
    ),
  ],
)
```

---

### 8. Color Logic Based on Button Type

We use conditional logic to assign different colors to different button types:

```dart
Color bgColor;

if (['C', '+/-', '%'].contains(label)) {
  bgColor = Colors.grey;           // Light grey for utility buttons
} else if (['÷', '×', '-', '+', '='].contains(label)) {
  bgColor = Colors.orange;         // Orange for operator buttons
} else {
  bgColor = Color(0xFF3A3A3C);    // Dark grey for number buttons
}
```

This approach is very common — building appearance from data rather than hardcoding colors per button.

---

### 9. Smart Number Formatting

We don't want to show `3.0` when the answer is `3`. This helper method handles that:

```dart
String _formatResult(double value) {
  // If value is a whole number (like 3.0), show it as "3"
  if (value == value.truncateToDouble()) {
    return value.toInt().toString();
  }
  // Otherwise show up to 8 decimal places, removing trailing zeros
  String formatted = value.toStringAsFixed(8);
  formatted = formatted.replaceAll(RegExp(r'0+$'), '');  // Remove trailing zeros
  return formatted;
}
```

This introduces **Regular Expressions (RegEx)** — a powerful way to search and replace text patterns.

---

## How to Run

```bash
cd calculator_app
flutter pub get
flutter run
```

---

## Key Takeaways for Interview

| Concept | What to Remember |
|---|---|
| State variables | Multiple variables can work together to represent complex state |
| Method decomposition | Break complex logic into small, focused methods |
| `switch` statement | Clean alternative to multiple `if/else if` blocks |
| Widget builder methods | Return widgets from methods to avoid repetition (DRY principle) |
| `FittedBox` | Automatically scales content to fit its container |
| `Expanded` with `flex` | Controls proportional sizing in Row/Column |
| `.contains()` | Check if a list contains a value |
| `RegExp` | Pattern matching for text manipulation |
