private
action: aString class: aName with: associations

	| result |
	result := Dictionary new.
	result at: 'action' put: aString; at: 'class' put: aName.
	associations do: [:each | result at: each key put: each value].
	^ result