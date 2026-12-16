accessing
toolsToRunSchema

	^ (self
		parameterNamed: 'toolsToRun'
		type: 'array'
		description: 'Custom tools to run, in order. If one fails, the remaining ones are not run.')
		at: 'items' put: (Dictionary new
			at: 'type' put: 'object';
			at: 'properties' put: (Dictionary new
				at: 'name' put: (self parameterNamed: 'name' type: 'string' description: 'Name of the tool, without its argument names, e.g. "sourceOfClasses:" or "PowerSqueak class>>open"');
				at: 'arguments' put: (self argumentsSchema);
				at: 'timeout' put: (self parameterNamed: 'timeout' type: 'integer' description: 'Seconds after which the tool is stopped (default ' , self defaultTimeout printString , ')');
				yourself);
			at: 'required' put: #('name');
			yourself);
		yourself