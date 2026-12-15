tests
testListAsJsonString

	self assert: ((self executeAll: '[{"action": "create", "name": "ZZClassToolA", "comment": "A test", "category": "' , self temporaryCategory , '"}]') at: 'success').
	self assert: (self classNamed: 'ZZClassToolA') notNil.
	self assert: (self executeAll: 'nonsense') failsWith: 'must be a list'