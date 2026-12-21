import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Verteidiger
import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.AnklageErhebung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StGB.VorbeugendeMassnahmen

/-!
# Verfahren zur Unterbringung nach § 21 StGB (§§ 429, 430, 434 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 429 (`NOR40250151`), § 430 (`NOR40250167`), § 434 (`NOR40250171`).

Das Modul rechnet, **wann die Besonderheiten des Verfahrens zur Unterbringung gelten** (§ 430 Abs 1: bestimmte Anhaltspunkte nach RS0134359), **was sie bewirken** (Anträge des Verteidigers auch gegen den Willen, Sachverständige der Psychiatrie oder klinischen Psychologie, Beiziehung mehrerer Sachverständiger, keine Untersuchungshaft mit der Brücke zu `Haft.pruefeUhaft`, vorläufige Unterbringung von Amts wegen, kein Anschluss mit privatrechtlichen Ansprüchen), **die Verständigungen** (Abs 2) und **den Weg zum Gericht** (§ 434: Antrag auf Unterbringung oder Anklageschrift je nach Ausgang von `StGB.VorbeugendeMassnahmen.unterbringung21`; Landesgericht, anstelle des Einzelrichters das Schöffengericht mit zwei Richtern). § 429 ordnet die sinngemäße Anwendung der Strafverfahrensbestimmungen an; die Brücke zu `Verteidiger.notwendigeVerteidigung` zeigt die notwendige Verteidigung nach § 61 Abs 1 Z 2.

Zitate:
* **§ 429 StPO:**
  * § 429: „Für die Unterbringung eines Betroffenen (§ 48 Abs. 2) in einem forensisch-therapeutischen Zentrum (§ 21 StGB) gelten die Bestimmungen über das Strafverfahren sinngemäß, soweit im Folgenden nichts anderes bestimmt wird.“
* **§ 430 StPO:**
  * § 430 Abs 1 Satz 1: „Sobald aufgrund bestimmter Anhaltspunkte (§ 1 Abs. 3 StPO) angenommen werden kann, dass die Voraussetzungen für die Unterbringung in einem forensisch-therapeutischen Zentrum vorliegen, gelten folgende Besonderheiten:“
  * § 430 Abs 1 Z 1: „Der Verteidiger ist berechtigt, im Verfahren zur Unterbringung nach § 21 Abs. 1 StGB zugunsten des Betroffenen auch gegen dessen Willen Anträge zu stellen.“
  * § 430 Abs 1 Z 2 Satz 1: „Der Betroffene ist durch einen Sachverständigen der Psychiatrie, vorzugsweise eines solchen, der auch für das Fachgebiet psychiatrische Kriminalprognostik eingetragen ist, zu untersuchen.“
  * § 430 Abs 1 Z 2 Satz 2: „Steht ein Sachverständiger der Psychiatrie nicht oder nicht rechtzeitig zur Verfügung, so kann ein Sachverständiger der klinischen Psychologie bestellt werden.“
  * § 430 Abs 1 Z 3: „Zu jeder Vernehmung des Betroffenen können ein oder mehrere Sachverständige im Sinne der Z 2 beigezogen werden.“
  * § 430 Abs 1 Z 4 Satz 1: „Verhängung und Fortsetzung der Untersuchungshaft sind unzulässig.“
  * § 430 Abs 1 Z 4 Satz 2: „Befindet sich der Betroffene bereits in Untersuchungshaft, so hat das Gericht von Amts wegen über die vorläufige Unterbringung zu entscheiden (§ 431).“
  * § 430 Abs 1 Z 5: „Im Verfahren zur Unterbringung nach § 21 Abs. 1 StGB ist ein Anschluss wegen privatrechtlicher Ansprüche unzulässig.“
  * § 430 Abs 2 Satz 1: „Das nach § 109 Jurisdiktionsnorm, RGBl. Nr. 111/1895, zuständige Gericht ist unverzüglich vom Verfahren und von dessen Beendigung, gegebenenfalls mit der Anregung, einen Erwachsenenvertreter zu bestellen, zu verständigen.“
  * § 430 Abs 2 Satz 2: „Hat der Betroffene einen gesetzlichen Vertreter, so ist auch dieser zu verständigen.“
* **§ 434 StPO:**
  * § 434 Abs 1 Satz 1: „Liegen hinreichende Gründe für die Unterbringung nach § 21 Abs. 1 StGB vor, so hat die Staatsanwaltschaft einen Antrag auf Unterbringung zu stellen.“
  * § 434 Abs 1 Satz 2: „Für diesen Antrag gelten die Bestimmungen über die Anklageschrift (§§ 210 bis 215) sinngemäß.“
  * § 434 Abs 1 Satz 3: „Im Fall des § 21 Abs. 2 StGB ist die Unterbringung in einem forensisch-therapeutischen Zentrum in der Anklageschrift zu beantragen.“
  * § 434 Abs 2 Satz 1: „Über den Antrag auf Unterbringung entscheidet das Landesgericht, das für ein Strafverfahren auf Grund einer Anklage oder eines Strafantrages gegen den Betroffenen wegen seiner Tat (§ 21 Abs. 3 StGB) zuständig ist oder zuständig wäre.“
  * § 434 Abs 2 Satz 2: „Anstelle des Einzelrichters des Landesgerichts entscheidet jedoch das Landesgericht als Schöffengericht in der Besetzung mit zwei Berufsrichtern und zwei Schöffen (§ 32 Abs. 1a).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 429: 26 (gelesen: 10); § 430: 19 (gelesen: 10); § 434: 6 (gelesen: 6). **Bei § 429 sind 16, bei § 430 sind 9 weitere Treffer nicht gelesen.** Nicht abgefragt: VwGH und VfGH. Viele Rechtssätze zu §§ 429 und 430 sind zur Fassung vor dem Maßnahmenvollzugsanpassungsgesetz 2022 ergangen; ihre Absatznummern sind nicht die heutigen (siehe unten).
