# Semantische Prüfung: Wiener Kindergarten, Bewilligung, Aufsicht, Verordnung, Räume

Geprüfte Dateien:
- `AustrianLawLean/WrKGG/Bewilligung.lean`
- `AustrianLawLean/WrKGG/Aufsicht.lean`
- `AustrianLawLean/WrKGG/Verordnung.lean`
- `AustrianLawLean/WrKGG/Raeume.lean`
- `AustrianLawLean/Fragen/WienKindergartenBetrieb.lean`

Geprüft gegen den Wortlaut von WKGG (Fassung vom 14. Dezember 2026) und WKGVO (Fassung vom 28. Dezember 2026) und gegen die
gespeicherten Entscheidungstexte. Die älteren Module in `WrKGG/` wurden nicht geprüft.

Zum Ablauf: Die Antworten zu den Fragen stehen in denselben Kommentaren wie die Fragen. Der erste Durchgang war deshalb nicht
blind. Am Wortlaut nachgerechnet weiche ich bei `frage_schliessung`, `frage_stillstand` (Annahme) und `frage_flaeche` (Annahme)
ab, ebenso bei den Grenztagen zu § 8 Abs 1 und § 11 Abs 1 Z 5.

Keine Funde zu verdrehten Ungleichungen in den Zahlen der WKGVO, zu Fassungsdaten, Dokumentnummern und Namen von Personen.

## Klasse 1: falsches Ergebnis

### 1.1 `Bewilligung.meldepflichtig` verlangt die Anzeige auch bei kurzer Schließung
- `meldepflichtig .traeger (.schliessung ⟨2027,3,1⟩ (some ⟨2027,3,2⟩))` ist `true`, weil jedes Ereignis außer dem Verdacht auf
  `p == .traeger` fällt. Nach § 8 Abs 1 WKGG ist nur eine Schließung über zwei Monate oder eine dauernde anzuzeigen.
- `meldepflichtig_gdw` behauptet dasselbe.
- **Korrektur:** `anzeigepflichtig e && (e == .verdachtKindeswohl || p == .traeger)`; Satz und Docstring anpassen, ein Beispiel
  mit kurzer Schließung ergänzen.

### 1.2 Zwei und sechs Monate: um einen Tag verschoben (`anzeigepflichtig`, `laengerAlsSechsMonate`)
- `laengerAlsSechsMonate` nennt `bis_` den letzten Tag des Stillstands, `frage_schliessung` fragt nach einer Schließung „von
  1. März bis 1. Mai“.
- Ist der 1. März der erste und der 1. Mai der letzte geschlossene Tag, sind das zwei Monate und ein Tag: anzeigepflichtig. Das
  Modell sagt nein. Ebenso sind 1. Februar bis einschließlich 1. August mehr als sechs Monate, das Modell sagt `.keinGrund`.
- **Korrektur (ohne Änderung der Rechnung):** `ende` und `bis_` als ersten Tag festlegen, an dem wieder betrieben wird. Dann
  anpassen: Docstrings beider Funktionen, `Grund.stillstand`, `schliessung_zwei_monate_grenze`, `stillstand_grenze`, der Befund,
  beide Fragen („Wiedereröffnung am 1. Mai“, „am 2. Mai“) und ihre Annahmen.

### 1.3 `Raeume.nachsichtMoeglich`: der Antrag fehlt
- § 16 Abs 3 Satz 2 WKGG, auf den § 10 WKGVO verweist: Die Behörde kann die Nachsicht „auf Antrag“ erteilen.
- Das Modell liefert ohne Antrag `.ja`, und `nachsicht_gdw` nennt die Bedingungen als vollständig.
- **Korrektur:** Pflichtfeld `antrag : Bool` (ohne Antrag `.nein`), Satz und Befund anpassen. Den Widerruf der Nachsicht
  (§ 16 Abs 3 letzter Satz) unter „Nicht modelliert“ nennen.

## Klasse 2: irreführend

### 2.1 `Raeume`, „Nicht modelliert“: falsch und lückenhaft
- „Vorgaben ohne Zahl“ nennt § 7 Abs 2 bis 4. § 7 Abs 2 enthält aber 1,5 m abwaschbare Wandhöhe.
- Weder modelliert noch genannt: § 4 Abs 3 (Spielplatz, jährliche Prüfung der Spielgeräte), § 4 Abs 7 (Personaltoilette,
  Feuerlöscher, Verbandskästen), § 7 Abs 1 Z 1 (Trennwände 2 m in Hort und Familiengruppe 3 bis 10) und Z 3, § 8 Abs 1
  (Handwaschbecken, berührungsfreie Armatur).
