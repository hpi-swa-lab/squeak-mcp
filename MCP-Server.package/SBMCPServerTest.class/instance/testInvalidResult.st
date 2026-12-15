tests - call
testInvalidResult

	tool execute: [:each | each].
	self assertCallFailsWith: 'must answer'.
	tool execute: [:each | each successResult: Object new].
	self assertCallFailsWith: 'cannot be sent'