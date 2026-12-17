accessing
stateDirectory
	| home |
	home := FileDirectory getenv: (Smalltalk platformName = 'Win32' ifTrue: ['USERPROFILE'] ifFalse: ['HOME']).
	^ {home. '.local'. 'state'. 'opencode'} reduce: [:a :b | a, FileDirectory slash, b]