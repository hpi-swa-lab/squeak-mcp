available tools
projectTools
	"Answer the tools that other packages offer."

	^ self offersProjectTools
		ifTrue: [self findProjectTools]
		ifFalse: [#()]