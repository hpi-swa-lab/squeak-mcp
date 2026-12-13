accessing
inputSchema
	| properties |
	properties := Dictionary new
		at: 'action' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'Operation to perform: add, modify, delete, versions (list the stored versions, newest first; 1 is the current one), or revert (compile an earlier version again, with its original author stamp and category)';
			at: 'enum' put: #('add' 'modify' 'delete' 'versions' 'revert');
			yourself);
		at: 'class' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'Class name (append " class" for class methods)';
			yourself);
		at: 'method' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'Method selector';
			yourself);
		at: 'source' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'Complete method source code (required for add)';	
			yourself);
		at: 'old_string' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'String to find and replace (required for modify)';
			yourself);
		at: 'new_string' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'Replacement string (required for modify)';
			yourself);
		at: 'replace_all' put: (Dictionary new
			at: 'type' put: 'boolean';
			at: 'description' put: 'Replace all occurrences (default: false, errors if multiple matches)';
			yourself);
		at: 'version' put: (Dictionary new
			at: 'type' put: 'integer';
			at: 'description' put: 'For revert: the number of the version, as listed by versions';
			yourself);
		at: 'category' put: (Dictionary new
			at: 'type' put: 'string';
			at: 'description' put: 'Method category (default: as yet unclassified)';
			yourself);
		at: 'methods' put: (Dictionary new
			at: 'type' put: 'array';
			at: 'description' put: 'Instead of the single-method parameters: up to 50 add, modify or delete changes, each with the parameters above, applied in order; changes to the same method build on each other. All or nothing: every change is checked first, and if one fails, nothing is changed.';
			at: 'items' put: (Dictionary new
				at: 'type' put: 'object';
				at: 'properties' put: (Dictionary new
					at: 'action' put: (Dictionary new at: 'type' put: 'string'; at: 'enum' put: #('add' 'modify' 'delete'); yourself);
					at: 'class' put: (Dictionary new at: 'type' put: 'string'; yourself);
					at: 'method' put: (Dictionary new at: 'type' put: 'string'; at: 'description' put: 'Not needed for add'; yourself);
					at: 'source' put: (Dictionary new at: 'type' put: 'string'; yourself);
					at: 'old_string' put: (Dictionary new at: 'type' put: 'string'; yourself);
					at: 'new_string' put: (Dictionary new at: 'type' put: 'string'; yourself);
					at: 'replace_all' put: (Dictionary new at: 'type' put: 'boolean'; yourself);
					at: 'category' put: (Dictionary new at: 'type' put: 'string'; yourself);
					yourself);
				at: 'required' put: #('action' 'class');
				yourself);
			yourself);
		yourself.

	^ Dictionary new
		at: 'type' put: 'object';
		at: 'properties' put: properties;
		"action, class and method are needed without methods; #execute: reports them"
		at: 'required' put: #();
		yourself