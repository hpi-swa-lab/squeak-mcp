running
tearDown

	(SBMCPToolTool selectors select: [:each | each beginsWith: 'zzTest'])
		do: [:each | SBMCPToolTool removeSelector: each].
	super tearDown