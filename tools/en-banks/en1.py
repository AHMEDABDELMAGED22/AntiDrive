import json
P = "/tmp/web-bank-en.json"
src = json.load(open("/tmp/web-bank.json", encoding="utf-8"))
rows = [dict(r) for r in src]

def setq(i, question=None, options=None, answer=None, explanation=None, rubric=None, code=None):
    r = rows[i]
    if question is not None: r["question"] = question
    if options is not None: r["options"] = options
    if answer is not None: r["answer"] = answer
    if explanation is not None: r["explanation"] = explanation
    if rubric is not None: r["rubric"] = rubric
    if code is not None: r["code_snippet"] = code

TF = ["True", "False"]

# ---------- Lesson 1 ----------
setq(0, "A web application is typically built as which kind of system?",
     ["3-tier: client-server-database", "2-tier: client and server only",
      "4-tier: client-server-database-network", "Single tier (standalone)"],
     "3-tier: client-server-database",
     "The lecture describes a webapp as a 3-tier client-server-database application running over the Internet.")
setq(1, "Which one of these is written as a server-side program according to the lecture?",
     ["PHP", "JavaScript", "HTML", "CSS"], "PHP",
     "Server-side programs include Java Servlet/JSP, ASP, PHP, Perl and Python; JavaScript, HTML and CSS run in the browser.")
setq(2, "Which tag is used to create a link to another document?",
     ['<a href="url">Text</a>', '<link src="url">', '<href>url</href>', '<url>Text</url>'],
     '<a href="url">Text</a>',
     "The anchor tag <a> creates hyperlinks and its href attribute holds the target address.")
setq(3, "In the <img> tag, what does the alt attribute do?",
     ["Shows alternative text when the image cannot be displayed", "Sets the image file path",
      "Sets the image width in pixels", "Turns the image into a link"],
     "Shows alternative text when the image cannot be displayed",
     "alt is the alternative text shown when the browser cannot render the image.")
setq(4, "Which of these tags is standalone (no closing tag)?",
     ["<br>", "<b>", "<p>", "<h1>"], "<br>",
     "<br> is an empty element; the others need closing tags.")
setq(5, "Where is the <title> tag written?",
     ["Inside <head>", "Inside <body>", "Before <html>", "Inside <footer>"], "Inside <head>",
     "The document title belongs in the head section.")
setq(6, "Which one is NOT a client-side scripting language mentioned in the lecture?",
     ["Perl", "JavaScript", "VBScript", "Flash"], "Perl",
     "Perl runs on the server; JavaScript, VBScript and Flash run in the browser.")
setq(7, "The tags themselves (like <p>) are not shown to the user in the rendered page.", TF, "True",
     "Tags are markup; the browser renders their effect, not the tag text.")
setq(8, "The <h6> tag produces the largest heading on the page.", TF, "False",
     "<h1> is the largest heading and <h6> the smallest.")
setq(9, "HTML controls the look and formatting of the page, while CSS describes its content and structure.", TF, "False",
     "It is the opposite: HTML describes content and structure, CSS controls presentation.")
setq(10, "Write a complete HTML page with an <h1> heading \"My First Heading\" and a <p> paragraph \"My first paragraph.\"",
     answer='''<!DOCTYPE html>
<html>
<head>
  <title>My Page</title>
</head>
<body>
  <h1>My First Heading</h1>
  <p>My first paragraph.</p>
</body>
</html>''',
     rubric=[
         {"check": "<!DOCTYPE\\s+html", "weight": 15, "label": "DOCTYPE present"},
         {"check": "<html[^>]*>.*</html>", "weight": 10, "label": "html element"},
         {"check": "<title>[^<]*</title>", "weight": 15, "label": "title present"},
         {"check": "<h1>\\s*My First Heading\\s*</h1>", "weight": 25, "label": "h1 with the required text"},
         {"check": "<p>\\s*My first paragraph\\.?\\s*</p>", "weight": 25, "label": "paragraph with the required text"},
         {"check": "</body>", "weight": 10, "label": "page closed correctly"},
     ],
     explanation="DOCTYPE, html, head/title and body with the heading and paragraph as required.")
setq(11, "This markup has three tag mistakes: the h1 is not closed, the paragraph is not closed, and the link has no address. Fix it.",
     answer='''<h1>Welcome</h1>
<p>Hello</p>
<a href="https://example.com">Click</a>''',
     code='''<h1>Welcome
<p>Hello
<a>Click</a>''',
     rubric=[
         {"check": "<h1>[^<]*</h1>", "weight": 30, "label": "h1 closed with </h1>"},
         {"check": "<p>[^<]*</p>", "weight": 30, "label": "paragraph closed with </p>"},
         {"check": "href\\s*=\\s*\"[^\"]+\"", "weight": 40, "label": "link has an href"},
     ],
     explanation="Every non-empty element needs a closing tag, and a link needs href.")
