batch
replace: oldString with: newString in: aSource all: replaceAll method: methodName
	"Answer {new source. number of replacements}, or an error string, with the rules of the modify action: oldString must occur, exactly once unless replaceAll"

	| old new occurrences index |
	old := oldString copyReplaceAll: Character lf asString with: Character cr asString.
	new := newString copyReplaceAll: Character lf asString with: Character cr asString.
	old isEmpty ifTrue: [^ 'old_string parameter is required for modify'].
	occurrences := 0.
	index := 0.
	[(index := aSource findString: old startingAt: index + 1) > 0] whileTrue: [occurrences := occurrences + 1].
	occurrences = 0 ifTrue: [^ 'String "' , old , '" not found in method ' , methodName].
	(occurrences > 1 and: [replaceAll not]) ifTrue: [
		^ 'String "' , old , '" appears ' , occurrences printString , ' times in method ' , methodName , '. Use replace_all true to replace all occurrences.'].
	^ {replaceAll
		ifTrue: [aSource copyReplaceAll: old with: new]
		ifFalse: [aSource copyReplaceFrom: (aSource findString: old) to: (aSource findString: old) + old size - 1 with: new].
	occurrences}