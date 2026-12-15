adding tools
selectorOf: aSource
	"Answer nil if there is none."

	^ [self class newParser parseSelector: aSource] on: Error do: [:ex | nil]