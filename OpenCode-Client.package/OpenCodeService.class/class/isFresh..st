terminals
isFresh: aTerminalState
	"The plugin rewrites its file at least every 5 s."
	^ self unixMilliseconds - (aTerminalState at: 'updated' ifAbsent: [0]) < 15000