# Review AZG Paket 4 (§§ 20a bis 34), `main...azg-4`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer. Nichts gebaut, keine Mutation, kein Gate; Funktionswerte sind
von Hand aus dem Code hergeleitet. Pfade relativ zu `AustrianLawLean/AZG/`, wenn nicht anders angegeben.

**Ergebnis: nicht mergen.** K1: 3, K2: 9, K3: 3, K4: 4. Die Werkzeuge sind grün; die Fehler liegen zwischen Wortlaut und Modell.

## K1: falsches Rechtsergebnis

### K1.1 Einsicht oder Abschrift: die Voraussetzung ‚Zeiterfassungssystem‘ fehlt
`Aufzeichnungen25.lean` `zugangGleitzeit` (Def direkt vor „§ 26 Abs 8 und 9“).
§ 26 Abs 2 Satz 3: „Werden die Aufzeichnungen vom Arbeitgeber durch Zeiterfassungssystem geführt, so ist dem Arbeitnehmer nach Ende der
Gleitzeitperiode auf Verlangen eine Abschrift der Arbeitszeitaufzeichnungen zu übermitteln, andernfalls ist ihm Einsicht zu gewähren.“
Die Funktion hat nur `verlangt`. Es fehlen das Zeiterfassungssystem, die Gleitzeit und das Ende der Periode. `zugangGleitzeit false =
.einsicht` gibt ein Recht auf Einsicht, ohne dass jemand etwas verlangt. Das ‚andernfalls‘ liest das Modell als ‚ohne Verlangen‘;
näher liegt ‚ohne Zeiterfassungssystem‘. Der Doc-Text sagt selbst ‚auf Verlangen … sonst Einsicht‘.
Vorschlag: Eingaben `zeiterfassungssystem`, `periodeZuEnde`, `verlangt`; mit System und Verlangen Abschrift, ohne Verlangen `none`;
ohne System Einsicht, die zweite Lesart von ‚andernfalls‘ nennen oder dort offen lassen. Sätze nachziehen.

### K1.2 Hemmung: Verweigerung vor Fristbeginn verlängert die Frist
`Aufzeichnungen25.lean` `hemmungZ1`.
§ 26 Abs 9: „Verfallsfristen werden gehemmt, 1. solange den Arbeitnehmerinnen/Arbeitnehmern die Übermittlung gemäß Abs. 8 verwehrt wird“.
Gerechnet wird `ablauf + (uebermittelt - verwehrtAb)`, auch wenn `verwehrtAb` oder sogar `uebermittelt` vor `beginn` liegt. Beispiel:
Frist 1. April bis 30. September 2026, verwehrt ab 1. Jänner, übermittelt am 1. März (also vor Fristbeginn): Ergebnis 28. November
statt 30. September. Der Fall ist alltäglich (Verlangen vor Fälligkeit). Die falsche Richtung: Man hält einen verfallenen Anspruch für
offen.
Vorschlag: nur die Tage ab `max verwehrtAb beginn` zählen; `uebermittelt < verwehrtAb` ist unmöglich (`none`). Grenzsätze dazu.

