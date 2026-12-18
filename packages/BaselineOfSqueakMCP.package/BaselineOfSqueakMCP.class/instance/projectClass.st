baseline
projectClass
	"Allows to update the project although the packages on GitHub have no Monticello metadata."

	^ Smalltalk
		at: #MetacelloCypressBaselineProject
		ifAbsent: [super projectClass]