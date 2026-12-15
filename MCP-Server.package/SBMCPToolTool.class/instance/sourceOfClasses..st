customTools
sourceOfClasses: classNames
	"Answer definition, comment and all methods of several classes. classNames is a list: 'Morph' for both sides, 'Morph class' for the class side only."

	^ String streamContents: [:stream |
		classNames do: [:each | | class |
			class := SBMCPMethodTool new classFor: each.
			class isString ifTrue: [self error: class].
			stream nextPutAll: class definition; cr; nextPut: $"; nextPutAll: class theNonMetaClass comment asString; nextPut: $"; cr; cr.
			self printMethodsOf: class on: stream.
			class isMeta ifFalse: [self printMethodsOf: class theMetaClass on: stream]]]