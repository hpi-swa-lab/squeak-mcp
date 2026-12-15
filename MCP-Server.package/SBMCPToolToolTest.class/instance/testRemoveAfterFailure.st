tests
testRemoveAfterFailure

	| response |
	response := self
		add: {'zzTestFail
	"Fail."
	self error: ''oops'''}
		run: {self call: 'zzTestFail' with: #()}
		remove: #('zzTestFail').
	self deny: (response at: 'success').
	self deny: (SBMCPToolTool includesSelector: #zzTestFail)