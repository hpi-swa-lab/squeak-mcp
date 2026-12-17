server-control
start
	"Listen first; only a server that actually listens is remembered and becomes current."
	| webServer |
	self runningServer ifNotNil: [:running |
		self inform: ('The MCP server is already running on port {1}.
If you saved the image while it was running, it starts by itself about 5 seconds after Squeak.' translated format: {running port}).
		^ running].
	webServer := WebServer new.
	[webServer listenOn: port] on: Error do: [:ex |
		self error: ('Port {1} is already used by another program, maybe by the MCP server of another Squeak' translated format: {port})].
	webServer addService: '/mcp' action: [:req | self handleRequest: req].
	webServer startListener.
	server := webServer.
	self class current: self.
	SystemActivityLogger current startCapturing.
	Transcript show: 'MCP Server started on port ', port asString; cr.
	^ server