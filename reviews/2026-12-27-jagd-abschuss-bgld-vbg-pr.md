# Semantische Gegenprüfung: Abschussplan und Jagdverbote im Burgenland und in Vorarlberg

Geprüft: `AustrianLawLean/BgldJagdG/Abschuss.lean`, `AustrianLawLean/BgldJagdG/Verbote.lean`, `AustrianLawLean/VbgJagdG/Abschuss.lean`,
die Fragen zu Burgenland und Vorarlberg in `AustrianLawLean/Fragen/JagdAbschussNoeOoeBgldVbg.lean`, samt den `…Am`-Formen. Zuerst
Normtext und Fragen gelesen und selbst beantwortet, dann das Modell verglichen. Nicht gebaut, keinen Code geändert.

Die Antworten der vier Fragen (6 Rehgeißen und 8: ja; Hochstand 50 m: nein; 94 von 100: nein; Meldung ja, Vorzeigen nein) stimmen mit
dem Text überein. Die Strafrahmen je Ziffer, die Nachtzeit, die 20-%-Grenze, die 5-%-Grenze und die Vorzeigepflicht stimmen.

## Klasse 1: falsches Ergebnis

### 1.1 Vor Beginn der Schonzeit „nicht strafbar“
`VbgJagdG/Abschuss.lean`, `nichterfuellungStrafbar`, `nichterfuellungStrafbarAm`, `erfuellt_nie_strafbar`.
§ 39 Abs 1 Satz 2: „… hat die Behörde mit Verordnung anzuordnen, dass der Mindestabschuss bis zu bestimmten Zeitpunkten während der
Schusszeit zu entsprechenden Teilen erfüllt sein muss.“ § 68 Abs 1 lit h erfasst, wer „den Mindestabschuss nicht nach Maßgabe des § 39
Abs. 1 erfüllt“, also auch den versäumten Teiltermin. Das Modell gibt bei `schonzeitBegonnen = false` sicher `.nein`; der eigene
Doc-Kommentar sagt, die Frist sei dort „offen“, weil Teiltermine nicht gerechnet sind. Ebenso behaupten der Zweig `mindest ≤ erlegt`
und der Satz `erfuellt_nie_strafbar` („Ein erfüllter Mindestabschuss ist nie strafbar“) zu viel: Ein Teiltermin kann versäumt sein,
auch wenn die Summe später erreicht ist.
Gegenbeispiel: Verordnung verlangt die Hälfte bis zu einem Tag in der Schusszeit; nichts erlegt, Schonzeit noch nicht begonnen.
Vorschlag: Eingabe `teiltermin : Wertung` (versäumt; Voreinstellung `.offen`); vor der Schonzeit `.nein` nur, wenn er feststehend nicht
versäumt ist, sonst `.offen`. Satz und Doc-Kommentar auf den Endtermin beschränken. Beispielzeile
`nichterfuellungStrafbar 5 4 false .nein = .nein` anpassen.

## Klasse 2: zu fest oder fehlende Bedingung

### 2.1 Stichtagsschranke prüft den Meldetag statt der Frist
`BgldJagdG/Abschuss.lean`, `vorlageRechtzeitig`, `listeRechtzeitig`; `VbgJagdG/Abschuss.lean`, `listeRechtzeitig`,
`planErlassRechtzeitig`. Geprüft wird nur `tag`. `listeRechtzeitig 2024 ⟨2024, 7, 10⟩` (Burgenland) ergibt `some .nein` nach der erst
seit 4. Juli 2024 gerechneten Fassung für eine Frist vom 1. Februar 2024; in Vorarlberg analog `listeRechtzeitig 2021 ⟨2021, 12, 9⟩`
und `planErlassRechtzeitig 2025 false ⟨2025, 7, 20⟩`. Vorschlag: wie in `verfuegung` zusätzlich den Fristtag prüfen (`none`), Beispiel
ergänzen.

### 2.2 `unterschreitungStrafbar` sagt „ja“ ohne Unterschreitung und ohne Art
`BgldJagdG/Abschuss.lean`, `unterschreitungStrafbar(Am)`. § 162 Abs 2 Z 14: „… ohne triftigen Grund in Zahl und Gliederung nicht
einhält“. Die Funktion liest nur den Grund; `unterschreitungStrafbar .nein = .ja`, auch wenn nichts fehlt oder die Zahl ein
Höchstabschuss ist (dessen Nichtausschöpfen `erfuellung` selbst `eingehalten` nennt). Vorschlag: `art festgesetzt erlegt` als Eingaben,
`.nein` außer bei `erfuellung … = .unterschritten`.

