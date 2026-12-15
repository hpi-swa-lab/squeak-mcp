tests
testMistakeChangesNothing

	self
		assert: (self executeAll: {
			self entry: 'create' name: 'ZZClassToolA' with: #().
			self entry: 'create' name: 'ZZClassToolB' with: {'superclass' -> 'ZZClassToolUnknown'}})
		failsWith: 'Nothing was changed. Entry 2: Superclass'.
	self assert: (self classNamed: 'ZZClassToolA') isNil