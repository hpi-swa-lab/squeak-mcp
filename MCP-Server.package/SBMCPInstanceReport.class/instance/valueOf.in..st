private
valueOf: aMessage in: anObject
	"If there is both a method and an instance variable with this name, use the method."

	| first expression |
	first := (aMessage findTokens: Character separators) first.
	expression := ((anObject class allInstVarNames includes: first)
		and: [(anObject class canUnderstand: first asSymbol) not])
			ifTrue: [aMessage]
			ifFalse: ['self ' , aMessage].
	^ Compiler new
		evaluate: expression
		in: nil
		to: anObject
		notifying: nil
		ifFail: [self error: 'does not compile']
		logged: false