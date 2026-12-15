private
openWindowLabels
	"Browsers have the name of the selected class at the end of their label."

	^ (Project current world submorphs select: [:each | each isSystemWindow])
		collect: [:each | each label asString]
		thenSelect: [:label | classNames anySatisfy: [:each | label endsWith: ': ' , each]]