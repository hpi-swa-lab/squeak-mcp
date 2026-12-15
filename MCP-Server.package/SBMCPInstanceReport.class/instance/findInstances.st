private
findInstances
	"#allInstances scans the whole memory for each class, so scan only once if there are many subclasses."

	| classes |
	classes := class withAllSubclasses asArray.
	classes size <= 5 ifTrue: [^ classes gather: [:each | each allInstances]].
	classes := classes asIdentitySet.
	^ SystemNavigation default allObjects select: [:each | classes includes: each class]