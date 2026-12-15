support
assertListedAsBroken: aString
	"The other tool must still be listed and work."

	| definitions result |
	definitions := SBMCPServer definitionsFor: {tool. SBMCPListCategoriesTool}.
	self assert: #('SBMCPToolForTest' 'list_categories') equals: (definitions collect: [:each | each at: 'name']).
	self assert: ((definitions first at: 'description') beginsWith: 'BROKEN').
	self assert: ((definitions first at: 'description') includesSubstring: aString).
	self assert: ((self call: 'list_categories') at: 'success').
	result := self call: 'SBMCPToolForTest'.
	self deny: (result at: 'success').
	self assert: ((result at: 'error') includesSubstring: aString)