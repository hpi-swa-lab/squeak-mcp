tests - call
testHaltInTool

	tool execute: [:each | each halt].
	self assertCallFailsWith: 'Halt'