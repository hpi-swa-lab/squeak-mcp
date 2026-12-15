checking
problems

	Smalltalk garbageCollect.
	^ classNames
		collect: [:each | (self problemWith: each) ifNotNil: [:problem | each , ' ' , problem]]
		thenSelect: [:each | each notNil]