support
assertCallFailsWith: aString

	| result |
	result := self call: 'tool_for_test'.
	self deny: (result at: 'success').
	self assert: ((result at: 'error') includesSubstring: aString)