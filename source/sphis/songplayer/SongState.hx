package sphis.songplayer;

import flixel.FlxG;
import funkin.ui.MusicBeatState;

class SongState extends MusicBeatState
{
	override function handleFunctionControls()
	{
		super.handleFunctionControls();

		if (FlxG.keys.justPressed.F4)
		{
			FlxG.switchState(() -> new PlayState());
		}
	}
}
