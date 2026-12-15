tool registry
definitionsFor: toolClasses

	^ (self registryFor: toolClasses) values asArray collect: [:each |
		each second
			ifNil: [each first asToolDefinition]
			ifNotNil: [:problem | each first asBrokenToolDefinition: problem]]