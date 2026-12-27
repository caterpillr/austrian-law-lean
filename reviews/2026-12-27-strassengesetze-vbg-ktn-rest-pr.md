# Gegenprüfung: Straßengesetze Vorarlberg und Kärnten, Folgearbeit (27. 12. 2026)

Geprüft: `VbgStrG/{Zustimmung,Erhaltung}.lean`, `KtnStrG/{Rechte,Schutz}.lean`, `Fragen/StrassenVbgKtnRest.lean` und die geänderten
Zuordnungen gegen die Texte im Zwischenspeicher. Nichts neu vom RIS geholt, nichts gebaut. Die Texte der §§ 65, 67, 68 VbgStrG und
§§ 73, 74 K-StrG liegen nicht im Zwischenspeicher; die Angaben dazu sind ungeprüft.

Eigene Antworten vor dem Lesen des Modells (Grenztage 13./14. 4. und 11./12. 5. 2026 beim Wanderweg, 6./7. 5. 2026 und 6. 3. 2028
beim Zaun) stimmen mit dem Modell überein, ausgenommen Fund 1. Klasse 1: kein Fund. Doppelte Satznamen: keine.

## Klasse 2: Widerspruch zum Rechtstext

1. **`frage_vbg_zufahrt_kauf`: Antwort „Nein“ zu weit.** Die Frage setzt voraus, dass „an der Zufahrt und ihrer Benützung nichts
   Wesentliches geändert wird“. § 6 Abs 2 VbgStrG verlangt die neue Zustimmung „bei Änderungen“ der Zufahrt (jede) und nur bei der
   Benützung erst bei „wesentlichen Änderungen“. Gegenbeispiel: kleiner baulicher Umbau der Zufahrt nach dem Kauf. Laut Frage „Nein“,
   laut Gesetz und laut `VbgStrG.Benuetzung.zufahrt` (Vorhaben `.aenderung`) ist eine neue Zustimmung nötig. Vorschlag: „wenn die
   Zufahrt nicht geändert wird und sich ihre Benützung nicht wesentlich ändert“.

## Klasse 3: überzogen oder nicht mitbewiesen

2. **Sätze, die nur die Definition entfalten, ohne Ausweis, teils als Befund.** `grundbuch_allein_nie_ja`,
   `ohne_erloeschensklausel_nein`, `anzeigeklausel_nur_bei_zugehoerigkeit` (`KtnStrG/Rechte.lean`),
   `nachfolger_zufahrt_und_sondergebrauch`, `wirtschaft_nur_bei_beschraenkung` (`VbgStrG/Zustimmung.lean`), `radweg_kein_sichtabstand`,
   `gemeindestrasse_abs3_schweigt` (`KtnStrG/Schutz.lean`). Im Docstring als Entfaltung kennzeichnen. Der Befund „Die
   Zufahrtserlaubnis geht auf den neuen Eigentümer über“ nennt außerdem die Lesart nicht.
3. **`VbgStrG.Zustimmung.verlegbar`: `ja` nur notwendig.** § 33 Abs 5 erlaubt die Verlegung „nach Maßgabe des Abs. 6“. Das Ergebnis
   `ja` kommt auch ohne Verständigung oder bei Verweigerung ohne Bescheid. Im Docstring ergänzen: `ja` heißt nur, dass Abs 5 Satz 1
   nicht entgegensteht.
4. **`@key 20000752/p33/abs5` deckt Satz 2 mit** (Erhaltungspflicht ab Verlegung, Duldungspflicht sinngemäß), den keine Definition
   abbildet. Auf Satz 1 einschränken und Satz 2 modellieren oder als nicht modelliert führen.

## Klasse 4: kleinere Unschärfen

5. `Fragen`: „Nein, im Modell nicht … (als Lesart)“ (`frage_vbg_zufahrt_kauf`) und „(im Modell als erfüllt angenommen)“
   (`frage_vbg_beschraenkung`) verstoßen gegen die Fragenform. Bei der zweiten fehlt, dass die Gemeindevertretung durch Verordnung
   beschränkt.
