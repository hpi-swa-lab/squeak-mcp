tests
testFailingValuesDoNotAffectOthers

	| report |
	objects := objects first: 1.
	report := self report: #('fail' 'stop' 'zzUnknown' 'foo: (' 'double').
	self assert: (report includesSubstring: 'fail: <Error: oops>').
	self assert: (report includesSubstring: 'stop: <Halt').
	self assert: (report includesSubstring: 'zzUnknown: <').
	self assert: (report includesSubstring: 'foo: (: <').
	self assert: (report includesSubstring: 'double: 42')