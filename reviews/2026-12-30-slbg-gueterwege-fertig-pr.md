# Review vor dem PR: Salzburger Güter- und Seilwegegesetz 1970 (`AustrianLawLean/SbgGSG/`, `Fragen/SbgGSG.lean`)

Nur gelesen: kein Build, kein RIS-Abruf. Zuerst eigene Antworten aus dem Gesetzestext und den Signaturen, dann Vergleich mit dem Modell.
Grundlage: Gesamttext (30. 12. 2026), gespeicherte Vorfassungen, LGBl Nr 79/2014, gespeicherte VwGH-Texte zu §§ 13, 14, 20.
Die gerechneten Grenztage (Jahrestag, 14. Tag, 1. 12. 2014, Strafrahmen 2002 und 2014, § 31 VStG, § 24 Abs 2) stimmen mit den eigenen überein, außer unten.
Die beiden Zitate aus VwGH Ra 2024/07/0161 stimmen; `einbeziehungPflicht` gibt bei Spannung zu Recht `offen`. Zu § 14 Abs 4 widerspricht in den gelesenen Texten nichts.

## Klasse 1: falsches Ergebnis

### 1-1 `Anlagen.lean`, `duldungWasserSchnee`: „notwendig“ gilt nicht für das Wasser

§ 6 Abs 2 verlangt, „den Abfluss des Wassers vom Weg auf ihren Grund und die notwendige Ablagerung des … Schnees“ zu dulden. „Notwendig“ gehört nur zur Ablagerung.
Das Modell verlangt `notwendig` für beides. `duldungWasserSchnee ⟨2026,6,1⟩ .ja .nein .nein = .nein`: Ein Nachbar mit reinem Wasserabfluss (kein Schnee abzulagern)
müsste danach nicht dulden. `beispiel_duldung` schreibt dieses Ergebnis fest.

Behebung: zwei Funktionen, `duldungWasser stichtag angrenzend gefahr` und `duldungSchnee stichtag angrenzend notwendig gefahr`; Beispiele, Frage, Modultabelle anpassen.

### 1-2 `Bringungsrecht.lean`, `entschaedigungsfrist`, Zweig `.ja`: Altrechte gelten als verfristet

Der Zweig `.ja` liest nur `inbetriebnahme`. `entschaedigungsfrist .ja ⟨2012,1,1⟩ ⟨2015,1,1⟩ ⟨2018,6,1⟩ = .nein`: Das Recht wurde 2012 eingeräumt, als § 2 Abs 10 keine Anspruchsfrist hatte
(Vorfassung, vom Modulkopf selbst genannt). Ob die neue Frist solche Rechte erfasst, regelt § 24 nicht. Der Zweig `.nein` gibt für dasselbe Einräumungsdatum `offen`.

Behebung: im Zweig `.ja` bei `inFassung einraeumung ≠ .ja` das Ergebnis `offen` geben; Beispiel mit diesen Daten.

### 1-3 `Bringungsrecht.lean`, `entschaedigungsfrist`: Schaden aus späteren Sicherungsmaßnahmen

§ 2 Abs 10 Satz 1 und 3 erfassen auch Nachteile aus Maßnahmen zur gefahrlosen Benutzbarkeit, mit Frist ab deren Beendigung. Bei einem Recht mit Anlage liest das Modell
das Maßnahmenende gar nicht: Inbetriebnahme 10. 1. 2016, Maßnahmen beendet 1. 6. 2025, Antrag 1. 7. 2025 ergibt `nein`. Der Anspruch wäre danach verjährt, bevor der Schaden entstanden ist.
Ob der zweite Halbsatz die Maßnahmen verdrängt, lässt der Wortlaut offen.

Behebung: Eingabe für die Anspruchsart (Einräumung oder Maßnahme). Bei Maßnahme und Anlagenrecht beide Lesarten rechnen, bei Abweichung `offen`; unter „Lesarten“ nennen.

## Klasse 2: irreführend oder Bedingung fehlt

### 2-1 `Bringungsrecht.lean`, `faelligkeit` und `zweiWochenFrist`: Einspruch

§ 16 Abs 2 Satz 5 lässt nur dann fällig werden, wenn kein Einspruch erhoben wurde. `faelligkeit` hat dafür keine Eingabe und liefert auch bei erhobenem Einspruch einen Fälligkeitstag.
Satz 3 verlangt den Einspruch schriftlich beim Obmann oder der Obfrau (seit 1. 12. 2014). Das ist weder Eingabe noch unter „Nicht modelliert“ genannt; ebenso wenig, ob der Postlauf zählt.

Behebung: `faelligkeit (zugang) (einspruchErhoben : Wertung)`, bei `ja` und `offen` kein Tag. Die Form im Docstring von `zweiWochenFrist` als vorausgesetzt nennen (`geltendAm` = Einlangen, Postlauf nicht geprüft).

### 2-2 `Fragen/SbgGSG.lean`, `frage_slbg_entschaedigung`: Voraussetzung fehlt

Das „Nein“ gilt nur, wenn das Recht weder Errichtung noch Ausgestaltung einer Anlage umfasst; sonst läuft die Frist ab Inbetriebnahme oder Überprüfung. Die Frage („einen Weg zu benützen“) sagt das nicht,
und der Satz prüft nur `dreiJahresfrist`, nicht `entschaedigungsfrist`.

Behebung: in die Frage „ohne dass er dort etwas bauen oder ausbauen darf“ aufnehmen und `entschaedigungsfrist .nein …` beweisen.

### 2-3 Modulköpfe, „Nicht modelliert“: Stellen mit Rechtsfolge fehlen oder sind falsch begründet

