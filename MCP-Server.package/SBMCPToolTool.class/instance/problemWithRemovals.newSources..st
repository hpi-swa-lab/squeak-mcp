removing tools
problemWithRemovals: names newSources: sources
	"Answer nil if all are custom tools, or will be after adding the tools in sources."

	names do: [:each |
		(self isTool: each availableWith: sources) ifFalse: [^ 'Cannot remove unknown custom tool: ' , each asString]].
	^ nil