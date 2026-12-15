tests - call
testWarningInTool

	tool execute: [:each | Warning signal: 'careful'].
	self assertCallFailsWith: 'careful'