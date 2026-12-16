private
isNewTool: aName in: sources

	^ sources anySatisfy: [:each | (self selectorOf: each) = aName]