6. Hartes `nein`/`false`, wo der Satz nur eine Pflicht begründet, ohne Hinweis im Docstring: `KtnStrG.Schutz.aufforderungsPflicht`
   (ohne Verlangen), `KtnStrG.Rechte.teilstueckAufzulassen` (nicht entbehrlich; der Weg nach § 6 Abs 1 Satz 1 bleibt),
   `rekultivierungNoetig`. Ergänzen: „`false`/`nein` heißt: diese Stelle verpflichtet nicht“.
7. `VbgStrG.Erhaltung.entschaedigungBau`: Dass die Unmöglichkeit durch den Straßenbau verursacht ist („verursachten“), ist weder
   Eingabe noch genannte Annahme.
8. `verweigerung_nach_verlegung_zu_spaet`: Der Docstring („nie sicher rechtzeitig“) ist schwächer als der Satz (`some .nein`); die
   Voraussetzung `hf` (Frist ab Verständigung abgelaufen) fehlt im Namen.
9. Kopf von `VbgStrG/Zustimmung.lean`, Rechtsprechung: „die Eingabe `wanderweg` schließt sie ein“; diese Eingabe gibt es nur in
   `VbgStrG.Wegefreiheit`.
10. Modultabelle: `VbgStrG/Erhaltung.lean` nennt „Schutz am Bodensee“, obwohl § 38 Abs 5 nicht modelliert ist; `KtnStrG/Schutz.lean`
    nennt „Bausperre erlassen und aufheben“, das Aufheben (§ 41 Abs 2 Satz 2) fehlt. Nach der Änderung `module_erzeugen.py`.

## Nachgelesen: als wirkungslos geführte Stellen

* § 7 Abs 5 VbgStrG (Kostentragung): hat eine Ausnahme („soweit in diesem Gesetz nichts anderes bestimmt ist“); die Begründung
  „Rechtsfolge folgt allein aus der Voraussetzung“ passt nur ungenau (Klasse 4).
* § 62 Abs 3 VbgStrG (Versuch): im Docstring von `hoechststrafeCent` in der Eingabe `uebertretung` genannt; in Ordnung.
* § 64 Abs 4 bis 6 VbgStrG: Übergang und abgelaufene Anpassungsfristen; in Ordnung.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Frage `frage_vbg_zufahrt_kauf` neu gefasst (Zufahrt unverändert, Benützung nicht wesentlich geändert); der Satz prüft zusätzlich beide Fälle von `VbgStrG.Benuetzung.zufahrt`. |
| 2 | Die sieben Sätze als „Ausgewiesen“ gekennzeichnet (ebenso bleibt `wirtschaft_nur_bei_beschraenkung` erhalten); Befunde und Modultabellen nennen die Funktionen statt der Entfaltungssätze; beim Befund zur Nachfolge steht die Lesart. |
| 3 | Docstring von `verlegbar` ergänzt. |
| 4 | `@key` auf Satz 1 eingeschränkt, Satz 2 als nicht modelliert mit Grund. |
| 5 | „im Modell“ aus beiden Antworten entfernt, Gemeindevertretung und Verordnung genannt. |
| 6 | Hinweis „diese Stelle verpflichtet nicht“ in den drei Docstrings. |
| 7 | Die Verursachung durch den Bau steht als Bedeutung der Eingabe `unmoeglich` im Docstring. |
| 8 | Satz umbenannt in `verweigerung_nach_frist_und_verlegung_zu_spaet`, Docstring an die Aussage angeglichen. |
| 9 | Verweis auf die Eingabe `wanderweg` ersetzt. |
| 10 | Beide Modultabellenzeilen berichtigt. |
| 11 | § 7 Abs 5 VbgStrG eigens mit seinem Vorbehalt geführt. |

## Abschließende Durchsicht

* `frage_vbg_acker`: Die Antwort nennt jetzt die Frist von zwei Jahren ab Kenntnis (§ 38 Abs 7).
* K-StrG §§ 73 und 74 (Verweise, Umsetzungshinweise) im RIS nachgelesen: ohne Wirkung auf die modellierten Bestimmungen.
