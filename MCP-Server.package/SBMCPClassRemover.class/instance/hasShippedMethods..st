checking
hasShippedMethods: aBehavior
	"File 1 is the sources file, file 2 the changes file."

	^ aBehavior methodDict values anySatisfy: [:method | method fileIndex = 1]