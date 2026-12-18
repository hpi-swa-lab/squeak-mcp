sessions
session: aSessionId
	| info |
	info := self get: '/api/session/', aSessionId.
	^ Dictionary new
		at: 'id' put: aSessionId;
		at: 'status' put: 'idle';
		at: 'title' put: (info at: 'title' ifAbsent: ['']);
		at: 'directory' put: ((info at: 'location' ifAbsent: [Dictionary new]) at: 'directory' ifAbsent: ['']);
		yourself