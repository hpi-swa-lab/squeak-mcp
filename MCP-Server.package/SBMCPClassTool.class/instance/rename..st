executing
rename: anEntry

	(self classNamed: (anEntry at: 'oldName')) rename: (anEntry at: 'name').
	^ self action: 'renamed' class: (anEntry at: 'name') with: {'oldName' -> (anEntry at: 'oldName')}