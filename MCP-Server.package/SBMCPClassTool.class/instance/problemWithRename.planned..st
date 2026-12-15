checking
problemWithRename: anEntry planned: planned

	| oldName |
	oldName := self from: anEntry get: 'oldName' ifAbsent: [''].
	oldName ifEmpty: [^ 'oldName parameter is required for rename'].
	(self exists: oldName planned: planned) ifFalse: [^ 'Class ' , oldName , ' not found'].
	(self problemWithNewName: (anEntry at: 'name') planned: planned) ifNotNil: [:problem | ^ problem].
	planned at: oldName put: false; at: (anEntry at: 'name') put: true.
	^ nil