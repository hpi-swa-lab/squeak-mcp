support
add: sources run: calls

	^ tool execute: (Dictionary new
		at: 'toolsToAddOrUpdate' put: sources;
		at: 'toolsToRun' put: calls;
		yourself)