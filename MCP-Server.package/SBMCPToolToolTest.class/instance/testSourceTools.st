tests
testSourceTools

	| response source |
	response := self add: #() run: {
		self call: 'sourceOfClasses:' with: #(('SBMCPToolToolTest')).
		self call: 'sourceOfMethods:' with: #(('SBMCPToolToolTest>>setUp' 'Object>>zzUnknown' 'ZZUnknown>>foo' 'SBMCPToolTool class>>parameterNamed:type:description:'))}.
	self assert: (response at: 'success').
	source := (self resultsOf: response) first at: 'result'.
	self assert: (source includesSubstring: 'TestCase subclass: #SBMCPToolToolTest').
	self assert: (source includesSubstring: 'testSourceTools').
	source := (self resultsOf: response) second at: 'result'.
	self assert: (source includesSubstring: 'NOT FOUND: Object>>zzUnknown').
	self assert: (source includesSubstring: 'NOT FOUND: ZZUnknown>>foo').
	self assert: (source includesSubstring: 'SBMCPTool class>>parameterNamed:type:description:')