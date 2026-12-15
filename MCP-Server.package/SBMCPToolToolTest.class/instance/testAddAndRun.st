tests
testAddAndRun

	| response |
	response := self
		add: {'zzTestAdd: a to: b
	"Add numbers."
	^ a + b'}
		run: {self call: 'zzTestAdd:to:' with: #(3 4). self call: 'zzTestAdd:to:' with: #(1 1)}.
	self assert: (response at: 'success').
	self assert: #(7 2) equals: ((self resultsOf: response) collect: [:each | each at: 'result']).
	self assert: (SBMCPToolTool description includesSubstring: 'zzTestAdd: a to: b - Add numbers.')