# Review 25. 12. 2026 (zweite Durchsicht): Straßengesetze Steiermark, Oberösterreich, Tirol (Pflichten, Enteignung)

Inoffiziell, keine Rechtsauskunft.

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: erst eigene Antworten aus den Gesetzestexten und den Fragen, dann
Vergleich mit den Modellen, danach die Erledigung des ersten Reviews. Nachgelesen aus den als wirkungslos vermerkten Teilen: Stmk §§ 48, 50,
58b; Oö. §§ 39, 40; Tir §§ 59, 60, 64, 67 (Gesamtfassungen im Zwischenspeicher). RIS nicht abgefragt, Lean nicht gebaut.

Ergebnis: kein Fund der Klasse 1. Die Zahlen, Grenzen und „und/oder“ der Rechenregeln stimmen an den geprüften Stellen.

## Klasse 2: sachliche Widersprüche

1. **`frage_stmk_sechs_wochen`** (`Fragen/StrassenPflichten.lean`). Die Frage nennt nur „Ihren Antrag“. Die Sechswochenfrist steht allein
   in § 24 Abs 1 Z 4 (Ausnahme von Baufluchtlinie und Abstandsverboten nach Z 1 und 2). Für den Anschluss nach § 25a, unmittelbar ein
   naheliegender Antrag an die Straßenverwaltung, sieht § 25a Abs 2 keine Wartezeit vor: Dort ist das „Nein“ falsch. Außerdem läuft die
   Frist „nach Einlagen des Antrages“; ein „Antrag vom 2. März“ kann später eingelangt sein, dann ist auch „ab dem 14. April“ falsch.
   Vorschlag: „Ihr Antrag auf eine Ausnahme vom Bauverbot an der Straße (§ 24) ist am 2. März 2026 eingelangt“. Auch der Docstring von
   `ersatzAntraegbar` sollte sagen, um welche Zustimmung es geht.
2. **Befundseite, Umsatzverluste** (`site/befunde.md`, „Was Anrainer von Landesstraßen …“): „mittelbare Folgen einer Enteignung wie
   Umsatzverluste werden nicht vergütet“. So liest man, Umsatzverluste seien stets mittelbar. Der erste Review (Fund 2) gilt laut
   Erledigung auch für die Befundseite, dort ist er nicht umgesetzt. Vorschlag: „Vergütet wird nur, was unmittelbar durch die Enteignung
   verursacht ist; Umsatzeinbußen, die auch ohne sie eingetreten wären, nicht“.
3. **Jaucheverbot als Rechtsprechung** (`site/befunde.md`, derselbe Eintrag; Kopf von `StmkStrG/Pflichten.lean`, `## Befunde`, zweiter
   Punkt): Das Verbot sei „nach der Rechtsprechung“ an Veränderungen ab 1963 gebunden. VwGH 1320/78 betraf die Zustimmungspflicht auf
   Interessentenwegen; die Übertragung auf das Verbot nennt das Modul selbst **Analogie** (Docstring `ableitungZulaessig`). Vorschlag: an
   beiden Stellen „in Analogie zu VwGH 1320/78“, auf der Befundseite besser ganz als Lesart des Modells.
4. **§ 47 Abs 3 als modelliert ausgegeben** (`StmkStrG/Pflichten.lean`, `## Nicht modelliert`: „Abs 3 (Bedingungen im Bescheid) außer der
   Behörde“). Eine Funktion zur Behörde nach § 47 Abs 3 (Landesregierung bei Z 1, 2, 2a, 3 und 4 lit b, sonst Gemeinde) gibt es nicht;
   der Tag `@nicht-modelliert …/p47/abs3` begründet nur die Bedingungen. Vorschlag: die Zuständigkeit modellieren oder „außer der Behörde“
   streichen und sie als nicht modelliert nennen.

## Klasse 3: überzogen, fehlende Voraussetzung

5. **`raeumungDeckelEingehalten`, Schutz- und Bannwald** (`StmkStrG/Anrainer.lean`). Für Schutzwald kommt `false` heraus, also „Grenze
   nicht eingehalten“, auch bei 100 cm. § 26 Abs 3 erfasst diese Wälder gar nicht. Ein `false` wirkt wie ein Verstoß. Vorschlag: `none`;
   `schutzwald_ausgenommen` entsprechend.
6. **§§ 61 und 62 Tirol ohne Stichtag** (`TirStrG/Enteignungsverfahren.lean`). `giltAb62` wird nirgends verwendet, obwohl Kopf und
   Prüfblatt für die Zeit vor dem 10. 7. 2002 `none` zusagen. `bedarfNachgewiesen` gibt für eine Straße nach Anlage 3 zeitlos `ja`
   (Abs 3 gab es davor laut Modulkopf nicht). Vorschlag: `…Am`-Funktionen mit `giltAb62` oder die Zusage im Kopf einschränken.
7. **Erledigung von Fund 5 unvollständig: `ausuebungMoeglich`** trägt weiter `@key p71/abs3/satz1`. Satz 1 lässt den Erwerb mit dem
   rechtskräftigen Ausspruch eintreten, die Funktion verlangt zusätzlich die Zahlung. Vorschlag: Tag entfernen und Satz 1 eigens
   modellieren (Erwerb genau mit Rechtskraft) oder als nicht modelliert führen.
