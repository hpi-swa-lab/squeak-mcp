tests
testSourceTools

	| response source |
	response := self add: #() run: {
		self call: 'sourceOfClasses:' with: #(('SBMCPToolToolTest')).
		self call: 'sourceOfMethods:' with: #(('SBMCPToolToolTest>>setUp' 'SBMCPToolTool class>>parameterNamed:type:description:'))}.
	self assert: (response at: 'success').
	source := (self resultsOf: response) first at: 'result'.
	self assert: (source includesSubstring: 'TestCase subclass: #SBMCPToolToolTest').
	self assert: (source includesSubstring: 'testSourceTools').
	source := (self resultsOf: response) second at: 'result'.
	self assert: (source includesSubstring: 'SBMCPTool class>>parameterNamed:type:description:')