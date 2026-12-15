private
classNamed: aString
	"Answer nil if there is none. Not for metaclasses."

	| class |
	class := Smalltalk at: aString asSymbol ifAbsent: [^ nil].
	^ class isBehavior ifTrue: [class]