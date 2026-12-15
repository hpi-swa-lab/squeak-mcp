tests
testRefuseSubclasses

	self create: 'ZZRemoverB' superclass: (self create: 'ZZRemoverA' superclass: Object).
	self assertRefused: #('ZZRemoverA') because: 'subclasses: ZZRemoverB'.
	(SBMCPClassRemover for: #('ZZRemoverB' 'ZZRemoverA')) remove.
	self deny: (Smalltalk includesKey: 'ZZRemoverA' asSymbol)