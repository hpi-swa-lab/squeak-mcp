checking
problemWithEntry: anEntry planned: planned

	| action name |
	anEntry isDictionary ifFalse: [^ 'must be an object with action and name'].
	action := self from: anEntry get: 'action' ifAbsent: [''].
	(self class actions includes: action) ifFalse: [^ 'action must be create, modify, rename or delete, not "' , action asString , '"'].
	name := self from: anEntry get: 'name' ifAbsent: [''].
	(name isString and: [name notEmpty]) ifFalse: [^ 'name parameter is required'].
	action = 'create' ifTrue: [^ self problemWithCreate: anEntry planned: planned].
	action = 'modify' ifTrue: [^ self problemWithModify: anEntry planned: planned].
	action = 'rename' ifTrue: [^ self problemWithRename: anEntry planned: planned].
	^ (self exists: name planned: planned) ifFalse: ['Class ' , name , ' not found']