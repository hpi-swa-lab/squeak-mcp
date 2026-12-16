removing tools
problemWithRemovals: names newSources: sources
	"Answer nil if all are my own tools, or will be after adding the tools in sources. Project tools belong to other packages."

	names do: [:each |
		((self isOwnTool: each) or: [self isNewTool: each in: sources]) ifFalse: [^ 'Cannot remove unknown custom tool: ' , each asString]].
	^ nil