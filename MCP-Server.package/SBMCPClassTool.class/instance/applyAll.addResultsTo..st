executing
applyAll: entries addResultsTo: results
	"Deletions come last, because other changes can remove the reasons against them, e.g. a new superclass for a subclass."

	| deletions |
	deletions := entries select: [:each | (each at: 'action') = 'delete'].
	entries do: [:each |
		(each at: 'action') = 'create' ifTrue: [results add: (self create: each)].
		(each at: 'action') = 'modify' ifTrue: [results add: (self modify: each)].
		(each at: 'action') = 'rename' ifTrue: [results add: (self rename: each)]].
	deletions ifNotEmpty: [results addAll: (self delete: deletions)]