* § 12 Abs 1 Satz 1 (bei geänderten Verhältnissen „ist auf Antrag das Bringungsrecht … abzuändern“, soweit öffentliche Interessen nicht verletzt werden): weder modelliert noch genannt.
* § 6 Abs 1 Satz 2 (Duldung der Ableitung von Oberflächenwasser): genannt sind nur Satz 1 und Abs 3.
* § 8 Abs 1 und 2 (Recht auf Mitbenützung gegen Beitrag, Anspruch auf Beitrag): als „Bemessung, Ermessen, Verfahren“ abgetan; es sind Rechte, die auch bestimmen, ob eine Benützung nach § 22 Abs 1 Z 1 rechtswidrig ist.
* § 23: „nur Fassungsbezug, keine Rechtsfolge“ stimmt nicht. Abs 2 macht alte Rechte und Genossenschaften zu solchen nach diesem Gesetz, Abs 3 ordnet für anhängige Verfahren altes Recht an, Abs 4 die Löschung im Grundbuch.

Behebung: modellieren oder einzeln mit zutreffendem Grund nennen; im Prüfblatt §§ 8 und 23 nicht als „no effect“ führen. (§ 17 ist als dritter geprüfter „no effect“-Paragraph vertretbar, weil er nur die Aufsicht regelt.)

### 2-4 `Bringungsrecht.lean`, `einraeumungPflicht`: mitentschiedene Bewilligungen

`ja` heißt „Pflicht zur Einräumung“. Ist nach § 2 Abs 4 Satz 1 eine Rodungs- oder wasserrechtliche Bewilligung nötig, entscheidet die Agrarbehörde darüber selbst nach Forst- und Wasserrecht.
`andereBewilligungen` erfasst laut Docstring nur Satz 3. Fehlt die Bewilligungsfähigkeit, gibt das Modell trotzdem `ja`.

Behebung: Eingabe `rodungUndWasserHindernNicht` oder `andereBewilligungen` auf alle nach Abs 4 nötigen Bewilligungen erstrecken.

### 2-5 `Bringungsrecht.lean`, „Befunde“: keine Befunde

Alle drei Punkte geben nur Definitionen oder den Wortlaut wieder (gemeinsamer Baustein im Code; gleiche Frist für Zahlung und Einspruch; die Höchstbeträge). Außerdem sagt Punkt 1 „ob sie an einem Wochenende endet,
bleibt offen“; offen ist, ob sich ein Ende am Wochenende verschiebt.

Behebung: Abschnitt streichen oder auf die offene Verschiebung beschränken und richtig formulieren.

## Klasse 3: kleiner

* 3-1 `Anlagen.lean`, `befoerderungUnentgeltlich`: „Seilweg mit Personenbeförderung“ ist keine Eingabe; im Docstring als Annahme nennen.
* 3-2 `Anlagen.lean`, `einloesungsanspruch`: `.nein .ja = .ja` entscheidet, dass § 4 Abs 1 Satz 2 kein Errichtungsrecht nach Satz 1 voraussetzt. „Dies gilt auch“ lässt beides zu. Bei dieser Kombination `offen` oder als Lesart nennen.
* 3-3 `Bringungsrecht.lean`, `Verstoss.anlage` und `strafrahmen`: Vor dem 1. 12. 2014 erfasste Z 1 keine Verstöße gegen Verordnung oder Bescheid. Diese Bedingung steckt unsichtbar in `tat`; der Docstring des Konstruktors nennt alle drei ohne Zeitangabe. Ergänzen.
* 3-4 `genehmigungHindertNicht`, `unbegrenztEinzuraeumen` (Identität), `stehtVerhandlungNichtEntgegen`, `einspruchWeiterzuleiten` (bloße Verneinung): als reine Wortlautwiedergabe kennzeichnen; in der Modultabelle nicht als Schlüssel führen.
* 3-5 `Fragen/SbgGSG.lean`, `frage_slbg_einspruch`: ergänzen, dass der Einspruch schriftlich beim Obmann oder der Obfrau einzubringen ist.
* 3-6 `Anlagen.lean`, „Rechtsprechung“: Der Verweis auf `Bringungsrecht` deckt §§ 3, 4, 6, 7, 9, 11 und 12 nicht ab (dort nur Suchläufe und Aussagen zu §§ 2 Abs 10, 16, 22). Sagen, dass zu diesen Paragraphen nicht gezielt gesucht wurde.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1-1 | `duldungWasser` und `duldungSchnee` getrennt. |
| 1-2, 1-3 | `entschaedigungsfrist`: mit Anlagenrecht vor der Fassung `offen`; bei Nachteilen aus Maßnahmen nur ein übereinstimmendes Ergebnis beider Anknüpfungen. |
| 2-1 | `faelligkeit` hat die Eingabe `einspruchErhoben`; Form und Einlangen im Docstring. |
| 2-2 bis 2-5 | Frage eingeschränkt, „Nicht modelliert“ ergänzt, Bewilligungen nach § 2 Abs 4 in einer Eingabe, „Befunde“ auf den belegten Punkt gekürzt. |
| 3-1 bis 3-6 | Docstrings ergänzt, bloße Wiedergaben ausgewiesen; die Lesart zu § 4 Abs 1 Satz 2 ist benannt. |

## Nachprüfung der Korrekturen

Ein weiterer unabhängiger Durchgang über die Korrekturen fand nur Lücken in Voraussetzungen, Docstrings und Übersichtstexten (ein Fall in Tirol: die Sportkletter-Funktionen setzen nun ausdrücklich eine befugnispflichtige Tätigkeit voraus). Sie sind nachgezogen.
