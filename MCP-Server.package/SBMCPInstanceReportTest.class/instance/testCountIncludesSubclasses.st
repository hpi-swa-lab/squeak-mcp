tests
testCountIncludesSubclasses

	| report |
	report := self report: #().
	self assert: (report includesSubstring: 'ZZReportA: 2 living instance(s) (').
	self assert: (report includesSubstring: 'ZZReportB 1').
	objects := nil.
	self assert: ((self report: #()) includesSubstring: 'ZZReportA: 0 living')