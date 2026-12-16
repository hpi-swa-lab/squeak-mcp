available tools
ownTools
	"Answer my methods that are tools. Only these can be added, replaced and removed by clients."

	^ (self organization listAtCategoryNamed: #customTools) asArray
		collect: [:each | self compiledMethodAt: each]