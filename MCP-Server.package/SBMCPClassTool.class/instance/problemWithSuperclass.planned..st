checking
problemWithSuperclass: anEntry planned: planned

	| name |
	name := self from: anEntry get: 'superclass' ifAbsent: [^ nil].
	^ (self exists: name planned: planned) ifFalse: ['Superclass ' , name , ' not found']