running tools
problemWithCalls: calls newSources: sources
	"Answer nil if all can be run after adding the tools in sources."

	calls do: [:each | | name numArgs |
		each isDictionary ifFalse: [^ 'Each entry of toolsToRun must be an object with a name'].
		name := (self from: each get: 'name' ifAbsent: ['']) asString.
		numArgs := (self numArgsOfTool: name newSources: sources) ifNil: [^ 'Unknown custom tool: ' , name].
		(self argumentsOf: each) isArray ifFalse: [^ name , ': arguments must be a list'].
		numArgs = (self argumentsOf: each) size ifFalse: [
			^ '{1} needs {2} argument(s), not {3}' format: {name. numArgs. (self argumentsOf: each) size}]].
	^ nil