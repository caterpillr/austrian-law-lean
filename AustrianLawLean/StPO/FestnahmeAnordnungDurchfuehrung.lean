import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.Rechte
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Festnahme: Anordnung, Belehrung und Durchführung (§§ 171, 172 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 171 (`NOR40261196`), § 172 (`NOR40181047`).

Das Modul rechnet, **wer die Festnahme anordnet, durchführt und wann die Kriminalpolizei von sich aus festnehmen darf** (§ 171 Abs 1 und 2), **was dem Festgenommenen innerhalb von 24 Stunden zuzustellen
ist** (Abs 3), **welche Rechtsbelehrung er sofort erhält** (Abs 4), **welche Verständigungs- und Einlieferungspflichten nach dem Vollzug bestehen**, auch die **48-Stunden-Frist** (§ 172 Abs 1 und 3), was die
Kriminalpolizei **nach einer Festnahme von sich aus** tut (Vernehmung, Freilassung, gelindere Mittel, Übermittlung binnen 48 Stunden, Abs 2) und **wer das Opfer von der Freilassung verständigt** (Abs 4). Die Gründe der
Festnahme (§ 170) und die Untersuchungshaft rechnet `StPO.Haft`; die Sicherheitsleistung nach § 172a das Modul `StPO.KautionSicherheitsleistung`. Alle Fristen in Stunden laufen von Moment zu Moment (§ 84 Abs 1 Z 4,
`StPO.Fristberechnung84.stundenfristRechtzeitig`).

Zitate:
* **§ 171 StPO:**
  * § 171 Abs 1: „Die Festnahme ist durch die Staatsanwaltschaft auf Grund einer gerichtlichen Bewilligung anzuordnen und von der Kriminalpolizei durchzuführen.“
  * § 171 Abs 2 Satz 1: „Die Kriminalpolizei ist berechtigt, den Beschuldigten von sich aus festzunehmen“
  * § 171 Abs 2 Z 1: „in den Fällen des § 170 Abs. 1 Z 1 und“
  * § 171 Abs 2 Z 2: „in den Fällen des § 170 Abs. 1 Z 2 bis 4, wenn wegen Gefahr im Verzug eine Anordnung der Staatsanwaltschaft nicht rechtzeitig eingeholt werden kann.“
  * § 171 Abs 3: „Im Fall des Abs. 1 ist dem Beschuldigten sogleich oder innerhalb von vierundzwanzig Stunden nach seiner Festnahme die Anordnung der Staatsanwaltschaft und deren gerichtliche Bewilligung zuzustellen; im Falle des Abs. 2 eine schriftliche Begründung der Kriminalpolizei über Tatverdacht und Haftgrund.“
  * § 171 Abs 4 Satz 1: „Dem Beschuldigten ist sogleich oder unmittelbar nach seiner Festnahme schriftlich in einer für ihn verständlichen Art und Weise sowie in einer Sprache, die er versteht, Rechtsbelehrung (§ 50, § 59 Abs. 1) zu erteilen, die ihn darüber hinaus zu informieren hat, dass er“
  * § 171 Abs 4 Z 1: „soweit er nicht freizulassen ist (§ 172 Abs. 2), ohne unnötigen Aufschub in die Justizanstalt eingeliefert und dem Gericht zur Entscheidung über die Haft vorgeführt werden wird (§§ 172 Abs. 1 und 3 und 174 Abs. 1), sowie“
  * § 171 Abs 4 Z 2 Satz 1: „berechtigt ist,“
  * § 171 Abs 4 Z 2 lit a: „einen Angehörigen oder eine andere Vertrauensperson und einen Verteidiger unverzüglich von seiner Festnahme zu verständigen oder verständigen zu lassen (Art. 4 Abs. 7 BVG über den Schutz der persönlichen Freiheit),wobei ihm auf Verlangen die Kontaktaufnahme mit einem … Verteidiger in Bereitschaft … (§ 59 Abs. 4) zu ermöglichen ist, dessen Kosten er unter den Voraussetzungen des § 59 Abs. 5 nicht zu tragen hat,“
  * § 171 Abs 4 Z 2 lit b: „Beschwerde gegen die gerichtliche Bewilligung der Festnahme zu erheben und im Übrigen jederzeit seine Freilassung zu beantragen,“
  * § 171 Abs 4 Z 2 lit c: „seine konsularische Vertretung unverzüglich verständigen zu lassen (Art. 36 des Wiener Übereinkommens über konsularische Beziehungen, BGBl. Nr. 318/1969),“
  * § 171 Abs 4 Z 2 lit d: „Zugang zu ärztlicher Betreuung zu erhalten (§§ 66 bis 74 StVG).“
  * § 171 Abs 4 Schlussteil Satz 1: „Ist die schriftliche Belehrung in einer Sprache, die der Beschuldigten versteht, nicht verfügbar, so ist sie zunächst mündlich zu erteilen (§ 56 Abs. 2) und sodann ohne unnötigen Aufschub nachzureichen.“
  * § 171 Abs 4 Schlussteil Satz 2: „Der Umstand der erteilten Belehrung ist in jedem Fall schriftlich festzuhalten (§§ 95 und 96).“
* **§ 172 StPO:**
  * § 172 Abs 1 Satz 1: „Vom Vollzug einer Anordnung auf Festnahme hat die Kriminalpolizei die Staatsanwaltschaft und diese das Gericht unverzüglich zu verständigen.“
  * § 172 Abs 1 Satz 2: „Der Beschuldigte ist ohne unnötigen Aufschub, längstens aber binnen 48 Stunden ab Festnahme in die Justizanstalt des zuständigen Gerichts einzuliefern.“
  * § 172 Abs 1 Satz 3: „Wenn dies, insbesondere wegen der Entfernung des Ortes der Festnahme nur mit unverhältnismäßigen Aufwand möglich oder wegen Erkrankung oder Verletzung des Beschuldigten nicht tunlich wäre, ist es zulässig, ihn der Justizanstalt eines unzuständigen Gerichts einzuliefern oder einer Krankenanstalt zu überstellen.“
  * § 172 Abs 1 Satz 4: „In diesen Fällen kann das Gericht den Beschuldigten unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung vernehmen und ihm den Beschluss über die Untersuchungshaft auf gleiche Weise verkünden (§ 174).“
  * § 172 Abs 2 Satz 1: „Hat die Kriminalpolizei den Beschuldigten von sich aus festgenommen, so hat sie ihn unverzüglich zur Sache, zum Tatverdacht und zum Haftgrund zu vernehmen.“
  * § 172 Abs 2 Satz 2: „Sie hat ihn freizulassen, sobald sich ergibt, dass kein Grund zur weiteren Anhaltung vorhanden ist.“
  * § 172 Abs 2 Satz 3: „Kann der Zweck der weiteren Anhaltung durch gelindere Mittel nach § 173 Abs. 5 Z 1 bis 7 erreicht werden, so hat die Kriminalpolizei dem Beschuldigten auf Anordnung der Staatsanwaltschaft unverzüglich die erforderlichen Weisungen zu erteilen, die Gelöbnisse von ihm entgegenzunehmen oder ihm die in § 173 Abs. 5 Z 3 und 6 erwähnten Schlüssel und Dokumente abzunehmen oder die aufgetragene Sicherheitsleistung nach § 172a einzuheben und ihn freizulassen.“
  * § 172 Abs 2 Satz 4: „Die Ergebnisse der Ermittlungen samt den Protokollen über die erteilten Weisungen und die geleisteten Gelöbnisse sowie den abgenommenen Schlüsseln und Dokumenten sind der Staatsanwaltschaft binnen 48 Stunden nach der Festnahme zu übermitteln.“
  * § 172 Abs 2 Satz 5: „Über die Aufrechterhaltung dieser gelinderen Mittel entscheidet das Gericht.“
  * § 172 Abs 3 Satz 1: „Ist der Beschuldigte nicht nach Abs. 2 freizulassen, so hat ihn die Kriminalpolizei ohne unnötigen Aufschub, spätestens aber binnen 48 Stunden nach der Festnahme, in die Justizanstalt des zuständigen Gerichts einzuliefern oder – im Fall seiner Erkrankung (Abs. 1) – einer Krankenanstalt zu überstellen.“
  * § 172 Abs 3 Satz 2: „Sie hat jedoch vor der Einlieferung rechtzeitig die Staatsanwaltschaft zu verständigen.“
  * § 172 Abs 3 Satz 3: „Erklärt diese, keinen Antrag auf Verhängung der Untersuchungshaft zu stellen, so hat die Kriminalpolizei den Beschuldigten sogleich freizulassen.“
  * § 172 Abs 4 Satz 1: „Soweit das Opfer dies beantragt hat, ist es von einer Freilassung des Beschuldigten nach dieser Bestimmung unter Angabe der hiefür maßgeblichen Gründe und der dem Beschuldigten auferlegten gelinderen Mittel sogleich zu verständigen.“
  * § 172 Abs 4 Satz 2: „Opfer nach § 65 Abs. 1 Z 1 lit. a und besonders schutzbedürftige Opfer (§ 66a) sind jedoch unverzüglich von Amts wegen zu verständigen.“
  * § 172 Abs 4 Satz 3: „Diese Verständigung obliegt der Staatsanwaltschaft, wenn sie nach Einlieferung in die Justizanstalt erklärt, keinen Antrag auf Verhängung der Untersuchungshaft zu stellen, im Übrigen jedoch der Kriminalpolizei.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 171: 3 Treffer, § 172: 1 Treffer; alle gelesen. Nicht abgefragt: VwGH und VfGH.

* **OLG Linz RL0000073** (`ECLI:AT:OLG0459:2008:RL0000073`, 7Bs153/08m; 2008-04-30; zu § 171 Abs 1): »Während die dem europäischen Haftbefehl zugrunde liegende Festnahmeanordnung schon nach den Bestimmungen der StPO einer gerichtlichen Bewilligung bedarf, ist der europäische Haftbefehl selbst - auf Basis der Festnahmeanordnung - von der Staatsanwaltschaft zu erlassen und nicht gesondert vom Gericht zu bewilligen.«
  Gerechnet in `gesondertZuBewilligen`: Die Festnahmeanordnung bedarf der gerichtlichen Bewilligung, der europäische Haftbefehl selbst nicht gesondert. Der Rechtssatz ist von 2008 und stammt vom OLG Linz (zweite Instanz); er sagt nicht, welche Rechtsfolge eine Anordnung ohne Bewilligung hat.
* **OGH RS0131863** (`ECLI:AT:OGH0002:2017:RS0131863`, 15Os150/17y; 2023-08-02; zu § 172 (mit § 170, § 173)): »Eine Substitution der Festnahme (§ 170 StPO) durch gelindere Mittel sieht das Gesetz nicht vor.«
  Gerechnet in `gelindereMittelNachFestnahme`: Vor der Festnahme sieht das Gesetz keine Ersetzung der Festnahme durch gelindere Mittel vor (‚sieht nicht vor‘ ist kein Verbot, das Ergebnis ist ‚nicht geregelt‘); nach der Festnahme ordnet § 172 Abs 2 Satz 3 selbst gelindere Mittel an, soweit der Zweck der weiteren Anhaltung dadurch erreichbar ist.

Gelesen und nicht übernommen:
* RS0130795 (OGH): Eine effektuierte Festnahmeanordnung ist eine grundrechtsrelevante Entscheidung im Sinn der Grundrechtsbeschwerde. Betrifft den Rechtsschutz nach dem GRBG, nicht die Anordnung und Durchführung.
* RS0097812 (OGH, 1974): zum Subsumtionsirrtum (Diebstahl statt Veruntreuung) in der Rechtsmittelentscheidung; mit der Festnahme nichts zu tun.

## Spannungen

* **48 Stunden: ‚binnen‘ gegen ‚vor Ablauf von‘ (Art: Einschränkung):** § 172 Abs 1 Satz 2 und Abs 3 Satz 1 verlangen die Einlieferung „längstens aber binnen 48 Stunden ab Festnahme“, Art 4 Abs 2 PersFrBVG die Übergabe an das Gericht „vor Ablauf von 48 Stunden“ (`PersFrBVG.Festnahme.uebergabeGericht`: die Grenze ist ausgeschlossen). Das Modell rechnet beide, wie sie lauten (`frist_48_stunden_grenze`): Genau 48 Stunden nach der Festnahme ist die StPO-Frist eingehalten (Ende eingeschlossen), die verfassungsrechtliche nicht. Welche Grenze gilt, entscheidet das Modell nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Berechtigt‘ (§ 171 Abs 2):** Die Befugnis nennt kein ‚nur‘; liegt kein Fall der Z 1 oder Z 2 vor, ist das Ergebnis ‚nicht geregelt‘, nicht ‚ausgeschlossen‘. Z 2 verlangt Gefahr im Verzug, die als Wertung eingeht; Z 1 verlangt sie nicht.
* **‚Sogleich oder innerhalb von vierundzwanzig Stunden‘ (§ 171 Abs 3):** Das Modell rechnet die 24 Stunden als Ende; ‚sogleich‘ ist nur der frühere Zeitpunkt innerhalb davon. Das Ende nach § 84 Abs 1 Z 5 bleibt offen (Lesart der Stundenfrist an einem freien Tag).
* **‚Ohne unnötigen Aufschub‘, ‚unverzüglich‘, ‚rechtzeitig‘:** Sie bestimmen den Inhalt der Pflicht, nicht eine Voraussetzung, und sind nicht eigens gerechnet; die Stundengrenze der 48 und 24 Stunden ist gerechnet.
* **‚Soweit er nicht freizulassen ist‘ (§ 171 Abs 4 Z 1):** Die Information über Einlieferung und Vorführung gehört nur zur Belehrung, wenn der Beschuldigte nicht freizulassen ist; das Modell führt dies als Eingabe.
* **‚Insbesondere wegen der Entfernung‘ (§ 172 Abs 1 Satz 3):** ‚Insbesondere‘ nennt ein Beispiel neben der Grundregel; das Modell rechnet den unverhältnismäßigen Aufwand (zu dem die Entfernung gehört) und die fehlende Tunlichkeit wegen Erkrankung oder Verletzung als Wertungen, nicht die Entfernung allein.
* **‚Ist nicht nach Abs 2 freizulassen‘ (§ 172 Abs 3 Satz 1):** Die Einlieferungspflicht hängt an der Wertung, dass die Freilassung nach Abs 2 nicht geboten ist; ist sie geboten, sagt der Satz nichts.
* **‚Soweit das Opfer dies beantragt hat‘ (§ 172 Abs 4 Satz 1):** hinreichende Bedingung für die Verständigung; Satz 2 gilt ‚jedoch‘ unabhängig vom Antrag für die genannten Opfer.

## Befunde

* **Anordnung und Durchführung (`festnahme_anordnung_beispiele`, `gesondert_zuzubewilligen_beispiele`):** Die Staatsanwaltschaft ordnet an, die Kriminalpolizei führt durch; die Anordnung braucht die gerichtliche Bewilligung, der europäische Haftbefehl keine gesonderte (RL0000073).
* **Festnahme von sich aus (`von_sich_aus_beispiele`, `festnahmegrund_zerlegt`):** Bei frischer Tat ohne Gefahr im Verzug, sonst nur bei den Gründen Z 2 bis 4 und Gefahr im Verzug.
* **Zustellung binnen 24 Stunden (`zuzustellende_stuecke_beispiele`, `zustellung_festnahme_beispiele`):** Bei angeordneter Festnahme Anordnung und Bewilligung, bei Festnahme von sich aus die Begründung; Ende der Frist von Moment zu Moment.
* **Belehrung (`belehrung_festnahme_beispiele`, `belehrung_form_beispiele`):** Die Einlieferungsinformation nur, wenn der Beschuldigte nicht freizulassen ist; ohne schriftliche Fassung in verständlicher Sprache zunächst mündlich; das Festhalten ist in jedem Fall zu erledigen.
* **48 Stunden (`einlieferung_48_beispiele`, `frist_48_stunden_grenze`):** Die Grenze genau bei 48 Stunden ist in der StPO eingeschlossen; Art 4 Abs 2 PersFrBVG schließt sie aus.
* **Nach der Festnahme (`nach_festnahme_beispiele`, `opfer_verstaendigung_beispiele`, `verstaendigung_obliegt_beispiele`):** Vernehmung, Freilassung, gelindere Mittel (nur nach der Festnahme), Opferverständigung auf Antrag und von Amts wegen.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben; der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`). Die Zeitpunkte sind Minuten seit dem 1. Jänner 2000 (ohne Zeitumstellung).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 68 Mutanten, 64 gültig, 58 getötet, 6 überlebt, 4 ungültig. Die 6 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig) und die Argumente des symmetrischen `&&` in `belehrungEntspricht`. Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten, oder ihre einzigen gültigen Mutanten sind gleichwertig): `gesondert_zuzubewilligen_beispiele`. Definitionen ohne Killer (der einzige Mutant ist gleichwertig): `einlieferungAnUnzustaendigeAnstaltZulaessig`, `uebertragungVernehmungUndVerkuendung`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Der Inhalt der Weisungen und Gelöbnisse nach § 173 Abs 5, die konsularische Verständigung nach dem Wiener Übereinkommen und der Zugang zu ärztlicher Betreuung (§§ 66 bis 74 StVG) stehen nur als Belehrungspunkte, nicht als eigene Rechenregeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 171, 172 StPO, OGH RS0131863, OLG Linz RL0000073 | `festnahme_anordnung_beispiele`, `gesondert_zuzubewilligen_beispiele`, `von_sich_aus_beispiele`, `festnahmegrund_zerlegt`, `zuzustellende_stuecke_beispiele`, `zustellung_festnahme_beispiele`, `belehrung_festnahme_beispiele`, `belehrung_form_beispiele`, `einlieferung_48_beispiele`, `frist_48_stunden_grenze`, `nach_festnahme_beispiele`, `opfer_verstaendigung_beispiele`, `verstaendigung_obliegt_beispiele`

namespace AustrianLawLean.StPO.FestnahmeAnordnungDurchfuehrung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Diversion (hoechstmassUeber)
open AustrianLawLean.StPO.Haft (Festnahmelage)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 171 Abs 1: Anordnung und Durchführung -/

/-- § 171 Abs 1 erster Teil: Die Festnahme ist durch die Staatsanwaltschaft anzuordnen: Die Staatsanwaltschaft ist die anordnende Stelle (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`; kein ‚nur‘ und keine Rechtsfolge einer Anordnung durch eine andere Stelle).
    * @key p171/abs1 -/
