tests - call
testErrorInTool

	tool execute: [:each | each error: 'oops'].
	self assertCallFailsWith: 'oops'.
	self assert: (((self call: 'tool_for_test') at: 'stack') includesSubstring: 'execute:')