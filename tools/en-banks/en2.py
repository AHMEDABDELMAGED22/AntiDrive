import json

P = "/tmp/web-bank-en.json"
rows = json.load(open(P, encoding="utf-8"))


def setq(i, question=None, options=None, answer=None, explanation=None, rubric=None):
    r = rows[i]
    if question is not None:
        r["question"] = question
    if options is not None:
        r["options"] = options
    if answer is not None:
        r["answer"] = answer
    if explanation is not None:
        r["explanation"] = explanation
    if rubric is not None:
        r["rubric"] = rubric


def R(check, weight, label, negate=False):
    d = {"check": check, "weight": weight, "label": label}
    if negate:
        d["negate"] = True
    return d


# ---------- Lesson 4 — Flexbox ----------
setq(38, "Which value turns an element into a flex container?",
     ["display: flex", "display: grid", "position: flex", "flex: container"], "display: flex",
     "As soon as display: flex is set, the element becomes a flex container and all of its direct children become flex items.")

setq(39, "Once an element is a flex container (display: flex), what is the default flex-direction?",
     ["row", "column", "row-reverse", "column-reverse"], "row",
     "The default is row: items sit in one row following the writing direction, left to right.")

setq(40, "Which values does the flex-wrap property accept?",
     ["wrap, nowrap, wrap-reverse", "row, column, reverse", "left, right, none",
      "flex-start, flex-end, center"], "wrap, nowrap, wrap-reverse",
     "nowrap is the default; when there is no space left the items shrink or get clipped.")

setq(41, "Which justify-content values does the lecture list?",
     ["flex-start, flex-end, center, space-between, space-around", "left, right, center, justify",
      "start, end, middle, between", "row, column, center, stretch"],
     "flex-start, flex-end, center, space-between, space-around",
     "justify-content aligns the items on the main axis when there is free space left.")

setq(42, "When flex-direction is row, which way does the main axis run?",
     ["Horizontal, and the cross axis is vertical", "Vertical, and the cross axis is horizontal",
      "Both axes are horizontal", "Both axes are vertical"],
     "Horizontal, and the cross axis is vertical",
     "The main axis follows the flow direction: row means horizontal, column means vertical, and the cross axis is perpendicular to it.")

setq(43, "Which property aligns items on the cross axis?",
     ["align-items", "justify-content", "flex-wrap", "flex-direction"], "align-items",
     "justify-content works on the main axis; align-items and align-content work on the cross axis.")

setq(44, "When you turn an element into a flex container, which elements become flex items?",
     ["Its direct children only", "Every element inside it at any depth", "The element itself",
      "Its sibling elements"], "Its direct children only",
     "Only direct children become flex items, and any of them can be turned into a flex container itself (nested flexbox).")

setq(45, "In Flexbox items can be reordered, so they do not have to stay in HTML source order.",
     ["True", "False"], "True",
     "The lecture says items can be reordered, so they are not tied to the source order.")

setq(46, "The default value of flex-wrap is wrap.",
     ["True", "False"], "False",
     "The default is nowrap, so items stay on one line and shrink when the space is not enough.")

setq(47, "With flex-direction: column you have to give the container a height so there is free space on the main axis.",
     ["True", "False"], "True",
     "The lecture notes exactly that: without a height there is no extra space on the main axis.")

setq(48, "This menu should show its links in one row with even spacing, but each link sits under the previous one. Fix the CSS with Flexbox (no float).",
     None,
     ".menu {\n  display: flex;\n  gap: 8px;\n  align-items: center;\n}\n.menu a {\n  /* no float needed */\n}",
     "display: flex puts the direct children on one row as flex items, and gap sets the space between them.",
     [R(r"display\s*:\s*flex", 40, "container is a flex container"),
      R(r"(gap\s*:|justify-content\s*:)", 25, "spacing between the items is controlled"),
      R(r"float\s*:", 25, "no float used", True),
      R(r"align-items\s*:", 10, "vertical alignment (optional)")])

setq(49, "Write CSS that centers the items inside .hero both horizontally and vertically, with the container taking the full viewport height.",
     None,
     ".hero {\n  display: flex;\n  justify-content: center;\n  align-items: center;\n  height: 100vh;\n}",
     "justify-content centers on the main axis, align-items centers on the cross axis, and the height gives the vertical room to center in.",
     [R(r"display\s*:\s*flex", 25, "display: flex"),
      R(r"justify-content\s*:\s*center", 25, "horizontal centering with justify-content"),
      R(r"align-items\s*:\s*center", 25, "vertical centering with align-items"),
      R(r"(height\s*:\s*100vh|min-height\s*:\s*100)", 25, "full viewport height")])

setq(50, "Explain the main axis and the cross axis in Flexbox, and what justify-content and align-items do.",
     None,
     "The main axis is the direction the items flow in and it is set by flex-direction: horizontal for row and vertical for column. The cross axis is perpendicular to it. justify-content distributes space along the main axis (flex-start, flex-end, center, space-between, space-around), and align-items aligns the items on the cross axis.",
     "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
     [R(r"(main\s+axis).*(flex-direction|direction)", 30, "main axis definition"),
      R(r"cross\s+axis", 20, "cross axis"),
      R(r"justify-content", 25, "role of justify-content"),
      R(r"align-items", 25, "role of align-items")])

