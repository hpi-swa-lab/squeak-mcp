running tools
resultOfTool: aName with: arguments
	"A method without ^ answers its receiver, which would tell nothing."

	| method receiver result |
	method := (self class toolNamed: aName) ifNil: [self error: 'The tool does not exist anymore'].
	receiver := (self class isOwnTool: method)
		ifTrue: [self]
		ifFalse: [method methodClass theNonMetaClass].
	result := receiver perform: method selector withArguments: arguments.
	^ result == receiver ifTrue: ['done'] ifFalse: [self jsonFor: result]