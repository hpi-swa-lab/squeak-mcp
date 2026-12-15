instance creation
on: anObject path: aPath
	"aPath is a list of field names, or a string with names separated by /."

	^ self new setRoot: anObject path: aPath