- `toilettenMindestzahl` berücksichtigt § 7 Abs 4 (Töpfe statt Baby-WC in der Kleinkindergruppe) nicht.
- **Korrektur:** Stellen nennen oder modellieren; den Vorbehalt zu Abs 4 in den Docstring.

### 2.2 Bewilligte Projekte (§ 3 Abs 1b WKGG) fehlen in allen vier Modulen
- Ein Projekt darf von Gesetz und Verordnung abweichen, also auch von Höchstzahl, Fläche und Personal. Die Antworten „Nein“ in
  `frage_familiengruppe`, `frage_flaeche` und `frage_kuechenzelle` gelten dann nicht.
- **Korrektur:** unter „Nicht modelliert“ und im Kopf der Fragen die Annahme „kein als Projekt bewilligter Kindergarten“.

### 2.3 `frage_beschwerde` nennt die falsche Stelle
- „Annahme: Das Gericht erkennt nichts anderes zu“. Außerhalb von Z 1 und Z 6 ist auch ein Ausschluss der aufschiebenden Wirkung
  durch die Behörde möglich (§ 13 Abs 2 VwGVG; dort vor der Änderung nachlesen, für diese Prüfung lag der Text nicht vor).
- **Korrektur:** „Annahme: Die Behörde schließt die aufschiebende Wirkung nicht nach § 13 Abs 2 VwGVG aus“; ebenso im Docstring
  von `beschwerdeOhneWirkung` und beim Befund „nur in zwei Fällen“ („nach § 11 Abs 2 WKGG“).

### 2.4 `Aufsicht.Behebung.behoben`: Behebung nach Fristablauf
- Der Konstruktor sagt nicht, ob rechtzeitig behoben wurde. LVwG Wien VGW-122/008/403/2020: Es kommt bei Z 2 „lediglich darauf“
  an, ob der Mangel innerhalb der gesetzten Frist behoben wird. Wer verspätet behebt und `.behoben` wählt, erhält `.keinGrund`.
- **Korrektur:** `.behoben` = „innerhalb der Frist (bei Z 1: sofort) behoben“, verspätet ist `.unterblieben`; den Satz der
  Entscheidung im Kopf anführen. Die Gegenansicht des Verwaltungsgerichts Wien im Verfahren zu VwGH Ro 2020/10/0036
  (aufgehoben aus Verfahrensgründen) erwähnen.

### 2.5 `Verordnung`: Sammelgruppe zu anderen Zeiten
- „Nicht modelliert“ nennt die Sammelgruppe zu anderen Tageszeiten, `sammelgruppeEinePerson false …` liefert aber `.nein`.
- **Korrektur:** aus der Liste streichen und als Lesart nennen (eine einzelne Person ist nur für die Randzeiten erlaubt), oder
  die Aussage auf die Ausnahme des Satzes 2 beschränken.

### 2.6 `Aufsicht`: Modultabelle nennt § 4 Abs 1
- „§§ 4 Abs 1 bis 3 und 5“: Abs 1 (Anspruch auf Darlegung der Konzepte, Namen und Ausbildungen) ist nicht modelliert.
- **Korrektur:** „§§ 4 Abs 2, 3 und 5“; Abs 1 und 6 unter „Nicht modelliert“.

## Klasse 3 und 4: kleinere Punkte

- `Verordnung`, Befund „Liegt ein genannter Umstand vor, ist die Person ungeeignet“: `ausschluss_geht_vor` beweist das nur für
  die Waffengesetz-Vormerkung. Satz auf alle vier Umstände erweitern.
- `Bewilligung.aenderungBewilligungspflichtig` ist die Identität. Als Tatsache ohne eigene Funktion führen oder ausweisen.
- § 5 Abs 1 Satz 2 (Anspruch auf Bewilligung), § 5 Abs 2 (Auflagen bei Erteilung) und § 8 Abs 4 (Meldung der Förderstelle) sind
  weder modelliert noch als nicht modelliert genannt.
- `Bewilligung`: Die Überschrift „§ 16 Abs 5 und 7“ verspricht die Managementausbildung, modelliert ist nur Abs 7.
- `frage_flaeche`: Die Annahme muss auch „sonstige als Spielfläche eingerichtete Bodenfläche“ (§ 5 WKGVO) ausschließen.
- `frage_elternabend_jahr`: Der erste Satz ist unverständlich. Vorschlag: „Unser einziger Elternabend war am 31. August 2027.
  Zählt er für das Kindergartenjahr 2027/28?“
