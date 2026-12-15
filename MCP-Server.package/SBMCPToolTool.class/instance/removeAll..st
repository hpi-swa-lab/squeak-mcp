removing tools
removeAll: names

	self withMCPAuthorInitials: [
		names do: [:each | self class removeSelector: each asSymbol]]