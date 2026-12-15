tests
testCreateDoesNotOverwrite

	#('Morph' 'Transcript') do: [:each |
		self
			assert: (self executeAll: {self entry: 'create' name: each with: #()})
			failsWith: 'already exists']