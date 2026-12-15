executing
create: anEntry

	| name superclassName category |
	name := anEntry at: 'name'.
	superclassName := self from: anEntry get: 'superclass' ifAbsent: ['Object'].
	category := self from: anEntry get: 'category' ifAbsent: ['As yet unclassified'].
	((self classNamed: superclassName)
		subclass: name asSymbol
		instanceVariableNames: (self from: anEntry get: 'instanceVariableNames' ifAbsent: [''])
		classVariableNames: (self from: anEntry get: 'classVariableNames' ifAbsent: [''])
		poolDictionaries: (self from: anEntry get: 'poolDictionaries' ifAbsent: [''])
		category: category)
			classComment: (anEntry at: 'comment') withSqueakLineEndings.
	^ self action: 'created' class: name with: {'superclass' -> superclassName. 'category' -> category}