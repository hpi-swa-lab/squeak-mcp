private
printWindow: aSystemWindow on: aStream

	aStream nextPutAll: aSystemWindow label asString; nextPutAll: ' | '; print: aSystemWindow model class; nextPutAll: ' | '; print: aSystemWindow bounds.
	aSystemWindow isActive ifTrue: [aStream nextPutAll: ' | active'].
	aSystemWindow isCollapsed ifTrue: [aStream nextPutAll: ' | collapsed'].
	(aSystemWindow model class includesBehavior: Debugger) ifTrue: [aStream nextPutAll: ' | DEBUGGER'].
	aStream cr