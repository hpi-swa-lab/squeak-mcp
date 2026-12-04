requests
post: aPath json: anObject
	"Answers the whole parsed response, unlike get:, because RPC results are under 'output'."
	| client response content |
	client := WebClient new.
	[response := client
		httpPost: url, aPath
		content: (STONJSON toString: anObject) squeakToUtf8
		type: 'application/json'
		do: [:request | request headerAt: 'Authorization' put: self authorization].
	content := response content] ensure: [client close].
	response code = 200 ifFalse: [^ self error: 'OpenCode ', aPath, ' answered ', response code printString].
	^ STONJSON fromString: content utf8ToSqueak