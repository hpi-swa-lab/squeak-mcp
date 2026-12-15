tests - list
testAllRealToolsAreHealthy

	SBMCPServer availableTools do: [:each |
		self assert: each definitionProblem isNil description: each name].
	self deny: (SBMCPServer availableTools includes: tool)