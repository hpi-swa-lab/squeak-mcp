inspecting
description
	"Answer the object at the end of the path with its fields, as a dictionary."

	| object |
	object := self objectAtPath.
	^ Dictionary new
		at: 'path' put: path;
		at: 'object' put: (self printValue: [object]);
		at: 'class' put: object class name;
		at: 'fields' put: ((self fieldsOf: object) collect: [:each | self describeField: each]) asArray;
		yourself