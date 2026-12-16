tests - project tools
testToolWithoutResult

	self class class compile: 'zzTestNothing
	"Do nothing."
	<mcpTool>' classified: 'temporary'.
	self assert: 'done' equals: ((self resultsOf: (self add: #() run: {self call: 'SBMCPToolToolTest class>>zzTestNothing' with: #()})) first at: 'result').
	self assert: 'done' equals: ((self resultsOf: (self add: {'zzTestNothing
	"Do nothing."'} run: {self call: 'zzTestNothing' with: #()})) first at: 'result')