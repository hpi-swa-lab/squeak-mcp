requests
rpc: anRpcId method: aMethodName input: aDictionary directory: aDirectory
	"Plugins are loaded per directory, so the call reaches the instance of the TUI running there."
	^ (self
		post: '/api/rpc/', anRpcId, '/', aMethodName, '?location%5Bdirectory%5D=', aDirectory encodeForHTTP
		json: (Dictionary new at: 'input' put: aDictionary; yourself))
			at: 'output'
			ifAbsent: [nil]