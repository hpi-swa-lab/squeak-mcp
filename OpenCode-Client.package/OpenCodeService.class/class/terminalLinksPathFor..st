terminals
terminalLinksPathFor: aTerminalId
	"Written by the TUI plugin in SqueakXR-Tools/opencode-squeak-plugin."
	^ self stateDirectory, FileDirectory slash, 'squeakxr', FileDirectory slash, aTerminalId, '.links.json'