server-control
runningServer
	"Answer me or the current server if one of us already runs on my port, otherwise nil."

	self isRunning ifTrue: [^ self].
	^ self class current ifNotNil: [:current |
		(current isRunning and: [current port = port]) ifTrue: [current]]