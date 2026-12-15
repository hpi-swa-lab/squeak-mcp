accessing
toolsToAddOrUpdateSchema

	^ (self
		parameterNamed: 'toolsToAddOrUpdate'
		type: 'array'
		description: 'Custom tools to add, or to replace if they exist, before any tool is run. Each is the complete Smalltalk source of a method. It must have a comment that says what the tool does and what its arguments are, and should answer (^) its result.')
		at: 'items' put: (Dictionary new at: 'type' put: 'string'; yourself);
		yourself