setq(12, "Explain the role of the client and the role of the server in the client-server model, and what each one does.",
     answer="The client (the browser) prepares the request in a form the server understands and sends it, then receives the response and displays it to the user. The server receives the request, processes it (runs the server-side program, queries the database), and sends the data or the generated page back to the client.",
     rubric=[
         {"check": "(client|browser).*(send|request)", "weight": 30, "label": "client sends the request"},
         {"check": "(client|browser).*(display|render|show)", "weight": 25, "label": "client displays the response"},
         {"check": "server.*(process|handle)", "weight": 25, "label": "server processes the request"},
         {"check": "server.*(respond|response|data)", "weight": 20, "label": "server sends the response"},
     ],
     explanation="Graded on the four key ideas: request from the client, processing on the server, response back, display in the browser.")

# ---------- Lesson 2 ----------
setq(13, "Which way of adding CSS to a page is the recommended one?",
     ["An external style sheet in its own .css file linked with <link>", "Inline style inside the tag itself",
      "Internal style in a <style> block in the head", "Putting CSS inside <body>"],
     "An external style sheet in its own .css file linked with <link>",
     "External style sheets are reusable across pages and cached by the browser, so the lecture recommends them.")
setq(14, "In a CSS rule such as p { color: red; }, what is the part that selects the element called?",
     ["Selector", "Property", "Value", "Declaration"], "Selector",
     "The selector picks the elements; property and value form the declaration.")
setq(15, "A <div> has width: 320px; padding: 10px; border: 5px solid gray; margin: 0; what is its total width?",
     ["320px", "330px", "350px", "360px"], "350px",
     "Total width = content 320 + padding 10 on each side + border 5 on each side = 350px.")
setq(16, "What is the order of the CSS box model from the inside out?",
     ["content, padding, border, margin", "content, border, padding, margin",
      "margin, border, padding, content", "padding, content, margin, border"],
     "content, padding, border, margin",
     "The box model goes content then padding then border then margin.")
setq(17, "In font units, what does 1em mean?",
     ["The current font size of the element", "1/72 of an inch", "One screen pixel", "1% of the screen width"],
     "The current font size of the element",
     "em is relative to the element's current font size, so it scales with the text.")
setq(18, "How do you link an external CSS file named mystyle.css to an HTML page?",
     ['<link rel="stylesheet" type="text/css" href="mystyle.css"> inside <head>',
      '<style src="mystyle.css"> inside <body>', '<css href="mystyle.css"> inside <head>',
      '@import "mystyle.css"; inside <body>'],
     '<link rel="stylesheet" type="text/css" href="mystyle.css"> inside <head>',
     "The link element in the head is the standard way to attach an external style sheet.")
setq(19, "What is the correct CSS comment syntax?",
     ["/* comment */", "// comment", "<!-- comment -->", "# comment"], "/* comment */",
     "CSS comments are written between /* and */.")
setq(20, "Inline styles are the recommended approach in the lecture.", TF, "False",
     "Inline styles are discouraged; external style sheets are recommended.")
setq(21, "The @import rule must be the first line of the file.", TF, "True",
     "@import has to come before any other rule in the style sheet.")
setq(22, "The pt unit equals 1/72 of an inch and the px unit equals one screen pixel.", TF, "True",
     "pt is a print-oriented unit (1/72 inch) and px is a screen pixel.")
setq(23, "This CSS rule does not work: the colon after color is missing and the last declaration has no semicolon. Fix it.",
     answer='''h1 {
  color: red;
  font-family: arial;
}''',
     code='''h1 {
  color red
  font-family: arial
}''',
     rubric=[
         {"check": "color\\s*:\\s*red\\s*;", "weight": 40, "label": "color has colon and semicolon"},
         {"check": "font-family\\s*:\\s*arial\\s*;", "weight": 40, "label": "font-family has colon and semicolon"},
         {"check": "\\{.*\\}", "weight": 20, "label": "braces balanced"},
     ],
     explanation="Every declaration needs property: value; and the rule needs its braces.")
setq(24, "Write one CSS rule that makes every <h1>, <h2> and <h3> use the verdana font (fallback arial), color #9933FF and centered text.",
     answer='''h1, h2, h3 {
  font-family: verdana, arial, sans-serif;
  color: #9933FF;
  text-align: center;
}''',
     rubric=[
         {"check": "h1\\s*,\\s*h2\\s*,\\s*h3", "weight": 30, "label": "three selectors grouped"},
         {"check": "font-family\\s*:\\s*verdana", "weight": 25, "label": "verdana font"},
         {"check": "color\\s*:\\s*#9933FF", "weight": 25, "label": "color #9933FF"},
         {"check": "text-align\\s*:\\s*center", "weight": 20, "label": "centered text"},
     ],
     explanation="Group the selectors with commas, then set font-family, color and text-align.")
