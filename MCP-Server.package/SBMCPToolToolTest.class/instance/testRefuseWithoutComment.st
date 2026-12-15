tests
testRefuseWithoutComment

	self assertRefused: (self add: {'zzTest
	^ 1'} run: #()) because: 'comment'