error reporting
errorResultFor: anException
	"For exceptions that a tool did not handle itself"

	^ (self errorResult: (self errorMessageOf: anException))
		at: 'stack' put: (self
			stackFrom: anException signalerContext
			upTo: [:context | context method selector == #execute:]);
		yourself