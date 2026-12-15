tests
testTimeout

	| call response |
	call := self call: 'zzTestLoop' with: #().
	call at: 'timeout' put: 1.
	response := self add: {'zzTestLoop
	"Never end."
	[true] whileTrue: [Processor yield]'} run: {call}.
	self assert: (((self resultsOf: response) first at: 'error') includesSubstring: 'Timeout')