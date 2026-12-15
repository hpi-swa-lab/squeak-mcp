running
tearDown

	#('ZZClassToolC' 'ZZClassToolB' 'ZZClassToolA') do: [:each |
		(self classNamed: each) ifNotNil: [:class | class removeFromSystem]].
	SystemOrganization removeCategory: self temporaryCategory.
	super tearDown