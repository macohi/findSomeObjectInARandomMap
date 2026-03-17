package dev.scripts;

import sys.io.File;
import haxe.xml.Access;

using StringTools;

// haxe -m dev.scripts.GenerateVersion --interp
class GenerateVersion
{
	static var TIMESTAMP:Bool = false;

	static function main()
	{
		var projectXml:Access = new Access(Xml.parse(File.getContent('Project.xml')));

		var pv:String = '';
		var nv:String = '';
		final nvd = Date.now();

		for (e in projectXml.elements)
			if (e.name == 'project')
				for (se in e.elements)
					if (se.name == 'app' && se.has.resolve('version'))
					{
						pv = se.att.resolve('version');

						if (TIMESTAMP)
							se.x.set('version', '${nvd.getTime() / 1000}');
						else
							se.x.set('version', File.getContent('version.txt'));
						nv = se.att.resolve('version');
					}

		File.saveContent('Project.xml', File.getContent('Project.xml').replace('version="$pv"', 'version="$nv"'));

		trace('previous version: $pv');
		if (TIMESTAMP)
			trace('new version: $nv ($nvd)');
		else
			trace('new version: $nv');
	}
}
