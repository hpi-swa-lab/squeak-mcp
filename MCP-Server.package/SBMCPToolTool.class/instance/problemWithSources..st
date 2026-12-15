adding tools
problemWithSources: sources
	"Answer nil if all can be added."

	sources do: [:each |
		(self problemWithSource: each) ifNotNil: [:problem |
			^ ((self selectorOf: each) ifNil: ['?']) , ': ' , problem]].
	^ nil