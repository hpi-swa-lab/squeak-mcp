available tools
findProjectTools
	"Query the image for class-side methods with the pragma <mcpTool>. With 5000 classes this takes about 5 ms, so there is no cache that could be out of date."

	| tools |
	tools := OrderedCollection new.
	SystemNavigation default allClasses do: [:class |
		class classSide methodsDo: [:method |
			(method pragmas anySatisfy: [:pragma | pragma keyword == #mcpTool])
				ifTrue: [tools add: method]]].
	^ tools asArray sorted: [:a :b | (self nameOfTool: a) <= (self nameOfTool: b)]