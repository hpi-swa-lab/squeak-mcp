support
fieldNamed: aString in: aDescription

	^ (aDescription at: 'fields') detect: [:each | (each at: 'name') = aString]