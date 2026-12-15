customTools
worldOverview
	"Show what is open in the user's world: project, windows from front to back with label, model class and bounds, debuggers, and other morphs. Use it before touching or deleting something that the user may be using."

	| project windows |
	project := Project current.
	project isMorphic ifFalse: [^ 'Project ' , project name , ' is not a Morphic project. After a fatal error, Squeak falls back to an MVC project.'].
	windows := project world submorphs select: [:each | each isSystemWindow].
	^ String streamContents: [:stream |
		stream
			nextPutAll: 'Project '; nextPutAll: project name; nextPutAll: ', display '; print: Display extent; cr;
			nextPutAll: '## '; print: windows size; nextPutAll: ' windows, front to back'; cr.
		windows do: [:each | self printWindow: each on: stream].
		stream nextPutAll: '## other morphs'; cr.
		(project world submorphs reject: [:each | each isSystemWindow])
			do: [:each | stream print: each; nextPutAll: ' at '; print: each bounds; cr]]