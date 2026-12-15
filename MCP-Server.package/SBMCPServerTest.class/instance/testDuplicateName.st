tests - list
testDuplicateName

	| definitions |
	tool name: ['evaluate'].
	definitions := SBMCPServer definitionsFor: {SBMCPEvaluateTool. tool}.
	self assert: #('evaluate' 'SBMCPToolForTest') equals: (definitions collect: [:each | each at: 'name']).
	self assert: ((definitions second at: 'description') includesSubstring: 'already uses')