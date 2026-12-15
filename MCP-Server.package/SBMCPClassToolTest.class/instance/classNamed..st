support
classNamed: aString

	^ Smalltalk at: aString asSymbol ifAbsent: [nil]