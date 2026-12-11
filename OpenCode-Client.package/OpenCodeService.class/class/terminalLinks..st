terminals
terminalLinks: aTerminalId
	"The Markdown links the TUI drew, with their screen regions. Nil without a fresh file."
	| path links |
	path := self terminalLinksPathFor: aTerminalId.
	(FileDirectory default fileExists: path) ifFalse: [^ nil].
	links := [STONJSON fromString: (FileStream readOnlyFileNamed: path do: [:file | file contents])]
		on: Error do: [:error | ^ nil].
	^ (self isFresh: links) ifTrue: [links]