accessing
commentIn: aSource
	"The first comment of the method as one line, or an empty string. aSource must compile."

	| comments |
	comments := (self newCompiler compile: aSource in: self notifying: nil ifFail: [^ '']) comment.
	comments isEmptyOrNil ifTrue: [^ ''].
	^ (comments joinSeparatedBy: '"') withBlanksCondensed