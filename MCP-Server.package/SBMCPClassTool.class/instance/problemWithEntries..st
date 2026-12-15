checking
problemWithEntries: entries
	"Answer nil if all can be applied. planned knows the names that earlier entries create or rename: name -> exists."

	| planned |
	entries isArray ifFalse: [^ 'classes must be a list'].
	entries isEmpty ifTrue: [^ 'classes is empty'].
	entries size > self class maxBatchSize ifTrue: [^ 'At most ' , self class maxBatchSize printString , ' classes per call'].
	planned := Dictionary new.
	entries doWithIndex: [:each :index |
		(self problemWithEntry: each planned: planned) ifNotNil: [:problem |
			^ entries size = 1
				ifTrue: [problem]
				ifFalse: ['Nothing was changed. Entry ' , index printString , ': ' , problem]]].
	^ nil