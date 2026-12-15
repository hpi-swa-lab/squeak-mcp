tests - list
testInvalidSchema

	tool schema: [tool].
	self assertListedAsBroken: 'inputSchema'.
	tool schema: [Dictionary new at: 'type' put: 'object'; at: 'properties' put: Object new; yourself].
	self assertListedAsBroken: 'jsonWriteOn:'