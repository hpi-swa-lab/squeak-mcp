running tools
jsonFor: anObject
	"Pass on what JSON can express. A method without ^ answers me, which would tell nothing."

	anObject == self ifTrue: [^ 'done'].
	anObject isString ifTrue: [^ anObject asString withUnixLineEndings].
	(anObject isNil or: [anObject isInteger or: [anObject == true or: [anObject == false]]]) ifTrue: [^ anObject].
	anObject isArray ifTrue: [^ anObject collect: [:each | self jsonFor: each]].
	^ anObject printString withUnixLineEndings