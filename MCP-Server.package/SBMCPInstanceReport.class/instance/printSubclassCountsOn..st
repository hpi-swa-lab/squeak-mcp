printing
printSubclassCountsOn: aStream
	"Only if there are instances of subclasses"

	| counts |
	counts := Bag new.
	instances do: [:each | counts add: each class].
	(counts asSet copyWithout: class) ifEmpty: [^ self].
	aStream nextPutAll: ' ('.
	counts sortedCounts
		do: [:each | aStream nextPutAll: each value name; space; print: each key]
		separatedBy: [aStream nextPutAll: ', '].
	aStream nextPut: $)