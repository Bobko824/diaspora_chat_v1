$p = "lib\screens\home_screen.dart"
$bak = "$p.my_gallery.bak"
Copy-Item $p $bak -Force
$raw = [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8) -replace "`r`n", "`n"
if ($raw -notmatch "_myGalleryPaths") {
  $raw = $raw -replace "(?m)^(\s*String\?\s+_myAvatarPath[^\n]*\n)", "`$1  final List<String> _myGalleryPaths = <String>[];`n"
}
if ($raw -notmatch "draftGalleryPaths") {
  $raw = $raw -replace "(?m)^(\s*String\?\s+draftAvatarPath\s*=\s*_myAvatarPath;\s*\n)", "`$1          final List<String> draftGalleryPaths = List<String>.from(_myGalleryPaths);`n"
}
if ($raw -notmatch "_myGalleryPaths\s*\.\.\s*clear\(\)") {
  $raw = $raw -replace "(?m)^(\s*_myAvatarPath\s*=\s*draftAvatarPath;\s*\n)", "`$1                  _myGalleryPaths..clear()..addAll(draftGalleryPaths);`n"
}
$anchor = "          // Account Info Card (Phone, Email, Name, Bio)"
$card = "          Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: _surfacePlum, borderRadius: BorderRadius.circular(16), border: Border.all(color: _champagneGold.withValues(alpha: 0.2))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(children: [const Text('My Gallery', style: TextStyle(color: _champagneGold, fontSize: 13, fontWeight: FontWeight.w700)), const Spacer(), TextButton.icon(onPressed: () async { try { final picker = ImagePicker(); final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 85); if (picked == null) return; setSheetState(() => draftGalleryPaths.add(picked.path)); } catch (_) {} }, icon: const Icon(Icons.add_photo_alternate_outlined, color: _champagneGold, size: 18), label: const Text('Add Photo', style: TextStyle(color: _champagneGold, fontSize: 13)))]), const SizedBox(height: 8), if (draftGalleryPaths.isEmpty) const Text('Only you can add or remove photos in your gallery.', style: TextStyle(color: Colors.white60, fontSize: 12)) else SizedBox(height: 84, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: draftGalleryPaths.length, separatorBuilder: (_, __) => const SizedBox(width: 8), itemBuilder: (context, idx) { final path = draftGalleryPaths[idx]; return Stack(children: [ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(File(path), width: 84, height: 84, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(width: 84, height: 84, color: _bgPlum, child: const Icon(Icons.broken_image, color: Colors.white54)))), Positioned(top: 4, right: 4, child: InkWell(onTap: () => setSheetState(() => draftGalleryPaths.removeAt(idx)), child: Container(padding: const EdgeInsets.all(2), decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle), child: const Icon(Icons.close, size: 14, color: Colors.white))))]); }))])),`n          const SizedBox(height: 12),"
if ($raw -notmatch "const Text\('My Gallery'" -and $raw.Contains($anchor)) {
  $raw = $raw.Replace($anchor, "$card`n$anchor")
}
[IO.File]::WriteAllText($p, ($raw -replace "`n", "`r`n"), (New-Object Text.UTF8Encoding($false)))