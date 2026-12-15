adding tools
problemWithSource: aSource
	"A custom tool must not override how I work myself, or anything that I inherit."

	| selector |
	selector := (self selectorOf: aSource) ifNil: [^ 'the source has no valid method header'].
	((self class canUnderstand: selector) and: [(self class availableTools includes: selector) not])
		ifTrue: [^ 'this name is already used by a method that is not a custom tool'].
	(SBMCPMethodTool new syntaxErrorOf: aSource in: self class) ifNotNil: [:error | ^ error].
	(self class commentIn: aSource) ifEmpty: [^ 'a comment that says what the tool does is required'].
	^ nil