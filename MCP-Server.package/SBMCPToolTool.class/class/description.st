accessing
description
	^ 'Run small custom tools, and add or remove them without a restart. Several can be chained in one call. Prefer this over evaluate for anything you do repeatedly. The tool availableTools answers the current list; when you connected, it was:
', (self toolDescriptions joinSeparatedBy: String lf)