tests
testRefuseInstances

	| instance |
	instance := (self create: 'ZZRemoverA' superclass: Object) new.
	self assertRefused: #('ZZRemoverA') because: '1 living instance'.
	self assert: instance notNil