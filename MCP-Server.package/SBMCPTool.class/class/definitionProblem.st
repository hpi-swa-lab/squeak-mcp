converting
definitionProblem
	"Answer what is wrong with my definition, or nil if it can be sent to clients. One invalid definition could make a client reject all tools."

	^ [self problemInDefinition: self asToolDefinition]
		on: self caughtExceptions
		do: [:ex | SBMCPTool new errorMessageOf: ex]