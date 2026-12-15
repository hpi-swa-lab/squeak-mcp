checking
problemWithNewName: aName planned: planned
	"Other globals must not be overwritten either, e.g. Transcript."

	aName first isUppercase ifFalse: [^ 'Class name must start with an uppercase letter'].
	(aName allSatisfy: [:each | each isAlphaNumeric]) ifFalse: [^ 'Class name must contain only alphanumeric characters'].
	(planned at: aName ifAbsent: [Smalltalk includesKey: aName asSymbol])
		ifTrue: [^ aName , ' already exists. Use modify to change a class'].
	^ nil