### K1.3 30 Tage in drei Monaten: `nein` hängt am ersten Listenmonat
`Rufbereitschaft20a.lean` `bloeckeHoechstens`, `vereinbarungZulaessig`.
§ 20a Abs 1: „Der Kollektivvertrag kann zulassen, daß Rufbereitschaft innerhalb eines Zeitraumes von drei Monaten an 30 Tagen
vereinbart werden kann.“
Die festen Blöcke beginnen beim ersten Listenelement; den Beginn legt der Text nicht fest. `vereinbarungZulaessig [1,15,15] true = .nein`,
`[0,1,15,15] true = .offen`: dieselben Tatsachen mit einem leeren Vormonat ergeben etwas anderes. Liegen die Quartale so, dass der
erste Monat allein steht, ist jedes Fenster eingehalten.
Vorschlag: `.nein` nur, wenn alle drei Ausrichtungen der Blöcke (Versatz 0, 1, 2) 30 überschreiten; sonst bei Überschreitung im
gleitenden Fenster `.offen`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 Strafverweis: § 12 Abs 1 in derselben Ziffer übersehen
`Strafen28.lean` Spannung ‚Verweis auf § 20a Abs 2 Z 1 und Z 2‘, `site/fehler/azg-28-abs-2-verweis-20a-abs-2.md` ‚Folge‘,
`site/befunde.md` dritter neuer Punkt.
§ 28 Abs 2 Z 3 lit a nennt auch „die tägliche Ruhezeit … gemäß § 12 Abs. 1 bis 2d“. Sind die Bedingungen des § 20a Abs 2 nicht
erfüllt, darf nicht unterbrochen werden; dann liegt nahe, dass die ununterbrochene Ruhezeit nach § 12 Abs 1 verletzt ist, und die steht
mit richtigem Verweis in der Strafdrohung. Die Texte fragen nur, ob die Verletzung straflos ist, ohne diesen Weg zu nennen.
Der Befund zum Verweis selbst stimmt (Fassungen vom 31. August 2018, 1. September 2018 und heute verglichen; die Ziffern sind seit
1. September 2018 weg).
Vorschlag, befunde: „Ja: Ein Strafverweis zeigt seit September 2018 ins Leere. § 28 AZG nennt Ziffern in § 20a, die es nicht mehr gibt.
Straffrei ist eine zu kurze Ruhezeit dadurch nicht unbedingt, denn die allgemeine Ruhezeit ist ebenfalls unter Strafe.“ Fehlerseite und
Spannung entsprechend.

### K2.2 Rufbereitschaft: die Wochenendgrenze fehlt, „einteilen“ ohne Vereinbarung
`Fragen/RufbereitschaftUndStundenaufzeichnung.lean` `fuenfzehn_tage_rufbereitschaft`; `site/befunde.md` erster neuer Punkt.
§ 6a ARG: „Rufbereitschaft außerhalb der Arbeitszeit darf nur während zwei wöchentlicher Ruhezeiten pro Monat vereinbart werden.“
(gerechnet in `ARG.SchichtUndErsatzruhe5`; das Modul nennt sie nur im Kopf). Frage und Befund erwecken, mit zehn Tagen oder dem
Kollektivvertrag sei alles erlaubt. „Mit Kollektivvertrag sind es 30 Tage“ ist außerdem falsch verkürzt: nur, wenn er es zulässt. Und
Rufbereitschaft muss vereinbart werden; „einteilen“ setzt das voraus. `vereinbarungZulaessig` gibt `ja` aus einer nur notwendigen
Bedingung.
Vorschlag, Antwort: „Nein, nicht ohne Kollektivvertrag. Rufbereitschaft muss mit Ihnen vereinbart sein, höchstens an zehn Tagen im
Monat. Ein Kollektivvertrag kann 30 Tage in drei Monaten zulassen. Sie darf außerdem nur in zwei Wochenenden bzw. Wochenruhen je Monat
liegen.“ (Statt ‚Wochenenden bzw. Wochenruhen‘ besser ‚zwei wöchentliche Ruhezeiten‘.) Befund entsprechend.

### K2.3 „Ja, Ihr Arbeitgeber kann bestraft werden“ ohne Ausnahmen
Frage `zu_lange_arbeit_strafe`.
§ 28 Abs 12: „Abs. 1 bis 7 sind nicht anzuwenden, wenn die Zuwiderhandlung von Organen einer Gebietskörperschaft begangen wurde.“
Dazu die Ausnahmen des § 1 Abs 2 (etwa leitende Angestellte, Dienstnehmer der Länder und Gemeinden). Bei diesen Personen ist das Ja
falsch. `strafrahmen` hat keinen Eingang dafür, `organFolge` steht unverbunden daneben. Sprachlich liest sich „bei mehr als 20 Prozent
Überschreitung 218 bis 3 600 Euro“, als gälte das auch beim ersten Mal.
Vorschlag: „Ja, in der Regel. Beim ersten Mal sind es 72 bis 1 815 Euro, im Wiederholungsfall 145 bis 1 815 Euro und bei mehr als
20 Prozent Überschreitung 218 bis 3 600 Euro. Für leitende Angestellte gilt das Gesetz nicht, und bei Stellen von Bund, Land oder
Gemeinde gibt es statt der Strafe eine Anzeige.“ (Vorher § 1 Abs 2 prüfen.)

