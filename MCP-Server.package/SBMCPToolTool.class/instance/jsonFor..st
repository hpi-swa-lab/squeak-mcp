running tools
jsonFor: anObject
	"Pass on what JSON can express. A method without ^ answers me, which would tell nothing."

	anObject == self ifTrue: [^ 'done'].
	anObject isString ifTrue: [^ anObject asString withUnixLineEndings].
	(anObject isNil or: [anObject isInteger or: [anObject == true or: [anObject == false]]]) ifTrue: [^ anObject].
	anObject isArray ifTrue: [^ anObject collect: [:each | self jsonFor: each]].
	anObject isDictionary ifTrue: [| dictionary |
		dictionary := Dictionary new.
		anObject keysAndValuesDo: [:key :value | dictionary at: key asString put: (self jsonFor: value)].
		^ dictionary].
	^ anObject printString withUnixLineEndings