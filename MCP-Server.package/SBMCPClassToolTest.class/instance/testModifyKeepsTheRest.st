tests
testModifyKeepsTheRest

	| class |
	class := WeakArray weakSubclass: 'ZZClassToolA' asSymbol
		instanceVariableNames: 'x'
		classVariableNames: 'Y'
		poolDictionaries: ''
		category: self temporaryCategory.
	self assert: ((self executeAll: {self entry: 'modify' name: 'ZZClassToolA' with: {'classVariableNames' -> 'Y Z'}}) at: 'success').
	class := self classNamed: 'ZZClassToolA'.
	self assert: class isWeak.
	self assert: #('x') equals: class instVarNames.
	self assert: 2 equals: class classVarNames size