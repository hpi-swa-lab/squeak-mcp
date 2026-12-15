inspecting
objectAtPath

	^ path inject: root into: [:object :name | | fields |
		fields := self fieldsOf: object.
		(fields
			detect: [:each | each name asString = name]
			ifNone: [self error: 'No field ' , name printString , ' in ' , (self printValue: [object])
				, '; its fields are ' , (fields collect: [:each | each name asString]) asArray printString]) value]