def festnahmeAnordnendeStelle (s : Stelle) : Ausgang :=
  if s = .staatsanwaltschaft then .besteht else .nichtGeregelt

/-- § 171 Abs 1 zweiter Teil: Die Festnahme ist von der Kriminalpolizei durchzuführen (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p171/abs1 -/
def festnahmeDurchfuehrendeStelle (s : Stelle) : Ausgang :=
  if s = .kriminalpolizei then .besteht else .nichtGeregelt

/-- Was Gegenstand der gerichtlichen Bewilligung sein kann (RL0000073): die Festnahmeanordnung oder der darauf beruhende europäische Haftbefehl. -/
inductive Anordnungsgegenstand where
  | festnahmeanordnung
  | europaeischerHaftbefehl
  deriving DecidableEq, Repr

/-- § 171 Abs 1 („auf Grund einer gerichtlichen Bewilligung“) mit RL0000073 (OLG Linz): Die Festnahmeanordnung bedarf der gerichtlichen Bewilligung (`besteht`); der europäische Haftbefehl selbst ist von der Staatsanwaltschaft auf Basis der Festnahmeanordnung zu erlassen und nicht gesondert vom Gericht zu bewilligen (`ausgeschlossen`: keine gesonderte Bewilligung). Der Rechtssatz nennt keine Rechtsfolge einer fehlenden Bewilligung.
    * @key p171/abs1
    * Rechtsprechung zu § 171 Abs 1 (RL0000073). -/
def gesondertZuBewilligen : Anordnungsgegenstand → Ausgang
  | .festnahmeanordnung => .besteht
  | .europaeischerHaftbefehl => .ausgeschlossen

/-- Beispiele zu § 171 Abs 1: Die Staatsanwaltschaft ordnet an und die Kriminalpolizei führt durch, andere Stellen sind ungeregelt. -/
theorem festnahme_anordnung_beispiele :
    festnahmeAnordnendeStelle .staatsanwaltschaft = .besteht ∧ festnahmeAnordnendeStelle .kriminalpolizei = .nichtGeregelt ∧
    festnahmeAnordnendeStelle .gericht = .nichtGeregelt ∧
    festnahmeDurchfuehrendeStelle .kriminalpolizei = .besteht ∧ festnahmeDurchfuehrendeStelle .staatsanwaltschaft = .nichtGeregelt := by
  decide

/-- Beispiele zu RL0000073: Die Festnahmeanordnung ist zu bewilligen, der europäische Haftbefehl nicht gesondert. -/
theorem gesondert_zuzubewilligen_beispiele :
    gesondertZuBewilligen .festnahmeanordnung = .besteht ∧ gesondertZuBewilligen .europaeischerHaftbefehl = .ausgeschlossen := by
  decide

/-! ## § 171 Abs 2: Festnahme von sich aus durch die Kriminalpolizei -/

/-- § 170 Abs 1 Z 2 bis 4 (Flucht- oder Verborgenheitsgefahr, Verdunkelung, Tatbegehungsgefahr mit mehr als sechs Monaten Höchstmaß) als Teil von `Haft.festnahmegrund`. -/
def grundZ2bis4 (l : Festnahmelage) : Bool :=
  l.fluchtgefahr || l.verdunkelung || (hoechstmassUeber l.drohung 6 && l.tatbegehung)

/-- § 171 Abs 2: Die Kriminalpolizei ist berechtigt, den Beschuldigten von sich aus festzunehmen: Z 1 in den Fällen des § 170 Abs 1 Z 1 (frische Tat); Z 2 in den Fällen des § 170 Abs 1 Z 2 bis 4, wenn wegen Gefahr im Verzug eine Anordnung der Staatsanwaltschaft nicht rechtzeitig eingeholt werden kann. Hinreichend (Befugnis, kein ‚nur‘): frische Tat allein ergibt `besteht`; Z 2 bis 4 nur zusammen mit der Gefahr im Verzug (Kleene-„und“); sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p171/abs2/satz1
    * @key p171/abs2/z1
    * @key p171/abs2/z2 -/
def festnahmeVonSichAus (l : Festnahmelage) (gefahrImVerzugOhneRechtzeitigeAnordnung : Wertung) : Ausgang :=
  vonWertungHinreichend
    (Wertung.oder (Wertung.ofBool l.frischeTat) (Wertung.und (Wertung.ofBool (grundZ2bis4 l)) gefahrImVerzugOhneRechtzeitigeAnordnung))

/-- Die Gründe der Festnahme nach `Haft.festnahmegrund` zerfallen in Z 1 (frische Tat) und Z 2 bis 4. -/
theorem festnahmegrund_zerlegt (l : Festnahmelage) : Haft.festnahmegrund l = (l.frischeTat || grundZ2bis4 l) := by
  simp [Haft.festnahmegrund, grundZ2bis4, Bool.or_assoc]

/-- Beispiele zu Abs 2: Bei frischer Tat besteht die Befugnis auch bei nein oder offener Gefahr im Verzug (Z 1 kennt sie nicht); bei Flucht, Verdunkelung oder Tatbegehung (Strafdrohung mit 7 Monaten, nicht mit 6) nur bei Gefahr im Verzug (`besteht`; ohne sie `nichtGeregelt`, offen bleibt `offen`); ohne Grund gibt es die Befugnis nicht. -/
theorem von_sich_aus_beispiele :
    festnahmeVonSichAus { drohung := .nurGeldstrafe, frischeTat := true } .nein = .besteht ∧
    festnahmeVonSichAus { drohung := .nurGeldstrafe, frischeTat := true } .offen = .besteht ∧
    festnahmeVonSichAus { drohung := .nurGeldstrafe, fluchtgefahr := true } .ja = .besteht ∧
    festnahmeVonSichAus { drohung := .nurGeldstrafe, fluchtgefahr := true } .nein = .nichtGeregelt ∧
    festnahmeVonSichAus { drohung := .nurGeldstrafe, fluchtgefahr := true } .offen = .offen ∧
    festnahmeVonSichAus { drohung := .nurGeldstrafe, verdunkelung := true } .ja = .besteht ∧
    festnahmeVonSichAus { drohung := .freiheitsstrafeMonate 0 7, tatbegehung := true } .ja = .besteht ∧
    festnahmeVonSichAus { drohung := .freiheitsstrafeMonate 0 6, tatbegehung := true } .ja = .nichtGeregelt ∧
    festnahmeVonSichAus { drohung := .nurGeldstrafe } .ja = .nichtGeregelt := by
  decide

/-! ## § 171 Abs 3: Zustellung binnen 24 Stunden -/

/-- Wie die Festnahme zustande kam: auf Anordnung der Staatsanwaltschaft (Abs 1) oder von der Kriminalpolizei von sich aus (Abs 2). -/
inductive Festnahmeweg where
  | angeordnet
  | vonSichAus
  deriving DecidableEq, Repr

/-- Was dem Beschuldigten nach Abs 3 zuzustellen ist. -/
inductive Zustellstueck where
  | anordnungDerStaatsanwaltschaft
  | gerichtlicheBewilligung
  | schriftlicheBegruendungDerKriminalpolizei
  deriving DecidableEq, Repr

/-- § 171 Abs 3: Im Fall des Abs 1 ist dem Beschuldigten die Anordnung der Staatsanwaltschaft und deren gerichtliche Bewilligung zuzustellen; im Fall des Abs 2 eine schriftliche Begründung der Kriminalpolizei über Tatverdacht und Haftgrund.
    * @key p171/abs3 -/
def zuzustellen : Festnahmeweg → List Zustellstueck
  | .angeordnet => [.anordnungDerStaatsanwaltschaft, .gerichtlicheBewilligung]
  | .vonSichAus => [.schriftlicheBegruendungDerKriminalpolizei]

/-- § 171 Abs 3: Ist die Zustellungspflicht erfüllt? Alle zuzustellenden Stücke (`zuzustellen`) müssen zugestellt sein, und die Zustellung muss sogleich oder innerhalb von 24 Stunden nach der Festnahme erfolgen (Stundenfrist von Moment zu Moment, `Fristberechnung84.stundenfristRechtzeitig`; fällt das Ende auf einen freien Tag, bleibt es offen). Kleene-„und“: Ein fehlendes Stück ist `nein`, auch wenn die Frist offen ist.
    * @key p171/abs3 -/
def zustellungErfuellt (k : Fristkalender) (w : Festnahmeweg) (zugestellt : List Zustellstueck) (festnahme zustellung : Zeitpunkt) : Wertung :=
  Wertung.und (Wertung.ofBool ((zuzustellen w).all (fun s => zugestellt.contains s)))
    (Fristberechnung84.stundenfristRechtzeitig k festnahme 24 zustellung)

/-- Beispiele zu den zuzustellenden Stücken (Abs 3): bei angeordneter Festnahme Anordnung und Bewilligung, bei Festnahme von sich aus die schriftliche Begründung der Kriminalpolizei. -/
theorem zuzustellende_stuecke_beispiele :
    zuzustellen .angeordnet = [.anordnungDerStaatsanwaltschaft, .gerichtlicheBewilligung] ∧
    zuzustellen .vonSichAus = [.schriftlicheBegruendungDerKriminalpolizei] := by
  decide

/-- Beispiele zu Abs 3 (Kalender `argKalender`): Festnahme Montag, 14. Dezember 2026, 10:00 Uhr. Bei angeordneter Festnahme genügen Anordnung und Bewilligung binnen 24 Stunden (am Dienstag, 15. Dezember, 10:00 Uhr noch `ja`, eine Minute später `nein`); fehlt die Bewilligung, ist es `nein`; bei Festnahme von sich aus genügt die Begründung, die Anordnung der Staatsanwaltschaft genügt nicht. Ab Freitag, dem 11. Dezember 2026, 10:00 Uhr endet die Frist am Samstag um 10:00 Uhr: bis dahin `ja`, danach bis zum nächsten Werktag `offen`. -/
theorem zustellung_festnahme_beispiele :
    zustellungErfuellt (argKalender .offen) .angeordnet [.anordnungDerStaatsanwaltschaft, .gerichtlicheBewilligung]
      (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 0) = .ja ∧
    zustellungErfuellt (argKalender .offen) .angeordnet [.anordnungDerStaatsanwaltschaft, .gerichtlicheBewilligung]
      (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 1) = .nein ∧
    zustellungErfuellt (argKalender .offen) .angeordnet [.anordnungDerStaatsanwaltschaft]
      (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 5) = .nein ∧
    zustellungErfuellt (argKalender .offen) .vonSichAus [.schriftlicheBegruendungDerKriminalpolizei]
      (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 11 0) = .ja ∧
    zustellungErfuellt (argKalender .offen) .vonSichAus [.anordnungDerStaatsanwaltschaft, .gerichtlicheBewilligung]
      (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 14⟩ 11 0) = .nein ∧
    zustellungErfuellt (argKalender .offen) .vonSichAus [.schriftlicheBegruendungDerKriminalpolizei]
      (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 0) = .ja ∧
    zustellungErfuellt (argKalender .offen) .vonSichAus [.schriftlicheBegruendungDerKriminalpolizei]
      (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 1) = .offen := by
  decide +kernel

/-! ## § 171 Abs 4: Rechtsbelehrung -/

/-- Die Punkte der Rechtsbelehrung nach § 171 Abs 4 (über die Belehrung nach § 50 und § 59 Abs 1 hinaus): Einlieferung und Vorführung (Z 1), Verständigung von Angehörigen und Verteidiger (Z 2 lit a), Beschwerde und Freilassungsantrag (lit b), Verständigung der konsularischen Vertretung (lit c), Zugang zu ärztlicher Betreuung (lit d). -/
inductive Belehrungspunkt where
  | einlieferungUndVorfuehrung
  | verstaendigungAngehoerigerUndVerteidiger
  | beschwerdeUndFreilassungsantrag
  | konsularischeVertretung
  | aerztlicheBetreuung
  deriving DecidableEq, Repr

/-- § 171 Abs 4 Satz 1, Z 1 und Z 2: Die Belehrung hat zu informieren: Z 1 (Einlieferung und Vorführung), „soweit er nicht freizulassen ist“, daher nur dann; und Z 2 lit a bis d immer.
    * @key p171/abs4/satz1
    * @key p171/abs4/z1
    * @key p171/abs4/z2/satz1
    * @key p171/abs4/z2/lita
    * @key p171/abs4/z2/litb
    * @key p171/abs4/z2/litc
    * @key p171/abs4/z2/litd -/
def geschuldeteBelehrung (freizulassen : Bool) : List Belehrungspunkt :=
  (if freizulassen then [] else [.einlieferungUndVorfuehrung]) ++
    [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung]

/-- Wie die Belehrung zu erteilen ist, wenn die schriftliche Fassung in der Sprache des Beschuldigten fehlt: zunächst mündlich (§ 56 Abs 2), sodann ohne unnötigen Aufschub nachzureichen. -/
inductive Belehrungsform where
  | schriftlich
  | muendlichDannSchriftlichNachreichen
  deriving DecidableEq, Repr

/-- § 171 Abs 4 Schlussteil Satz 1: Ist die schriftliche Belehrung in einer Sprache, die der Beschuldigte versteht, nicht verfügbar, so ist sie zunächst mündlich zu erteilen und sodann nachzureichen; sonst ist sie schriftlich zu erteilen (Satz 1 des Abs 4).
    * @key p171/abs4/s1/satz1 -/
def belehrungsform (schriftlichInVerstandenerSpracheVerfuegbar : Bool) : Belehrungsform :=
  if schriftlichInVerstandenerSpracheVerfuegbar then .schriftlich else .muendlichDannSchriftlichNachreichen

/-- § 171 Abs 4 Schlussteil Satz 2: Der Umstand der erteilten Belehrung ist in jedem Fall schriftlich festzuhalten (§§ 95 und 96): Pflicht (`besteht`), sobald eine Belehrung erteilt wurde, gleich in welcher Form (‚in jedem Fall‘: die Form der Belehrung ist keine Eingabe, sie ändert die Pflicht nicht); wurde noch nicht belehrt, sagt der Satz nichts (`nichtGeregelt`).
    * @key p171/abs4/s1/satz2 -/
def umstandFestzuhalten (belehrungErteilt : Bool) : Ausgang :=
  if belehrungErteilt then .besteht else .nichtGeregelt

/-- § 171 Abs 4 mit § 50 (`Rechte.belehrungOrdnungsgemaess`): Die Belehrung ist ordnungsgemäß, wenn alle geschuldeten Punkte enthalten sind (`geschuldeteBelehrung`), sie in einer verständlichen Art und Sprache erteilt und schriftlich festgehalten wurde. -/
def belehrungEntspricht (freizulassen : Bool) (erteilt : List Belehrungspunkt) (sprachlichVerstaendlich festgehalten : Bool) : Bool :=
  (geschuldeteBelehrung freizulassen).all (fun p => erteilt.contains p) && Rechte.belehrungOrdnungsgemaess sprachlichVerstaendlich festgehalten

/-- Beispiele zu Abs 4: Für den nicht freizulassenden Beschuldigten gehört die Einlieferungsinformation dazu, für den freizulassenden nicht; fehlt ein Punkt der Z 2, entspricht die Belehrung nicht; ohne Verständlichkeit oder Festhalten ebenso nicht. -/
theorem belehrung_festnahme_beispiele :
    geschuldeteBelehrung false = [.einlieferungUndVorfuehrung, .verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] ∧
    geschuldeteBelehrung true = [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] ∧
    belehrungEntspricht true [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] true true = true ∧
    belehrungEntspricht false [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] true true = false ∧
    belehrungEntspricht false [.einlieferungUndVorfuehrung, .verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] true true = true ∧
    belehrungEntspricht true [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung] true true = false ∧
    belehrungEntspricht true [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] false true = false ∧
    belehrungEntspricht true [.verstaendigungAngehoerigerUndVerteidiger, .beschwerdeUndFreilassungsantrag, .konsularischeVertretung, .aerztlicheBetreuung] true false = false := by
  decide

/-- Beispiele zur Form: Ist die schriftliche Belehrung in der verstandenen Sprache verfügbar, ist sie schriftlich zu erteilen; sonst zunächst mündlich und dann nachzureichen; festzuhalten ist der Umstand der erteilten Belehrung in jedem Fall (nicht, solange nicht belehrt ist). -/
theorem belehrung_form_beispiele :
    belehrungsform true = .schriftlich ∧ belehrungsform false = .muendlichDannSchriftlichNachreichen ∧
    umstandFestzuhalten true = .besteht ∧ umstandFestzuhalten false = .nichtGeregelt := by
  decide

/-! ## § 172 Abs 1: Verständigung, Einlieferung binnen 48 Stunden -/

/-- § 172 Abs 1 Satz 1: Vom Vollzug einer Anordnung auf Festnahme hat die Kriminalpolizei die Staatsanwaltschaft und diese das Gericht unverzüglich zu verständigen: `besteht` für (Kriminalpolizei an Staatsanwaltschaft) und (Staatsanwaltschaft an Gericht); für andere Paare sagt der Satz nichts (`nichtGeregelt`).
    * @key p172/abs1/satz1 -/
def verstaendigungVomVollzug (von an : Stelle) : Ausgang :=
  if (von = .kriminalpolizei && an = .staatsanwaltschaft) || (von = .staatsanwaltschaft && an = .gericht) then .besteht else .nichtGeregelt

/-- § 172 Abs 1 Satz 2: Der Beschuldigte ist längstens binnen 48 Stunden ab Festnahme in die Justizanstalt des zuständigen Gerichts einzuliefern: Stundenfrist von Moment zu Moment (`Fristberechnung84.stundenfristRechtzeitig`); `ja` bis zur 48. Stunde einschließlich, danach `nein`, fällt das Ende auf einen freien Tag, `offen` bis zum nächsten Werktag. („Ohne unnötigen Aufschub“ ist der frühere, nicht gerechnete Maßstab.)
    * @key p172/abs1/satz2 -/
def einlieferungRechtzeitig (k : Fristkalender) (festnahme einlieferung : Zeitpunkt) : Wertung :=
  Fristberechnung84.stundenfristRechtzeitig k festnahme 48 einlieferung

/-- Die Voraussetzung des § 172 Abs 1 Satz 3: Die Einlieferung in die Justizanstalt des zuständigen Gerichts ist nur mit unverhältnismäßigem Aufwand möglich (insbesondere wegen der Entfernung des Ortes der Festnahme) oder wegen Erkrankung oder Verletzung des Beschuldigten nicht tunlich (Kleene-„oder“). -/
def einlieferungErschwert (aufwandUnverhaeltnismaessig nichtTunlichWegenErkrankungOderVerletzung : Wertung) : Wertung :=
  Wertung.oder aufwandUnverhaeltnismaessig nichtTunlichWegenErkrankungOderVerletzung

/-- § 172 Abs 1 Satz 3: Wenn dies, insbesondere wegen der Entfernung des Ortes der Festnahme, nur mit unverhältnismäßigem Aufwand möglich oder wegen Erkrankung oder Verletzung des Beschuldigten nicht tunlich wäre, ist es zulässig, ihn der Justizanstalt eines unzuständigen Gerichts einzuliefern oder einer Krankenanstalt zu überstellen. Hinreichend (Befugnis): `ja` ergibt `besteht`, `nein` `nichtGeregelt`, offen `offen`.
    * @key p172/abs1/satz3 -/
def einlieferungAnUnzustaendigeAnstaltZulaessig (aufwandUnverhaeltnismaessig nichtTunlichWegenErkrankungOderVerletzung : Wertung) : Ausgang :=
  vonWertungHinreichend (einlieferungErschwert aufwandUnverhaeltnismaessig nichtTunlichWegenErkrankungOderVerletzung)

/-- § 172 Abs 1 Satz 4: In diesen Fällen (des Satzes 3) kann das Gericht den Beschuldigten unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung vernehmen und ihm den Beschluss über die Untersuchungshaft auf gleiche Weise verkünden: Befugnis, hinreichend die Fälle des Satzes 3 (`ja` ergibt `besteht`, `nein` `nichtGeregelt`).
    * @key p172/abs1/satz4 -/
def uebertragungVernehmungUndVerkuendung (aufwandUnverhaeltnismaessig nichtTunlichWegenErkrankungOderVerletzung : Wertung) : Ausgang :=
  vonWertungHinreichend (einlieferungErschwert aufwandUnverhaeltnismaessig nichtTunlichWegenErkrankungOderVerletzung)

/-- Beispiele zu Abs 1: Genau 48 Stunden nach der Festnahme (Montag, 14. Dezember 2026, 10:00 Uhr, bis Mittwoch, 16. Dezember, 10:00 Uhr) ist die Einlieferung noch rechtzeitig, eine Minute später nicht (Grenzfall beidseitig); die Verständigungen laufen von der Kriminalpolizei zur Staatsanwaltschaft und von dieser zum Gericht; unzuständige Anstalt und Übertragung bei Aufwand oder Krankheit. -/
theorem einlieferung_48_beispiele :
    einlieferungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 10 0) = .ja ∧
    einlieferungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 10 1) = .nein ∧
    verstaendigungVomVollzug .kriminalpolizei .staatsanwaltschaft = .besteht ∧
    verstaendigungVomVollzug .staatsanwaltschaft .gericht = .besteht ∧
    verstaendigungVomVollzug .kriminalpolizei .gericht = .nichtGeregelt ∧
    einlieferungAnUnzustaendigeAnstaltZulaessig .ja .nein = .besteht ∧ einlieferungAnUnzustaendigeAnstaltZulaessig .nein .ja = .besteht ∧
    einlieferungAnUnzustaendigeAnstaltZulaessig .nein .nein = .nichtGeregelt ∧ einlieferungAnUnzustaendigeAnstaltZulaessig .nein .offen = .offen ∧
    uebertragungVernehmungUndVerkuendung .ja .nein = .besteht ∧ uebertragungVernehmungUndVerkuendung .nein .nein = .nichtGeregelt := by
  decide +kernel

