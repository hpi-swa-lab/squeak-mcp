tool registry
registryFor: toolClasses
	"Answer name -> {tool class. problem or nil}. Each tool is checked by itself, so that a broken one does not affect the others. Broken tools get their class name as name."

	| registry |
	registry := OrderedDictionary new.
	toolClasses do: [:each | | problem name |
		problem := each definitionProblem.
		problem ifNil: [
			name := each toolName.
			registry at: name ifPresent: [:other |
				problem := '{1} already uses the tool name {2}' format: {other first name. name}]].
		problem ifNotNil: [name := each name asString].
		registry at: name put: {each. problem}].
	^ registry