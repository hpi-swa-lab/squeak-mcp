accessing
description
	^ 'Run small custom tools, and add or remove them without a restart. Several can be chained in one call. Prefer this over evaluate for anything you do repeatedly. Names like "Foo class>>bar" are tools that belong to a project in the image. The tool availableTools answers the current list; when you connected, it was:
', (self toolDescriptions joinSeparatedBy: String lf)