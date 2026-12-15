tests
testRefusedDeletionReportsOtherChanges

	self
		assert: (self executeAll: {
			self entry: 'create' name: 'ZZClassToolA' with: #().
			self entry: 'delete' name: 'Morph' with: #()})
		failsWith: 'Already done before that: created ZZClassToolA'.
	self assert: (self classNamed: 'Morph') == Morph