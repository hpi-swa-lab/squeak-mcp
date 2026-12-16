accessing
commentIn: aSource of: aBehavior
	"The first comment of the method as one line, or an empty string. aSource must compile in aBehavior."

	| comments |
	comments := (aBehavior newCompiler compile: aSource in: aBehavior notifying: nil ifFail: [^ '']) comment.
	comments isEmptyOrNil ifTrue: [^ ''].
	^ (comments joinSeparatedBy: '"') withBlanksCondensed