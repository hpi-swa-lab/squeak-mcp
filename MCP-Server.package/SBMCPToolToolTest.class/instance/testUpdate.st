tests
testUpdate

	| response |
	self add: {'zzTest
	"Old."
	^ 1'} run: #().
	response := self add: {'zzTest
	"New."
	^ 2'} run: {self call: 'zzTest' with: #()}.
	self assert: 2 equals: ((self resultsOf: response) first at: 'result')