### K2.4 Hochofen: ‚heiß‘ verlangt, wo Abs 4 es nicht sagt
`GefaehrlicheArbeiten21.lean` `erfasst`.
§ 22 Abs 4: „Die Bestimmungen der Abs. 1 und 2 gelten auch für Reparaturarbeiten (Zustellungen) in Hochöfen, soweit mit
Kohlenstoffsteinen gearbeitet wird.“ § 22 Abs 3 definiert nur „heiße Öfen oder heiße Konverter“. `erfasst (.hochofen true) 250 true =
false`. Ob das Erfordernis über den Verweis mitgeht, ist eine Lesart.
Vorschlag: beim Hochofen ohne 30 °C `offen`, oder die Lesart im Doc nennen und als Spannung führen.

### K2.5 Arbeit nach langer Reise: `nicht verletzt` ohne Grundlage
`Rufbereitschaft20a.lean` `tagMitReise`.
§ 20b Abs 2: „Durch Reisezeiten können die Höchstgrenzen der Arbeitszeit überschritten werden.“ `tagMitReise 240 600 720` meldet
keine Verletzung: vier Stunden Arbeit nach zehn Stunden Reise, Tag 14 Stunden. Ob die Grenze dann durch die Reise oder durch die Arbeit
überschritten ist, sagt der Satz nicht; die Reihenfolge ist keine Eingabe.
Vorschlag: bei `arbeit ≤ höchstens < arbeit + reise` und Arbeit nach der Reise `offen`, oder als Annahme nennen. Die Frage zur
Zugfahrt („Die Arbeit ohne Reise muss aber innerhalb der Grenze bleiben“) mitziehen.

### K2.6 Antworten ohne Stichtag
`Aufzeichnungen25.lean` `aufzeichnungsUmfang`, `pausenaufzeichnungEntfaellt`, `uebermittlungGeschuldet`, `hemmungZ2`.
Kopf: „§ 26 Abs 3, 5, 5a, 8 und 9 gelten in dieser Gestalt seit 1. Jänner 2015“; keine dieser Funktionen hat ein Datum. In der Fassung
vom 1. Jänner 2010 (`NOR40090343`, gelesen) verlangte Abs 3 kumulativ ‚überwiegend außerhalb der Arbeitsstätte‘ und weitgehend
selbstbestimmt, Abs 5 nur die Betriebsvereinbarung. Für 2014 ist `aufzeichnungsUmfang .ja false false = some .dauerDerTagesarbeitszeit`
damit falsch. `hemmungZ2` gibt auch für Fristen vor 2008 `ja`, obwohl `Uebergang29.hemmungUebergang` sie ausschließt (§ 34 Abs 21
Satz 2); die beiden sind nicht verbunden. 8ObA9/23s und RS0132479: Abs 8 gilt nur für Abrechnungsperioden ab 2015.
Vorschlag: Stichtag bzw. Fristbeginn als Eingabe, davor `none`/`offen`; sonst im Doc ‚rechnet nur die geltende Fassung; Datum prüft der
Aufrufer‘.

### K2.7 `schonAusserKraft` übergeht Abs 29
`Uebergang29.lean` `ausserKraft`.
§ 34 Abs 29 Satz 1 letzter Satzteil: „Gleiches gilt für das Außerkrafttreten von § 32c Abs. 9.“ `ausserKraft 29 = none`, also
`schonAusserKraft 29 ⟨2026,1,1⟩ = false`. Der Doc-Text zählt die Außerkrafttretenssätze auf, als wäre die Liste vollständig.
Vorschlag: Fall 29 mit demselben Tag wie `inkraft 29`, Grenzsatz, Doc ergänzen.

### K2.8 Befunde-Kopf: „Zehn Tage zu viel Rufbereitschaft“
`Strafen28.lean` **Befunde** erster Punkt. Gemeint ist mehr als zulässig vereinbart; ‚zehn Tage zu viel‘ sagt, erst ein Überschreiten
um zehn Tage sei strafbar.
Vorschlag: „Rufbereitschaft über das Erlaubte hinaus oder mangelhafte Aufzeichnungen: 20 bis 436 Euro“.

