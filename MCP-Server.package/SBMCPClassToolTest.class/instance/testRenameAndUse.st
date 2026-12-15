tests
testRenameAndUse

	self executeAll: {self entry: 'create' name: 'ZZClassToolA' with: #()}.
	self assert: ((self executeAll: {
		self entry: 'rename' name: 'ZZClassToolC' with: {'oldName' -> 'ZZClassToolA'}.
		self entry: 'create' name: 'ZZClassToolB' with: {'superclass' -> 'ZZClassToolC'}}) at: 'success').
	self assert: (self classNamed: 'ZZClassToolA') isNil.
	self assert: 'ZZClassToolC' equals: (self classNamed: 'ZZClassToolB') superclass name asString