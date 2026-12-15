support
entry: action name: aName with: associations

	| entry |
	entry := Dictionary new.
	entry at: 'action' put: action; at: 'name' put: aName.
	action = 'create' ifTrue: [entry at: 'comment' put: 'A test'; at: 'category' put: self temporaryCategory].
	associations do: [:each | entry at: each key put: each value].
	^ entry