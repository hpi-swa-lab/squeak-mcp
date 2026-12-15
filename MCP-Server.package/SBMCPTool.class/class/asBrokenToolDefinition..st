converting
asBrokenToolDefinition: aProblem
	"List me under my class name, so that people and clients see what is wrong instead of missing me."

	^ Dictionary new
		at: 'name' put: self name asString;
		at: 'description' put: 'BROKEN, do not use: ' , aProblem;
		at: 'inputSchema' put: (Dictionary new
			at: 'type' put: 'object';
			at: 'properties' put: Dictionary new;
			yourself);
		yourself