/-- Spannung zu Art 4 Abs 2 PersFrBVG: Genau 48 Stunden nach der Festnahme ist die Einlieferung nach § 172 Abs 1 Satz 2 rechtzeitig (`ja`, Ende eingeschlossen: „binnen“), die Übergabe nach Art 4 Abs 2 PersFrBVG („vor Ablauf von 48 Stunden“, `PersFrBVG.Festnahme.uebergabeGericht`) dagegen nicht (`false`); eine Minute früher halten beide. Das Modell hält beide Wortlaute getrennt. -/
theorem frist_48_stunden_grenze :
    einlieferungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 10 0) = .ja ∧
    PersFrBVG.Festnahme.uebergabeGericht.haelt (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 10 0) = false ∧
    einlieferungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 9 59) = .ja ∧
    PersFrBVG.Festnahme.uebergabeGericht.haelt (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 9 59) = true := by
  decide +kernel

/-! ## § 172 Abs 2: Festnahme von sich aus, Nachfolgemaßnahmen -/

/-- § 172 Abs 2 Satz 1: Hat die Kriminalpolizei den Beschuldigten von sich aus festgenommen, so hat sie ihn unverzüglich zur Sache, zum Tatverdacht und zum Haftgrund zu vernehmen: Pflicht (`besteht`), wenn sie ihn von sich aus festgenommen hat; sonst `nichtGeregelt`.
    * @key p172/abs2/satz1 -/
