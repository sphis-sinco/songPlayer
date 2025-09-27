package funkin.data.song;

import funkin.data.song.SongData.SongMusicData;

class SongRegistry
{
	public static function parseMusicData(id:String, ?variation:String):Null<SongMusicData>
	{
		variation = variation == null ? Constants.DEFAULT_VARIATION : variation;

		var parser = new json2object.JsonParser<SongMusicData>();
		parser.ignoreUnknownVariables = false;

		switch (loadMusicDataFile(id, variation))
		{
			case {fileName: fileName, contents: contents}:
				parser.fromJson(contents, fileName);
			default:
				return null;
		}

		if (parser.errors.length > 0)
		{
			printErrors(parser.errors, id);
			return null;
		}
		return parser.value;
	}

	function loadMusicDataFile(id:String, ?variation:String):Null<JsonFile>
	{
		variation = variation == null ? 'default' : variation;
		var entryFilePath:String = Paths.file('music/$id/$id-metadata${variation == 'default' ? '' : '-$variation'}.json');
		if (!openfl.Assets.exists(entryFilePath))
			return null;
		var rawJson:String = openfl.Assets.getText(entryFilePath);
		if (rawJson == null)
			return null;
		rawJson = rawJson.trim();
		return {fileName: entryFilePath, contents: rawJson};
	}
}