# ---------- Lesson 5 — CSS Grid ----------
setq(51, "What is the main difference between CSS Grid and Flexbox?",
     ["Grid lays items out in rows and columns, Flexbox works along a single axis",
      "Flexbox lays items out in rows and columns, Grid works along a single axis",
      "They do exactly the same thing", "Grid only works on images"],
     "Grid lays items out in rows and columns, Flexbox works along a single axis",
     "The lecture says Grid works in rows and columns, while Flexbox lays items out along one axis only.")

setq(52, "What happens to an element's children when you set display: grid on it?",
     ["They all become grid items automatically", "They become inline elements", "They disappear",
      "They become flex items"], "They all become grid items automatically",
     "The first step in using Grid is setting display: grid on the container, and its children become grid items.")

setq(53, "What does the fr unit do in Grid?",
     ["It shares the free space between columns or rows proportionally", "It sets a fixed width in pixels",
      "It sets the number of rows", "It adds space between the items"],
     "It shares the free space between columns or rows proportionally",
     "fr is the fractional unit: it grows and shrinks with the available space after the fixed columns take their share.")

setq(54, "In grid-template-columns: 200px 1fr 200px, how much does the middle column get?",
     ["All the free space left after the two fixed columns", "200px as well", "Nothing",
      "Twice the free space"], "All the free space left after the two fixed columns",
     "The browser gives the whole remaining space to the column declared with 1fr.")

setq(55, "What does repeat(5, 20px 1fr) do?",
     ["It repeats the pattern 20px 1fr five times", "It creates 5 columns each 20px wide",
      "It creates 5 rows only", "It puts 5 items in the row"],
     "It repeats the pattern 20px 1fr five times",
     "The first number is how many times the pattern repeats, and what follows is the pattern itself.")

setq(56, "What is the difference between auto-fill and auto-fit?",
     ["auto-fill creates as many tracks as fit even if they stay empty, auto-fit drops the empty tracks",
      "auto-fit keeps the empty tracks and auto-fill drops them", "They do the same thing",
      "auto-fill only works with rows"],
     "auto-fill creates as many tracks as fit even if they stay empty, auto-fit drops the empty tracks",
     "The lecture draws exactly this line: auto-fit drops empty tracks.")

setq(57, "In Grid, what is the space between two adjacent lines called?",
     ["Grid track", "Grid cell", "Grid area", "Grid line"], "Grid track",
     "A cell is the smallest unit, an area is a group of adjacent cells, and a track is the space between two lines (a column or a row).")

setq(58, "The browser numbers Grid lines starting from 1 at the start of each row or column, and also from -1 at the end.",
     ["True", "False"], "True",
     "That is what lets you address lines from the far end with a negative number.")

setq(59, "The number of sizes you set in grid-template-columns is what decides the number of columns.",
     ["True", "False"], "True",
     "Three sizes means three columns, and the same applies to rows.")

setq(60, "By default Grid items flow into cells by columns.",
     ["True", "False"], "False",
     "By default items flow by rows, not by columns.")

setq(61, "This code should build a two-column layout (200px plus the rest) with a 20px gap, but the columns never appear. Fix it.",
     None,
     "#layout {\n  display: grid;\n  grid-template-columns: 200px 1fr;\n  gap: 20px;\n}",
     "Without display: grid the element is not a grid container, so none of the grid properties apply.",
     [R(r"display\s*:\s*grid", 50, "display: grid"),
      R(r"grid-template-columns\s*:\s*200px\s+1fr", 30, "two columns: 200px and 1fr"),
      R(r"gap\s*:\s*20px", 20, "20px gap")])

setq(62, "Write CSS for a three-column page with CSS Grid: a 200px sidebar, the main content taking the remaining space, a 200px ads column, and a 20px gap.",
     None,
     ".layout {\n  display: grid;\n  grid-template-columns: 200px 1fr 200px;\n  gap: 20px;\n}",
     "fr shares the free space, so 1fr in the middle means the main content takes whatever is left after the two fixed columns.",
     [R(r"display\s*:\s*grid", 35, "uses Grid"),
      R(r"grid-template-columns\s*:[^;]*200px[^;]*", 40, "columns are 200px / 1fr / 200px"),
      R(r"(gap\s*:\s*20px|grid-gap\s*:\s*20px|column-gap\s*:\s*20px)", 25, "20px gap between the columns")])

