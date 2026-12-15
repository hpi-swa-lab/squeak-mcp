customTools
listCategories: pattern
	"List class categories with their number of classes. pattern can contain *, for example '*' for all, or 'Morphic*'."

	^ String streamContents: [:stream |
		(SystemOrganization categories asArray sorted select: [:each | pattern match: each]) do: [:each |
			stream nextPutAll: each; nextPutAll: ' ('; print: (SystemOrganization listAtCategoryNamed: each) size; nextPut: $); cr]]