terminals
terminalState: aTerminalId
	"Answers nil when no TUI with the plugin runs in that terminal."
	| path state |
	path := self terminalStatePathFor: aTerminalId.
	(FileDirectory default fileExists: path) ifFalse: [^ nil].
	state := [STONJSON fromString: (FileStream readOnlyFileNamed: path do: [:file | file contents])]
		on: Error do: [:error | ^ nil].
	^ (self isFresh: state) ifTrue: [state]