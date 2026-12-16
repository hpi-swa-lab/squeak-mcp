accessing
toolsToRemoveSchema

	^ (self
		parameterNamed: 'toolsToRemove'
		type: 'array'
		description: 'Selectors of custom tools to remove after all tools were run, also if one of them failed. Not for tools that belong to a project. For a tool that is needed only once, add, run and remove it in the same call.')
		at: 'items' put: (Dictionary new at: 'type' put: 'string'; yourself);
		yourself