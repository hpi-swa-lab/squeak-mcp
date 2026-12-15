private
symbolsFrom: someNames

	^ (someNames collect: [:each | each asString withBlanksTrimmed asSymbol]) asSet asArray sort