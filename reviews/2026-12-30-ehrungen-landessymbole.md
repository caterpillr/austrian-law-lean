# Review: Landessymbole Kärnten, Oberösterreich, Vorarlberg
K = KrntLSG/Landessymbole.lean, O = OoeLSG/Landessymbole.lean, V = VlbgLSG/Landessymbole.lean, F = Fragen/EhrungenSymbole.lean

## Klasse 1 (falsche Aussage oder falsches Ergebnis)

1.1 F `frage_krnt_sitzverlegung`, § 8 Abs 3 lit f K-LSG. „Darf sie es weiterführen? Nein“ folgt nicht aus dem Gesetz: Die Sitzverlegung
ist nur ein Widerrufsgrund („sind … zu widerrufen“), kein Erlöschen (anders Abs 2 und § 9 Abs 1 lit b Z 2 OÖ). Bis zum Widerruf besteht
die Berechtigung (§ 5 Abs 1 lit c). Richtig: bis zum Widerruf ja, der Widerruf ist aber Pflicht. Der Satz beweist nur `widerrufPflicht`.

1.2 F `frage_ooe_verleihung_kann`, § 8 Abs 1 OÖ. Frage „Muss … verleihen?“, Antwort „Das ist offen“, im selben Absatz „kann verleihen, muss
es aber nicht“. Aus „kann“ folgt: Nein. Offen ist nur, ob verliehen wird; das beweist `verleihungMoeglich ja nein = offen`.

1.3 F `frage_vlbg_verleihung_kann`, § 5 Abs 1 LS-G. Gleicher Fehler: „Muss das Land es ihr erlauben?“ ist auch bei erfüllten
Voraussetzungen mit Nein zu beantworten („kann“); die Begründung mit ungewissen Voraussetzungen trägt „offen“ nicht.

1.4 O `verleihungMoeglich`, § 8 Abs 1 OÖ. Die Voraussetzung „und anzunehmen ist, daß sie das Landeswappen als Ehrenzeichen führt“ fehlt
ganz (keine Eingabe, keine Annahme, nicht unter „Nicht modelliert“). Verdienste `ja`, diese Prognose verneint: Modell `offen`, Gesetz
`nein`. Ob die Prognose auch zur ersten Alternative (Leistungen) gehört, ist eine Lesart und zu benennen.

1.5 V `verwendungUnzulaessig`, § 9 LS-G. Docstring: „Die Verwendung der Landessymbole ist unzulässig, soweit …“. Abs 1 nennt nur Wappen,
Landesflagge (samt Dienstflagge) und Hymne. Das Siegel ist nach Abs 2 ausnahmslos unzulässig; für das Siegel gäbe `nein nein = nein`
das Gegenteil. Abs 2 fehlt auch unter „Modelliert“ und „Nicht modelliert“.

## Klasse 2 (Grenze, Stichtag, Wertung als Tatsache)

2.1 F `frage_ooe_aufloesung`, § 9 Abs 1 lit b Z 1 OÖ: Auflösung ist nicht Untergang. Ein Verein mit Abwicklungsbedarf besteht nach der
Auflösung fort (§ 27 VerG, aus eigener Kenntnis, nicht nachgelesen). Das „Ja“ gilt erst ab dem Ende der Rechtspersönlichkeit.
Ebenso V Kopf, Lesart zu § 5 Abs 4: „Ende der Person (Auflösung, Löschung)“.

2.2 O `Erloeschenslage.zweckAenderung`: „wesentliche Änderung“ des maßgebenden Zweckes (§ 9 Abs 1 lit b Z 3) ist eine Wertung, als `Bool`.

2.3 V `Widerrufslage.nachtraeglichBekannt`, § 5 Abs 5 lit b: Ob die Voraussetzungen (öffentliche Interessen, Gemeinnützigkeit) nie
gegeben waren, enthält Wertungen; als `Bool` geführt, ohne ausgewiesene Annahme.

2.4 O `fuehrungVerboten`: Das Gesetz gilt seit 1. November 1997. Die Funktion gibt für frühere Tage `ja`/`nein`
(z. B. 1990, `.keine` → `ja`). Der Kopf verspricht außerdem `offen` vor 2014 auch für die Verleihung nach § 8; `verleihungMoeglich`
hat keinen Stichtag und „Geltungsbeginn“ sagt das Gegenteil.

2.5 K `widerrufPflicht`: Artikel II Abs 2 LGBl. 29/2025 (Anl. 3) führt am 1. Mai 2025 anhängige Verfahren nach altem Recht weiter.
Die Funktion entscheidet allein nach dem Stichtag; weder Eingabe noch Annahme.

