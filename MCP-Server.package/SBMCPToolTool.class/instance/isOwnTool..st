private
isOwnTool: aName

	^ self class ownTools anySatisfy: [:each | each selector = aName]