def vernehmungPflicht (kriminalpolizeiHatVonSichAusFestgenommen : Bool) : Ausgang :=
  if kriminalpolizeiHatVonSichAusFestgenommen then .besteht else .nichtGeregelt

/-- § 172 Abs 2 Satz 2: Sie hat ihn freizulassen, sobald sich ergibt, dass kein Grund zur weiteren Anhaltung vorhanden ist. Hinreichend: `ja` ergibt `besteht`, `nein` `nichtGeregelt` (kein Verbot der Anhaltung aus dem Fehlen), offen `offen`.
    * @key p172/abs2/satz2 -/
def freilassungDurchKriminalpolizei (keinGrundZurWeiterenAnhaltung : Wertung) : Ausgang :=
  vonWertungHinreichend keinGrundZurWeiterenAnhaltung

/-- Wann gelindere Mittel anstelle der Festnahme oder weiteren Anhaltung in Frage kommen: vor der Festnahme (Ersetzung der Festnahme) oder nach der Festnahme (weitere Anhaltung nach Abs 2 Satz 3). -/
inductive Zeitraum where
  | vorDerFestnahme
  | nachDerFestnahme
  deriving DecidableEq, Repr

/-- § 172 Abs 2 Satz 3 mit RS0131863: Kann der Zweck der weiteren Anhaltung durch gelindere Mittel nach § 173 Abs 5 Z 1 bis 7 erreicht werden, so hat die Kriminalpolizei dem Beschuldigten auf Anordnung der Staatsanwaltschaft unverzüglich die erforderlichen Weisungen zu erteilen, Gelöbnisse und Schlüssel oder Dokumente entgegenzunehmen oder die Sicherheitsleistung (§ 172a) einzuheben und ihn freizulassen. Nach der Festnahme: Pflicht (`besteht`), wenn der Zweck erreichbar ist (Wertung) und die Staatsanwaltschaft angeordnet hat (Kleene-„und“); sonst `nichtGeregelt`, offen `offen`. Vor der Festnahme sieht das Gesetz keine Ersetzung der Festnahme durch gelindere Mittel vor (RS0131863: ‚sieht nicht vor‘): `nichtGeregelt`, kein Verbot.
    * @key p172/abs2/satz3
    * Rechtsprechung zu § 172 (RS0131863). -/
