tests
testTheRegistrationGivesUrlAndBasicAuthForUserOpencode
	| service |
	service := OpenCodeService fromRegistration: (Dictionary new
		at: 'url' put: 'http://127.0.0.1:4096';
		at: 'password' put: 'secret';
		yourself).
	self assert: service url equals: 'http://127.0.0.1:4096'.
	self assert: service authorization equals: 'Basic ', 'opencode:secret' base64Encoded.