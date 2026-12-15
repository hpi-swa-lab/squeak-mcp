running tools
argumentsOf: aCall

	^ (self from: aCall get: 'arguments' ifAbsent: [nil]) ifNil: [#()]