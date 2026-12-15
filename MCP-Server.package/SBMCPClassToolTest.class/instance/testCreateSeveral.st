tests
testCreateSeveral
	"B uses A, which is created in the same call."

	| response |
	response := self executeAll: {
		self entry: 'create' name: 'ZZClassToolA' with: {'instanceVariableNames' -> 'x y'}.
		self entry: 'create' name: 'ZZClassToolB' with: {'superclass' -> 'ZZClassToolA'}}.
	self assert: (response at: 'success').
	self assert: 2 equals: ((response at: 'result') at: 'classes') size.
	self assert: (self classNamed: 'ZZClassToolB') superclass == (self classNamed: 'ZZClassToolA').
	self assert: #('x' 'y') equals: (self classNamed: 'ZZClassToolA') instVarNames