- `Fachkraft`: „in den letzten drei Jahren“ und „im laufenden Jahr“ sind gewählte Zählweisen für „alle 3 Jahre“ und
  „jährlich“; als Lesart nennen.
- `mindestPosten`, Z 7 lit b: Die Mischung je einer Person beider Berufe folgt nicht klar aus „zwei … oder zwei …“. Die
  Vereinfachung ist ausgewiesen; besser offen lassen.
- `Grund.paedagogik` vor dem 10. Dezember 2022: Z 3 erfasste nur die §§ 1 und 2. `zuWiderrufenAm` gibt für einen reinen
  Mangel nach § 1a dennoch `true`; im Docstring sagen.
- `Aufsicht`, Rechtsprechung: Zu VGW-122/008/403/2020 vermerkt das RIS „VwGH v. 5.11.2020; Ra 2020/10/0146; Zurückweisung“;
  ergänzen. Die Aussage zu Z 4 steht dort nur „der Vollständigkeit halber“ (Nebenbemerkung); so kennzeichnen.

## Stichprobe zum Prüfblatt

- § 9a WKGVO (nicht modelliert): Wortlaut und Einordnung passen.
- § 10a WKGG (nicht modelliert): Ermächtigung zu Auskünften, die Einordnung passt.
- §§ 4 Abs 1 bis 5, 7, 8 WKGVO („ohne Zahl bzw. genannt“): trifft nicht zu, siehe 2.1.
- Rechtsprechung zu § 11 (VGW-122/008/403/2020): Die angemessene Frist von rund eineinhalb Jahren und das Nichtvorliegen der
  Z 4 stehen im Text; Ergänzungen siehe 2.4 und oben.

## Erledigung

Jeder Fund wurde gegen Code und Text geprüft.

| Fund | Was geschehen ist |
| --- | --- |
| Meldepflicht bei kurzer Schließung | `meldepflichtig` verlangt jetzt `anzeigepflichtig`; Satz und Beispiel angepasst |
| Zählung der Monate | `ende` und `bis_` sind der erste Tag des Wiederbetriebs; Docstrings, Befund, Sätze und zwei Fragen angepasst |
| Nachsicht ohne Antrag | Eingabe `antrag` in `nachsichtMoeglich`; `nachsicht_gdw` angepasst; Widerruf der Nachsicht unter „Nicht modelliert“ |
| Liste „Nicht modelliert“ in `Raeume` | neu und vollständiger; § 7 Abs 4 genannt |
| § 3 Abs 1b WKGG | in den vier Modulen als nicht berücksichtigt genannt |
| `frage_beschwerde` | Annahme nennt kein Gericht mehr |
| `Behebung.behoben` | Docstring: sofort bzw. innerhalb der Frist |
| Sammelgruppe | nicht mehr unter „Nicht modelliert“; `nein` als Nichtgreifen der Ausnahme beschrieben |
| Modultabelle § 4 Abs 1 | gestrichen, Abs 1 und 6 unter „Nicht modelliert“ |
| `ausschluss_geht_vor` | Satz deckt jetzt jeden feststehenden Umstand |
| `aenderungBewilligungspflichtig` | gestrichen (Identität), § 6 unter „Nicht modelliert“ |
| Fragen zu Fläche und Elternabend | Annahme ergänzt, Frage neu formuliert |
| Fortbildung „drei Jahre“ | als Lesart gekennzeichnet; Z 7 lit b bleibt als genannte Vereinfachung |
| Z 3 vor dem 10. Dezember 2022 | im Docstring genannt |
| Revision gegen VGW-122/008/403/2020 | im Kopf von `Aufsicht` ergänzt |
| Stellen-Schlüssel | entfernt (freiwillig): die Gesetzesnummer `20000264` trifft im Werkzeug eine Vorarlberger Verordnung |

Nachtrag: Nach dem Review wurden die drei noch ungelesenen Entscheidungen des Landesverwaltungsgerichts Wien
(VGW-101/056/8034/2015, VGW-122/043/11295/2018, VGW-101/073/13330/2017) gelesen. Sie bestätigen den zwingenden Widerruf und die
nicht abschließende Aufzählung in § 3 Abs 4 WKGVO; ergänzt wurde bei `Behebung`, dass ohne angemessene Frist aus Z 2 und 3 nicht
zu widerrufen ist. Die Anlagen 1 bis 3 zum WKGG liegen im RIS nur als PDF vor und wurden nicht gelesen.

