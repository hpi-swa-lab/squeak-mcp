private
summaryOf: someStrings

	| limit |
	limit := 10.
	^ ((someStrings asArray first: (limit min: someStrings size)) joinSeparatedBy: ', ')
		, (someStrings size > limit
			ifTrue: [' and ' , (someStrings size - limit) printString , ' more']
			ifFalse: [''])