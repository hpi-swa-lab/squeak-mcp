tests - project tools
testProjectTool

	| name response |
	name := self addProjectTool.
	self assert: (tool availableTools includes: name , ' x - Answer twice x.').
	response := self add: #() run: {self call: name with: #(21)}.
	self assert: (response at: 'success').
	self assert: 42 equals: ((self resultsOf: response) first at: 'result').
	self assertRefused: (self add: #() run: {self call: name with: #()}) because: 'needs 1 argument'