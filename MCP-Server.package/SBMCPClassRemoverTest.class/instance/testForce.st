tests
testForce

	| instance |
	instance := (self create: 'ZZRemoverA' superclass: Object) new.
	(SBMCPClassRemover for: #('ZZRemoverA') forced: #('ZZRemoverA')) remove.
	self deny: (Smalltalk includesKey: 'ZZRemoverA' asSymbol).
	self assert: instance notNil.
	self assert: (((SBMCPClassRemover for: #('Morph') forced: #('Morph')) problemWith: 'Morph' asSymbol) includesSubstring: 'belongs to Squeak')