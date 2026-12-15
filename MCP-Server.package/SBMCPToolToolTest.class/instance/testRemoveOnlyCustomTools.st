tests
testRemoveOnlyCustomTools
	"A refused removal must not add or run anything either."

	| good |
	good := 'zzTest
	"Good."
	^ 1'.
	#('execute:' 'printString' 'zzTestUnknown') do: [:each |
		self
			assertRefused: (self add: {good} run: {self call: 'zzTest' with: #()} remove: {each})
			because: 'Cannot remove'].
	self assert: (SBMCPToolTool includesSelector: #execute:)