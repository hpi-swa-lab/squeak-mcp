tests
testDeleteAfterMovingSubclass
	"A can only go after B got another superclass."

	self executeAll: {
		self entry: 'create' name: 'ZZClassToolA' with: #().
		self entry: 'create' name: 'ZZClassToolB' with: {'superclass' -> 'ZZClassToolA'}}.
	self assert: (self executeAll: {self entry: 'delete' name: 'ZZClassToolA' with: #()}) failsWith: 'has subclasses'.
	self assert: ((self executeAll: {
		self entry: 'delete' name: 'ZZClassToolA' with: #().
		self entry: 'modify' name: 'ZZClassToolB' with: {'superclass' -> 'Object'}}) at: 'success').
	self assert: (self classNamed: 'ZZClassToolA') isNil.
	self assert: (self classNamed: 'ZZClassToolB') superclass == Object