running tools
runAll: calls
	"Stop at the first failure, because later tools may rely on earlier ones."

	| failed |
	failed := false.
	^ calls collect: [:each | | outcome |
		outcome := failed
			ifTrue: [Dictionary new at: 'success' put: false; at: 'error' put: 'Not run, because an earlier tool failed'; yourself]
			ifFalse: [self run: each].
		failed := (outcome at: 'success') not.
		outcome at: 'name' put: (each at: 'name'); yourself]