private
printHeaderOf: aClass on: aStream

	aStream nextPutAll: '## '.
	self printSummaryOf: aClass on: aStream.
	aStream
		nextPutAll: 'category: '; nextPutAll: aClass category asString; cr;
		nextPutAll: 'superclasses: '; nextPutAll: ((aClass allSuperclasses collect: [:each | each name]) joinSeparatedBy: ' '); cr.
	aClass subclasses ifNotEmpty: [:subclasses |
		aStream nextPutAll: 'subclasses: '; nextPutAll: ((subclasses collect: [:each | each name]) asArray sort joinSeparatedBy: ' '); cr].
	aClass instVarNames ifNotEmpty: [:names | aStream nextPutAll: 'instance variables: '; nextPutAll: (names joinSeparatedBy: ' '); cr].
	aClass classVarNames ifNotEmpty: [:names | aStream nextPutAll: 'class variables: '; nextPutAll: (names asArray sort joinSeparatedBy: ' '); cr]