customTools
inspect: expression path: path
	"Show all fields of one object like Squeak's inspector: instance variables, collection elements, dictionary keys, extra fields of morphs. expression answers the object, or is the variable of an earlier evaluate or inspect result. path is a list of field names to follow from it, e.g. ['submorphs', '1', 'bounds'], or []; dictionary keys are written as printed. Answers a variable for the inspected root, to continue from it. For a few chosen values, or several objects, use instancesOf:values:."

	| results variable root |
	results := SBMCPEvaluateTool sessionResults.
	variable := expression withBlanksTrimmed.
	(results includesKey: variable)
		ifTrue: [root := results at: variable]
		ifFalse: [
			root := self valueOf: expression.
			variable := SBMCPEvaluateTool remember: root].
	^ (SBMCPInspection on: root path: path) description
		at: 'variable' put: variable;
		yourself