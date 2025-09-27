package funkin.data.song;

import flixel.util.FlxSort;
import funkin.data.song.SongData.SongTimeChange;

using Lambda;

/**
 * Utility functions for working with song data, including note data, event data, metadata, etc.
 */
@:nullSafety
class SongDataUtils
{
	/**
	 * Sort an array of notes by strum time.
	 */
	public static function sortTimeChanges(timeChanges:Array<SongTimeChange>, desc:Bool = false):Array<SongTimeChange>
	{
		// TODO: Modifies the array in place. Is this okay?
		timeChanges.sort(function(a:SongTimeChange, b:SongTimeChange):Int
		{
			return FlxSort.byValues(desc ? FlxSort.DESCENDING : FlxSort.ASCENDING, a.timeStamp, b.timeStamp);
		});
		return timeChanges;
	}
}
