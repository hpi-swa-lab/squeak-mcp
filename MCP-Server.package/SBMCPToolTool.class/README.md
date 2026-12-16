I run small custom tools. There are two kinds:

My own tools are the methods in my category 'customTools'. They can be added and removed while the server is running, without a restart or reconnect, also by the client (see #addOrUpdate: and #removeAll:).

Project tools belong to other packages. They are class-side methods with the pragma <mcpTool>, for example

	PowerSqueak class >> open
		"Open a new, empty presentation."
		<mcpTool>

The package does not depend on me: without me, the pragma does nothing. I look for these methods in the image whenever I need them, so they come and go with their package. I only run them; they are changed like any other code. Their names include the class: 'PowerSqueak class>>open'. The preference #offersProjectTools turns them off.

The first comment of a tool tells clients what it does, its arguments come from JSON (strings, numbers, booleans, arrays, dictionaries), and it answers its result: strings, numbers, arrays and dictionaries are passed on as they are, other objects as their printString.

One request can add, run and remove several tools, in this order. Everything is checked before anything is changed or run. If a tool fails, the remaining ones are not run, but the removals still happen.