8. **`@key p52/abs2` an `beendigungsauftrag`** (`TirStrG/Pflichten.lean`) deckt auch Satz 2 (bei Gefahr im Verzug Veranlassung ohne
   Verfahren). Die Funktion bildet ihn nicht ab, und `ohneVerfahrenVeranlassen` ist nur § 50 Abs 2 zugeordnet. Vorschlag: Tag je Satz und
   `ohneVerfahrenVeranlassen` auch `p52/abs2/satz2` geben.

## Klasse 4: Unschärfen

9. `beseitigungsBehoerde`: „Z 1 bis 3 schließt die Eisenbahn-Zufahrtstraßen (Z 2a) ein“. Nach § 7 Abs 1 sind die
   Eisenbahn-Zufahrtstraßen Z 2; Z 2a sind die Zufahrtstraßen zu bedeutenden Infrastruktureinrichtungen.
10. `frage_stmk_dachwasser`: Der Satz setzt `veraenderungNach1963 = true`, die Frage sagt das nicht. „genügt die Zustimmung“ gilt nur für
    § 26 Abs 2; andere Genehmigungen und § 25 Abs 7 (Verschlammung) bleiben. Ein Halbsatz genügt.
11. Befundseite: Die Überschrift „Was Anrainer von Landesstraßen dulden müssen“ passt nicht. Die Regeln gelten nicht nur für
    Landesstraßen, und der Text handelt von Gebühren, Enteignung und Abwasser, nicht von Duldungen.
12. Tirol § 75a (Beschwerden gegen berechtigende Bescheide ohne aufschiebende Wirkung, Zuerkennung auf Antrag) steht weder im Modell noch
    unter „Nicht modelliert“ oder im Prüfblatt, obwohl die Parallele Oö. § 38a modelliert ist.

## Erster Review: Nachprüfung

Halten: Funde 1, 3, 4, 6 bis 13 (Privatstraße: § 1 Abs 1 und §§ 34, 35 nachgelesen; die öffentliche Privatstraße ist erfasst).
Teilweise: Fund 2 (Befundseite, oben 2), Fund 5 (oben 7 und 8). Von den Punkten der Klasse 4 ist die Analogie zu 1320/78 im Docstring
nachgezogen, in den Befunden nicht (oben 3).

## Stichproben an den „wirkungslosen“ Teilen

Stmk §§ 48 und 50 (Enteignungsanspruch, Verfahren) und § 58b (statischer Verweis auf das EisbEG) ändern kein gerechnetes Ergebnis. Oö.
§ 40 Abs 7 (Rückübereignung alter Enteignungen) ist im Modul `Enteignung` genannt. Tir §§ 59, 60, 64 und 67: keine Altfallregel und keine
Ausnahme für die modellierten Bestimmungen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `frage_stmk_sechs_wochen` nennt die Ausnahme nach § 24 und das Einlangen. |
| 2, 11 | Befunde-Eintrag neu gefasst: nur unmittelbar verursachte Nachteile; neue Überschrift. |
| 3 | Befundseite und Kopf von `StmkStrG/Pflichten.lean` nennen die Analogie. |
| 4 | „außer der Behörde“ gestrichen; Zuständigkeit nach § 47 Abs 3 als nicht modelliert genannt. |
| 5 | Nicht geändert: In Schutz- und Bannwäldern kann nach § 26 Abs 3 keine Räumung verlangt werden, also hält keine Entfernung die Grenzen ein. Die Funktion bestand vor diesem Beitrag. |
| 6 | `bedarfNachgewiesenAm` und `zulaessigFuerPrivatstrasseAm` mit Stichtag 10. 7. 2002 ergänzt, mit Beispielen an der Grenze. |
| 7 | Schlüssel `p71/abs3/satz1` entfernt und als nicht modelliert geführt. |
| 8 | Schlüssel je Satz; `ohneVerfahrenVeranlassen` trägt § 52 Abs 2 Satz 2. |
| 9, 10, 12 | Docstring, Frage und ‚Nicht modelliert‘ (§ 75a) berichtigt. |

## Nachtrag: Endkontrolle vor dem Beitrag

Dritter Durchgang durch einen KI-Agenten: Gesetzestexte und Rechtssätze im RIS neu gelesen, jeder Satz gegen seinen Docstring.

| Fund | Klasse | Erledigung |
|---|---|---|
| `OoeStrG/Pflichten.lean`, `behoerdeEntscheidet`: VwGH 2011/06/0091 war als Beleg dafür angeführt, dass kein Antrag nötig sei. Der Rechtssatz verlangt einen eigenen Antrag an die Behörde. | 2 | Eingabe `antragAnBehoerde`, Satz `anschluss_braucht_eigenen_antrag`, Kopf berichtigt; ebenso die Anführung in `OoeStrG/Anrainer.lean`. |
| `TirStrG/Enteignungsverfahren.lean`, `uebereinkommenNichtAusgeschlossen`: § 69 Abs 2 lit b nennt anders als lit a nicht das Eigentum; bei anderen Rechten an einem Teil kam ein sicheres ‚nicht ausgeschlossen‘ heraus. | 3 | Ergebnis ist eine `Wertung`, dieser Fall ist `offen`. |
| Schlüssel zu weit: Oö. § 37 Abs 2 Satz 2 (Bestandnehmer), Tirol § 57 Abs 6, 7 und 10 sowie § 71 Abs 2 und 4 galten ganz als modelliert. | 3 | Schlüssel je Satz, der Rest steht unter ‚Nicht modelliert‘ oder ist zugeordnet. |
| ECLI fehlte bei vier Entscheidungen, falscher Docstring bei `Behoerde`. | 4 | Ergänzt und berichtigt. |
