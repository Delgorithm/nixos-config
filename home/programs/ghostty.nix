{ ... }:

{
	programs.ghostty = {
		enable = true;
		enableBashIntegration = true;
		settings = {
			theme = "Abernathy";
			background-opacity = 0.95;
			font-size = 12;
			copy-on-select = "clipboard";
		};
	};
}
