tests
testAllOrNothing

	self create: 'ZZRemoverA' superclass: Object.
	self assertRefused: #('ZZRemoverA' 'ZZRemoverUnknown') because: 'ZZRemoverUnknown does not exist'