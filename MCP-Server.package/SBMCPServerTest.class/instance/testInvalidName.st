tests - list
testInvalidName

	tool name: ['not valid'].
	self assertListedAsBroken: 'toolName'.
	tool name: [nil].
	self assertListedAsBroken: 'toolName'