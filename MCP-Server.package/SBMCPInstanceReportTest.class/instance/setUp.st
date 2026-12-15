running
setUp

	| class subclass |
	super setUp.
	class := self create: 'ZZReportA' superclass: Object.
	class compile: 'double
	^ size * 2'.
	class compile: 'fail
	^ self error: ''oops'''.
	class compile: 'stop
	self halt'.
	subclass := self create: 'ZZReportB' superclass: class.
	objects := {class new. subclass new}.
	objects first instVarNamed: 'size' put: 21