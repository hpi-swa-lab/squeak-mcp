accessing
toolDescriptions

	^ self availableTools collect: [:each | self descriptionOfTool: each]