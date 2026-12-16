support
addProjectTool
	"Add a tool to my own class side. Answer its name."

	self class class compile: 'zzTestTwice: x
	"Answer twice x."
	<mcpTool>

	^ x * 2' classified: 'temporary'.
	^ 'SBMCPToolToolTest class>>zzTestTwice:'