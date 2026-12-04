sessions
allMessagesOf: aSessionId
	| messages page data next path |
	messages := OrderedCollection new.
	path := '/api/session/', aSessionId, '/message?order=asc&limit=200'.
	[page := self getPage: path.
	data := page at: 'data'.
	messages addAll: data.
	next := (page at: 'cursor' ifAbsent: [nil]) ifNotNil: [:cursor | cursor at: 'next' ifAbsent: [nil]].
	data size = 200 and: [next notNil]]
		whileTrue: [path := '/api/session/', aSessionId, '/message?limit=200&cursor=', next].
	^ messages