setq(25, "Compare the three ways of adding CSS to a page (external, internal, inline) and say when each one is used.",
     answer="An external style sheet lives in its own .css file linked with <link> in the head; it is the recommended way because one file styles every page, is cached, and keeps content separate from presentation. An internal style sheet sits in a <style> block in the head and is useful for a single page. Inline styles use the style attribute on one element; they are hard to maintain and override the cascade, so the lecture advises against them.",
     rubric=[
         {"check": "external.*(\\.css|link)", "weight": 30, "label": "external .css file with link"},
         {"check": "internal.*<style>", "weight": 25, "label": "internal in a style block"},
         {"check": "inline.*style\\s*=", "weight": 25, "label": "inline with the style attribute"},
         {"check": "(recommend|avoid|not recommended)", "weight": 20, "label": "recommendation stated"},
     ],
     explanation="Graded on describing all three ways and stating the recommendation.")

# ---------- Lesson 3 ----------
setq(26, "Which value hides an element but keeps its space in the layout?",
     ["visibility: hidden", "display: none", "opacity: 0", "position: static"], "visibility: hidden",
     "visibility: hidden hides the element but leaves its box in the flow; display: none removes it.")
setq(27, "What are the four possible values of the float property?",
     ["left, right, none, inherit", "left, right, top, bottom", "block, inline, none, inherit",
      "start, end, center, justify"],
     "left, right, none, inherit", "float accepts left, right, none and inherit.")
setq(28, "An element with position: fixed is positioned relative to what?",
     ["The viewport", "The nearest positioned ancestor", "Its normal place in the flow", "The body element"],
     "The viewport", "fixed positions the element against the viewport, so it stays put while scrolling.")
setq(29, "position: absolute positions an element relative to what?",
     ["The nearest ancestor whose position is not static, otherwise the body",
      "The viewport always", "Its normal place in the flow", "The next element in the HTML"],
     "The nearest ancestor whose position is not static, otherwise the body",
     "absolute is relative to the closest positioned ancestor.")
setq(30, "Which of these is an inline element?",
     ["<span>", "<div>", "<p>", "<section>"], "<span>",
     "span is inline; div, p and section are block elements.")
setq(31, "Why does the lecture use li { display: inline; }?",
     ["To build a horizontal menu instead of stacking the list items",
      "To hide the list items", "To enlarge the font", "To build a table"],
     "To build a horizontal menu instead of stacking the list items",
     "Changing the list items to inline puts them on one line, which makes a horizontal menu.")
setq(32, "display: none hides the element and the page is laid out as if the element did not exist.", TF, "True",
     "The element is removed from the layout, unlike visibility: hidden.")
setq(33, "The top, left, right and bottom properties work without setting position first.", TF, "False",
     "Offset properties only take effect on a positioned element.")
setq(34, "If an inline element is given display: block, it may contain other block elements.", TF, "False",
     "Changing display does not change the element's content model in HTML.")
setq(35, "The header should stay fixed at the top of the screen while scrolling, but it scrolls away with the page. Fix the CSS.",
     answer='''.site-header {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  z-index: 10;
}''',
     code='''.site-header {
  position: static;
  top: 0;
  width: 100%;
}''',
     rubric=[
         {"check": "position\\s*:\\s*fixed", "weight": 50, "label": "position: fixed"},
         {"check": "top\\s*:\\s*0", "weight": 20, "label": "top: 0"},
         {"check": "width\\s*:\\s*100%", "weight": 15, "label": "full width"},
         {"check": "z-index", "weight": 15, "label": "z-index above the content"},
     ],
     explanation="fixed against the viewport keeps the header in place while the page scrolls.")
setq(36, "Write CSS that places an element with class \"topleft\" 30px from the left and 25px from the top of its container.",
     answer='''.topleft {
  position: absolute;
  left: 30px;
  top: 25px;
}''',
     rubric=[
         {"check": "position\\s*:\\s*absolute", "weight": 45, "label": "position: absolute"},
         {"check": "left\\s*:\\s*30px", "weight": 30, "label": "left: 30px"},
         {"check": "top\\s*:\\s*25px", "weight": 25, "label": "top: 25px"},
     ],
     explanation="absolute positioning with left and top offsets inside a positioned container.")
setq(37, "Explain the difference between static, relative, absolute and fixed positioning.",
     answer="static is the default: the element follows the normal flow and offsets are ignored. relative keeps the element in the flow but shifts it from its normal position using top/left/right/bottom. absolute takes the element out of the flow and positions it against the nearest positioned ancestor (or the body). fixed also takes it out of the flow but positions it against the viewport, so it does not move when the page scrolls.",
     rubric=[
         {"check": "static.*(default|normal flow)", "weight": 20, "label": "static is the default"},
         {"check": "relative.*(normal position|its place)", "weight": 25, "label": "relative to its normal position"},
         {"check": "absolute.*(positioned ancestor|ancestor)", "weight": 30, "label": "absolute to the positioned ancestor"},
         {"check": "fixed.*(viewport|screen)", "weight": 25, "label": "fixed to the viewport"},
     ],
     explanation="Graded on the four behaviours and their reference points.")

json.dump(rows, open(P, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
import re
left = [i for i, r in enumerate(rows) if re.search(r"[\u0600-\u06FF]", json.dumps(r, ensure_ascii=False))]
print("rows", len(rows), "rows still containing Arabic:", len(left), left[:10])
