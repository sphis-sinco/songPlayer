package funkin.data.song;

import funkin.util.tools.ICloneable;

class SongTimeChange implements ICloneable<SongTimeChange>
{
	public static final DEFAULT_SONGTIMECHANGE:SongTimeChange = new SongTimeChange(0, 100);

	public static final DEFAULT_SONGTIMECHANGES:Array<SongTimeChange> = [DEFAULT_SONGTIMECHANGE];

	static final DEFAULT_BEAT_TUPLETS:Array<Int> = [4, 4, 4, 4];
	static final DEFAULT_BEAT_TIME:Null<Float> = null; // Later, null gets detected and recalculated.

	/**
	 * Timestamp in specified `timeFormat`.
	 */
	@:alias("t")
	public var timeStamp:Float;

	/**
	 * Time in beats (int). The game will calculate further beat values based on this one,
	 * so it can do it in a simple linear fashion.
	 */
	@:optional
	@:alias("b")
	public var beatTime:Float;

	/**
	 * Quarter notes per minute (float). Cannot be empty in the first element of the list,
	 * but otherwise it's optional, and defaults to the value of the previous element.
	 */
	@:alias("bpm")
	public var bpm:Float;

	/**
	 * Time signature numerator (int). Optional, defaults to 4.
	 */
	@:default(4)
	@:optional
	@:alias("n")
	public var timeSignatureNum:Int;

	/**
	 * Time signature denominator (int). Optional, defaults to 4. Should only ever be a power of two.
	 */
	@:default(4)
	@:optional
	@:alias("d")
	public var timeSignatureDen:Int;

	/**
	 * Beat tuplets (Array<int> or int). This defines how many steps each beat is divided into.
	 * It can either be an array of length `n` (see above) or a single integer number.
	 * Optional, defaults to `[4]`.
	 */
	@:optional
	@:alias("bt")
	public var beatTuplets:Array<Int>;

	public function new(timeStamp:Float, bpm:Float, timeSignatureNum:Int = 4, timeSignatureDen:Int = 4, ?beatTime:Float, ?beatTuplets:Array<Int>)
	{
		this.timeStamp = timeStamp;
		this.bpm = bpm;

		this.timeSignatureNum = timeSignatureNum;
		this.timeSignatureDen = timeSignatureDen;

		this.beatTime = beatTime == null ? DEFAULT_BEAT_TIME : beatTime;
		this.beatTuplets = beatTuplets == null ? DEFAULT_BEAT_TUPLETS : beatTuplets;
	}

	public function clone():SongTimeChange
	{
		return new SongTimeChange(this.timeStamp, this.bpm, this.timeSignatureNum, this.timeSignatureDen, this.beatTime, this.beatTuplets);
	}

	/**
	 * Produces a string representation suitable for debugging.
	 */
	public function toString():String
	{
		return 'SongTimeChange(${this.timeStamp}ms,${this.bpm}bpm)';
	}
}

/**
 * Metadata for a song only used for the music.
 * For example, the menu music.
 */
class SongMusicData implements ICloneable<SongMusicData>
{
	@:default("Unknown")
	public var songName:String;

	@:default("Unknown")
	public var artist:String;

	@:optional
	@:default(96)
	public var divisions:Null<Int>; // Optional field

	@:optional
	@:default(false)
	public var looped:Null<Bool>;

	// @:default(funkin.data.song.SongData.SongTimeFormat.MILLISECONDS)
	public var timeFormat:String = 'ms';

	// @:default(funkin.data.song.SongData.SongTimeChange.DEFAULT_SONGTIMECHANGES)
	public var timeChanges:Array<SongTimeChange>;

	/**
	 * Defaults to `Constants.DEFAULT_VARIATION`. Populated later.
	 */
	@:jignored
	public var variation:String;

	public function new(songName:String, artist:String, variation:String = 'default')
	{
		this.songName = songName;
		this.artist = artist;
		this.timeFormat = 'ms';
		this.divisions = null;
		this.timeChanges = [new SongTimeChange(0, 100)];
		this.looped = false;
		// Variation ID.
		this.variation = variation == null ? 'default' : variation;
	}

	public function clone():SongMusicData
	{
		var result:SongMusicData = new SongMusicData(this.songName, this.artist, this.variation);
		result.timeFormat = this.timeFormat;
		result.divisions = this.divisions;
		result.timeChanges = this.timeChanges.clone();
		result.looped = this.looped;

		return result;
	}

	/**
	 * Produces a string representation suitable for debugging.
	 */
	public function toString():String
	{
		return 'SongMusicData(${this.songName} by ${this.artist}, variation ${this.variation})';
	}
}
