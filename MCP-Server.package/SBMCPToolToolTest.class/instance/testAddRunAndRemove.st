tests
testAddRunAndRemove

	| response |
	response := self
		add: {'zzTest
	"Used once."
	^ 1'}
		run: {self call: 'zzTest' with: #()}
		remove: #('zzTest').
	self assert: (response at: 'success').
	self assert: 1 equals: ((self resultsOf: response) first at: 'result').
	self deny: (SBMCPToolTool includesSelector: #zzTest)