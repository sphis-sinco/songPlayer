package funkin;

import flixel.graphics.frames.FlxAtlasFrames;
import openfl.utils.AssetType;

/**
 * A core class which handles determining asset paths.
 */
@:nullSafety
class Paths
{
	public static inline function getPath(file:String = ''):String
	{
		return 'assets/$file';
	}

	public static function file(file:String):String
	{
		return getPath(file);
	}

	public static function animateAtlas(path:String):String
	{
		return getPath('images/$path');
	}

	public static function txt(key:String):String
	{
		return getPath('data/$key.txt');
	}

	/**
		{
			return getPath('shaders/$key.frag', TEXT);
		}

		public static function vert(key:String):String
		{
			return getPath('shaders/$key.vert', TEXT);
		}
	 */
	public static function xml(key:String):String
	{
		return getPath('data/$key.xml');
	}

	public static function json(key:String):String
	{
		return getPath('data/$key.json');
	}

	public static function sound(key:String):String
	{
		return getPath('sounds/$key.wav');
	}

	public static function soundRandom(key:String, min:Int, max:Int):String
	{
		return sound(key + FlxG.random.int(min, max));
	}

	public static function music(key:String):String
	{
		return getPath('music/$key.wav');
	}

	/**
		public static function videos(key:String):String
		{
			return getPath('videos/$key.${Constants.EXT_VIDEO}', BINARY ?? 'videos');
		}

		public static function voices(song:String, ?suffix:String = ''):String
		{
			if (suffix == null)
				suffix = ''; // no suffix, for a sorta backwards compatibility with older-ish voice files

			return 'songs:assets/songs/${song.toLowerCase()}/Voices$suffix.${Constants.EXT_SOUND}';
		}

		public static function inst(song:String, ?suffix:String = '', withExtension:Bool = true):String
		{
			var ext:String = withExtension ? '.${Constants.EXT_SOUND}' : '';
			return 'songs:assets/songs/${song.toLowerCase()}/Inst$suffix$ext';
		}
	 */
	public static function image(key:String):String
	{
		return getPath('images/$key.png');
	}

	/**
		public static function font(key:String):String
		{
			return 'assets/fonts/$key';
		}

		public static function ui(key:String):String
		{
			return xml('ui/$key');
		}
	 */
	public static function getSparrowAtlas(key:String):FlxAtlasFrames
	{
		return FlxAtlasFrames.fromSparrow(image(key), file('images/$key.xml'));
	}

	public static function getPackerAtlas(key:String):FlxAtlasFrames
	{
		return FlxAtlasFrames.fromSpriteSheetPacker(image(key), file('images/$key.txt'));
	}
}

enum abstract PathsFunction(String)
{
	var MUSIC;
	var INST;
	var VOICES;
	var SOUND;
}
