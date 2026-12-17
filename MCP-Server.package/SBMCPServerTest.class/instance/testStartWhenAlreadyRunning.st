tests - start
testStartWhenAlreadyRunning
	"Do not disturb the server that may be running: use a server that only claims to run."

	| server message |
	server := SBMCPServer on: 1.
	server instVarNamed: 'server' put: #running.
	[self assert: server start == server]
		on: ProvideAnswerNotification
		do: [:ex | message := ex messageText. ex resume: true].
	self assert: (message includesSubstring: 'already running on port 1')