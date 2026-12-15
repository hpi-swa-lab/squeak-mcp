running
tearDown

	#('ZZRemoverC' 'ZZRemoverB' 'ZZRemoverA') do: [:each |
		(Smalltalk classNamed: each) ifNotNil: [:class | class removeFromSystem]].
	SystemOrganization removeCategory: 'MCP-Server-Tests-Temporary'.
	super tearDown