instance creation
current
	^ self fromRegistration: (STONJSON fromString:
		(FileStream readOnlyFileNamed: self registrationPath do: [:file | file contents]))