setq(63, "Explain when to use Flexbox and when to use Grid, and define grid cell, grid area and grid track.",
     None,
     "Flexbox is better when the items line up along one axis (a menu, a row of cards) or when space is distributed in one direction. Grid is better for the whole page layout in rows and columns. A grid cell is the smallest unit where one item sits, a grid area is a rectangle of one or more cells, and a grid track is the space between two grid lines (a row or a column).",
     "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
     [R(r"flexbox.*(axis|one direction|row|menu)", 25, "when to use Flexbox"),
      R(r"grid.*(rows?.*columns|layout)", 25, "when to use Grid"),
      R(r"cell", 15, "definition of grid cell"),
      R(r"area", 20, "definition of grid area"),
      R(r"track", 15, "definition of grid track")])

# ---------- Lesson 6 — JavaScript ----------
setq(64, "Who created JavaScript, and when?",
     ["Brendan Eich in 1995", "James Gosling in 1995", "Brendan Eich in 2005", "ECMA in 1997"],
     "Brendan Eich in 1995",
     "The lecture says JavaScript was created by Brendan Eich in 1995 and became an ECMA standard in 1997.")

setq(65, "Where does JavaScript code go inside an HTML page?",
     ["Between <script> and </script>", "Inside <style>", "Inside <head> with no tag", "Anywhere with no tag"],
     "Between <script> and </script>",
     "The code has to sit between <script> and </script>, whether in the head, in the body, or in an external file.")

setq(66, "Which one is NOT a way to display output in JavaScript according to the lecture?",
     ["print()", "innerHTML", "document.write()", "window.alert()"], "print()",
     "The lecture lists innerHTML, document.write(), window.alert() and console.log().")

setq(67, 'What does document.getElementById("demo") do?',
     ["It returns the element whose id is demo", "It creates a new element with id demo",
      "It deletes the demo element", "It changes the colour of the demo element"],
     "It returns the element whose id is demo",
     "The function reaches the element by its id, and after that you can change its content with innerHTML.")

setq(68, "What extension do external JavaScript files use?",
     [".js", ".javascript", ".jvs", ".txt"], ".js",
     'The file is .js and it is linked with <script src="myScript.js"></script>.')

setq(69, "Why do we put the script at the end of the body?",
     ["Because compiling and loading the script slows down page rendering, so delaying it improves how fast the page shows",
      "Because the script does not run at all in the head",
      "Because the head does not accept scripts",
      "So the script runs after the browser closes"],
     "Because compiling and loading the script slows down page rendering, so delaying it improves how fast the page shows",
     "The lecture states that placing scripts at the end of <body> improves the page rendering speed.")

setq(70, "JavaScript and Java are the same language.",
     ["True", "False"], "False",
     "Despite the name, the two languages are completely different in design and purpose.")

setq(71, "An external JavaScript file cannot contain <script> tags.",
     ["True", "False"], "True",
     "The lecture states: external scripts cannot contain <script> tags.")

setq(72, "JavaScript became an ECMA standard in 1997.",
     ["True", "False"], "True",
     "That is the date the lecture gives.")

setq(73, 'This code should write the result of 5 + 6 into the element whose id is demo, but the page stays empty. Fix it.',
     None,
     '<p id="demo"></p>\n<script>\n  document.getElementById("demo").innerHTML = 5 + 6;\n</script>',
     "JavaScript is case sensitive: getElementById and innerHTML must match exactly, and the id needs quotes.",
     [R(r'getElementById\s*\(\s*["\']demo["\']\s*\)', 45, "correct function name, casing and quoted id"),
      R(r"innerHTML", 30, "innerHTML in the right casing"),
      R(r"=\s*5\s*\+\s*6", 25, "the arithmetic expression kept as it is")])

setq(74, 'Write JavaScript that writes the result of 5 + 6 into the element with id="demo" using innerHTML, then prints the same result to the console.',
     None,
     'document.getElementById("demo").innerHTML = 5 + 6;\nconsole.log(5 + 6);',
     "innerHTML writes inside an existing element, and console.log prints to the developer tools.",
     [R(r'getElementById\s*\(\s*["\']demo["\']\s*\)', 35, "reaches the element by its id"),
      R(r"innerHTML\s*=\s*5\s*\+\s*6", 35, "writes with innerHTML"),
      R(r"console\.log\s*\(", 30, "prints to the console")])

setq(75, "List the ways to display output in JavaScript, and explain the difference between putting the script in the head, in the body, and in an external file.",
     None,
     "The ways to display output are innerHTML to write inside an HTML element, document.write() to write into the page output, window.alert() to show a popup box, and console.log() to print in the developer console. A script in the head runs before the body exists, a script at the end of the body runs after the page content is built, and an external .js file is linked with the src attribute and cannot contain <script> tags.",
     "Graded by keywords; an answer that does not reach the threshold goes to manual review.",
     [R(r"innerHTML", 20, "innerHTML"),
      R(r"document\.write", 20, "document.write()"),
      R(r"alert", 15, "window.alert()"),
      R(r"console\.log", 15, "console.log()"),
      R(r"(head|body).*(script|load|speed)", 15, "where the script goes"),
      R(r"(\.js|src\s*=|external)", 15, "external file")])

json.dump(rows, open(P, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
print("patched 38..75")
