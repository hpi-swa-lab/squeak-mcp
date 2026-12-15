private
printValue: aBlock

	^ [aBlock value printStringLimitedTo: self class maxValueSize]
		on: SBMCPTool caughtExceptions
		do: [:ex | '<' , (SBMCPTool new errorMessageOf: ex) , '>']