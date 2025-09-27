package funkin.ui;

import flixel.FlxSubState;
import flixel.addons.transition.FlxTransitionableState;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.util.FlxSort;
import funkin.audio.FunkinSound;
import funkin.util.SortUtil;

/**
 * MusicBeatState actually represents the core utility FlxState of the game.
 * It includes functionality for event handling, as well as maintaining BPM-based update events.
 */
@:nullSafety
class MusicBeatState extends FlxTransitionableState
{
	public var leftWatermarkText:Null<FlxText> = null;
	public var rightWatermarkText:Null<FlxText> = null;

	public var conductorInUse(get, set):Conductor;

	var _conductorInUse:Null<Conductor>;

	function get_conductorInUse():Conductor
	{
		if (_conductorInUse == null)
			return Conductor.instance;
		return _conductorInUse;
	}

	function set_conductorInUse(value:Conductor):Conductor
	{
		return _conductorInUse = value;
	}

	public function new()
	{
		super();

		initCallbacks();
	}

	function initCallbacks()
	{
		subStateOpened.add(onOpenSubStateComplete);
		subStateClosed.add(onCloseSubStateComplete);
	}

	override function create()
	{
		super.create();

		createWatermarkText();

		Conductor.beatHit.add(this.beatHit);
		Conductor.stepHit.add(this.stepHit);
	}

	public override function destroy():Void
	{
		super.destroy();

		Conductor.beatHit.remove(this.beatHit);
		Conductor.stepHit.remove(this.stepHit);
	}

	public function handleFunctionControls():Void {}

	override function update(elapsed:Float)
	{
		super.update(elapsed);

		handleFunctionControls();
	}

	override function onFocus():Void
	{
		super.onFocus();
	}

	override function onFocusLost():Void
	{
		super.onFocusLost();
	}

	function createWatermarkText()
	{
		// Both have an xPos of 0, but a width equal to the full screen.
		// The rightWatermarkText is right aligned, which puts the text in the correct spot.
		// Their xPos is only changed when there's a notch on the device so it doesn't get covered by it.
		leftWatermarkText = new FlxText(0, FlxG.height - 18, FlxG.width, '', 12);
		rightWatermarkText = new FlxText(0, FlxG.height - 18, FlxG.width, '', 12);

		// 100,000 should be good enough.
		leftWatermarkText.zIndex = 100000;
		rightWatermarkText.zIndex = 100000;
		leftWatermarkText.scrollFactor.set(0, 0);
		rightWatermarkText.scrollFactor.set(0, 0);
		leftWatermarkText.setFormat("VCR OSD Mono", 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		rightWatermarkText.setFormat("VCR OSD Mono", 16, FlxColor.WHITE, RIGHT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);

		add(leftWatermarkText);
		add(rightWatermarkText);
	}

	function reloadAssets()
	{
		// Create a new instance of the current state, so old data is cleared.
		FlxG.resetState();
	}

	public function stepHit():Bool
	{
		return true;
	}

	public function beatHit():Bool
	{
		return true;
	}

	/**
	 * Refreshes the state, by redoing the render order of all sprites.
	 * It does this based on the `zIndex` of each prop.
	 */
	public function refresh()
	{
		sort(SortUtil.byZIndex, FlxSort.ASCENDING);
	}

	@:nullSafety(Off)
	override function startOutro(onComplete:() -> Void):Void
	{
		FunkinSound.stopAllAudio();
		onComplete();
	}

	public override function openSubState(targetSubState:FlxSubState):Void
	{
		super.openSubState(targetSubState);
	}

	function onOpenSubStateComplete(targetState:FlxSubState):Void {}

	public override function closeSubState():Void
	{
		super.closeSubState();
	}

	function onCloseSubStateComplete(targetState:FlxSubState):Void {}
}
