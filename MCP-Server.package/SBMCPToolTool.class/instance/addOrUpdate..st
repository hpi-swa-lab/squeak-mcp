adding tools
addOrUpdate: sources
	"Answer the selectors."

	self withMCPAuthorInitials: [
		^ sources collect: [:each | (self class compile: each classified: #customTools) asString]]