customTools
sourceOfMethods: methodNames
	"Answer the source of several methods. methodNames is a list like 'Browser>>messageIconAt:' or 'Form class>>extent:'. Inherited methods are found too; the answer names the class that implements them."

	^ String streamContents: [:stream |
		methodNames do: [:each | | parts class implementor |
			parts := each findBetweenSubStrs: #('>>').
			class := SBMCPMethodTool new classFor: parts first withBlanksTrimmed.
			implementor := class isString ifFalse: [
				class whichClassIncludesSelector: parts last withBlanksTrimmed asSymbol].
			implementor
				ifNil: [stream nextPutAll: '--- NOT FOUND: '; nextPutAll: each; cr; cr]
				ifNotNil: [stream
					nextPutAll: '--- '; nextPutAll: implementor name; nextPutAll: '>>'; nextPutAll: parts last withBlanksTrimmed; cr;
					nextPutAll: (implementor sourceCodeAt: parts last withBlanksTrimmed asSymbol) asString; cr; cr]]]