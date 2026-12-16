available tools
nameOfTool: aMethod
	"Include the class for project tools, because different projects can use the same selector."

	^ (self isOwnTool: aMethod)
		ifTrue: [aMethod selector asString]
		ifFalse: [aMethod methodClass name , '>>' , aMethod selector]