tests
testListTools

	| response results |
	response := self add: #() run: {
		self call: 'listCategories:' with: #('MCP-Server*').
		self call: 'listClassesIn:' with: #(('MCP-Server')).
		self call: 'listMethodsOf:' with: #(('SBMCPToolTool' 'SBMCPTool class'))}.
	self assert: (response at: 'success').
	results := (self resultsOf: response) collect: [:each | each at: 'result'].
	self assert: (results first includesSubstring: 'MCP-Server-Tests (').
	self assert: (results second includesSubstring: 'SBMCPToolTool < SBMCPTool (').
	self assert: (results third includesSubstring: 'executing: execute:').
	self assert: (results third includesSubstring: 'SBMCPTool class>>')