tests
testValues
	"count is only an instance variable, double is a method."

	| report |
	objects := objects first: 1.
	objects first instVarNamed: 'count' put: 5.
	report := self report: #('double' 'count' 'double + 1' 'isNil').
	self assert: (report includesSubstring: 'double: 42').
	self assert: (report includesSubstring: 'count: 5').
	self assert: (report includesSubstring: 'double + 1: 43').
	self assert: (report includesSubstring: 'isNil: false')