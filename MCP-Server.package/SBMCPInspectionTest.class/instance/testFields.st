tests
testFields

	| description field |
	description := tool inspect: '3 -> #foo' path: #().
	self assert: #Association equals: (description at: 'class').
	field := self fieldNamed: 'value' in: description.
	self assert: '#foo' equals: (field at: 'value').
	self assert: #ByteSymbol equals: (field at: 'class')