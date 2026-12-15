tests
testSqueakIsProtected
	"SubclassResponsibility has no methods of its own."

	#(Object Morph SubclassResponsibility Browser BouncingAtomsMorph TestCase SystemOrganizer) do: [:each | | problem |
		problem := (SBMCPClassRemover for: {each}) problemWith: each.
		self assert: (problem includesSubstring: 'belongs to Squeak') description: each].
	{SBMCPTool. SBMCPServer. self class} do: [:each |
		self deny: ((SBMCPClassRemover for: #()) isPartOfSqueak: each)]