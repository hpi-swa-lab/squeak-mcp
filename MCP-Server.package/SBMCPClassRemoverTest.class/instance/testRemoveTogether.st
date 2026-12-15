tests
testRemoveTogether
	"B inherits from A, and C uses B. Together they can go."

	| names |
	names := #('ZZRemoverA' 'ZZRemoverB' 'ZZRemoverC').
	self create: names second superclass: (self create: names first superclass: Object).
	(self create: names third superclass: Object) compile: 'foo
	^ ZZRemoverB new'.
	(SBMCPClassRemover for: names) remove.
	self assert: (names noneSatisfy: [:each | Smalltalk includesKey: each asSymbol])