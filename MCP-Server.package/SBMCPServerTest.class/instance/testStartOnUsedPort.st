tests - start
testStartOnUsedPort

	| socket server current |
	current := SBMCPServer current.
	socket := Socket newTCP.
	[socket listenOn: 0 backlogSize: 1.
	server := SBMCPServer on: socket localPort.
	self
		should: [server start]
		raise: Error
		withExceptionDo: [:ex | self assert: (ex messageText includesSubstring: 'already used by another program')].
	self deny: server isRunning.
	self assert: SBMCPServer current == current]
		ensure: [socket destroy]