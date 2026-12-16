running tools
numArgsOfTool: aName newSources: sources
	"Answer nil if there is no such tool, also not after adding the tools in sources."

	(self isNewTool: aName in: sources) ifTrue: [^ aName numArgs].
	^ (self class toolNamed: aName) ifNotNil: [:method | method numArgs]