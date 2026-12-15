tests
testContinueWithVariable

	| variable |
	variable := (tool inspect: '3 -> #(5 7)' path: #()) at: 'variable'.
	self assert: '5' equals: ((tool inspect: variable path: #('value' '1')) at: 'object')