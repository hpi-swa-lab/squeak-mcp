tests
testSingle

	| response |
	response := SBMCPClassTool new execute: (self entry: 'create' name: 'ZZClassToolA' with: #()).
	self assert: 'created' equals: ((response at: 'result') at: 'action').
	self assert: (self classNamed: 'ZZClassToolA') notNil