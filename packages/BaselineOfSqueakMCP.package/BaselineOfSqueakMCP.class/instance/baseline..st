baseline
baseline: spec
	"JSON and WebClient are part of Squeak."

	<baseline>
	spec for: #common do: [
		spec baseline: 'Ston' with: [
			spec
				repository: 'github://squeak-smalltalk/squeak-ston:squeak/repository';
				loads: #('Core')].
		spec
			package: 'MCP-Server';
			package: 'MCP-Tools' with: [spec requires: #('MCP-Server')];
			package: 'OpenCode-Client' with: [spec requires: #('MCP-Server' 'Ston')].
		spec
			group: 'default' with: #('MCP-Server' 'MCP-Tools');
			group: 'OpenCode' with: #('default' 'OpenCode-Client')]