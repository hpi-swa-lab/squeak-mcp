accessing
listFrom: arguments get: key
	"Answer nil if it is missing. Clients that do not know the parameter yet, because they connected before it was added, send a list as a JSON string."

	| value |
	value := arguments at: key ifAbsent: [^ nil].
	(value isString and: [value withBlanksTrimmed beginsWith: '[']) ifFalse: [^ value].
	^ [Json readFrom: value readStream] on: Error do: [:ex | value]