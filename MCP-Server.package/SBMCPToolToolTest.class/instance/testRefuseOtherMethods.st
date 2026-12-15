tests
testRefuseOtherMethods

	| original |
	original := SBMCPToolTool >> #execute:.
	self assertRefused: (self add: {'execute: x
	"Bad."
	^ 1'} run: #()) because: 'already used'.
	self assert: SBMCPToolTool >> #execute: == original.
	self assertRefused: (self add: #() run: {self call: 'halt' with: #()}) because: 'Unknown'