* § 430, OGH **RS0134359** (`ECLI:AT:OGH0002:2023:RS0134359`, 13Os30/23w; 2023-05-10): »"Bestimmte Anhaltspunkte" iSd § 430 Abs 1 StPO sind (erst) dann gegeben, wenn das Vorliegen der Unterbringungsvoraussetzungen bei einer Gesamtbetrachtung aller relevanten (kriminalistischen und medizinischen) Faktoren fallbezogen als konkret möglich erscheint. Dies abzuklären erfordert in aller Regel die Einholung von Befund und Gutachten eines (allenfalls mehrerer [s EBRV 1789 BlgNR 27. GP 14 f]) medizinischen Sachverständigen zu den iSd § 21 StGB zu klärenden Fragen.« Gerechnet in `besonderheitenGelten` (bestimmte Anhaltspunkte erst bei konkreter Möglichkeit nach Gesamtbetrachtung: notwendige Bedingung; der Rechtssatz ist von 2023 und zur geltenden Fassung des § 430 Abs 1 ergangen).
* § 429, OGH **RS0097557** (`ECLI:AT:OGH0002:1985:RS0097557`, 9Os121/85; 11Os172/85; 12Os143/89 (12Os144/89); 14Os45/91; 13Os32/92; 14Os49/93; 14Os111/93; 12Os64/94; 12Os181/94; 12Os69/95; 14Os164/96; 11Os26/16g; 2016-06-14): »Auch wenn das Gesetz in § 439 Abs 2 StPO (ebenso wie in § 429 Abs 2 Z 2 StPO) die Untersuchung durch mindestens einen Sachverständigen vorsieht, so gelten doch die Regeln der §§ 118 Abs 2 und 134 Abs 1 StPO auch im Einweisungsverfahren uneingeschränkt, wonach zwei Sachverständige nur ausnahmsweise zuzuziehen sind.« Gerechnet in `mehrereSachverstaendigeZulaessig` (zwei Sachverständige nur ausnahmsweise; der Rechtssatz ist von 1985 und nennt § 429 Abs 2 Z 2 und § 439 Abs 2 in der früheren Zählung; seit der Neufassung steht in Z 3 ‚ein oder mehrere Sachverständige‘: Lesart als Eingabe, bei verschiedenem Ergebnis offen).
* § 429, OGH **RS0101647** (`ECLI:AT:OGH0002:1984:RS0101647`, 11Os169/84; 16Os59/91; 12Os127/16t; 13Os19/20y; 12Os124/20g; 2020-12-07): »Ist ein Sachverständiger in die Liste als Sachverständiger auf dem Gebiet der Nervenkrankheiten und Geisteskrankheiten eingetragen, erfüllt er die Voraussetzungen des § 429 Abs 2 Z 2 StPO, ohne daß es darauf ankäme, ob er auch Facharzt für Psychiatrie ist.« Gerechnet in `sachverstaendigerNachZ2` (Eintragung auf dem Gebiet der Nervenkrankheiten und Geisteskrankheiten genügt; zur früheren Zählung § 429 Abs 2 Z 2; der Rechtssatz wird bis 2020 bestätigt, der Wortlaut der früheren Fassung wurde nicht abgerufen: Lesart als Eingabe).
* § 430, OGH **RS0129383** (`ECLI:AT:OGH0002:2014:RS0129383`, 15Os38/14y; 2014-04-23): »Ein gemäß § 430 Abs 6 StPO unzulässiger Anschluss wegen privatrechtlicher Ansprüche an das Verfahren zur Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 1 StGB ist vom Erstgericht gemäß § 67 Abs 4 Z 1 StPO zurückzuweisen.« Gerechnet in `anschlussZurueckzuweisen` (Zurückweisung nach § 67 Abs 4 Z 1; zur früheren Zählung § 430 Abs 6, heute Abs 1 Z 5: Lesart als Eingabe; ob § 67 Abs 4 Z 1 in der heutigen Fassung noch so lautet, wurde nicht geprüft).
* § 434, OGH **RS0122048** (`ECLI:AT:OGH0002:2007:RS0122048`, 11Os50/07y; 12Os27/18i (12Os28/18m); 2018-03-16): »Die Bestimmung des § 434 Abs 1 erster und dritter Satz StPO, welche den Übergang von einem Strafverfahren zu einem Unterbringungsverfahren und umgekehrt ermöglicht, ist auch dann sinngemäß anzuwenden, wenn sich die Zurechnungsunfähigkeit des dringend Tatverdächtigen auf Grund einer geistigen oder seelischen Abartigkeit höheren Grades erst nach vorangegangener Verhängung der Untersuchungshaft im Zuge der Voruntersuchung (hier auf Grund des Gutachtens eines Sachverständigen für das Gebiet der Psychiatrie) ergibt und die übrigen Voraussetzungen des § 21 StGB vorliegen.« Gerechnet in `antragsweg` und `antragInAnklageschrift` (der Übergang vom Strafverfahren zum Unterbringungsverfahren und umgekehrt auch nach Verhängung der Untersuchungshaft; der Rechtssatz ist von 2007 zur früheren Fassung ergangen: der Übergang selbst wird nicht gerechnet, nur die Zuordnung des Antragswegs).
* § 434, OGH **RS0101719** (`ECLI:AT:OGH0002:1989:RS0101719`, 15Os47/89; 15Os159/03; 2004-01-08): »Aus § 434 StPO geht hervor, daß Anklageschrift und Unterbringungsantrag im Fall eines Überganges von einem Strafverfahren zu einem Unterbringungsverfahren oder umgekehrt einander gleichstehen.« Gerechnet in `antragPflichtbestandteil` (Unterbringungsantrag und Anklageschrift stehen einander gleich: sinngemäße Geltung der Bestandteile).

