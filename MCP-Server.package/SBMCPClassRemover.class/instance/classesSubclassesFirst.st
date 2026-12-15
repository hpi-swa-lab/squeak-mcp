private
classesSubclassesFirst

	^ (classNames collect: [:each | Smalltalk at: each])
		sorted: [:a :b | a allSuperclasses size > b allSuperclasses size]