### 2.3 Freizone: Lesart fest verdrahtet
`VbgJagdG/Abschuss.lean`, `planNoetig(Am)`. § 37 Abs 1 Satz 2: „Der Abschuß des Rot-, Reh-, Gams- und Steinwildes hat jedenfalls im
Rahmen eines Abschußplanes zu erfolgen.“ Für diese vier Arten in einer Freizone gibt das Modell sicher `false`. Die Lesart ist im
Doc-Kommentar genannt, aber kein Satz zeigt den Unterschied, und „jedenfalls“ trägt auch die Gegenlesart. Vorschlag: Ergebnis
`Wertung`, für die vier Arten in der Freizone `.offen`.

### 2.4 Verwaistes Wild: „nein“ ohne Qualen ist eine Lesart
`VbgJagdG/Abschuss.lean`, `hegeabschussErlaubt`. § 40 Abs 1: „… wenn dies zur Beendigung seiner Qualen notwendig ist; dies gilt auch
für verwaistes Wild, ausgenommen Großraubwild.“ Ob „dies gilt auch“ die Qualen-Voraussetzung mitnimmt, ist nicht eindeutig (verwaistes
Wild leidet nicht schon als solches). `hegeabschussErlaubt false false true false = false`. Vorschlag: dort offen, oder die Lesart mit
Gegenlesart im Doc-Kommentar nennen und mit einem Beispiel zeigen.

## Klasse 3: fehlende Prüfung

Kein eigener Fund; die Beispiele zu 2.1 fehlen.

## Klasse 4: Text

1. `VbgJagdG/Abschuss.lean`, „Nicht modelliert“: „die Gebote und Verbote des § 27 stehen in einer Verordnung“ ist unvollständig. § 27
   Abs 1 verbietet selbst („Es ist verboten, so zu jagen, dass a) das Leben und die Gesundheit von Menschen gefährdet werden, …“), und
   § 68 Abs 1 lit c bestraft das. Vorschlag: „§ 27 Abs 1 (Weidgerechtigkeit) und die Verordnung nach Abs 2 sind nicht modelliert.“
2. `Fragen/JagdAbschussNoeOoeBgldVbg.lean`, `frage_vbg_fuenf_prozent`: Die Frage nennt Vorarlberg nicht. Vorschlag: „Die Vorarlberger
   Landesregierung sieht …“.
3. `BgldJagdG/Abschuss.lean`, `listeRechtzeitig` und `vorlageRechtzeitig`: Das Jagdjahr ist das Kalenderjahr (§ 12 Abs 2: „Das Jagdjahr
   läuft vom 1. Jänner bis 31. Dezember.“). Der Doc-Kommentar soll sagen, dass `jahr` das Jahr des Fristtags ist (Liste für das Jagdjahr
   `jahr - 1`).
4. `BgldJagdG/Verbote.lean`, `waffeVerboten`, `munitionVerbot`, `fahrzeugVerbot`: `false` heißt nur „nicht nach dieser Ziffer“ (etwa
   Armbrust nach lit a, Energie nach Z 2). Die Doc-Kommentare sollen das sagen.
5. `BgldJagdG/Abschuss.lean`, `verfolgbar`: Der Doc-Kommentar soll nennen, für welche Übertretungen § 162 Abs 6 gilt (§§ 78 bis 80,
   81 Abs 1 und 2, 82 Abs 1, 84 Abs 1, 87), nicht etwa für die Abschussliste.

## Prüfblatt

Nachgelesen: Burgenland §§ 1, 3, 83 und 170/171; Vorarlberg §§ 27, 33, 36, 41, 49. Zwei Einträge sind falsch:

* Burgenland § 83 ist außer Kraft („außer Kraft mit LGBl. Nr. 38/2024“), nicht „Schadwild u. a.“.
* Vorarlberg § 27 enthält in Abs 1 eigene gesetzliche Verbote (siehe 4.1), nicht nur eine Verordnungsermächtigung.

Nebenbei: Burgenland § 12 Abs 2 (Jagdjahr) fehlt im Blatt und wirkt auf die Bedeutung von `jahr` (4.3).

Rechtsprechung: Abfrage VwGH ‚JagdG Vlbg 1988 §40‘ wiederholt, 1 Treffer (Ra 2018/03/0018, nur Einordnung), wie im Blatt. Die im Kopf
genannte Aussage zu Ra 2025/03/0050 („ex lege“) steht im Entscheidungstext, nicht im Rechtssatz L01; sie trifft zu.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | behoben: `nichterfuellungStrafbar` hat die Eingabe `teiltermin` |
| 2.1 | behoben: auch der Fristtag muss in der gerechneten Fassung liegen (ebenso in Niederösterreich und Oberösterreich) |
| 2.2 | behoben: `unterschreitungStrafbar` nimmt Art, festgesetzte und erlegte Zahl |
| 2.3 | behoben: `planNoetig` ist eine `Wertung`, in der Freizone beim Rot-, Reh-, Gams- und Steinwild offen |
| 2.4 | behoben: `hegeabschussErlaubt` ist eine `Wertung`, verwaistes Wild ohne Qualen offen |
| 4.1 bis 4.5 | behoben |
