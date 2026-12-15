running tools
run: aCall
	"Answer a dictionary with 'success', and 'result' or 'error' and 'stack', and 'log' if the tool wrote to the Transcript."

	| outcome |
	outcome := SBMCPEvaluateTool new
		runBlock: [self jsonFor: (self perform: (aCall at: 'name') asSymbol withArguments: (self argumentsOf: aCall))]
		seconds: (self integerFrom: aCall get: 'timeout' ifAbsent: [self class defaultTimeout]).
	(outcome includesKey: #value) ifTrue: [outcome at: 'result' put: (outcome removeKey: #value)].
	(outcome at: 'log') isEmpty ifTrue: [outcome removeKey: 'log'].
	^ outcome