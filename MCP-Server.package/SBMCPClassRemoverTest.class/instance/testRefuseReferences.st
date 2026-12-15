tests
testRefuseReferences

	| user |
	self create: 'ZZRemoverA' superclass: Object.
	user := (self create: 'ZZRemoverC' superclass: Object) class.
	user compile: 'foo
	^ ZZRemoverA new'.
	self assertRefused: #('ZZRemoverA') because: 'is used in ZZRemoverC class>>foo'.
	user compile: 'foo
	^ Smalltalk at: #ZZRemoverA'.
	self assertRefused: #('ZZRemoverA') because: 'is used in ZZRemoverC class>>foo'