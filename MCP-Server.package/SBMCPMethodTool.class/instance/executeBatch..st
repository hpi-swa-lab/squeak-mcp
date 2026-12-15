batch
executeBatch: someEntries
	"All or nothing: every entry is checked first (see #plan:planned:), then all are applied in order. If one fails, nothing changes and the error names it."

	| planned changes error |
	someEntries isArray ifFalse: [^ self errorResult: 'methods must be a list'].
	someEntries isEmpty ifTrue: [^ self errorResult: 'methods is empty'].
	someEntries size > self class maxBatchSize ifTrue: [
		^ self errorResult: 'At most ' , self class maxBatchSize printString , ' methods per call'].
	planned := Dictionary new.
	changes := OrderedCollection new.
	someEntries doWithIndex: [:each :index | | change |
		change := self plan: each planned: planned.
		change isString ifTrue: [
			^ self errorResult: 'Nothing was changed. Entry ' , index printString
				, ' (' , (self labelOf: each) , '): ' , change].
		changes add: change].
	error := nil.
	self withMCPAuthorInitials: [
		[changes do: [:each |
			(each at: 'action') = 'deleted'
				ifTrue: [(each at: #theClass) removeSelector: (each at: 'method') asSymbol]
				ifFalse: [(each at: #theClass) compile: (each at: #source) classified: (each at: 'category')]]]
			on: Error do: [:ex | error := self errorMessageOf: ex]].
	error ifNotNil: [^ self errorResult: 'Applying the checked changes failed: ' , error].
	^ self successResult: (Dictionary new
		at: 'methods' put: (changes collect: [:each |
			Dictionary new
				at: 'action' put: (each at: 'action');
				at: 'class' put: (each at: 'class');
				at: 'method' put: (each at: 'method');
				yourself]) asArray;
		yourself)