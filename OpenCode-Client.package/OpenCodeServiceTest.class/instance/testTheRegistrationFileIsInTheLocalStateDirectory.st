tests
testTheRegistrationFileIsInTheLocalStateDirectory
	self assert: (OpenCodeService registrationPath endsWith:
		({'.local'. 'state'. 'opencode'. 'service.json'} reduce: [:a :b | a, FileDirectory slash, b])).