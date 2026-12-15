private
valueOf: expression

	expression isEmptyOrNil ifTrue: [self error: 'The expression is empty'].
	^ [SBMCPEvaluateTool new evaluate: expression]
		on: SyntaxErrorNotification
		do: [:ex | self error: (self syntaxErrorMessage: ex in: expression)]