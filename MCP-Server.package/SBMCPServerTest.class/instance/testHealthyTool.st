tests - list
testHealthyTool

	self assert: tool definitionProblem isNil.
	self assert: 'fine' equals: ((self call: 'tool_for_test') at: 'result')