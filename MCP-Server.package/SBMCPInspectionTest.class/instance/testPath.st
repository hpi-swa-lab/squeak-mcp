tests
testPath

	self assert: '7' equals: ((tool inspect: '3 -> #(5 7)' path: #('value' '2')) at: 'object').
	self assert: '7' equals: ((tool inspect: '3 -> #(5 7)' path: 'value/2') at: 'object').
	self
		should: [tool inspect: '3 -> 4' path: #('nope')]
		raise: Error
		withExceptionDo: [:ex | self assert: (ex messageText includesSubstring: 'No field ''nope''')]