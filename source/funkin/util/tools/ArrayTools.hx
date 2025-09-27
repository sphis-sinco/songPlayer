package funkin.util.tools;

/**
 * A static extension which provides utility functions for Arrays.
 */
@:nullSafety
class ArrayTools
{
	/**
	 * Create a new array with all elements of the given array, to prevent modifying the original.
	 */
	public static function clone<T>(array:Array<T>):Array<T>
	{
		return [for (element in array) element];
	}
}