### K2.9 Fristen-Seite: nur eine der zwei Hemmungen
`site/fristen.md`, Punkt ‚Stundenaufzeichnungen‘. Es fehlt § 26 Abs 9 Z 2 („wenn wegen des Fehlens von Aufzeichnungen … unzumutbar
ist“); wer keine Aufzeichnungen hat, liest hier nichts darüber. Die erste Zeile verlangt außerdem nicht ausdrücklich das Verlangen für
die Hemmung. § 26 Abs 9 nennt nur Verfallsfristen.
Vorschlag: „Verlangen Sie Ihre Stundenaufzeichnungen nachweislich, am besten schriftlich; das geht einmal im Monat kostenlos. Solange
Sie sie dann nicht bekommen, steht eine Verfallsfrist still. Sie steht auch still, wenn man ohne Aufzeichnungen Ihre Arbeitszeit nicht
zumutbar feststellen kann. Eine schon abgelaufene Frist lebt nicht wieder auf, und von der Verjährung sagt die Regel nichts.“

## K3: fehlende Prüfung

* **K3.1** `Rufbereitschaft20a.lean` `unterbrechungZulaessig`: Das Ende der zwei Wochen ist `einsatz.plusTage 14` mit eigenem Vergleich
  (AGENTS: Fristende nie so). Ist der 14. Tag ein Sonntag oder Feiertag, sagt das Modell am Folgetag sicher `nein`. Dasselbe Verfahren
  in `hemmungZ1` (dort im Kopf als Annahme genannt, aber nicht als `offen` gerechnet). Vorschlag: am freien Endtag `offen` bis zum
  nächsten Werktag; Grenzsatz mit Wochenende.
* **K3.2** `@key` mit halber Rechnung: `p26/abs2/satz3` (K1.1); `p34/abs29/satz1` (K2.7); `p22/abs2/satz2` steht an `bewertet`, das
  die Grenze („jedoch darf die … Wochenarbeitszeit nicht überschritten werden“) nicht rechnet (das tut `nichtVolleWocheOk`, ohne `@key`).
* **K3.3** Rechtsprechung: VfGH ist in keinem der fünf Module abgefragt (VwGH und VfGH ausdrücklich nicht bei §§ 21 bis 23 und 29 bis
  34). Eine Rechtssatz-Suche beim VfGH nach ‚Arbeitszeitgesetz‘ liefert fünf Entscheidungen, darunter B300/80 (§ 28) und B505/79 (§ 28
  Abs 1, § 9 VStG); nicht gelesen. Vorschlag: nachholen, Ergebnis in `Strafen28` eintragen.

## K4: Text

* **K4.1** `Strafen28.lean`, Rechtsprechung VwGH Ra 2017/11/0066 (`…L04`): Der Rechtssatz sagt mehrere Übertretungen je Arbeitnehmer
  und das fortgesetzte Delikt. „Überschreitung der täglichen und der wöchentlichen Grenze sind verschiedene Delikte“ steht dort nicht.
  Streichen oder die richtige Fundstelle angeben.
* **K4.2** `Aufzeichnungen25.lean`, Annahme Fortlaufshemmung: Die ErläutRV 319 BlgNR 25. GP 20 (wiedergegeben in 9ObA103/18i) sagen,
  die Hemmung „solange andauern soll, als die Übermittlung verwehrt wird“. Das stützt die Rechnung; als Fundstelle nennen.
* **K4.3** Frage `stundenliste_verlangen`: Das Ja gilt nur, wo das AZG gilt (nicht für leitende Angestellte, § 1 Abs 2). Ein Halbsatz
  genügt.
* **K4.4** `verfallshemmung_ohne_stundenliste`: „wenn man die wirkliche Arbeitszeit sonst nicht zumutbar feststellen kann“ ist für
  Laien schwer. Vorschlag: „wenn sich Ihre Stunden ohne die Aufzeichnungen nur mit unzumutbarem Aufwand feststellen lassen“, und
  ergänzen: „oder solange man Ihnen die verlangten Aufzeichnungen nicht gibt“.