def gelindereMittelNachFestnahme (z : Zeitraum) (zweckDurchGelindereMittelErreichbar : Wertung) (anordnungDerStaatsanwaltschaft : Bool) : Ausgang :=
  match z with
  | .vorDerFestnahme => .nichtGeregelt
  | .nachDerFestnahme => vonWertungHinreichend (Wertung.und zweckDurchGelindereMittelErreichbar (Wertung.ofBool anordnungDerStaatsanwaltschaft))

/-- § 172 Abs 2 Satz 4: Die Ergebnisse der Ermittlungen samt Protokollen, Weisungen, Gelöbnissen und abgenommenen Schlüsseln und Dokumenten sind der Staatsanwaltschaft binnen 48 Stunden nach der Festnahme zu übermitteln (Stundenfrist von Moment zu Moment wie bei `einlieferungRechtzeitig`).
    * @key p172/abs2/satz4 -/
def uebermittlungRechtzeitig (k : Fristkalender) (festnahme uebermittlung : Zeitpunkt) : Wertung :=
  Fristberechnung84.stundenfristRechtzeitig k festnahme 48 uebermittlung

/-- § 172 Abs 2 Satz 5: Über die Aufrechterhaltung dieser gelinderen Mittel entscheidet das Gericht (`besteht`); für andere Stellen sagt der Satz nichts (`nichtGeregelt`).
    * @key p172/abs2/satz5 -/
