Reviewer: Claude-Subagent (Skill semantische-pruefung)

# Review: KlGG `rueckstand_general_unter` (Allaussage zu § 12 Abs 2 lit a gegen § 6 Abs 2 lit d)

Geprüft: Änderung in `AustrianLawLean/KlGG/Kuendigung.lean` (neuer Satz `rueckstand_general_unter`, `example`, Docstring von
`rueckstandsfrist_beispiele`). Quelle: KlGG-Gesamttext im Zwischenspeicher (`.ris-cache/GF_10011324_2026-12-17.html`), kein Netz.
`lake build AustrianLawLean.KlGG.Kuendigung --wfail` läuft grün.

## Wortlaut

§ 6 Abs 2 lit d: Generalpächter, Mahnung „nach Eintritt der Fälligkeit“ mittels eingeschriebenen Briefes, „länger als drei Monate“
im Rückstand. § 12 Abs 2 lit a: Unterpächter, ebenso gemahnt, „länger als einen Monat“. Das Modell (3 Monate Generalpächter,
1 Monat Unterpächter, jeweils `fristEndeAb` ab Mahnung) entspricht dem; die Zuordnung der Paragraphen in den Docstrings stimmt.
Die Lesart „Frist ab Mahnung“ ist in `rueckstandUeberFrist` als Lesart ausgewiesen (Gegenlesart ab Fälligkeit: `rueckstandUeberFristW`);
der neue Satz nennt sie und gilt für diese Lesart. Beide Seiten rechnen mit derselben Mahnung, der Satz hängt also nicht am Fristbeginn.

## Klasse 1 (verdrehte Ungleichung, Richtung)

Keine Funde. Richtung stimmt: längere Frist (3 Monate) endet nicht früher, daher „Generalpächter `ja` ⇒ Unterpächter `ja`“
und „Unterpächter `nein` ⇒ Generalpächter `nein`“. Der Beweis stützt sich auf `Datum.plusMonate_mono_monate` (gültig, ab 2000)
und `Fristende.ende_mono`; die Voraussetzungen `hd`, `h2000` stehen im Satz und im Docstring.

## Klasse 2 (Docstring sagt mehr als der Beweis)

Keine Funde.

* Beide Richtungen stehen im Satz (Konjunktion) und im Docstring (`ja ⇒ ja`, `nein ⇒ nein`).
* Über `offen` (Karfreitag-Notifikation) sagt Satz und Docstring nichts; der Docstring behauptet dazu auch nichts. Der Satz ist also
  ein Satz über `ja` und `nein`, nicht über das Verhalten bei `offen` (Hinweis, kein Mangel).
* „Die Umkehrungen gelten nicht“: `rueckstandsfrist_beispiele` (Mahnung 15. 1. 2027, Stichtag 1. 3. 2027: Unterpächter `ja`,
  Generalpächter `nein`) widerlegt beide Umkehrungen (`unter = ja` ⇏ `general = ja`; `general = nein` ⇏ `unter = nein`). Der
  Verweis im Docstring trägt, das Beispiel ist bewiesen (`decide`).
* Das `example` (Mahnung 15. 1. 2027; Stichtag 16. 4. und 15. 2. 2027) wendet beide Richtungen an und ist nicht leer (die Voraussetzungen
  werden an echten Daten erfüllt). Der Stichtag 15. 2. 2027 (Montag) liegt noch in der Frist, daher `nein`; passt zur Beschreibung.
* Der Docstring von `rueckstandsfrist_beispiele` ist jetzt richtig („der Satz für jedes Datum: `rueckstand_general_unter`“); die frühere
  Aussage „nicht bewiesen“ ist weg.

## Klasse 3 (Modellierung, Lesarten)

Keine Funde. Kein neuer Default, keine Wertungsprojektion auf `Bool`; der Satz bleibt dreiwertig. Der Satzname trägt kein `_gdw`
und behauptet keine Äquivalenz. Der Satz folgt zwar teilweise aus den Hilfssätzen, wird aber eigens bewiesen (Hausregel).

## Klasse 4 (Stil, kleine Dinge)

* Der Docstring schreibt `Datum.plusMonate_mono_monate` nur als `plusMonate_mono_monate` (ohne Modul). Der Name wird beim Bau der
  Webseite gegen die API aufgelöst; andere Module schreiben `Grundlagen.Datum.plusMonate_mono_monate` (etwa LAG/Urlaub). Empfehlung:
  den Namen vollständig schreiben, falls `verify/check_links.sh` ihn nicht auflöst (dieses Gate wurde hier nicht gelaufen).
* Der Satz ist nicht in der `-- Modultabelle:`-Zeile genannt; optional ergänzen (dann `python3 tools/module_erzeugen.py`).
* Keine Zitate in „…“ im neuen Text, Hausstil der Zitatformen eingehalten; kein `-/` im Kommentar.

Ergebnis: Änderung in Ordnung, nur die Namensschreibweise (Klasse 4) prüfen.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 4: Name `plusMonate_mono_monate` ohne Modul | Im Docstring von `rueckstand_general_unter` als `Grundlagen.Datum.plusMonate_mono_monate` geschrieben |
| Klasse 4: Satz nicht in der Modultabelle-Zeile | Bewusst nicht aufgenommen (ein Satz neben den bestehenden Schlüsselsätzen) |
