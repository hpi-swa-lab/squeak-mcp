support
add: sources run: calls remove: names

	^ tool execute: (Dictionary new
		at: 'toolsToAddOrUpdate' put: sources;
		at: 'toolsToRun' put: calls;
		at: 'toolsToRemove' put: names;
		yourself)