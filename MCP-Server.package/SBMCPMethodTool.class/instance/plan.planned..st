batch
plan: anEntry planned: aDictionary
	"Check one entry of a batch without changing anything: answer the change (a Dictionary) or an error string. aDictionary maps 'Class>>selector' to the source planned by earlier entries (nil after delete), so that entries for the same method build on each other."

	| action className theClass methodName key exists current source category syntaxError replaced |
	action := self from: anEntry get: 'action' ifAbsent: ''.
	(#('add' 'modify' 'delete') includes: action) ifFalse: [^ 'action must be add, modify or delete in a batch, not "' , action , '"'].
	className := self from: anEntry get: 'class' ifAbsent: ''.
	theClass := self classFor: className.
	theClass isString ifTrue: [^ theClass].
	methodName := self from: anEntry get: 'method' ifAbsent: ''.
	action = 'add' ifTrue: [
		source := (self from: anEntry get: 'source' ifAbsent: '') withSqueakLineEndings.
		source isEmpty ifTrue: [^ 'source parameter is required for add'].
		methodName := (theClass parserClass new parseSelector: source)
			ifNil: [^ 'the source has no valid method header']
			ifNotNil: [:selector | selector asString]].
	methodName isEmpty ifTrue: [^ 'method parameter is required'].
	key := className , '>>' , methodName.
	exists := (aDictionary includesKey: key)
		ifTrue: [(aDictionary at: key) notNil]
		ifFalse: [theClass includesSelector: methodName asSymbol].
	current := exists ifTrue: [(aDictionary at: key ifAbsent: [(theClass sourceCodeAt: methodName asSymbol) asString])].
	category := self from: anEntry get: 'category' ifAbsent: [
		(theClass includesSelector: methodName asSymbol)
			ifTrue: [theClass organization categoryOfElement: methodName asSymbol]
			ifFalse: ['as yet unclassified']].
	action = 'add' ifTrue: [
		exists ifTrue: [^ 'Method ' , methodName , ' already exists in ' , className , '. Use modify action to change it.']].
	action = 'modify' ifTrue: [
		exists ifFalse: [^ 'Method ' , methodName , ' not found in ' , className , '. Use add action to create it.'].
		replaced := self
			replace: (self from: anEntry get: 'old_string' ifAbsent: '')
			with: (self from: anEntry get: 'new_string' ifAbsent: [^ 'new_string parameter is required for modify'])
			in: current
			all: (self from: anEntry get: 'replace_all' ifAbsent: false) == true
			method: methodName.
		replaced isString ifTrue: [^ replaced].
		source := replaced first withSqueakLineEndings].
	action = 'delete' ifTrue: [
		exists ifFalse: [^ 'Method ' , methodName , ' not found in ' , className].
		aDictionary at: key put: nil.
		^ Dictionary new
			at: 'action' put: 'deleted'; at: 'class' put: className; at: 'method' put: methodName;
			at: #theClass put: theClass;
			yourself].
	syntaxError := self syntaxErrorOf: source in: theClass.
	syntaxError ifNotNil: [^ syntaxError].
	aDictionary at: key put: source.
	^ Dictionary new
		at: 'action' put: (action = 'add' ifTrue: ['added'] ifFalse: ['modified']);
		at: 'class' put: className;
		at: 'method' put: methodName;
		at: 'category' put: category;
		at: #theClass put: theClass;
		at: #source put: source;
		yourself