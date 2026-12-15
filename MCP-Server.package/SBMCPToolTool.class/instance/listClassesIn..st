customTools
listClassesIn: categoryPatterns
	"List the classes in several class categories, with superclass, number of methods (instance side + class side) and the start of the comment. categoryPatterns is a list; patterns can contain *, for example 'LiveTracker*'."

	^ String streamContents: [:stream |
		(SystemOrganization categories asArray sorted
			select: [:each | categoryPatterns anySatisfy: [:pattern | pattern match: each]])
			do: [:category |
				stream nextPutAll: '## '; nextPutAll: category; cr.
				(SystemOrganization listAtCategoryNamed: category) do: [:each |
					(Smalltalk classNamed: each) ifNotNil: [:class | self printSummaryOf: class on: stream]]]]