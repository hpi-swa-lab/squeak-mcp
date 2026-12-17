requests
getPage: aPath
	"Answers the whole response, data and cursor, for the paginated endpoints."
	| client response content |
	client := WebClient new.
	[response := client httpGet: url, aPath do: [:request | request headerAt: 'Authorization' put: self authorization].
	content := response content] ensure: [client close].
	response code = 200 ifFalse: [^ self error: 'OpenCode ', aPath, ' answered ', response code printString].
	^ STONJSON fromString: content utf8ToSqueak