removing
remove
	"Answer a report, or signal an error and delete nothing."

	| problems windows |
	classNames isEmpty ifTrue: [self error: 'No class names given'].
	problems := self problems.
	problems ifNotEmpty: [self error: 'Nothing was deleted. ' , (problems joinSeparatedBy: '; ')].
	windows := self openWindowLabels.
	self classesSubclassesFirst do: [:each | each removeFromSystem].
	^ 'Deleted: ' , (classNames joinSeparatedBy: ', ')
		, (windows ifEmpty: [''] ifNotEmpty: [
			'. These open windows still show a deleted class and can raise errors, tell the user to close them: '
				, (windows joinSeparatedBy: ', ')])