2.6 F `frage_vlbg_geschaeftsschild` und V Kopf „Nicht modelliert § 2“: § 2 Abs 1 lässt genügen, dass der Eindruck „erweckt werden kann“.
„Nein, wenn es den Eindruck … erweckt“ verengt das. Nach dem Sachverhalt ist die Antwort ohne Bedingung Nein (auch § 9 Abs 1 lit a).

## Klasse 3 (Formulierung)

3.1 K `widerrufPflicht`: Zitat „ist … zu widerrufen“ steht nicht in § 8 Abs 3 („sind von der Landesregierung zu widerrufen“).
3.2 K `erlischt` / `Befugnis.organ`: § 8 Abs 2 gilt nur für das „nach § 6 verliehene“ Recht; „im Rahmen ihrer Funktionen“ (§ 5 Abs 1
lit a) sollte unter „Annahmen“ stehen.
3.3 O Kopf: § 12 sei „eine Liste ohne Rechtsfolge außer § 12 Abs 3“; § 13 Abs 1 Z 5 bestraft jede Zuwiderhandlung gegen § 12.
3.4 O `Widerrufslage.voraussetzungWeggefallen`: „lit a“, § 9 Abs 2 OÖ hat keine Literae.
3.5 K Kopf: § 6 (lit a „und“ lit b, „darf“) bleibt als „ohne Rechenregel“ weg, die gleich gebauten § 8 Abs 1 OÖ und § 5 Abs 1 Vbg sind modelliert.

Gelesen: die drei Gesetzestexte (ganz, Stand 31. 12. 2026), INDEX.md, die drei Module und das Fragenmodul.
Nicht geprüft: Anlagen (Bilder), frühere Fassungen, Materialien, VerG im RIS, Build und Gate, Dokumentnummern über INDEX.md hinaus.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1.1 Sitzverlegung-Frage | Frage umgestellt auf „Muss … entzogen werden?“ mit Ja (Widerruf ist Pflicht; bis dahin besteht die Berechtigung). `Fragen/EhrungenSymbole.lean`, `frage_krnt_sitzverlegung`. |
| 1.2 OÖ Verleihung „kann“ | Antwort „Nein“, Satz `ooeLSG_verleihung_kann` (nie `ja`) und Frage mit `≠ ja`. |
| 1.3 Vbg Verleihung „kann“ | Antwort „Nein“, Frage mit `≠ ja`, Satz `vlbgLSG_verleihung_kann` mit Stichtag. |
| 1.4 OÖ Prognose fehlte | Eingabe `prognose` mit „und“ an „Leistungen oder Verdienste“ verknüpft; Lesart im Kopf benannt. |
| 1.5 Vbg Siegel | `verwendungUnzulaessig` nimmt ein `siegel`-Flag: Siegel ausnahmslos `ja`; Abs 2 mit `@key`. |
| 2.1 Auflösung ≠ Untergang | OÖ-Frage auf den Untergang umgestellt, Auflösung ausdrücklich ausgeschlossen; Vbg-Kopf: Lesart, Auflösung allein ist nicht das Ende. |
| 2.2 Zweckänderung als Bool | Wertung `zweckAenderung`; `erlischt` gibt `Wertung` (`ja`, `nein` oder die Wertung). Beispiele angepasst. |
| 2.3 Vbg „nachträglich bekannt“ | Wertung `voraussetzungenNieGegeben` ersetzt die Tatsache des Bekanntwerdens. |
| 2.4 OÖ vor 1997 | `gesetzBeginn` 1. 11. 1997: `fuehrungVerboten` gibt davor `offen`; Beispiel `ooeLSG_grundlage_vor_2014` erweitert. Verleihung und Erlöschen ohne Stichtag (im Kopf benannt). |
| 2.5 Anl. 3 anhängige Verfahren | Kopf und Annahmen: Übergangsrecht nicht gerechnet; Funktionen nur für Sachverhalte nach dem Stichtag. |
| 2.6 Vbg „Eindruck erweckt werden kann“ | Frage „Das ist offen“, Satz `fuehrungVerboten offen .keine = offen`. |
| 3.1 Zitat „ist … zu widerrufen“ | Doc geändert auf „sind von der Landesregierung zu widerrufen“. |
| 3.2 „im Rahmen ihrer Funktionen“ | Annahme im Kopf (Eingabe `fuehrung`). |
| 3.3 § 12 OÖ | Kopf: § 12 Abs 1 und 2 nicht modelliert, Abs 3 und § 13 Abs 1 Z 5 benannt. |
| 3.4 „lit a“ bei § 9 OÖ | Doc: „§ 9 Abs 2 erster Fall“. |
| 3.5 § 6 K-LSG | Kopf erklärt die Wertungen lit a und b und die Befugnis `verliehen`. |

Nicht erledigt, mit Grund: keine. Offene Punkte stehen in `PR.md`.