def aufrechterhaltungEntscheidet (s : Stelle) : Ausgang :=
  if s = .gericht then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 2: Die Vernehmung ist Pflicht, wenn die Kriminalpolizei von sich aus festgenommen hat; Freilassung nur bei feststehendem Wegfall des Grundes Pflicht; gelindere Mittel nur nach der Festnahme, mit Anordnung und erreichbarem Zweck; die Übermittlung binnen 48 Stunden (Grenzfall); das Gericht entscheidet. -/
theorem nach_festnahme_beispiele :
    vernehmungPflicht true = .besteht ∧ vernehmungPflicht false = .nichtGeregelt ∧
    freilassungDurchKriminalpolizei .ja = .besteht ∧ freilassungDurchKriminalpolizei .nein = .nichtGeregelt ∧ freilassungDurchKriminalpolizei .offen = .offen ∧
    gelindereMittelNachFestnahme .nachDerFestnahme .ja true = .besteht ∧ gelindereMittelNachFestnahme .nachDerFestnahme .ja false = .nichtGeregelt ∧
    gelindereMittelNachFestnahme .nachDerFestnahme .nein true = .nichtGeregelt ∧ gelindereMittelNachFestnahme .nachDerFestnahme .offen true = .offen ∧
    gelindereMittelNachFestnahme .vorDerFestnahme .ja true = .nichtGeregelt ∧
    uebermittlungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 10 0) = .ja ∧
    uebermittlungRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) (Zeitpunkt.um ⟨2026, 12, 16⟩ 10 1) = .nein ∧
    aufrechterhaltungEntscheidet .gericht = .besteht ∧ aufrechterhaltungEntscheidet .staatsanwaltschaft = .nichtGeregelt := by
  decide +kernel

