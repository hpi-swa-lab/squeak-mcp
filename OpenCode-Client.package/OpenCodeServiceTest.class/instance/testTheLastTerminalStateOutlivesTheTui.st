tests
testTheLastTerminalStateOutlivesTheTui
	| id path |
	id := 'test-', UUID new asString.
	path := OpenCodeService terminalStatePathFor: id.
	FileDirectory default assureExistenceOfPath: (FileDirectory dirPathFor: path).
	[FileStream forceNewFileNamed: path do: [:file |
		file nextPutAll: '{"sessionID":"ses_1","updated":0}'].
	self assert: (OpenCodeService terminalState: id) isNil.
	self assert: ((OpenCodeService lastTerminalState: id) at: 'sessionID') equals: 'ses_1']
		ensure: [FileDirectory default deleteFileNamed: path].