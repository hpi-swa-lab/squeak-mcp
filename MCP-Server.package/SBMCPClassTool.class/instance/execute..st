executing
execute: arguments

	| batch entries results error |
	batch := self listFrom: arguments get: 'classes'.
	entries := batch ifNil: [{arguments}].
	(self problemWithEntries: entries) ifNotNil: [:problem | ^ self errorResult: problem].
	results := OrderedCollection new.
	self withMCPAuthorInitials: [
		[self applyAll: entries addResultsTo: results]
			on: self class caughtExceptions
			do: [:ex | error := self errorMessageOf: ex]].
	error ifNotNil: [
		^ self errorResult: error , (results
			ifEmpty: ['']
			ifNotEmpty: ['. Already done before that: ' , ((results collect: [:each | (each at: 'action') , ' ' , (each at: 'class')]) joinSeparatedBy: ', ')])].
	^ self successResult: (batch
		ifNil: [results first]
		ifNotNil: [Dictionary new at: 'classes' put: results asArray; yourself])