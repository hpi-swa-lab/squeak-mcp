executing
delete: entries
	"All together, because they may refer to each other."

	| report |
	report := (SBMCPClassRemover
		for: (entries collect: [:each | each at: 'name'])
		forced: ((entries select: [:each | (self from: each get: 'force' ifAbsent: [false]) == true]) collect: [:each | each at: 'name']))
			remove.
	^ entries collect: [:each | self action: 'deleted' class: (each at: 'name') with: {'report' -> report}]