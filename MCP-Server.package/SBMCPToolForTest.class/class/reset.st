accessing
reset

	NameBlock := ['tool_for_test'].
	SchemaBlock := [Dictionary new at: 'type' put: 'object'; yourself].
	ExecuteBlock := [:tool | tool successResult: 'fine']