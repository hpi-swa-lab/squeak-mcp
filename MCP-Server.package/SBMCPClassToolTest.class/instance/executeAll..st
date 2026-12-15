support
executeAll: entries

	^ SBMCPClassTool new execute: (Dictionary new at: 'classes' put: entries; yourself)