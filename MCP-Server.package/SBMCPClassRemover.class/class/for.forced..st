instance creation
for: someNames forced: forcedNames
	"forcedNames are those of someNames that are deleted even if something still needs them."

	^ self new setClassNames: someNames forced: forcedNames