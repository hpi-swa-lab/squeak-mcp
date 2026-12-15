customTools
instancesOf: classNames values: messages
	"Show the living instances of several classes, including subclasses: their number and for up to 20 objects per class the answers to messages. Both are lists, e.g. ['VideoMorph'] and ['state', 'owner', 'bounds extent']; instance variable names work too. With [] as messages it is a check for leftover objects. Collects garbage first. Use pointers to find out what keeps an object alive."

	Smalltalk garbageCollect.
	^ String streamContents: [:stream |
		classNames do: [:each | | class |
			class := SBMCPMethodTool new classFor: each.
			class isString ifTrue: [self error: class].
			stream print: (SBMCPInstanceReport on: class messages: messages); cr]]