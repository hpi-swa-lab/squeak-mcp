support
assert: aResponse failsWith: aString

	self deny: (aResponse at: 'success').
	self assert: ((aResponse at: 'error') includesSubstring: aString) description: (aResponse at: 'error')