tests - project tools
testProjectToolIsGoneWithItsMethod

	| name |
	name := self addProjectTool.
	self class class removeSelector: 'zzTestTwice:' asSymbol.
	self assert: (SBMCPToolTool toolNamed: name) isNil