/-! ## § 172 Abs 3: Einlieferung nach der Festnahme -/

/-- § 172 Abs 3 Satz 1: Ist der Beschuldigte nicht nach Abs 2 freizulassen, so hat ihn die Kriminalpolizei ohne unnötigen Aufschub, spätestens binnen 48 Stunden nach der Festnahme, in die Justizanstalt des zuständigen Gerichts einzuliefern oder im Fall seiner Erkrankung einer Krankenanstalt zu überstellen. Die Pflicht hängt an der Wertung, dass die Freilassung nach Abs 2 nicht geboten ist (hinreichend: `nein` für ‚freizulassen‘ ergibt `besteht`, `ja` `nichtGeregelt`, offen `offen`); die 48 Stunden rechnet `einlieferungRechtzeitig`.
    * @key p172/abs3/satz1 -/
def einlieferungPflicht (freizulassenNachAbs2 : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.nicht freizulassenNachAbs2)

/-- § 172 Abs 3 Satz 2: Sie hat jedoch vor der Einlieferung rechtzeitig die Staatsanwaltschaft zu verständigen: Pflicht (`besteht`), wenn die Einlieferung bevorsteht; sonst `nichtGeregelt`.
    * @key p172/abs3/satz2 -/
def verstaendigungVorEinlieferung (einlieferungStehtBevor : Bool) : Ausgang :=
  if einlieferungStehtBevor then .besteht else .nichtGeregelt