## Antworten auf die Fragen

* **Paket/Stand:** 18 neue Dokumentnummern in `stand/`, keine verloren, jede im Kopf zitierte vorhanden. Alle Nummern aus der
  Paket-Stellenliste vorhanden.
* **`reiseRuhezeitOk`:** In der jetzigen Fassung fehlt gegenüber Abs 3, 4 und § 12 Abs 2 keine Voraussetzung; was vorher entfernt
  wurde, ist aus den Commits nicht zu sehen. Die Grenze ‚zweimal je Woche‘ rechnet nur `verkuerzungenOk`.
* **Fragen:** Alle sechs haben Frage und Antwort, höchstens fünf Sätze, eindeutige Satznamen. Das Land nennen sie nicht.
* **§ 20a Abs 2:** acht Stunden, vier Stunden und zwei Wochen werden zugleich verlangt. Dreimonatszeitraum siehe K1.3.
* **§ 26 Abs 9:** Hemmung nur für Verfall, nicht für Verjährung (Wortlaut); Ablauf beendet die Hemmbarkeit (8ObA9/23s [22], gelesen).
  RS0134817 und RS0132479 richtig wiedergegeben.
* **§ 28:** Rahmen aller Absätze und Ziffern gegen den Text verglichen: stimmt. Der Unterschied zur Fassung bis 30. Mai 2025 (‚und 9‘
  in Abs 6 Z 1 lit a) stimmt. Keine Doppelzuordnung.
* **§ 32:** ‚Der frühere § 32 ist außer Kraft‘ stimmt (§ 34 Abs 8); heute steht dort die Richtlinienliste.
* **§ 34:** Die Tage je Absatz stimmen mit dem Text; Abs 29, 39 und 40 hängen an Kundmachungen, die nicht geprüft sind.
* **`@nicht-modelliert`:** tragen (Vermerk-, Auskunfts-, Vollzugs- und Katalogstellen).
* **Zweite Modelle:** einziger Treffer § 6a ARG (K2.2).
* **Übersichtsseiten:** `betraege.md` und `altersgrenzen.md` brauchen aus diesem Paket nichts (Strafrahmen gehören nicht dorthin).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `vereinbarungZulaessig`, `dreiMonate…`, `bloecke…` | § 20a Abs 1 | Abweichung K1.3, K2.2 |
| `unterbrechungZulaessig` | § 20a Abs 2 | Wortlaut stimmt; Fristende K3.1 |
| `blosseRufbereitschaft` | RS0051403, C-344/19 | stimmt |
| `reisezeitLiegtVor` | § 20b Abs 1 | stimmt |
| `tagMitReise` | § 20b Abs 2 | Abweichung K2.5 |
| `reiseRuhezeitOk` | § 20b Abs 3, 4 | stimmt |
| `verkuerzungenOk`, `anzurechnendeMinuten` | § 20b Abs 5, Abs 4 Satz 2 | stimmt |
| `pauseAlsArbeitszeit` | § 21 Satz 2 | stimmt |
| `heiss`, `volleWocheOk`, `bewertet`, `nichtVolleWocheOk` | § 22 Abs 1 bis 3, 5 | stimmt |
| `erfasst` | § 22 Abs 1, 4 | Abweichung K2.4 |
| `aushangInhalt` | § 25 | stimmt |
| `pausenaufzeichnungEntfaellt`, `aufzeichnungsUmfang`, `fuehrtAufzeichnungen` | § 26 Abs 2 bis 5a | stimmt (Stichtag K2.6) |
| `pflichtenBeiSelbstaufzeichnung` | § 26 Abs 2, 4 | stimmt für Gleitzeit; ohne Gleitzeit gibt es keine ‚Periode‘ |
| `zugangGleitzeit` | § 26 Abs 2 Satz 3 | Abweichung K1.1 |
| `uebermittlungGeschuldet` | § 26 Abs 8 | stimmt |
| `hemmungZ1`, `hemmungZ2` | § 26 Abs 9 | K1.2, K2.6 |
| `abs4Greift`, `rahmenAbs6`, `strafrahmen` | § 28 Abs 1 bis 7 | stimmt |
| `gesondertJePerson`, `tatortIstFeststellungsort`, `organFolge` | § 28 Abs 8, 11, 12 | stimmt |
| `fortgeltend`, `altVereinbarungGilt`, `altBescheidWirksam`, `zaehltNicht` | §§ 29, 31, 32b | stimmt (Einzelzahl statt Gruppenvergleich ist genannt) |
| `inkraft`, `hemmungUebergang`, `schonAusserKraft` | §§ 33, 34 | K2.7 |

