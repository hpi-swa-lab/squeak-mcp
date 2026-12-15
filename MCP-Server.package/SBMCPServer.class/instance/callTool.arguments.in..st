mcp-protocol
callTool: toolName arguments: arguments in: aRegistry
	"Answer the content items. Whatever happens in the tool, the client gets an answer."

	| entry tool result |
	entry := aRegistry at: toolName.
	result := entry second
		ifNotNil: [:problem | SBMCPTool new errorResult: toolName , ' is broken: ' , problem]
		ifNil: [
			[tool := entry first new.
			self checkResult: (tool execute: arguments) of: toolName]
				on: SBMCPTool caughtExceptions
				do: [:ex | SBMCPTool new errorResultFor: ex]].

	[MCPToolLogger current logTool: toolName arguments: arguments result: result]
		on: Error do: [:ex | "ignore logging errors"].

	^ [(tool ifNil: [SBMCPTool new]) contentFor: result]
		on: SBMCPTool caughtExceptions
		do: [:ex | SBMCPTool new contentFor: (SBMCPTool new errorResult:
			'The result of ' , toolName , ' cannot be sent: ' , (SBMCPTool new errorMessageOf: ex))]