I delete classes, but only if nothing needs them anymore. All or nothing: I check all classes first. Classes that I delete together may refer to each other.

I refuse a class if
	- it belongs to Squeak itself: it, or another class in its category, has methods in the sources file. Code added later is only in the changes file. (After condensing the sources, everything counts as part of Squeak.)
	- it has subclasses that stay
	- methods of other classes refer to it
	- it has living instances

For forced classes, only the first check counts.

Instance Variables
	classNames:	<Array of: Symbol>
	forcedNames:	<Array of: Symbol> those that are deleted even if something still needs them