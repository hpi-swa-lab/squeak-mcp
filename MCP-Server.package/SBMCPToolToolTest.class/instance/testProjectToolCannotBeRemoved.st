tests - project tools
testProjectToolCannotBeRemoved

	| name |
	name := self addProjectTool.
	self assertRefused: (self add: #() run: #() remove: {name}) because: 'Cannot remove'.
	self assert: (SBMCPToolTool toolNamed: name) notNil