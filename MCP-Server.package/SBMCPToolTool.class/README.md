I run small custom tools: the methods in my category 'customTools'. They can be added and removed while the server is running, without a restart or reconnect, also by the client (see #addOrUpdate: and #removeAll:).

A custom tool is a normal method. Its first comment tells clients what it does, its arguments come from JSON (strings, numbers, booleans, arrays, dictionaries), and it answers its result: strings, numbers and arrays are passed on as they are, other objects as their printString.

One request can add, run and remove several tools, in this order. Everything is checked before anything is changed or run. If a tool fails, the remaining ones are not run, but the removals still happen.