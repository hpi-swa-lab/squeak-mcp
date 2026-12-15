support
assertRefused: classNames because: aString

	| existing |
	existing := classNames select: [:each | Smalltalk includesKey: each asSymbol].
	self
		should: [(SBMCPClassRemover for: classNames) remove]
		raise: Error
		withExceptionDo: [:ex | self assert: (ex messageText includesSubstring: aString)].
	self assert: (existing allSatisfy: [:each | Smalltalk includesKey: each asSymbol])