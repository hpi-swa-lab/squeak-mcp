sessions
activeSessions
	"Answers dictionaries with id, status, title and directory. /api/session/active only has id and status."
	^ (self get: '/api/session/active') associations collect: [:each |
		(self session: each key)
			at: 'status' put: (each value at: 'type' ifAbsent: ['?']);
			yourself]