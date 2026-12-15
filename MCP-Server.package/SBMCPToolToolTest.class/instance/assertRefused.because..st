support
assertRefused: aResponse because: aString

	self deny: (aResponse at: 'success').
	self assert: ((aResponse at: 'error') includesSubstring: aString).
	self assert: (SBMCPToolTool selectors noneSatisfy: [:each | each beginsWith: 'zzTest'])