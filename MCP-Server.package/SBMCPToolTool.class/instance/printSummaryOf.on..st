private
printSummaryOf: aClass on: aStream

	aStream
		nextPutAll: aClass name; nextPutAll: ' < '; print: aClass superclass;
		nextPutAll: ' ('; print: aClass selectors size; nextPut: $+; print: aClass classSide selectors size; nextPut: $).
	(self startOfCommentOf: aClass) ifNotEmpty: [:comment | aStream nextPutAll: ' - '; nextPutAll: comment].
	aStream cr