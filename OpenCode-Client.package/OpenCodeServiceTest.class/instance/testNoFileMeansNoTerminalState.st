tests
testNoFileMeansNoTerminalState
	self assert: (OpenCodeService terminalState: 'test-missing-', UUID new asString) isNil.