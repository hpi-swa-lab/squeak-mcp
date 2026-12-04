instance creation
fromRegistration: aDictionary
	^ self new setUrl: (aDictionary at: 'url') password: (aDictionary at: 'password')