Gelesen und nicht übernommen:
* **§ 429 (alte Fassung):** RS0135212, RS0128660, RS0119508, RS0109715, RS0122213 (alle zur Anhaltung nach der früheren Fassung des § 429 Abs 4, die heute als vorläufige Unterbringung in § 431 geregelt ist: die Zählung und der Gegenstand haben gewechselt; in `VorlaeufigeUnterbringung` mitgelesen, soweit § 431 betroffen), RS0119507 (Haftfristen bei Rückleitung: Untersuchungshaft, siehe `HaftHoechstdauer`), RS0119235 (Vernehmung als Voraussetzung der Untersuchungshaft: Lückenfüllung zu § 180 und § 179a, siehe `Haft`), RFE0100004 (Zuständigkeit nach dem Unterbringungsgesetz: kein Bezug zu einer Rechenregel).
* **§ 430:** RS0131928, RS0098515, RS0090391 (Spruch des Einweisungserkenntnisses: gerechnet in `EntscheidungDurchUrteil`), RS0101664 (zu früherer Fassung, Entscheidungen bis 2022: § 241 gilt auch im Verfahren nach den früheren §§ 429 ff und §§ 435 ff; ‚Beiziehung‘ heißt nicht notwendig, dass der Sachverständige in der Hauptverhandlung sein Gutachten erstatten muss, eine Verlesung könnte genügen; keine Nichtigkeit nach § 281 Abs 1 Z 3, wenn der beigezogene Sachverständige nicht während der gesamten Dauer der Hauptverhandlung anwesend ist: keine Rechenregel zu § 430; als Lesart gegen § 434d Abs 2 in `EntscheidungDurchUrteil.nichtigkeitWegenFehlens` gerechnet), RS0117395 und RS0098974 (Beteiligungsunfähigkeit und Verhandlungsfähigkeit nach dem früheren § 430 Abs 5: der Absatz steht in der heutigen Fassung nicht mehr), RS0121149 (frühere Abs 3 und 4), RS0087733 (Entschädigung nach dem Strafrechtlichen Entschädigungsgesetz: außerhalb der StPO).
* **§ 434:** RS0098515 (siehe oben), RS0101721, RS0101723 (Urteil bei Vorgehen nach § 434 Abs 3 in der früheren Fassung, Abs 3 steht heute nicht mehr; Schuld- und Strafausspruch ohne Austausch des Antrags, kein Freispruch: zur früheren Fassung, nicht übernommen), RS0089979 (Berufungsgericht darf die Unterbringung nach Abs 1 nicht selbst anordnen: Verfahren vor dem Gerichtshof zweiter Instanz, siehe `Rechtsmittelgerichte`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚soweit im Folgenden nichts anderes bestimmt wird‘ (§ 429):** ‚soweit‘ ist keine harte Grenze; das Modell führt ‚anderes bestimmt‘ als Wertung und rechnet die sinngemäße Geltung als hinreichend (kein Schluss auf den Ausschluss).
* **‚Sobald aufgrund bestimmter Anhaltspunkte … angenommen werden kann‘ gegen RS0134359 (§ 430 Abs 1 Satz 1):** ‚Bestimmte Anhaltspunkte‘ sind nach dem Rechtssatz erst dann gegeben, wenn das Vorliegen der Voraussetzungen bei einer Gesamtbetrachtung als konkret möglich erscheint (notwendig). Dass die Besonderheiten dann gelten, sagt Satz 1 mit ‚sobald … angenommen werden kann‘ (hinreichend, eigene Wertung ‚Annahme möglich‘): Fehlen die Anhaltspunkte, sagt Satz 1 nichts (nicht geregelt).
* **‚vorzugsweise‘ (§ 430 Abs 1 Z 2 Satz 1):** Wertung ohne Rechenfolge; das Modell rechnet nur die Pflicht zur Untersuchung durch einen Sachverständigen der Psychiatrie.
* **‚nicht oder nicht rechtzeitig zur Verfügung‘ (Z 2 Satz 2):** Wertung als Eingabe; ein Sachverständiger der klinischen Psychologie ‚kann‘ dann bestellt werden (Ermächtigung, hinreichend).
* **‚hinreichende Gründe‘ (§ 434 Abs 1 Satz 1):** Das Modell nimmt sie als Wertung der Aufrufer und die Art der Unterbringung aus `unterbringung21` (Annahme: die Lage nach dem Stand der Ermittlungen).
* **§ 430 Abs 2 Satz 1:** Die Verständigung ‚gegebenenfalls mit der Anregung, einen Erwachsenenvertreter zu bestellen‘ wird nicht gesondert gerechnet (Wertung des Gerichts).

## Befunde

* **Besonderheiten (`besonderheiten_beispiele`):** Bestimmte Anhaltspunkte erst bei konkreter Möglichkeit nach Gesamtbetrachtung (notwendig); gelten die Besonderheiten erst, wenn zudem die Annahme möglich ist (hinreichend); sonst nicht geregelt, offene Möglichkeit offen.
* **Untersuchungshaft (`uhaft_beispiele`, `uhaft_ohne_besonderheiten_wie_173`):** Bei geltenden Besonderheiten nie zulässig; sonst wie § 173 (Brücke zu `Haft.pruefeUhaft`).
* **Sachverständige (`sachverstaendiger_beispiele`, `mehrere_sachverstaendige_beispiele`):** Psychiatrie Pflicht; klinische Psychologie nur bei Nichtverfügbarkeit hinreichend; mehr als einer nur ausnahmsweise nach Lesart.
* **Antragsweg (`antragsweg_beispiele`, `antrag_und_anklage_nie_zugleich`):** Unterbringung ohne Strafe: Antrag; mit Strafe: Anklageschrift; nie beides zugleich.
* **Brücke zu § 61 (`unterbringung_notwendige_verteidigung`):** Wer nach § 21 untergebracht werden soll, hat notwendige Verteidigung.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 61 Mutanten, 30 gültig, 29 getötet, 1 überlebt, 31 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.und` in `besonderheitenGelten` (gleichwertig). Für `sachverstaendigerNachZ2`, `uhaftZulaessigNach430`, `anschlussZurueckzuweisen`, `antragsweg`, `antragInAnklageschrift` und `antragPflichtbestandteil` hat das Werkzeug keinen gültigen Mutanten (das Werkzeug warnt, dass mehr Mutanten ungültig als gültig sind); gezielte Mutanten (Fallwechsel, Hinreichend gegen Auslösend, Besetzung mit einem Richter in `verlangteBesetzung`, drei Mutanten an `besonderheitenGelten`) wurden von Sätzen dieses Moduls getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: die Zuständigkeit nach § 109 JN, der Inhalt der Verständigung und die Anregung, einen Erwachsenenvertreter zu bestellen (gerechnet ist nur die Verständigung vom Verfahren und von dessen Beendigung), die Rechtsfolgen im Übrigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 429, 430, 434 StPO, §§ 21, 61 StPO, § 173 StPO, OGH RS0134359, RS0097557 | `besonderheiten_beispiele`, `uhaft_beispiele`, `uhaft_ohne_besonderheiten_wie_173`, `sachverstaendiger_beispiele`, `mehrere_sachverstaendige_beispiele`, `antragsweg_beispiele`, `antrag_und_anklage_nie_zugleich`, `unterbringung_notwendige_verteidigung`, `strafverfahren_beispiele`, `folgen_beispiele`, `verstaendigung_beispiele`, `gericht_beispiele`, `antragsbestandteile_beispiele`

namespace AustrianLawLean.StPO.UnterbringungVerfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht Gerichtsbesetzung)
open AustrianLawLean.StGB.VorbeugendeMassnahmen (Lage21 Unterbringung21 unterbringung21)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 429: sinngemäße Anwendung -/

/-- § 429: Für die Unterbringung eines Betroffenen in einem forensisch-therapeutischen Zentrum gelten die Bestimmungen über das Strafverfahren sinngemäß, soweit im Folgenden nichts anderes bestimmt wird. Hinreichend: Ist das Verfahren eines nach § 21 StGB, gilt es (`besteht`) bei Wertung ‚nichts anderes bestimmt‘, sonst nicht geregelt; offen bleibt offen. Kein Schluss auf den Ausschluss.
    * @key p429/t1 -/
def strafverfahrensbestimmungenGelten (unterbringungNach21 : Bool) (anderesBestimmt : Wertung) : Ausgang :=
  if unterbringungNach21 then vonWertungHinreichend (Wertung.nicht anderesBestimmt) else .nichtGeregelt

/-- Beispiele zur sinngemäßen Anwendung (beidseitig). -/
theorem strafverfahren_beispiele :
    strafverfahrensbestimmungenGelten true .nein = .besteht ∧ strafverfahrensbestimmungenGelten true .ja = .nichtGeregelt ∧
    strafverfahrensbestimmungenGelten true .offen = .offen ∧ strafverfahrensbestimmungenGelten false .nein = .nichtGeregelt := by
  decide

/-- Brücke zu § 61 Abs 1 Z 2 (Allsatz): Betrifft das Verfahren die Unterbringung nach § 21, besteht notwendige Verteidigung, in jeder Lage und jedem Abschnitt. -/
theorem unterbringung_notwendige_verteidigung (l : AustrianLawLean.StPO.Verteidiger.Verteidigerlage)
    (h : l.unterbringung = .forensischTherapeutischNach21) :
    AustrianLawLean.StPO.Verteidiger.notwendigeVerteidigung l = .besteht := by
  unfold AustrianLawLean.StPO.Verteidiger.notwendigeVerteidigung
  simp [h]

/-! ## § 430 Abs 1: Besonderheiten -/

/-- § 430 Abs 1 Satz 1 und RS0134359: Die Besonderheiten gelten, sobald aufgrund bestimmter Anhaltspunkte angenommen werden kann, dass die Voraussetzungen der Unterbringung vorliegen (hinreichend: ja `besteht`). ‚Bestimmte Anhaltspunkte‘ sind nach dem Rechtssatz erst dann gegeben, wenn das Vorliegen bei einer Gesamtbetrachtung aller relevanten Faktoren konkret möglich erscheint (notwendig): Fehlt die Gesamtbetrachtung oder die konkrete Möglichkeit, liegen keine bestimmten Anhaltspunkte vor und Satz 1 sagt nichts (nicht geregelt, kein Umkehrschluss); ist die Möglichkeit offen, bleibt das Ergebnis offen, außer die Annahme ist ohnehin verneint.
    * @key p430/abs1/satz1 -/
def besonderheitenGelten (gesamtbetrachtungAllerFaktoren : Bool) (konkretMoeglich annahmeAufAnhaltspunktenMoeglich : Wertung) : Ausgang :=
  match vonWertungNotwendig (Wertung.und (Wertung.ofBool gesamtbetrachtungAllerFaktoren) konkretMoeglich) with
  | .ausgeschlossen => .nichtGeregelt
  | .offen => if annahmeAufAnhaltspunktenMoeglich = .nein then .nichtGeregelt else .offen
  | _ => vonWertungHinreichend annahmeAufAnhaltspunktenMoeglich

/-- Wirkt eine Folge nur, wenn die Besonderheiten gelten: Gelten sie, gilt die Folge; gelten sie nicht, sagt der Absatz nichts (`nichtGeregelt`); sind sie offen, ist die Folge offen, soweit sie nicht ohnehin nichts sagt. -/
def unterBesonderheiten (b folge : Ausgang) : Ausgang :=
  match b with
  | .besteht => folge
  | .offen => if folge = .nichtGeregelt then .nichtGeregelt else .offen
  | .ausgeschlossen | .nichtGeregelt => .nichtGeregelt

/-- Beispiele (beidseitig): konkrete Möglichkeit mit und ohne mögliche Annahme, keine Möglichkeit, offen, ohne Gesamtbetrachtung (dann nicht geregelt). -/
theorem besonderheiten_beispiele :
    besonderheitenGelten true .ja .ja = .besteht ∧ besonderheitenGelten true .ja .nein = .nichtGeregelt ∧ besonderheitenGelten true .ja .offen = .offen ∧
    besonderheitenGelten true .nein .ja = .nichtGeregelt ∧ besonderheitenGelten true .offen .ja = .offen ∧ besonderheitenGelten true .offen .nein = .nichtGeregelt ∧
    besonderheitenGelten false .ja .ja = .nichtGeregelt ∧ besonderheitenGelten false .offen .ja = .nichtGeregelt ∧
    unterBesonderheiten .besteht .besteht = .besteht ∧ unterBesonderheiten .offen .besteht = .offen ∧
    unterBesonderheiten .ausgeschlossen .besteht = .nichtGeregelt ∧ unterBesonderheiten .offen .nichtGeregelt = .nichtGeregelt := by
  decide

/-- § 430 Abs 1 Z 1: Der Verteidiger ist berechtigt, im Verfahren zur Unterbringung nach § 21 Abs 1 StGB zugunsten des Betroffenen auch gegen dessen Willen Anträge zu stellen.
    * @key p430/abs1/z1 -/
def verteidigerAntragGegenWillen (b : Ausgang) (verfahrenNach21Abs1 : Bool) : Ausgang :=
  unterBesonderheiten b (if verfahrenNach21Abs1 then .besteht else .nichtGeregelt)

/-- Das Fachgebiet des beigezogenen Sachverständigen. -/
inductive Fachgebiet where
  | psychiatrie
  /-- Auf dem Gebiet der Nervenkrankheiten und Geisteskrankheiten eingetragen (RS0101647). -/
  | eingetragenNervenUndGeisteskrankheiten
  | klinischePsychologie
  | sonstiges
  deriving DecidableEq, Repr

/-- § 430 Abs 1 Z 2 und RS0101647: Der Betroffene ist durch einen Sachverständigen der Psychiatrie zu untersuchen (Satz 1: `besteht`); steht ein solcher nicht oder nicht rechtzeitig zur Verfügung, kann ein Sachverständiger der klinischen Psychologie bestellt werden (Satz 2: hinreichend). Nach RS0101647 erfüllt auch ein auf dem Gebiet der Nervenkrankheiten und Geisteskrankheiten Eingetragener die Voraussetzung (Lesart als Eingabe: ja `besteht`, nein nicht geregelt). Andere Fachgebiete: nicht geregelt.
    * @key p430/abs1/z2/satz1
    * @key p430/abs1/z2/satz2 -/
def sachverstaendigerNachZ2 (b : Ausgang) (f : Fachgebiet) (psychiaterNichtOderNichtRechtzeitig rs0101647Gilt : Wertung) : Ausgang :=
  unterBesonderheiten b
    (match f with
      | .psychiatrie => .besteht
      | .eingetragenNervenUndGeisteskrankheiten => vonWertungHinreichend rs0101647Gilt
      | .klinischePsychologie => vonWertungHinreichend psychiaterNichtOderNichtRechtzeitig
      | .sonstiges => .nichtGeregelt)

/-- § 430 Abs 1 Z 3 und RS0097557: Zu jeder Vernehmung können ein oder mehrere Sachverständige beigezogen werden (Ermächtigung, hinreichend). Nach dem Rechtssatz sind zwei Sachverständige nur ausnahmsweise zuzuziehen (notwendige Bedingung: ohne Ausnahmefall ausgeschlossen). Gilt der Rechtssatz (Lesart), so entscheidet bei mehr als einem Sachverständigen der Ausnahmefall; gilt er nicht, genügt der Wortlaut; bei verschiedenem Ergebnis offen.
    * @key p430/abs1/z3 -/
def mehrereSachverstaendigeZulaessig (b : Ausgang) (anzahl : Nat) (rs0097557Gilt ausnahmefall : Wertung) : Ausgang :=
  let wortlaut : Ausgang := if 1 ≤ anzahl then .besteht else .nichtGeregelt
  let rechtssatz : Ausgang := if 2 ≤ anzahl then vonWertungNotwendig ausnahmefall |> fun a => if a = .nichtGeregelt then .besteht else a else wortlaut
  unterBesonderheiten b
    (match rs0097557Gilt with
      | .ja => rechtssatz
      | .nein => wortlaut
      | .offen => if rechtssatz = wortlaut then wortlaut else .offen)

/-- Beispiele zu Fachgebiet und Anzahl. -/
theorem sachverstaendiger_beispiele :
    sachverstaendigerNachZ2 .besteht .psychiatrie .nein .nein = .besteht ∧
    sachverstaendigerNachZ2 .besteht .klinischePsychologie .ja .nein = .besteht ∧
    sachverstaendigerNachZ2 .besteht .klinischePsychologie .nein .nein = .nichtGeregelt ∧
    sachverstaendigerNachZ2 .besteht .klinischePsychologie .offen .nein = .offen ∧
    sachverstaendigerNachZ2 .besteht .eingetragenNervenUndGeisteskrankheiten .nein .ja = .besteht ∧
    sachverstaendigerNachZ2 .besteht .eingetragenNervenUndGeisteskrankheiten .nein .nein = .nichtGeregelt ∧
    sachverstaendigerNachZ2 .besteht .sonstiges .ja .ja = .nichtGeregelt ∧
    sachverstaendigerNachZ2 .ausgeschlossen .psychiatrie .nein .nein = .nichtGeregelt := by
  decide

/-- Beispiele: zwei Sachverständige nach Lesart (Rechtssatz: nur im Ausnahmefall; Wortlaut: immer); ein Sachverständiger immer; kein Sachverständiger nicht geregelt. -/
theorem mehrere_sachverstaendige_beispiele :
    mehrereSachverstaendigeZulaessig .besteht 2 .ja .ja = .besteht ∧
    mehrereSachverstaendigeZulaessig .besteht 2 .ja .nein = .ausgeschlossen ∧
    mehrereSachverstaendigeZulaessig .besteht 2 .nein .nein = .besteht ∧
    mehrereSachverstaendigeZulaessig .besteht 2 .offen .nein = .offen ∧
    mehrereSachverstaendigeZulaessig .besteht 2 .offen .ja = .besteht ∧
    mehrereSachverstaendigeZulaessig .besteht 1 .ja .nein = .besteht ∧
    mehrereSachverstaendigeZulaessig .besteht 0 .ja .nein = .nichtGeregelt := by
  decide

/-- § 430 Abs 1 Z 4 Satz 1: Die Verhängung und Fortsetzung der Untersuchungshaft sind unzulässig (`ausgeschlossen`), wenn die Besonderheiten gelten; sonst richtet sich die Zulässigkeit nach § 173 (Brücke zu `Haft.pruefeUhaft`: zulässig `besteht`, unzulässig `ausgeschlossen`, sonst offen). Sind die Besonderheiten offen, schlägt ein feststehendes Hindernis des § 173 durch.
    * @key p430/abs1/z4/satz1 -/
def uhaftZulaessigNach430 (b : Ausgang) (l : AustrianLawLean.StPO.Haft.Haftlage) : Ausgang :=
  match b with
  | .besteht => .ausgeschlossen
  | .offen =>
    (match AustrianLawLean.StPO.Haft.pruefeUhaft l with
      | .unzulaessig _ => .ausgeschlossen
      | _ => .offen)
  | .ausgeschlossen | .nichtGeregelt =>
    (match AustrianLawLean.StPO.Haft.pruefeUhaft l with
      | .zulaessig => .besteht
      | .unzulaessig _ => .ausgeschlossen
      | _ => .offen)

/-- Brücke (Allsatz): Gelten die Besonderheiten, ist die Untersuchungshaft nie zulässig, was immer § 173 sagt. -/
theorem uhaft_nie_bei_besonderheiten (l : AustrianLawLean.StPO.Haft.Haftlage) : uhaftZulaessigNach430 .besteht l = .ausgeschlossen := rfl

/-- Brücke (Allsatz): Gelten die Besonderheiten nicht, ist die Untersuchungshaft genau dann zulässig, wenn § 173 es sagt. -/
theorem uhaft_ohne_besonderheiten_wie_173 (b : Ausgang) (hb : b = .ausgeschlossen ∨ b = .nichtGeregelt) (l : AustrianLawLean.StPO.Haft.Haftlage) :
    uhaftZulaessigNach430 b l = .besteht ↔ AustrianLawLean.StPO.Haft.pruefeUhaft l = .zulaessig := by
  rcases hb with rfl | rfl <;> unfold uhaftZulaessigNach430 <;>
    cases h : AustrianLawLean.StPO.Haft.pruefeUhaft l <;> simp

/-- Beispiele: Mit Besonderheiten ausgeschlossen, ohne Besonderheiten wie § 173 (kein Antrag: unzulässig), offen bei offenen Besonderheiten ohne Hindernis. -/
theorem uhaft_beispiele :
    let basis : AustrianLawLean.StPO.Haft.Haftlage :=
      { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
        vernommen := .ja, fluchtgefahr := true, verhaeltnismaessig := .ja }
    uhaftZulaessigNach430 .besteht basis = .ausgeschlossen ∧
    uhaftZulaessigNach430 .nichtGeregelt basis = .besteht ∧
    uhaftZulaessigNach430 .ausgeschlossen { basis with antrag := .nein } = .ausgeschlossen ∧
    uhaftZulaessigNach430 .offen basis = .offen ∧
    uhaftZulaessigNach430 .offen { basis with antrag := .nein } = .ausgeschlossen ∧
    uhaftZulaessigNach430 .nichtGeregelt { basis with antrag := .offen } = .offen := by
  decide

/-- § 430 Abs 1 Z 4 Satz 2: Befindet sich der Betroffene bereits in Untersuchungshaft, hat das Gericht von Amts wegen über die vorläufige Unterbringung zu entscheiden (Pflicht, `besteht`; § 431).
    * @key p430/abs1/z4/satz2 -/
def vorlaeufigeUnterbringungVonAmtsWegen (b : Ausgang) (inUntersuchungshaft : Bool) : Ausgang :=
  unterBesonderheiten b (if inUntersuchungshaft then .besteht else .nichtGeregelt)

/-- § 430 Abs 1 Z 5: Im Verfahren zur Unterbringung nach § 21 Abs 1 StGB ist ein Anschluss wegen privatrechtlicher Ansprüche unzulässig (`ausgeschlossen`).
    * @key p430/abs1/z5 -/
def anschlussZulaessig (b : Ausgang) (verfahrenNach21Abs1 : Bool) : Ausgang :=
  unterBesonderheiten b (if verfahrenNach21Abs1 then .ausgeschlossen else .nichtGeregelt)

/-- Rechtsprechung (RS0129383): Ein unzulässiger Anschluss wegen privatrechtlicher Ansprüche ist vom Erstgericht nach § 67 Abs 4 Z 1 zurückzuweisen (hinreichend: bei unzulässigem Anschluss und geltender Lesart `besteht`; sonst nicht geregelt; offen bleibt offen).
    * Rechtsprechung zu § 430. -/
def anschlussZurueckzuweisen (zulaessig : Ausgang) (rs0129383Gilt : Wertung) : Ausgang :=
  if zulaessig = .ausgeschlossen then vonWertungHinreichend rs0129383Gilt
  else if zulaessig = .offen then .offen
  else .nichtGeregelt

/-- Beispiele zu Z 1, 4 Satz 2, 5 und zur Zurückweisung. -/
theorem folgen_beispiele :
    verteidigerAntragGegenWillen .besteht true = .besteht ∧ verteidigerAntragGegenWillen .besteht false = .nichtGeregelt ∧
    verteidigerAntragGegenWillen .ausgeschlossen true = .nichtGeregelt ∧
    vorlaeufigeUnterbringungVonAmtsWegen .besteht true = .besteht ∧ vorlaeufigeUnterbringungVonAmtsWegen .ausgeschlossen true = .nichtGeregelt ∧ vorlaeufigeUnterbringungVonAmtsWegen .besteht false = .nichtGeregelt ∧
    anschlussZulaessig .besteht true = .ausgeschlossen ∧ anschlussZulaessig .besteht false = .nichtGeregelt ∧
    anschlussZulaessig .offen true = .offen ∧
    anschlussZurueckzuweisen .ausgeschlossen .ja = .besteht ∧ anschlussZurueckzuweisen .ausgeschlossen .nein = .nichtGeregelt ∧
    anschlussZurueckzuweisen .ausgeschlossen .offen = .offen ∧ anschlussZurueckzuweisen .nichtGeregelt .ja = .nichtGeregelt ∧
    anschlussZurueckzuweisen .offen .ja = .offen := by
  decide

/-! ## § 430 Abs 2: Verständigungen -/

/-- § 430 Abs 2 Satz 1: Das nach § 109 JN zuständige Gericht ist unverzüglich vom Verfahren und von dessen Beendigung zu verständigen (Pflicht, `besteht`, wenn das Verfahren geführt wird oder beendet wurde); die Anregung, einen Erwachsenenvertreter zu bestellen, ist nicht gerechnet.
    * @key p430/abs2/satz1 -/
def pflegschaftsgerichtVerstaendigen (verfahrenGefuehrtOderBeendet : Bool) : Ausgang :=
  if verfahrenGefuehrtOderBeendet then .besteht else .nichtGeregelt

/-- § 430 Abs 2 Satz 2: Hat der Betroffene einen gesetzlichen Vertreter, ist auch dieser zu verständigen (Pflicht; je Person getrennt: ohne gesetzlichen Vertreter nichts).
    * @key p430/abs2/satz2 -/
def gesetzlichenVertreterVerstaendigen (verfahrenGefuehrtOderBeendet hatGesetzlichenVertreter : Bool) : Ausgang :=
  if verfahrenGefuehrtOderBeendet && hatGesetzlichenVertreter then .besteht else .nichtGeregelt

/-- Beispiele zu den Verständigungen. -/
theorem verstaendigung_beispiele :
    pflegschaftsgerichtVerstaendigen true = .besteht ∧ pflegschaftsgerichtVerstaendigen false = .nichtGeregelt ∧
    gesetzlichenVertreterVerstaendigen true true = .besteht ∧ gesetzlichenVertreterVerstaendigen true false = .nichtGeregelt ∧
    gesetzlichenVertreterVerstaendigen false true = .nichtGeregelt := by
  decide

/-! ## § 434: Antrag, Anklageschrift und Gericht -/

/-- § 434 Abs 1 Satz 1: Liegen hinreichende Gründe für die Unterbringung nach § 21 Abs 1 StGB vor, hat die Staatsanwaltschaft einen Antrag auf Unterbringung zu stellen. Hinreichend: Nach `unterbringung21` Unterbringung ohne Strafe (Abs 1) und hinreichende Gründe (ja: `besteht`, nein nicht geregelt, offen: offen); Unterbringung zugleich mit der Strafe oder keine: nicht geregelt (Satz 3: Anklageschrift); offener Ausgang: offen.
    * @key p434/abs1/satz1 -/
def antragsweg (l : Lage21) (hinreichendeGruende : Wertung) : Ausgang :=
  match unterbringung21 l with
  | .ohneStrafe => vonWertungHinreichend hinreichendeGruende
  | .zugleichMitStrafe | .keine => .nichtGeregelt
  | .offen => .offen

/-- § 434 Abs 1 Satz 3: Im Fall des § 21 Abs 2 StGB (Unterbringung zugleich mit der Strafe) ist die Unterbringung in der Anklageschrift zu beantragen (Pflicht, `besteht`; bei Abs 1 oder ohne Unterbringung nicht geregelt; offener Ausgang: offen).
    * @key p434/abs1/satz3 -/
def antragInAnklageschrift (l : Lage21) : Ausgang :=
  match unterbringung21 l with
  | .zugleichMitStrafe => .besteht
  | .ohneStrafe | .keine => .nichtGeregelt
  | .offen => .offen

/-- Brücke (Allsatz): Antrag auf Unterbringung (Abs 1) und Beantragung in der Anklageschrift (Abs 2 des § 21) treten nie zugleich auf. -/
theorem antrag_und_anklage_nie_zugleich (l : Lage21) (w : Wertung) :
    ¬ (antragsweg l w = .besteht ∧ antragInAnklageschrift l = .besteht) := by
  unfold antragsweg antragInAnklageschrift
  cases unterbringung21 l <;> simp

/-- Beispiele: Je nach Lage der Unterbringung. -/
theorem antragsweg_beispiele :
    open AustrianLawLean.StGB.VorbeugendeMassnahmen in
    antragsweg muster21 .ja = .besteht ∧ antragsweg muster21 .nein = .nichtGeregelt ∧ antragsweg muster21 .offen = .offen ∧
    antragInAnklageschrift muster21 = .nichtGeregelt ∧
    antragsweg { muster21 with zurechnungsunfaehig := .nein } .ja = .nichtGeregelt ∧
    antragInAnklageschrift { muster21 with zurechnungsunfaehig := .nein } = .besteht ∧
    antragsweg { muster21 with zurechnungsunfaehig := .offen } .ja = .offen ∧
    antragInAnklageschrift { muster21 with zurechnungsunfaehig := .offen } = .offen ∧
    antragsweg { muster21 with sonstStrafbar := .nein } .ja = .nichtGeregelt ∧
    antragInAnklageschrift { muster21 with sonstStrafbar := .nein } = .nichtGeregelt := by
  decide

/-- § 434 Abs 1 Satz 2: Für den Antrag gelten die Bestimmungen über die Anklageschrift (§§ 210 bis 215) sinngemäß; die Pflichtbestandteile nach § 211 gelten, soweit sie sinngemäß passen (Wertung: ja `besteht`, nein nicht geregelt, offen: offen). Brücke zu `AnklageErhebung.pflichtbestandteil` (Allsatz: nie mehr Pflichten als § 211).
    * @key p434/abs1/satz2 -/
def antragPflichtbestandteil (passtSinngemaess zustaendigkeitBegruendungErforderlich : Wertung) (b : AustrianLawLean.StPO.AnklageErhebung.Bestandteil) : Ausgang :=
  match AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil zustaendigkeitBegruendungErforderlich b with
  | .besteht => vonWertungHinreichend passtSinngemaess
  | .offen => .offen
  | .ausgeschlossen => .ausgeschlossen
  | .nichtGeregelt => .nichtGeregelt

/-- Brücke (Allsatz): Eine Pflicht im Antrag besteht nur, wenn sie auch für die Anklageschrift besteht. -/
theorem antrag_pflicht_nur_wie_anklageschrift (p z : Wertung) (b : AustrianLawLean.StPO.AnklageErhebung.Bestandteil)
    (h : antragPflichtbestandteil p z b = .besteht) :
    AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil z b = .besteht := by
  unfold antragPflichtbestandteil at h
  cases h1 : AustrianLawLean.StPO.AnklageErhebung.pflichtbestandteil z b <;> simp_all

/-- Beispiele zu den Pflichtbestandteilen des Antrags (beidseitig). -/
theorem antragsbestandteile_beispiele :
    antragPflichtbestandteil .ja .nein .angabenZurPerson = .besteht ∧ antragPflichtbestandteil .nein .nein .angabenZurPerson = .nichtGeregelt ∧
    antragPflichtbestandteil .offen .nein .angabenZurPerson = .offen ∧
    antragPflichtbestandteil .ja .nein .zustaendigkeitBegruendung = .nichtGeregelt ∧ antragPflichtbestandteil .ja .ja .zustaendigkeitBegruendung = .besteht ∧
    antragPflichtbestandteil .ja .offen .zustaendigkeitBegruendung = .offen := by
  decide

/-- Das Gericht, das über den Antrag entscheidet. -/
inductive Entscheidungsgericht where
  /-- Das Landesgericht als Schöffengericht mit zwei Berufsrichtern und zwei Schöffen (Satz 2, an die Stelle des Einzelrichters). -/
  | schoeffengerichtZweiRichter
  /-- Das Landesgericht in der Besetzung wie im Strafverfahren (Schöffengericht oder Geschworenengericht). -/
  | wieImStrafverfahren (g : Hauptverfahrensgericht)
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 434 Abs 2: Über den Antrag entscheidet das Landesgericht, das für ein Strafverfahren gegen den Betroffenen wegen seiner Tat zuständig ist oder wäre (Satz 1); anstelle des Einzelrichters des Landesgerichts das Schöffengericht mit zwei Berufsrichtern und zwei Schöffen (Satz 2). Das Bezirksgericht ist kein Landesgericht: nicht geregelt.
    * @key p434/abs2/satz1
    * @key p434/abs2/satz2 -/
def entscheidungsgericht (g : Hauptverfahrensgericht) : Entscheidungsgericht :=
  match g with
  | .landesgerichtEinzelrichter => .schoeffengerichtZweiRichter
  | .schoeffengericht | .geschworenengericht => .wieImStrafverfahren g
  | .bezirksgericht => .nichtGeregelt

/-- Die Besetzung, die für die Entscheidung über den Antrag verlangt ist (Brücke zu `SachlicheZustaendigkeit.Gerichtsbesetzung`): An der Stelle des Einzelrichters des Landesgerichts das Schöffengericht mit zwei Berufsrichtern und zwei Schöffen (Satz 2); sonst gibt der Satz keine Besetzung vor (`none`). -/
def verlangteBesetzung (e : Entscheidungsgericht) : Option Gerichtsbesetzung :=
  match e with
  | .schoeffengerichtZweiRichter => some .schoeffenZweiRichter
  | .wieImStrafverfahren _ | .nichtGeregelt => none

/-- Brücke (Allsatz): Verlangt der Satz 2 für das Ausgangsgericht eine Besetzung, ist es der Einzelrichter des Landesgerichts, und die Besetzung hat zwei Richter und zwei Laien (Gericht und Besetzung gemeinsam). -/
theorem satz2_zwei_richter_zwei_schoeffen (g : Hauptverfahrensgericht) (b : Gerichtsbesetzung)
    (h : verlangteBesetzung (entscheidungsgericht g) = some b) :
    g = .landesgerichtEinzelrichter ∧ b.richter = 2 ∧ b.laien = 2 := by
  cases g <;> simp [entscheidungsgericht, verlangteBesetzung] at h <;> (subst h; decide)

/-- Beispiele zum Gericht. -/
theorem gericht_beispiele :
    entscheidungsgericht .landesgerichtEinzelrichter = .schoeffengerichtZweiRichter ∧
    entscheidungsgericht .schoeffengericht = .wieImStrafverfahren .schoeffengericht ∧
    entscheidungsgericht .geschworenengericht = .wieImStrafverfahren .geschworenengericht ∧
    entscheidungsgericht .bezirksgericht = .nichtGeregelt ∧
    verlangteBesetzung (entscheidungsgericht .landesgerichtEinzelrichter) = some .schoeffenZweiRichter ∧
    verlangteBesetzung (entscheidungsgericht .schoeffengericht) = none ∧ verlangteBesetzung (entscheidungsgericht .bezirksgericht) = none := by
  decide

end AustrianLawLean.StPO.UnterbringungVerfahren
