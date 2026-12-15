accessing
toolDescriptions
	"The header and the first comment of each custom tool"

	^ self availableTools asArray collect: [:selector | | source |
		source := (self sourceCodeAt: selector) asString.
		source lines first withBlanksTrimmed , ' - '
			, ((self commentIn: source) ifEmpty: ['(no description)'])]