checking
problemWithCreate: anEntry planned: planned

	(self problemWithNewName: (anEntry at: 'name') planned: planned) ifNotNil: [:problem | ^ problem].
	(self from: anEntry get: 'comment' ifAbsent: ['']) ifEmpty: [^ 'comment parameter is required for create'].
	(self problemWithSuperclass: anEntry planned: planned) ifNotNil: [:problem | ^ problem].
	planned at: (anEntry at: 'name') put: true.
	^ nil