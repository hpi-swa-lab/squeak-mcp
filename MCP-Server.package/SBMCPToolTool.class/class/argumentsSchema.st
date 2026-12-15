accessing
argumentsSchema

	^ (self
		parameterNamed: 'arguments'
		type: 'array'
		description: 'One value per colon in the name. A tool that takes a list needs a list inside this one, e.g. [["Morph", "Form class"]]. Not needed for tools without arguments.')
		at: 'items' put: Dictionary new;
		yourself