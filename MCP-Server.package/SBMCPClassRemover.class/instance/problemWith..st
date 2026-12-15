checking
problemWith: aName
	"Answer nil if the class can be deleted. The quick checks come first."

	| class others |
	class := Smalltalk at: aName ifAbsent: [^ 'does not exist'].
	(class isBehavior and: [class isTrait not]) ifFalse: [^ 'is not a class'].
	(self isPartOfSqueak: class) ifTrue: [^ 'is in the category ' , class category , ', which belongs to Squeak itself'].
	(forcedNames includes: aName) ifTrue: [^ nil].
	others := class subclasses reject: [:each | classNames includes: each name].
	others ifNotEmpty: [^ 'has subclasses: ' , (self summaryOf: (others collect: [:each | each name]))].
	class allInstances size in: [:count |
		count > 0 ifTrue: [^ 'has ' , count printString , ' living instance(s)']].
	others := self referencesTo: aName.
	others ifNotEmpty: [^ 'is used in ' , (self summaryOf: others)].
	^ nil