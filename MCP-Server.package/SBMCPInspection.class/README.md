I show an object's fields the way Squeak's inspectors do (instance variables, collection elements, dictionary keys, a morph's extra fields), and can follow a path of field names from it. The custom tool inspect:path: uses me.

Instance Variables
	path:	<Array of: String> field names to follow from root
	root:	<Object>