## Werkzeuge

`stellen.py --streng` 0 Fehler (18 Warnungen in fremden Dateien); `--bericht` für §§ 1 bis 34: 838 Stellen, keine ungenannte (auch keine
Lücke aus Paket 1 bis 3); `hinweise.py` 0; `zitate.py` online je Modul OK; `zitate_gate.py` unter Bestand; `check_sources.sh
--ohne-tests` OK; `kernlogik.py` 0 harte Verstöße; doppelte Satznamen: keine; `test_uebersicht_fristen.py` OK. Gruppe in
`site/build.py` nur ergänzt.

## Nicht geprüft

Lean-Bau, Mutation und Gate; `site/build.py --check-only`. BGBl. I 42/2016, 124/2008, 189/2023, 19/2025 und 53/2018 (Novellentext,
Kundmachungstage). Die Druckluft- und Taucherarbeiten-Verordnung. Im Volltext nicht gelesen: 8ObA77/18h, 9ObA71/04p, die
VfGH-Entscheidungen; OLG Wien 7Ra11/26b, 9ObA34/10f und 9ObA8/18v nur an den tragenden Stellen; RS0051981, RS0051988 und RS0051543
nur über das Zitatwerkzeug. EuGH C-344/19 und C-55/18 nur die zitierten Wendungen. Zwölf Abrufe der Rechtsprechung (Suchen und
Entscheidungstexte) plus Rechtssätze aus dem Zwischenspeicher.

## Erledigung

Alle 19 Befunde am Normtext geprüft und bestätigt; keiner zurückgewiesen. Zu § 26 wurde die RIS-Fassung zum 1. Jänner 2010 gelesen.

* **K1.1:** `zugangGleitzeit` hat Zeiterfassungssystem, Ende der Periode und Verlangen; Ergebnis ist Abschrift (ja/nein) und Einsicht (dreiwertig).
  Beispiel: Ohne System Einsicht auch ohne Verlangen (`⟨false, .ja⟩`), mit System ohne Verlangen keine Abschrift, Einsicht offen. Lesart von
  ‚andernfalls‘ unter den Wortlautfragen. Statt `none` trägt das Ergebnis die beiden Rechte getrennt.
* **K1.2:** Nur verwehrte Tage in der laufenden Frist zählen; Übermittlung vor der Verweigerung und Ende vor Beginn sind `none`. Beispiel: Verwehrt
  ab 1. Jänner und vor Fristbeginn übermittelt ändert nichts. Weitere Verweigerungszeiträume: neuer Aufruf (Docstring).
* **K1.3:** `nein` nur, wenn alle drei Ausrichtungen 30 überschreiten; `azg_ruf_leere_monate` beweist, dass ein leerer Monat vorn oder hinten
  nichts ändert. Beispiel: `[1,15,15]` und `[0,1,15,15]` sind beide offen. `[11,10,10]` ist damit offen statt nein.
* **K2.1:** Fehlerseite, Wortlautfrage und `site/befunde.md`: ‚nicht unbedingt straffrei‘, Weg über § 12 Abs 1 als nahe liegend, ohne
  Entscheidung.
* **K2.2:** `vereinbarungZulaessig` prüft zusätzlich die wöchentlichen Ruhezeiten (`ARG.SchichtUndErsatzruhe5.rufbereitschaftOk`). Beispiel:
  `[10]` mit drei Ruhezeiten ist nein. Frage neu gefasst.
