checking
problemWithModify: anEntry planned: planned

	(self exists: (anEntry at: 'name') planned: planned) ifFalse: [^ 'Class ' , (anEntry at: 'name') , ' not found'].
	((self class definitionKeys , #('comment')) anySatisfy: [:each | anEntry includesKey: each])
		ifFalse: [^ 'No modifications specified for ' , (anEntry at: 'name')].
	^ self problemWithSuperclass: anEntry planned: planned