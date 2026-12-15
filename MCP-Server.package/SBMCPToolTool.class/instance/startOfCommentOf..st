private
startOfCommentOf: aClass
	"The first line, or nothing for the generated template with its xxxxx"

	| comment |
	comment := aClass comment asString withBlanksTrimmed.
	(comment isEmpty or: [comment includesSubstring: 'xxxxx']) ifTrue: [^ ''].
	comment := comment lines first.
	^ comment size > 150 ifTrue: [(comment first: 147) , '...'] ifFalse: [comment]