* **K2.3:** Neue Funktion `strafrahmenFuer` mit Alter, Ausnahmen des § 1 Abs 2 (`AZG.Geltungsbereich1.azgGilt`) und handelndem Organ. Beispiel:
  Bäckerei oder Organ des Landes: kein Rahmen. Antwort neu.
* **K2.4:** `erfasst` dreiwertig; Hochofen bis 30 °C offen, Wortlautfrage.
* **K2.5:** `tagMitReise` mit Angabe, ob nach der Reise gearbeitet wird. Beispiel: 4 Stunden Arbeit nach 10 Stunden Reise: offen. Frage
  nachgezogen.
* **K2.6:** `aufzeichnungsUmfang`, `pausenaufzeichnungEntfaellt` und `uebermittlungGeschuldet` mit Datum, vor 2015 `none`; `hemmungZ2` mit
  Fristbeginn über `Uebergang29.hemmungUebergang` (vor 2008 nein). Beispiel: 31. Dezember 2014 `none`.
* **K2.7:** `ausserKraft` kennt Abs 29 (§ 32c Abs 9, 15. Juni 2016), Grenzsatz am 14. und 15. Juni.
* **K2.8:** Befundzeile berichtigt. **K2.9:** Text der Fristen-Seite in drei Sätzen, Sollwerte nachgezogen (ein ‚eine‘ weniger).
* **K3.1:** `unterbrechungZulaessig` nimmt einen Kalender; freier 14. Tag bis zum nächsten Werktag offen. `hemmungZ1` gibt ein `Ende`
  (am freien Tag beide Enden); auch eine Verweigerung zwischen rechnerischem und verschobenem Ende bleibt offen.
* **K3.2:** `p26/abs2/satz3` und `p34/abs29/satz1` mit den Befunden erledigt; `p22/abs2/satz2` steht an `nichtVolleWocheOk`.
* **K3.3:** Fünf VfGH-Rechtssätze gelesen und in `AZG.Strafen28` eingetragen (B300/80 und B505/79 zu § 28; drei ohne Bezug zu § 28).
* **K4.1:** Satz gestrichen. **K4.2:** Fundstelle 9ObA103/18i ergänzt. **K4.3, K4.4:** Fragen neu gefasst.
* **Nachgeholt:** Kundmachungstage 10. Juni 2016 (Inkrafttreten 15. Juni 2016), 31. Dezember 2023 und 30. Mai 2025 stimmen mit dem Modell.
  8ObA77/18h gelesen, Wiedergabe im Kopf genauer gefasst. Die `**Art:** Wortlautfrage`-Einträge sind jetzt Wortlautfragen ohne eigenen
  Rechtssatz.

**Signaturen:** `zugangGleitzeit`, `pausenaufzeichnungEntfaellt`, `aufzeichnungsUmfang`, `uebermittlungGeschuldet`, `hemmungZ1`, `hemmungZ2`,
`vereinbarungZulaessig`, `unterbrechungZulaessig`, `tagMitReise` (samt `Tag`), `erfasst`; neu `strafrahmenFuer`, `bloeckeAb`, `verschoben`.
Keine davon war veröffentlicht, daher keine Zeile in `CORRECTIONS.md`.

**Offenes:** Beginn des Dreimonatszeitraums; Lesart ‚andernfalls‘; Hochofen ohne 30 °C; Arbeit nach der Reise; Verschiebung des Endes einer
gehemmten Verfallsfrist. Kein Gate, kein Vollbau, `site/build.py` nicht gelaufen.

**Mutation** (`tools/mutiere.py -j 1`, nur geänderte und neue Definitionen): `Aufzeichnungen25` 64 gültig, 63 getötet, 1 überlebt
(`hemmungZ1`, ‚vor‘ gegen ‚bis‘ beim Fristbeginn: bei gleichen Tagen liefern beide Zweige dasselbe, gleichwertig; `verschoben` ohne gültigen
Mutanten); `Rufbereitschaft20a` 68 von 68; `GefaehrlicheArbeiten21` 7 von 7; `Strafen28` 7 von 7 (im ersten Lauf 3 Überlebende bei den
durchgereichten Angaben, Beispiele ergänzt); `Uebergang29` 52 von 52.
