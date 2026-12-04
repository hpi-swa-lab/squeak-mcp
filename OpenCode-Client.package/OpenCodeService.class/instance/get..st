requests
get: aPath
	"Answers the data of the response."
	| client response content |
	client := WebClient new.
	[response := client httpGet: url, aPath do: [:request | request headerAt: 'Authorization' put: self authorization].
	content := response content] ensure: [client close].
	response code = 200 ifFalse: [^ self error: 'OpenCode ', aPath, ' answered ', response code printString].
	^ (STONJSON fromString: content utf8ToSqueak) at: 'data'