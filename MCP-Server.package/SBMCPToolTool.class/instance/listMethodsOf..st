customTools
listMethodsOf: classNames
	"List the selectors of several classes by method category, with superclasses, subclasses and variables. classNames is a list: 'Morph' for both sides, 'Morph class' for the class side only. Use sourceOfClasses: or sourceOfMethods: for the code."

	^ String streamContents: [:stream |
		classNames do: [:each | | class |
			class := SBMCPMethodTool new classFor: each.
			class isString ifTrue: [self error: class].
			class isMeta ifFalse: [self printHeaderOf: class on: stream. self printSelectorsOf: class on: stream].
			self printSelectorsOf: class theMetaClass on: stream.
			stream cr]]