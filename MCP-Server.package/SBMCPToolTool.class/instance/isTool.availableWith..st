private
isTool: aName availableWith: sources
	"Is aName a custom tool, or will it be after adding the tools in sources?"

	^ (self class availableTools anySatisfy: [:selector | selector = aName])
		or: [sources anySatisfy: [:each | (self selectorOf: each) = aName]]