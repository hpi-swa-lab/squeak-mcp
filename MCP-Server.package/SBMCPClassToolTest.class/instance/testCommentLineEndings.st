tests
testCommentLineEndings

	self executeAll: {self entry: 'create' name: 'ZZClassToolA' with: {'comment' -> ('a' , String lf , 'b')}}.
	self assert: 'a' , String cr , 'b' equals: (self classNamed: 'ZZClassToolA') comment asString