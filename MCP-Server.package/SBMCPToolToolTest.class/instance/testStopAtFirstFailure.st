tests
testStopAtFirstFailure

	| response results |
	response := self
		add: {'zzTestFail
	"Fail."
	self error: ''oops'''. 'zzTestGood
	"Good."
	^ 1'}
		run: ({'zzTestGood'. 'zzTestFail'. 'zzTestGood'} collect: [:each | self call: each with: #()]).
	results := self resultsOf: response.
	self deny: (response at: 'success').
	self assert: #(true false false) equals: (results collect: [:each | each at: 'success']).
	self assert: ((results second at: 'error') includesSubstring: 'oops').
	self assert: ((results third at: 'error') includesSubstring: 'Not run')