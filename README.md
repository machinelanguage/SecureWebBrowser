# Secure Browser (Delphi 10.4)

WebView2/Edge Chromium kullanan VCL tarayıcı projesi.

## Davranış

- İlk açılışta parola belirlenir; sonraki açılışlarda içerik yüklenmeden parola sorulur.
- Pencere küçültülünce sekmeler gizlenir. Yeniden görünür olduğunda parola doğru girilmeden hiçbir web içeriği gösterilmez.
- **Hızlı gizle** düğmesi, içeriği derhal kilitler ve pencereyi taskbar'a küçültür.
- Açık sekmeler kapanışta `SecureBrowser.ini` içindeki başlangıç listesine yazılır ve sonraki açılışta yeniden açılır.

## Gereksinim

Delphi 10.4 ve Microsoft Edge WebView2 Runtime. `Vcl.Edge` birimi/TEdgeBrowser bileşeni Delphi kurulumunda etkin olmalıdır.

## Derleme

`SecureBrowser.dproj` dosyasını Delphi 10.4 ile açıp Win32 veya Win64 hedefi için derleyin.

Parola karması INI dosyasında SHA-256 olarak tutulur. Dağıtımda bunun yerine Windows Credential Manager veya DPAPI ile korunmuş bir değer kullanmanız önerilir.
