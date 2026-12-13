batch
syntaxErrorOf: aSource in: aClass
	"nil if aSource compiles in aClass, else the error; nothing is installed"

	^ [aClass newCompiler compile: aSource in: aClass notifying: nil ifFail: [^ 'does not compile'].
		nil]
			on: SyntaxErrorNotification do: [:ex | self syntaxErrorMessage: ex in: aSource]
			on: Error do: [:ex | self errorMessageOf: ex]