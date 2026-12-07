terminals
lastTerminalState: aTerminalId
	"Answers the state even after the TUI is gone, e.g. to resume its session."
	| path |
	path := self terminalStatePathFor: aTerminalId.
	(FileDirectory default fileExists: path) ifFalse: [^ nil].
	^ [STONJSON fromString: (FileStream readOnlyFileNamed: path do: [:file | file contents])]
		on: Error do: [:error | nil]