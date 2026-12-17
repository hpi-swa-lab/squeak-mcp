sessions
messagesOf: aSessionId newest: aCount
	^ (self getPage: '/api/session/', aSessionId, '/message?order=desc&limit=', aCount printString) at: 'data'