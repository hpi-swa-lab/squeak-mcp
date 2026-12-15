support
call: aString with: arguments

	^ Dictionary new
		at: 'name' put: aString;
		at: 'arguments' put: arguments;
		yourself