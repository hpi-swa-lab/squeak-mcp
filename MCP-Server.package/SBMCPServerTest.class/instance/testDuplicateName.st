tests - list
testDuplicateName

	| definitions |
	tool name: ['list_categories'].
	definitions := SBMCPServer definitionsFor: {SBMCPListCategoriesTool. tool}.
	self assert: #('list_categories' 'SBMCPToolForTest') equals: (definitions collect: [:each | each at: 'name']).
	self assert: ((definitions second at: 'description') includesSubstring: 'already uses')