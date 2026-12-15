converting
problemInDefinition: aDictionary

	| name description schema |
	name := aDictionary at: 'name'.
	(name isString and: [(name size between: 1 and: 64) and: [name allSatisfy: [:each |
		each asciiValue < 128 and: [each isAlphaNumeric or: ['_-' includes: each]]]]])
			ifFalse: [^ 'toolName must answer a string of 1 to 64 letters, digits, _ or -'].
	description := aDictionary at: 'description'.
	(description isString and: [description notEmpty]) ifFalse: [^ 'description must answer a string that is not empty'].
	schema := aDictionary at: 'inputSchema'.
	(schema isDictionary and: [(schema at: 'type' ifAbsent: [nil]) = 'object'])
		ifFalse: [^ 'inputSchema must answer a Dictionary with ''type'' -> ''object'''].
	"Fails if something in the schema cannot be written as JSON."
	aDictionary asJsonString.
	^ nil