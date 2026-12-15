checking
isPartOfSqueak: aClass
	"Look at the whole category, because some important classes have no methods, e.g. most exceptions."

	^ (SystemOrganization listAtCategoryNamed: aClass category) anySatisfy: [:each |
		(Smalltalk classNamed: each)
			ifNil: [false]
			ifNotNil: [:class | (self hasShippedMethods: class) or: [self hasShippedMethods: class classSide]]]