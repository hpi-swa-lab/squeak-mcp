tests
testATerminalStateIsReadWhileTheTuiKeepsWritingIt
	| id path |
	id := 'test-', UUID new asString.
	path := OpenCodeService terminalStatePathFor: id.
	FileDirectory default assureExistenceOfPath: (FileDirectory dirPathFor: path).
	[FileStream forceNewFileNamed: path do: [:file |
		file nextPutAll: '{"route":"session","sessionID":"ses_1","updated":', OpenCodeService unixMilliseconds printString, '}'].
	self assert: ((OpenCodeService terminalState: id) at: 'sessionID') equals: 'ses_1'.
	FileStream forceNewFileNamed: path do: [:file |
		file nextPutAll: '{"route":"session","sessionID":"ses_1","updated":', (OpenCodeService unixMilliseconds - 60000) printString, '}'].
	self assert: (OpenCodeService terminalState: id) isNil]
		ensure: [FileDirectory default deleteFileNamed: path].