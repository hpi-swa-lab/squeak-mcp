checking
referencesTo: aName
	"Methods outside of the deleted classes that use the class, or its name as a symbol"

	| navigation methods |
	navigation := SystemNavigation default.
	methods := (navigation allCallsOn: (Smalltalk bindingOf: aName)) asSet.
	methods addAll: (navigation allCallsOn: aName).
	^ ((methods reject: [:each | classNames includes: each actualClass theNonMetaClass name])
		collect: [:each | each actualClass name , '>>' , each methodSymbol]) asArray sort