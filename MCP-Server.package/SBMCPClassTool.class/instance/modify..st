executing
modify: anEntry
	"Only redefine the class if its definition changes. Keep its type, e.g. variable or weak."

	| class modified |
	class := self classNamed: (anEntry at: 'name').
	modified := self class definitionKeys select: [:each | anEntry includesKey: each].
	modified ifNotEmpty: [
		ClassBuilder new
			name: class name
			inEnvironment: class environment
			subclassOf: ((anEntry includesKey: 'superclass')
				ifTrue: [self classNamed: (anEntry at: 'superclass')]
				ifFalse: [class superclass])
			type: class typeOfClass
			instanceVariableNames: (self from: anEntry get: 'instanceVariableNames' ifAbsent: [class instanceVariablesString])
			classVariableNames: (self from: anEntry get: 'classVariableNames' ifAbsent: [class classVariablesString])
			poolDictionaries: (self from: anEntry get: 'poolDictionaries' ifAbsent: [class sharedPoolsString])
			category: (self from: anEntry get: 'category' ifAbsent: [class category])].
	(anEntry includesKey: 'comment') ifTrue: [
		(self classNamed: (anEntry at: 'name')) classComment: (anEntry at: 'comment') withSqueakLineEndings.
		modified := modified , #('comment')].
	^ self action: 'modified' class: (anEntry at: 'name') with: {'modified' -> modified}