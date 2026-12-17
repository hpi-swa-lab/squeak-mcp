terminals
terminalState: aTerminalId
	"Answers nil when no TUI with the plugin runs in that terminal."
	^ (self lastTerminalState: aTerminalId) ifNotNil: [:state |
		(self isFresh: state) ifTrue: [state]]