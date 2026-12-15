private
printMethodsOf: aClass on: aStream

	aClass selectors asArray sort do: [:selector |
		aStream
			nextPutAll: '--- '; nextPutAll: aClass name; nextPutAll: '>>'; nextPutAll: selector;
			nextPutAll: ' {'; nextPutAll: (aClass organization categoryOfElement: selector) asString; nextPut: $}; cr;
			nextPutAll: (aClass sourceCodeAt: selector) asString; cr; cr]