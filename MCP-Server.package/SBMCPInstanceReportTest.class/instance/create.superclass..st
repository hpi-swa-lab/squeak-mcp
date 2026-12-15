support
create: aName superclass: aClass

	^ aClass subclass: aName asSymbol
		instanceVariableNames: (aClass == Object ifTrue: ['size count'] ifFalse: [''])
		classVariableNames: ''
		poolDictionaries: ''
		category: 'MCP-Server-Tests-Temporary'