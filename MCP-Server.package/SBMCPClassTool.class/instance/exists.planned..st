checking
exists: aName planned: planned

	^ planned at: aName ifAbsent: [(self classNamed: aName) notNil]