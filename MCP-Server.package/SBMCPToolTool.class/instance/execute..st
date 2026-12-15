executing
execute: arguments
	"Check everything first, so that a mistake in the request changes and runs nothing."

	| sources calls removals added problem results response |
	sources := (self from: arguments get: 'toolsToAddOrUpdate' ifAbsent: [nil]) ifNil: [#()].
	calls := (self from: arguments get: 'toolsToRun' ifAbsent: [nil]) ifNil: [#()].
	removals := (self from: arguments get: 'toolsToRemove' ifAbsent: [nil]) ifNil: [#()].
	({sources. calls. removals} allSatisfy: [:each | each isArray]) ifFalse: [^ self errorResult: 'toolsToAddOrUpdate, toolsToRun and toolsToRemove must be lists'].
	({sources. calls. removals} allSatisfy: [:each | each isEmpty]) ifTrue: [^ self errorResult: 'Nothing to do: toolsToAddOrUpdate, toolsToRun or toolsToRemove is required'].
	sources := sources collect: [:each | each asString withSqueakLineEndings].
	problem := (self problemWithSources: sources) ifNil: [
		(self problemWithCalls: calls newSources: sources) ifNil: [
			self problemWithRemovals: removals newSources: sources]].
	problem ifNotNil: [^ self errorResult: 'Nothing was changed or run. ' , problem].
	added := self addOrUpdate: sources.
	results := self runAll: calls.
	"Also if a tool failed, so that temporary tools are never left behind."
	self removeAll: removals.
	response := self successResult: (Dictionary new
		at: 'addedOrUpdated' put: added;
		at: 'results' put: results;
		at: 'removed' put: removals;
		yourself).
	response at: 'success' put: (results allSatisfy: [:each | each at: 'success']).
	^ response