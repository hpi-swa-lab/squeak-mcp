support
create: aName superclass: aClass

	"My tests use strings, because symbols count as references to the class."

	^ aClass subclass: aName asSymbol
		instanceVariableNames: ''
		classVariableNames: ''
		poolDictionaries: ''
		category: 'MCP-Server-Tests-Temporary'