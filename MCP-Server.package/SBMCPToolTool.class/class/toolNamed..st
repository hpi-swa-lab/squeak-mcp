available tools
toolNamed: aString
	"Answer nil if there is none. Only query the image if it is not one of my own."

	^ self ownTools
		detect: [:each | (self nameOfTool: each) = aString]
		ifNone: [self projectTools
			detect: [:each | (self nameOfTool: each) = aString]
			ifNone: [nil]]