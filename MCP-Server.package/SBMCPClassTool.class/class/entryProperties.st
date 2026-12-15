accessing
entryProperties

	| properties |
	properties := Dictionary new.
	#(
		('name' 'Name of the class; for rename the new name')
		('oldName' 'For rename: the current name')
		('superclass' 'Name of the superclass (default for create: Object)')
		('instanceVariableNames' 'Space-separated instance variable names; modify replaces all of them')
		('classVariableNames' 'Space-separated class variable names; modify replaces all of them')
		('poolDictionaries' 'Space-separated pool dictionary names')
		('category' 'Class category (default for create: As yet unclassified)')
		('comment' 'Class comment (required for create)')
	) do: [:each | properties at: each first put: (self parameterNamed: each first type: 'string' description: each second)].
	properties at: 'action' put: ((self parameterNamed: 'action' type: 'string' description: 'modify changes only what is given. delete is refused if the class belongs to Squeak itself, has other subclasses or living instances, or is used by other classes.')
		at: 'enum' put: self actions;
		yourself).
	properties at: 'force' put: (self parameterNamed: 'force' type: 'boolean' description: 'For delete: delete although there are subclasses, instances or uses. Classes of Squeak itself stay protected.').
	^ properties