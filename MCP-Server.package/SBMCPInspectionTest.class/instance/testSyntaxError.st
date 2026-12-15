tests
testSyntaxError

	self
		should: [tool inspect: '3 -> (' path: #()]
		raise: Error
		withExceptionDo: [:ex | self assert: (ex messageText includesSubstring: 'SyntaxError')]