running
tearDown

	(SBMCPToolTool selectors select: [:each | each beginsWith: 'zzTest'])
		do: [:each | SBMCPToolTool removeSelector: each].
	(self class class selectors select: [:each | each beginsWith: 'zzTest'])
		do: [:each | self class class removeSelector: each].
	super tearDown