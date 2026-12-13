batch
labelOf: anEntry
	"Class>>selector of a batch entry, for error messages; for add the selector is taken from the source"

	| methodName |
	methodName := self from: anEntry get: 'method' ifAbsent: ''.
	methodName isEmpty ifTrue: [
		methodName := ([Parser new parseSelector: (self from: anEntry get: 'source' ifAbsent: '')] on: Error do: [:ex | nil])
			ifNil: ['?']
			ifNotNil: [:selector | selector asString]].
	^ (self from: anEntry get: 'class' ifAbsent: '?') , '>>' , methodName