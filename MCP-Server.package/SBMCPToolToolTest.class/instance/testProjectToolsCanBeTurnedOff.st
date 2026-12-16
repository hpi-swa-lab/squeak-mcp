tests - project tools
testProjectToolsCanBeTurnedOff

	| name before |
	name := self addProjectTool.
	before := SBMCPToolTool offersProjectTools.
	[SBMCPToolTool offersProjectTools: false.
	self assert: SBMCPToolTool projectTools isEmpty.
	self assertRefused: (self add: #() run: {self call: name with: #(1)}) because: 'Unknown'.
	self assert: SBMCPToolTool ownTools notEmpty]
		ensure: [SBMCPToolTool offersProjectTools: before]