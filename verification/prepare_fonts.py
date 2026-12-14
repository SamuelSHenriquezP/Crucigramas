from pathlib import Path
import re, urllib.request, urllib.parse, concurrent.futures, json

packages = json.loads(Path('.dart_tool/package_config.json').read_text())['packages']
package_uri = next(package['rootUri'] for package in packages if package['name'] == 'google_fonts')
package_root = Path(urllib.request.url2pathname(urllib.parse.urlparse(package_uri).path))
base = package_root / 'lib/src/google_fonts_parts'
out = Path('verification/fonts')
out.mkdir(parents=True, exist_ok=True)
jobs = []
methods = [('libreBaskerville', 'LibreBaskerville'), ('plusJakartaSans', 'PlusJakartaSans'), ('playfairDisplay', 'PlayfairDisplay'), ('inter', 'Inter')]
theme = Path('lib/theme/editorial_theme.dart').read_text(encoding='utf-8')
for method in set(re.findall(r'GoogleFonts\.(\w+)\(', theme)):
    if method not in {m for m, _ in methods}:
        methods.append((method, method[0].upper() + method[1:]))
for method, family in methods:
    source = (base / f'part_{method[0]}.g.dart').read_text(encoding='utf-8')
    block = source[source.index('  static TextStyle '+method+'('):]
    block = block[:block.index('    return googleFontsTextStyle(')]
    for weight, digest in re.findall(r'fontWeight: FontWeight.w(\d+),\s*fontStyle: FontStyle.normal,\s*\): GoogleFontsFile\(\s*\'([a-f0-9]+)\'', block):
        if weight in (['400','500','600','700','800'] if method in ['libreBaskerville','plusJakartaSans','playfairDisplay','inter'] else ['400','700']):
            jobs.append((out / f'{family}_{weight}.ttf', digest))
def fetch(job):
    path, digest = job
    if not path.exists():
        with urllib.request.urlopen(f'https://fonts.gstatic.com/s/a/{digest}.ttf', timeout=25) as response:
            path.write_bytes(response.read())
    return path.name
with concurrent.futures.ThreadPoolExecutor(max_workers=8) as pool:
    print(list(pool.map(fetch, jobs)))
(out / 'manifest.json').write_text(json.dumps({digest: path.name for path, digest in jobs}, indent=2))
