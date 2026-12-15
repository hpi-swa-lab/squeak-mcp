printing
printOn: aStream

	| limit |
	limit := self class maxObjects min: instances size.
	aStream nextPutAll: '## '; nextPutAll: class name; nextPutAll: ': '; print: instances size; nextPutAll: ' living instance(s)'.
	self printSubclassCountsOn: aStream.
	aStream cr.
	1 to: limit do: [:index | self printObject: (instances at: index) number: index on: aStream].
	instances size > limit ifTrue: [aStream nextPutAll: '... and '; print: instances size - limit; nextPutAll: ' more'; cr]