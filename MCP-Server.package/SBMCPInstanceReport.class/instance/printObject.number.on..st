printing
printObject: anObject number: anInteger on: aStream

	aStream print: anInteger; nextPutAll: '. '; nextPutAll: (self printValue: [anObject]); cr.
	messages do: [:each |
		aStream
			tab; nextPutAll: each; nextPutAll: ': ';
			nextPutAll: (self printValue: [self valueOf: each in: anObject]); cr]