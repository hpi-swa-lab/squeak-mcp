accessing
descriptionOfTool: aMethod
	"The name with the arguments, and the first comment. One broken tool must not hide the others."

	| source class |
	class := aMethod methodClass.
	^ [source := (class sourceCodeAt: aMethod selector) asString.
	((self isOwnTool: aMethod) ifTrue: [''] ifFalse: [class name , '>>'])
		, source lines first withBlanksTrimmed , ' - '
		, ((self commentIn: source of: class) ifEmpty: ['(no description)'])]
			on: Error
			do: [:ex | (self nameOfTool: aMethod) , ' - (no description)']