accessing
inputSchema

	^ Dictionary new
		at: 'type' put: 'object';
		at: 'properties' put: (Dictionary new
			at: 'toolsToAddOrUpdate' put: self toolsToAddOrUpdateSchema;
			at: 'toolsToRun' put: self toolsToRunSchema;
			at: 'toolsToRemove' put: self toolsToRemoveSchema;
			yourself);
		at: 'required' put: #();
		yourself