accessing
inputSchema

	^ Dictionary new
		at: 'type' put: 'object';
		at: 'properties' put: (self entryProperties
			at: 'classes' put: ((self
				parameterNamed: 'classes'
				type: 'array'
				description: 'Instead of the single-class parameters: up to ' , self maxBatchSize printString , ' changes, each with the parameters above, applied in order; a class can use one created earlier in the list. Every change is checked first, and if one is wrong, nothing is changed. Deletions come last, all together.')
				at: 'items' put: (Dictionary new
					at: 'type' put: 'object';
					at: 'properties' put: self entryProperties;
					at: 'required' put: #('action' 'name');
					yourself);
				yourself);
			yourself);
		"action and name are needed without classes; #execute: reports them"
		at: 'required' put: #();
		yourself