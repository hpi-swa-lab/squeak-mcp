preferences
offersProjectTools
	<preference: 'Offer MCP tools of projects'
		category: 'MCP'
		description: 'When enabled, MCP clients can also run class-side methods with the pragma <mcpTool>. The image is searched for them when a client asks for the tools or runs one. When disabled, it is never searched.'
		type: #Boolean>

	^ OffersProjectTools ifNil: [true]