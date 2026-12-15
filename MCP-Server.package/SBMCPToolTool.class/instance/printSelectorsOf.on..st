private
printSelectorsOf: aBehavior on: aStream

	aBehavior selectors isEmpty ifTrue: [^ self].
	aStream nextPutAll: aBehavior name; nextPutAll: '>>'; cr.
	aBehavior organization categories do: [:each |
		(aBehavior organization listAtCategoryNamed: each) ifNotEmpty: [:selectors |
			aStream tab; nextPutAll: each; nextPutAll: ': '; nextPutAll: (selectors asArray sort joinSeparatedBy: ' '); cr]]