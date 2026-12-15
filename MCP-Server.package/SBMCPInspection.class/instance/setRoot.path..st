initialization
setRoot: anObject path: aPath

	root := anObject.
	path := (aPath isString ifTrue: [aPath findTokens: '/'] ifFalse: [aPath]) asArray collect: [:each | each asString]