/-- § 172 Abs 3 Satz 3: Erklärt die Staatsanwaltschaft, keinen Antrag auf Verhängung der Untersuchungshaft zu stellen, so hat die Kriminalpolizei den Beschuldigten sogleich freizulassen: Pflicht (`besteht`) bei dieser Erklärung; sonst `nichtGeregelt`.
    * @key p172/abs3/satz3 -/
def freilassungNachErklaerung (staatsanwaltschaftErklaertKeinenAntrag : Bool) : Ausgang :=
  if staatsanwaltschaftErklaertKeinenAntrag then .besteht else .nichtGeregelt

/-! ## § 172 Abs 4: Verständigung des Opfers von der Freilassung -/

/-- § 172 Abs 4 Satz 1 und 2: Das Opfer ist von der Freilassung zu verständigen, soweit es dies beantragt hat (Satz 1); Opfer nach § 65 Abs 1 Z 1 lit a und besonders schutzbedürftige Opfer (§ 66a) sind jedoch unverzüglich von Amts wegen zu verständigen, auch ohne Antrag (Satz 2). Hinreichend: Antrag, lit a oder besondere Schutzbedürftigkeit (Wertung) ergibt `besteht`; sonst `nichtGeregelt`, bei offener Wertung `offen`.
    * @key p172/abs4/satz1
    * @key p172/abs4/satz2 -/
def opferZuVerstaendigen (antragGestellt opferNach65Abs1Z1LitA : Bool) (besondersSchutzbeduerftig : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.ofBool antragGestellt) (Wertung.oder (Wertung.ofBool opferNach65Abs1Z1LitA) besondersSchutzbeduerftig))

/-- § 172 Abs 4 Satz 3: Diese Verständigung obliegt der Staatsanwaltschaft, wenn sie nach Einlieferung in die Justizanstalt erklärt, keinen Antrag auf Verhängung der Untersuchungshaft zu stellen, im Übrigen jedoch der Kriminalpolizei.
    * @key p172/abs4/satz3 -/
def verstaendigungObliegt (staatsanwaltschaftErklaertNachEinlieferungKeinenAntrag : Bool) : Stelle :=
  if staatsanwaltschaftErklaertNachEinlieferungKeinenAntrag then .staatsanwaltschaft else .kriminalpolizei

/-- Beispiele zu Abs 4: Auf Antrag immer; ein Opfer nach § 65 Abs 1 Z 1 lit a oder ein besonders schutzbedürftiges Opfer auch ohne Antrag; ohne beides `nichtGeregelt`, bei offener Schutzbedürftigkeit `offen`; die Staatsanwaltschaft verständigt nur nach der Erklärung nach Einlieferung, sonst die Kriminalpolizei. -/
theorem opfer_verstaendigung_beispiele :
    opferZuVerstaendigen true false .nein = .besteht ∧ opferZuVerstaendigen false true .nein = .besteht ∧
    opferZuVerstaendigen false false .ja = .besteht ∧ opferZuVerstaendigen false false .nein = .nichtGeregelt ∧
    opferZuVerstaendigen false false .offen = .offen ∧ opferZuVerstaendigen true false .offen = .besteht := by
  decide

/-- Beispiele zur Zuständigkeit der Verständigung und zu Abs 3 Satz 2 und 3. -/
theorem verstaendigung_obliegt_beispiele :
    verstaendigungObliegt true = .staatsanwaltschaft ∧ verstaendigungObliegt false = .kriminalpolizei ∧
    einlieferungPflicht .nein = .besteht ∧ einlieferungPflicht .ja = .nichtGeregelt ∧ einlieferungPflicht .offen = .offen ∧
    verstaendigungVorEinlieferung true = .besteht ∧ verstaendigungVorEinlieferung false = .nichtGeregelt ∧
    freilassungNachErklaerung true = .besteht ∧ freilassungNachErklaerung false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.FestnahmeAnordnungDurchfuehrung
