tests
testMistakeAddsNothing

	| good |
	good := 'zzTest
	"Good."
	^ 1'.
	self assertRefused: (self add: {good. 'zzTestBroken
	"Broken."
	^ (1'} run: #()) because: 'SyntaxError'.
	self assertRefused: (self add: {good} run: {self call: 'zzTest' with: #(1)}) because: 'argument'.
	self assertRefused: (self add: #() run: #()) because: 'Nothing to do'