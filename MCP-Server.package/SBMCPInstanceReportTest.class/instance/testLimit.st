tests
testLimit

	objects := (1 to: 25) collect: [:each | (Smalltalk classNamed: 'ZZReportA') new].
	self assert: ((self report: #()) includesSubstring: '... and 5 more')