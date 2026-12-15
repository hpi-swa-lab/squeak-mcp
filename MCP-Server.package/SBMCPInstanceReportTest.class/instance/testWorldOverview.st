tests
testWorldOverview

	| overview |
	overview := SBMCPToolTool new worldOverview.
	self assert: (overview includesSubstring: Project current name).
	self assert: (overview includesSubstring: 'windows, front to back')