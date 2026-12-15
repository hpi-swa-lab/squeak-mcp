error reporting
printValue: aBlock limitedTo: anInteger
	"Values in a broken state may fail to print; that must not hide the rest."

	^ [aBlock value printStringLimitedTo: anInteger]
		on: Error do: [:ex | '<cannot print: ', (self errorMessageOf: ex), '>']