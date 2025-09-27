package funkin.util;

/**
 * A store of unchanging, globally relevant values.
 */
@:nullSafety
class Constants
{
	/**
	 * GAME DEFAULTS
	 */
	// ==============================

	/**
	 * The default BPM for charts, so things don't break if none is specified.
	 */
	public static final DEFAULT_BPM:Float = 100.0;

	/**
	 * Default numerator for the time signature.
	 */
	public static final DEFAULT_TIME_SIGNATURE_NUM:Int = 4;

	/**
	 * Default denominator for the time signature.
	 */
	public static final DEFAULT_TIME_SIGNATURE_DEN:Int = 4;

	/**
	 * TIMING
	 */
	// ==============================

	/**
	 * Constant for the number of seconds in a minute.
	 *
	 * sex per min
	 */
	public static final SECS_PER_MIN:Int = 60;

	/**
	 * Constant for the number of milliseconds in a second.
	 */
	public static final MS_PER_SEC:Int = 1000;

	/**
	 * The number of microseconds in a millisecond.
	 */
	public static final US_PER_MS:Int = 1000;

	/**
	 * Number of steps in a beat.
	 * One step is one 16th note and one beat is one quarter note.
	 */
	public static final STEPS_PER_BEAT:Int = 4;
}
