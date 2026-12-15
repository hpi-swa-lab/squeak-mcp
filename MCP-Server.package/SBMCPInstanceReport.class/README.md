I describe the living instances of a class and its subclasses: how many there are, and the answers of the first few to some messages. Garbage must be collected before I am created, otherwise dead objects count too.

A message is what one would write after the object, e.g. 'owner', 'bounds extent' or 'at: 1'. It can also start with an instance variable. If a message fails for one object, only this value shows the error.

Instance Variables
	class:		<Class | Metaclass>
	instances:	<Array>
	messages:	<Array of: String>