import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.Rechtsmittelschranken
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.Grundlagen.Datum

/-!
# Absehen von der Verfolgung, Fortführung und Verständigung (§§ 192, 193, 194 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 192 (`NOR40173769`), § 193 (`NOR40050652`), § 194 (`NOR40164027`).

Das Modul rechnet, **wann die Staatsanwaltschaft bei mehreren Straftaten von der Verfolgung einzelner absehen darf** (§ 192 Abs 1, endgültig oder unter Vorbehalt), **bis wann ein Vorbehalt wieder aufgenommen werden kann**
(Abs 2: drei Monate nach dem inländischen, ein Jahr nach dem ausländischen Strafverfahren), **welche Ermittlungen nach einer Einstellung noch zulässig sind** (§ 193 Abs 1), **wann ein eingestelltes Verfahren
fortgeführt werden kann** (Abs 2 nach §§ 190 und 191, Abs 3 nach § 192) und **wer von der Einstellung oder Fortführung mit welchem Inhalt zu verständigen ist** (§ 194, samt Rechtsschutzbeauftragtem und den Fristen).
Die Brücken führen zu `StPO.Beendigung` (die Art der Einstellung), `StPO.SachlicheZustaendigkeit` (Z 2 des § 194 Abs 3), `StPO.Fristberechnung84` und `StPO.AntragEinstellung` (Fristen mit zwei Enden).

* **§ 192 StPO:**
  * § 192 Abs 1 Satz 1: „Von der Verfolgung einzelner Straftaten kann die Staatsanwaltschaft endgültig oder unter Vorbehalt späterer Verfolgung absehen und das Ermittlungsverfahren insoweit einstellen, wenn dem Beschuldigten mehrere Straftaten zur Last liegen und“
  * § 192 Abs 1 Z 1: „dies voraussichtlich weder auf die Strafen oder vorbeugenden Maßnahmen, auf die mit der Verurteilung verbundenen Rechtsfolgen noch auf diversionelle Maßnahmen wesentlichen Einfluss hat oder“
  * § 192 Abs 1 Z 1a: „die Ermittlungen zur Aufklärung des Verdachts jener Straftaten, deren Nachweis im Fall gemeinsamer Führung keinen Einfluss auf den anzuwendenden Strafrahmen hätte, mit einem beträchtlichen Aufwand verbunden wären und die Erledigung in der Hauptsache verzögern würden, oder“
  * § 192 Abs 1 Z 2: „der Beschuldigte schon im Ausland für die ihm zur Last liegende Straftat bestraft oder dort nach Diversion außer Verfolgung gesetzt worden ist und nicht anzunehmen ist, dass das inländische Gericht eine strengere Strafe verhängen werde oder er wegen Begehung anderer strafbarer Handlungen an einen anderen Staat ausgeliefert wird und die im Inland zu erwartenden Strafen oder vorbeugenden Maßnahmen gegenüber jenen, auf die voraussichtlich im Ausland erkannt werden wird, nicht ins Gewicht fallen.“
  * § 192 Abs 2 Satz 1: „Eine nach Abs. 1 vorbehaltene Verfolgung kann innerhalb dreier Monate nach rechtskräftigem Abschluss des inländischen oder innerhalb eines Jahres nach rechtskräftigem Abschluss des ausländischen Strafverfahrens wieder aufgenommen werden.“
  * § 192 Abs 2 Satz 2: „Ein abermaliger Vorbehalt wegen einzelner Straftaten ist sodann unzulässig.“
* **§ 193 StPO:**
  * § 193 Abs 1 Satz 1: „Nach der Einstellung des Verfahrens sind weitere Ermittlungen gegen den Beschuldigten zu unterlassen; erforderlichenfalls hat die Staatsanwaltschaft seine Freilassung anzuordnen.“
  * § 193 Abs 1 Satz 2: „Sofern jedoch für eine Entscheidung über die Fortführung des Verfahrens bestimmte Ermittlungen oder Beweisaufnahmen erforderlich sind, kann die Staatsanwaltschaft solche im Einzelnen anordnen oder durchführen.“
  * § 193 Abs 2 Satz 1: „Die Fortführung eines nach den §§ 190 oder 191 beendeten Ermittlungsverfahrens kann die Staatsanwaltschaft anordnen, solange die Strafbarkeit der Tat nicht verjährt ist und wenn“
  * § 193 Abs 2 Z 1: „der Beschuldigte wegen dieser Tat nicht vernommen (§§ 164, 165) und kein Zwang gegen ihn ausgeübt wurde oder“
  * § 193 Abs 2 Z 2: „neue Tatsachen oder Beweismittel entstehen oder bekannt werden, die für sich allein oder im Zusammenhalt mit übrigen Verfahrensergebnissen geeignet erscheinen, die Bestrafung des Beschuldigten oder ein Vorgehen nach dem 11. Hauptstück zu begründen.“
  * § 193 Abs 3: „Die Fortführung eines nach § 192 beendeten Ermittlungsverfahrens kann die Staatsanwaltschaft anordnen, wenn sie sich die spätere Verfolgung vorbehalten hat (§ 192 Abs. 2) oder die Voraussetzungen des Abs. 2 Z 2 vorliegen.“
* **§ 194 StPO:**
  * § 194 Abs 1 Satz 1: „Von der Einstellung und der Fortführung des Verfahrens hat die Staatsanwaltschaft neben dem Beschuldigten und der Kriminalpolizei alle Personen zu verständigen, die zur Einbringung eines Antrags auf Fortführung berechtigt sind (§ 195 Abs. 1).“
  * § 194 Abs 1 Satz 2: „Das Gericht ist zu verständigen, wenn es mit dem Verfahren befasst war; ein Zustellnachweis ist in keinem Fall erforderlich.“
  * § 194 Abs 2 Satz 1: „In einer Verständigung von der Einstellung des Ermittlungsverfahrens ist anzuführen, aus welchem Grund (§§ 190 bis 192) das Verfahren eingestellt wurde; gegebenenfalls ist der Vorbehalt späterer Verfolgung (§ 192 Abs. 2) aufzunehmen.“
  * § 194 Abs 2 Satz 2: „Überdies sind Personen, die zur Einbringung eines Antrags auf Fortführung berechtigt sind (§ 195 Abs. 1), über die Möglichkeit der Einbringung eines Antrags auf Fortführung und seine Voraussetzungen sowie darüber zu informieren, dass sie binnen 14 Tagen eine Begründung verlangen können, in welcher die Tatsachen und Erwägungen, die der Einstellung zu Grunde gelegt wurden, in gedrängter Darstellung anzuführen sind.“
  * § 194 Abs 2 Satz 3: „Das Recht, eine solche Begründung zu verlangen, steht auch dem Beschuldigten zu, worüber er gleichfalls in der Verständigung nach dem ersten Satz zu informieren ist.“
  * § 194 Abs 3 Satz 1: „Von der Einstellung eines Ermittlungsverfahrens,“
  * § 194 Abs 3 Z 1: „das von der WKStA gemäß den Bestimmungen der §§ 20a oder 20b oder von einer anderen Staatsanwaltschaft wegen der in diesen Bestimmungen angeführten Vergehen oder Verbrechen geführt wurde und an dem wegen der Bedeutung der Straftat oder der Person des Beschuldigten ein besonderes öffentliches Interesse besteht, oder in dem noch nicht hinreichend geklärte Rechtsfragen von grundsätzlicher Bedeutung beurteilt wurden, oder“
  * § 194 Abs 3 Z 2: „das sonst wegen einer Straftat geführt wurde, für das im Hauptverfahren das Landesgericht als Geschworenen- oder Schöffengericht zuständig wäre und an dem kein Opfer im Sinne des § 65 Z 1 beteiligt war,“
  * § 194 Abs 3 Schlussteil Satz 1: „ist überdies der Rechtsschutzbeauftragte unter Anführung des Grundes der Einstellung (§§ 190 bis 192) samt einer Begründung nach Abs. 2 zu verständigen.“
  * § 194 Abs 3 Schlussteil Satz 2: „Auf sein Verlangen ist ihm der Ermittlungsakt zu übersenden, in welchem Fall die Frist zur Einbringung eines Antrags auf Fortführung (§ 195 Abs. 2) mit dem Einlangen des Aktes auf sechs Monate verlängert wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph): § 192: 7 Treffer, alle gelesen; § 193: 76 Treffer, 10 gespeichert und gelesen; § 194: 29 Treffer, 10 gespeichert und gelesen. Nicht abgefragt: VwGH und VfGH.

* **OGH RS0129011** (`ECLI:AT:OGH0002:2013:RS0129011`, 15Os94/13g (15Os95/13d, 15Os96/13a); 2022-09-14; zu § 193 Abs 2 Z 1 und Z 2): »Eine gemäß § 190 StPO erfolgte Einstellung eines Ermittlungsverfahrens, dessen formlose Fortführung über Anordnung der Staatsanwaltschaft gemäß § 193 Abs 2 Z 1 StPO nicht mehr möglich ist, entfaltet Sperrwirkung im Sinn des Prinzips "ne bis in idem" (§ 17 Abs 1 StPO; vgl auch Art 4 des 7. ZPMRK), was zur Folge hat, dass eine neue bzw weitere Verfolgung desselben Beschuldigten wegen derselben Tat - außer in den Fällen der Anordnung der Fortführung nach § 193 Abs 2 Z 2 oder §§ 195 f StPO (§ 17 Abs 2 StPO) - nicht mehr zulässig ist.«
  Gerechnet in `Rechtsmittelschranken.neuerlicheVerfolgung` (Ende der Einstellung); dieses Modul liefert mit `endeNachEinstellung190` die Brücke: Ist die formlose Fortführung nach Abs 2 Z 1 nicht mehr möglich (Vernehmung oder Zwang), ist die Einstellung nach § 190 endgültig und sperrt; sonst bleibt die Frage offen. Der Rechtssatz sagt nichts über Einstellungen nach § 191.
* **OGH RS0133234** (`ECLI:AT:OGH0002:2020:RS0133234`, 14Os29/20a; 2020-07-21; zu § 193 Abs 2 und 3): »Während der Beginn eines Strafverfahrens keines (förmlichen) Einleitungsaktes durch die Staatsanwaltschaft bedarf, vielmehr wie die prozessuale Stellung einer Person materiell zu prüfen ist, benötigt nicht nur die Beendigung eines Strafverfahrens sondern auch jede nochmalige Führung desselben nach der Beendigung entweder einer den Strafverfolgungswillen unmissverständlich zum Ausdruck bringenden Willenserklärung (Anordnung) der Staatsanwaltschaft oder eine auf Fortführung, Wiederaufnahme oder Erneuerung gerichtete Entscheidung des Gerichts.«
  Gerechnet in `nochmaligeFuehrungGedeckt`: Die nochmalige Führung nach der Beendigung braucht notwendig eine Anordnung der Staatsanwaltschaft oder eine Entscheidung des Gerichts.
* **OGH RS0133233** (`ECLI:AT:OGH0002:2020:RS0133233`, 14Os29/20a; 2025-10-15; zu § 193 Abs 1 Satz 2): »Die Einhaltung der durch § 193 Abs 1 zweiter Satz StPO gezogenen Grenzen ist nicht Gegenstand des Rechtsschutzes im Verfahren über einen Antrag auf Fortführung«
  Gerechnet in `grenzePruefbarIm`: Die Grenzen des Abs 1 Satz 2 sind im Einspruch wegen Rechtsverletzung zu prüfen, nicht im Verfahren über einen Antrag auf Fortführung.

Gelesen und nicht übernommen:
* RS0131511 (OGH): Ordnet § 192 Abs 1 Z 1 als Ausfluss des Opportunitätsprinzips ein und beschreibt die Grobprüfung (Zweckmäßigkeitsabwägung, general- und spezialpräventive Erfordernisse). Das ist die Wertung, die in `z1Einfluss` als Eingabe eingeht; eine eigene Rechenregel enthält der Rechtssatz nicht.
* RS0127792 (OGH): Fortführungsanträge sind auch zulässig, wenn die Staatsanwaltschaft eine Anzeige ohne Ermittlungen nach §§ 191 f einstellt. Betrifft den Antrag auf Fortführung (§ 195), nicht die Einstellung selbst; gehört zu `StPO.AntragFortfuehrung`.
* RS0134435 (OGH): Zweck der Verständigung nach § 194 Abs 1: Das Opfer soll die Fortführung zu bereits verwirklichten Delikten bewirken können, nicht vor künftigen Straftaten geschützt werden. Zweckaussage ohne Rechenregel; der Kreis der Verständigten (`zuVerstaendigen`) hängt davon nicht ab.
* RS0129162 (OGH): Die Verständigung von der Einstellung ist weder ein besonderes Amtszeugnis noch eine Ausfertigung nach § 10 Abs 3 MedienG. Betrifft das Medienrecht.
* RS0105929, RS0096969, RS0019029, RS0033533 (OGH): zur Sicherheitsleistung und zu Verfahrensausscheidungen nach der früheren Zählung (§ 192 alt, heute §§ 180, 181); gehören zu `StPO.KautionSicherheitsleistung`.
* RS0059365 (OGH): zur Abnahme des Reisepasses eines Ausländers wegen einer Geldstrafe; betrifft nicht den Absehen von der Verfolgung.
* RS0120790, RS0061308, RS0091237, RS0118876, RS0112353, RS0117747, RS0061196 (OGH): nennen § 193 und § 194 in der früheren Zählung (Haftverhandlung, Verhältnismäßigkeit und Höchstdauer der Untersuchungshaft, heute §§ 176, 177, 178); gehören zu `StPO.Haftverhandlung` und `StPO.HaftHoechstdauer`.
* RS0112938, RS0107397, RS0119508, RS0119507, RS0114229, RS0121627, RS0104957 (OGH): § 194 alt (Höchstdauer der Untersuchungshaft, heute § 178) und das Verfahren vor der Ratskammer; gehören zu `StPO.HaftHoechstdauer`.

## Spannungen

Keine Spannung zwischen Rechtssätzen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Z 1 des Abs 3 in § 194 (zwei Lesarten):** ‚Das … von der WKStA … oder von einer anderen Staatsanwaltschaft … geführt wurde und an dem … ein besonderes öffentliches Interesse besteht, oder in dem noch nicht hinreichend geklärte Rechtsfragen … beurteilt wurden‘. Ob die Rechtsfragen allein genügen (Katalogverfahren und Interesse, oder Rechtsfragen) oder nur im Katalogverfahren (Katalogverfahren und Interesse oder Rechtsfragen), sagt der Text nicht; `Z1Lesart` führt beide, das Ergebnis ist bei einem Verfahren ohne Katalogbezug, aber mit ungeklärten Rechtsfragen verschieden.
* **‚Sonst‘ in Z 2 des Abs 3 in § 194:** Das Modell liest es als ‚im Übrigen‘: Z 2 gilt für jedes Verfahren, das seine Voraussetzungen erfüllt; beide Ziffern führen zur Verständigung des Rechtsschutzbeauftragten, daher ändert die Lesart das Ergebnis nicht.
* **‚Sechs Monate‘ (§ 194 Abs 3 Schlussteil Satz 2):** ‚Mit dem Einlangen des Aktes auf sechs Monate verlängert‘: Der Text sagt nicht, ob die sechs Monate ab dem Einlangen des Aktes oder ab der Verständigung zählen; `Sechsmonatsfrist` führt beide, jeweils mit beiden Enden.
* **Frist des Vorbehalts (§ 192 Abs 2 Satz 1):** Der Text nennt weder, ob § 84 Abs 1 Z 5 die nach Monaten gerechnete Frist verschiebt, noch, welches Strafverfahren maßgeblich ist, wenn es ein inländisches und ein ausländisches gibt; das Ergebnis führt beide Enden, das Strafverfahren ist eine Eingabe (`Strafverfahren`).
* **Verweis des § 193 Abs 3 auf § 192 Abs 2:** Der Verweis ‚vorbehalten hat (§ 192 Abs 2)‘ kann die Dreimonats- und Einjahresfrist mitmeinen oder nur den Vorbehalt; das Modell rechnet die Frist mit (Eingabe: die Wertung, ob die Frist eingehalten ist). Die Verjährung nennt Abs 3 nicht (anders als Abs 2 Satz 1); sie wird dort nicht geprüft.
* **Beginn der 14 Tage (§ 194 Abs 2 Satz 2):** ‚Binnen 14 Tagen eine Begründung verlangen‘: Der Text nennt keinen Beginn; das Modell rechnet ab der Verständigung (`begruendungVerlangenRechtzeitig`), ohne den Tag der Verständigung mitzuzählen (§ 84 Abs 1 Z 3).
* **‚Und wenn‘ (§ 193 Abs 2 Satz 1):** Die Verjährung und die Z 1 oder Z 2 sind Voraussetzungen der Ermächtigung (‚kann … anordnen‘); fehlen sie, folgt daraus kein Verbot (`nichtGeregelt`).

## Befunde

* **Absehen (`absehen_einstellung_beispiele`, `vorbehalt_nur_einmal`):** Mehrere Straftaten und eine der Voraussetzungen der Z 1, 1a oder 2 genügen; ein abermaliger Vorbehalt ist nach einer Wiederaufnahme ausgeschlossen, das endgültige Absehen bleibt möglich.
* **Frist des Vorbehalts (`wiederaufnahme_einstellung_beispiele`):** Drei Monate nach dem inländischen, zwölf Monate nach dem ausländischen Abschluss; fällt das Ende auf einen freien Tag, ist es bis zum nächsten Werktag offen.
* **Nach der Einstellung (`ermittlungen_nach_einstellung_beispiele`):** Weitere Ermittlungen sind zu unterlassen, außer bestimmte Ermittlungen sind für die Entscheidung über die Fortführung erforderlich.
* **Fortführung (`fortfuehrung_einstellung_beispiele`, `z1_gilt_nicht_nach_192`, `bruecke_einstellung_fortfuehrung`):** Nach §§ 190 und 191 genügt Z 1 oder Z 2; nach § 192 die Z 1 nie, nur Vorbehalt in der Frist oder neue Tatsachen. Die Sperrwirkung der Einstellung nach § 190 beginnt mit Vernehmung oder Zwang und entfällt nur bei Fortführung nach Z 2 oder den §§ 195 f (`sperrwirkung_einstellung_beispiele`, Brücke zu `Rechtsmittelschranken`).
* **Verständigung (`verstaendigung_einstellung_beispiele`, `inhalt_einstellung_beispiele`, `rechtsschutzbeauftragter_beispiele`):** Beschuldigter, Kriminalpolizei und Antragsberechtigte stets, das Gericht, wenn es befasst war, der Rechtsschutzbeauftragte nur bei Einstellung und nur in den Fällen der Z 1 und 2; Z 2 verlangt ein Kollegialgericht und kein Opfer.

**Annahmen:** Alle Wertungen sind Eingaben. Der Kalender ist ein Parameter (`Grundlagen.Fristende.argKalender`); Daten sind Kalendertage (`Datum.gueltig`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-07.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 109 Mutanten, 102 gültig, 93 getötet, 9 überlebt, 7 ungültig. Die 9 Überlebenden vertauschen nur die Operanden von `Wertung.und` oder `Wertung.oder` (gleichwertig).

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt der Einstellungsbegründung, der Verstoß gegen die Verständigungspflicht und die Verjährung selbst (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 192, 193, 194 StPO, OGH RS0129011, RS0133234, RS0133233 | `absehen_einstellung_beispiele`, `vorbehalt_nur_einmal`, `wiederaufnahme_einstellung_beispiele`, `ermittlungen_nach_einstellung_beispiele`, `fortfuehrung_einstellung_beispiele`, `z1_gilt_nicht_nach_192`, `bruecke_einstellung_fortfuehrung`, `sperrwirkung_einstellung_beispiele`, `verstaendigung_einstellung_beispiele`, `inhalt_einstellung_beispiele`, `rechtsschutzbeauftragter_beispiele`

namespace AustrianLawLean.StPO.EinstellungFortfuehrung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (tagesfristRechtzeitig)
open AustrianLawLean.StPO.AntragEinstellung (endeMitOderOhneVerschiebung)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Anklagetat Hauptverfahrensgericht zustaendigkeit muster)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 192: Absehen von der Verfolgung einzelner Straftaten -/

/-- Die Art des Absehens: endgültig oder unter Vorbehalt späterer Verfolgung. -/
inductive Absehensart where
  | endgueltig
  | vorbehalt
  deriving DecidableEq, Repr

/-- Das Strafverfahren, nach dessen rechtskräftigem Abschluss der Vorbehalt endet (Abs 2 Satz 1): das inländische oder das ausländische. -/
inductive Strafverfahren where
  | inlaendisch
  | auslaendisch
  deriving DecidableEq, Repr

/-- Die Lage nach § 192 Abs 1: mehrere Straftaten und die Merkmale der Z 1, 1a und 2 (alle Wertungen sind Eingaben). -/
structure Lage192 where
  /-- Dem Beschuldigten liegen mehrere Straftaten zur Last. -/
  mehrereStraftaten : Bool
  /-- Z 1: Das Absehen hat voraussichtlich keinen wesentlichen Einfluss auf die Strafen oder vorbeugenden Maßnahmen. -/
  keinEinflussAufStrafen : Wertung := .offen
  /-- Z 1: … keinen wesentlichen Einfluss auf die mit der Verurteilung verbundenen Rechtsfolgen. -/
  keinEinflussAufRechtsfolgen : Wertung := .offen
  /-- Z 1: … keinen wesentlichen Einfluss auf diversionelle Maßnahmen. -/
  keinEinflussAufDiversion : Wertung := .offen
  /-- Z 1a: Der Nachweis der Straftaten hätte im Fall gemeinsamer Führung keinen Einfluss auf den anzuwendenden Strafrahmen. -/
  keinEinflussAufStrafrahmen : Wertung := .offen
  /-- Z 1a: Die Ermittlungen wären mit beträchtlichem Aufwand verbunden. -/
  betraechtlicherAufwand : Wertung := .offen
  /-- Z 1a: Die Ermittlungen würden die Erledigung in der Hauptsache verzögern. -/
  verzoegerungDerHauptsache : Wertung := .offen
  /-- Z 2: Der Beschuldigte ist schon im Ausland für die Straftat bestraft oder dort nach Diversion außer Verfolgung gesetzt worden. -/
  imAuslandBestraft : Bool
  /-- Z 2: Es ist nicht anzunehmen, dass das inländische Gericht eine strengere Strafe verhängen werde. -/
  keineStrengereStrafe : Wertung := .offen
  /-- Z 2: Der Beschuldigte wird wegen anderer strafbarer Handlungen an einen anderen Staat ausgeliefert. -/
  ausgeliefert : Bool
  /-- Z 2: Die im Inland zu erwartenden Strafen oder vorbeugenden Maßnahmen fallen gegenüber den im Ausland zu erwartenden nicht ins Gewicht. -/
  nichtInsGewicht : Wertung := .offen

/-- Die Lage für Beispiele: keine mehreren Straftaten, keine Auslandsbestrafung oder Auslieferung, alle Wertungen `nein` (die Voreinstellung der Felder ist `offen`). -/
def muster192 : Lage192 :=
  { mehrereStraftaten := false, imAuslandBestraft := false, ausgeliefert := false, keinEinflussAufStrafen := .nein, keinEinflussAufRechtsfolgen := .nein,
    keinEinflussAufDiversion := .nein, keinEinflussAufStrafrahmen := .nein, betraechtlicherAufwand := .nein, verzoegerungDerHauptsache := .nein,
    keineStrengereStrafe := .nein, nichtInsGewicht := .nein }

/-- § 192 Abs 1 Z 1: Das Absehen hat voraussichtlich weder auf die Strafen oder vorbeugenden Maßnahmen, auf die mit der Verurteilung verbundenen Rechtsfolgen noch auf diversionelle Maßnahmen wesentlichen Einfluss. Alle drei Teile sind erforderlich; die Prognose ist eine Wertung (Zweckmäßigkeitsabwägung, RS0131511).
    * @key p192/abs1/z1 -/
def z1Einfluss (l : Lage192) : Wertung :=
  Wertung.und (Wertung.und l.keinEinflussAufStrafen l.keinEinflussAufRechtsfolgen) l.keinEinflussAufDiversion

/-- § 192 Abs 1 Z 1a: Der Nachweis hätte keinen Einfluss auf den Strafrahmen, die Ermittlungen wären mit beträchtlichem Aufwand verbunden und würden die Erledigung in der Hauptsache verzögern; alle drei Teile sind erforderlich (‚und‘).
    * @key p192/abs1/z1a -/
def z1aAufwand (l : Lage192) : Wertung :=
  Wertung.und (Wertung.und l.keinEinflussAufStrafrahmen l.betraechtlicherAufwand) l.verzoegerungDerHauptsache

/-- § 192 Abs 1 Z 2: Entweder ist der Beschuldigte schon im Ausland bestraft (oder nach Diversion außer Verfolgung gesetzt) und nicht anzunehmen, dass das inländische Gericht eine strengere Strafe verhängt, oder er wird wegen anderer Handlungen ausgeliefert und die im Inland zu erwartenden Strafen fallen nicht ins Gewicht. Das zweite ‚oder‘ trennt die beiden Fallgruppen, das ‚und‘ verbindet je zwei Merkmale.
    * @key p192/abs1/z2 -/
def z2Ausland (l : Lage192) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool l.imAuslandBestraft) l.keineStrengereStrafe)
    (Wertung.und (Wertung.ofBool l.ausgeliefert) l.nichtInsGewicht)

/-- § 192 Abs 2 Satz 2: Ein abermaliger Vorbehalt wegen einzelner Straftaten ist unzulässig, sobald eine vorbehaltene Verfolgung wieder aufgenommen wurde (‚sodann‘). Nur der Vorbehalt ist ausgeschlossen; das endgültige Absehen regelt der Satz nicht.
    * @key p192/abs2/satz2 -/
def abermaligerVorbehalt (art : Absehensart) (vorbehaltBereitsWiederaufgenommen : Bool) : Ausgang :=
  if art = .vorbehalt ∧ vorbehaltBereitsWiederaufgenommen = true then .ausgeschlossen else .nichtGeregelt

/-- § 192 Abs 1 Satz 1: Die Staatsanwaltschaft kann von der Verfolgung einzelner Straftaten endgültig oder unter Vorbehalt absehen und das Ermittlungsverfahren insoweit einstellen, wenn dem Beschuldigten mehrere Straftaten zur Last liegen und Z 1, Z 1a oder Z 2 vorliegt. Ermächtigung, kein ‚nur wenn‘: Fehlen die Voraussetzungen, folgt kein Verbot. Ein abermaliger Vorbehalt ist nach Abs 2 Satz 2 ausgeschlossen.
    * @key p192/abs1/satz1 -/
def absehenZulaessig (art : Absehensart) (vorbehaltBereitsWiederaufgenommen : Bool) (l : Lage192) : Ausgang :=
  if abermaligerVorbehalt art vorbehaltBereitsWiederaufgenommen = .ausgeschlossen then .ausgeschlossen
  else vonWertungHinreichend (Wertung.und (Wertung.ofBool l.mehrereStraftaten) (Wertung.oder (Wertung.oder (z1Einfluss l) (z1aAufwand l)) (z2Ausland l)))

/-- Die Monate der Frist des Vorbehalts: drei nach dem rechtskräftigen Abschluss des inländischen, zwölf (ein Jahr) nach dem des ausländischen Strafverfahrens. -/
def vorbehaltsMonate : Strafverfahren → Nat
  | .inlaendisch => 3
  | .auslaendisch => 12

/-- Das Ende der Frist, innerhalb derer eine vorbehaltene Verfolgung wieder aufgenommen werden kann: Das Ende nach Monaten ist das rechnerische Ende (Tag gleicher Zahl, `Datum.plusMonate`); ob § 84 Abs 1 Z 5 es auf den nächsten Werktag verschiebt, sagt der Text nicht, das Ergebnis führt beide Enden. Der Abschluss ist ein Kalendertag.
    * @key p192/abs2/satz1 -/
def wiederaufnahmeEnde (k : Fristkalender) (v : Strafverfahren) (abschluss : { d : Datum // d.gueltig = true }) : Ende :=
  endeMitOderOhneVerschiebung k (abschluss.val.plusMonate (vorbehaltsMonate v)).toTag

/-- Ob die Wiederaufnahme an einem gegebenen Tag noch innerhalb der Frist liegt: `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`. -/
def wiederaufnahmeInFrist (k : Fristkalender) (v : Strafverfahren) (abschluss : { d : Datum // d.gueltig = true }) (heute : Tag) : Wertung :=
  (wiederaufnahmeEnde k v abschluss).rechtzeitig heute

/-! ## § 193: Fortführung -/

/-- § 193 Abs 1 Satz 1, erster Teil: Nach der Einstellung sind weitere Ermittlungen gegen den Beschuldigten zu unterlassen. Pflicht (`besteht`), sobald das Verfahren eingestellt ist; die Ausnahme des Satzes 2 steht in `bestimmteErmittlungen`.
    * @key p193/abs1/satz1 -/
def ermittlungenUnterlassen (eingestellt : Bool) : Ausgang := if eingestellt then .besteht else .nichtGeregelt

/-- § 193 Abs 1 Satz 1, zweiter Teil: Erforderlichenfalls (der Beschuldigte ist noch festgenommen oder in Haft) hat die Staatsanwaltschaft seine Freilassung anzuordnen.
    * @key p193/abs1/satz1 -/
def freilassungAnzuordnen (eingestellt festgehalten : Bool) : Ausgang := if eingestellt && festgehalten then .besteht else .nichtGeregelt

/-- § 193 Abs 1 Satz 2: Sind für die Entscheidung über die Fortführung bestimmte Ermittlungen oder Beweisaufnahmen erforderlich, kann die Staatsanwaltschaft solche im Einzelnen anordnen oder durchführen. Ermächtigung nach der Einstellung.
    * @key p193/abs1/satz2 -/
def bestimmteErmittlungen (eingestellt : Bool) (erforderlichFuerFortfuehrungsentscheidung : Wertung) : Ausgang :=
  if eingestellt then vonWertungHinreichend erforderlichFuerFortfuehrungsentscheidung else .nichtGeregelt

/-- Weitere Ermittlungen nach der Einstellung: zulässig, wenn Satz 2 sie erlaubt; sonst ausgeschlossen, wenn Satz 1 die Unterlassung gebietet (‚jedoch‘: Satz 2 geht vor); ohne Einstellung nicht geregelt. -/
def weitereErmittlungen (eingestellt : Bool) (erforderlichFuerFortfuehrungsentscheidung : Wertung) : Ausgang :=
  match bestimmteErmittlungen eingestellt erforderlichFuerFortfuehrungsentscheidung with
  | .besteht => .besteht
  | .offen => .offen
  | _ => if ermittlungenUnterlassen eingestellt = .besteht then .ausgeschlossen else .nichtGeregelt

/-- Die Rechtsbehelfe, mit denen eine Rechtsverletzung bei Ermittlungen nach der Einstellung geltend gemacht werden kann. -/
inductive Rechtsbehelf where
  | einspruchWegenRechtsverletzung
  | antragAufFortfuehrung
  deriving DecidableEq, Repr

/-- Rechtsprechung zu § 193 Abs 1 Satz 2 (RS0133233): Die Einhaltung der Grenzen des Satzes 2 ist nicht Gegenstand des Rechtsschutzes im Verfahren über einen Antrag auf Fortführung, sondern eines Einspruchs wegen Rechtsverletzung gegen die angeordneten oder durchgeführten Ermittlungen.
    * @key p193/abs1/satz2 -/
def grenzePruefbarIm : Rechtsbehelf → Ausgang
  | .einspruchWegenRechtsverletzung => .besteht
  | .antragAufFortfuehrung => .ausgeschlossen

/-- Die Lage nach § 193 Abs 2 und 3: Verjährung, Vernehmung und Zwang (Z 1), neue Tatsachen oder Beweismittel samt Eignung (Z 2). Alle Wertungen sind Eingaben; die Verjährung ist eine Eingabe. -/
structure Fortfuehrungslage where
  /-- Die Strafbarkeit der Tat ist verjährt. -/
  verjaehrt : Bool
  /-- Der Beschuldigte wurde wegen dieser Tat vernommen (§§ 164, 165). -/
  vernommen : Bool
  /-- Gegen den Beschuldigten wurde Zwang ausgeübt. -/
  zwangAusgeuebt : Bool
  /-- Z 2: Neue Tatsachen oder Beweismittel sind entstanden oder bekannt geworden. -/
  neueTatsachenOderBeweismittel : Wertung := .offen
  /-- Z 2: Sie erscheinen für sich allein oder im Zusammenhalt mit den übrigen Verfahrensergebnissen geeignet, die Bestrafung des Beschuldigten oder ein Vorgehen nach dem 11. Hauptstück zu begründen. -/
  geeignetBestrafungOderDiversion : Wertung := .offen

/-- Die Lage für Beispiele: nicht verjährt, weder vernommen noch Zwang ausgeübt, keine neuen Tatsachen (die Voreinstellung der Wertungen ist `offen`). -/
def musterFortfuehrung : Fortfuehrungslage :=
  { verjaehrt := false, vernommen := false, zwangAusgeuebt := false, neueTatsachenOderBeweismittel := .nein, geeignetBestrafungOderDiversion := .nein }

/-- § 193 Abs 2 Z 1: Der Beschuldigte wurde wegen dieser Tat nicht vernommen und es wurde kein Zwang gegen ihn ausgeübt; beides ist erforderlich.
    * @key p193/abs2/z1 -/
def z1Fortfuehrung (l : Fortfuehrungslage) : Bool := !l.vernommen && !l.zwangAusgeuebt

/-- § 193 Abs 2 Z 2: Neue Tatsachen oder Beweismittel entstehen oder werden bekannt und erscheinen geeignet, die Bestrafung des Beschuldigten oder ein Vorgehen nach dem 11. Hauptstück zu begründen; beides ist erforderlich.
    * @key p193/abs2/z2 -/
def z2Fortfuehrung (l : Fortfuehrungslage) : Wertung := Wertung.und l.neueTatsachenOderBeweismittel l.geeignetBestrafungOderDiversion

/-- § 193 Abs 2 Satz 1: Die Fortführung eines nach §§ 190 oder 191 beendeten Ermittlungsverfahrens kann die Staatsanwaltschaft anordnen, solange die Strafbarkeit der Tat nicht verjährt ist und wenn Z 1 oder Z 2 vorliegt. Ermächtigung; fehlt eine Voraussetzung, folgt kein Verbot.
    * @key p193/abs2/satz1 -/
def fortfuehrungNach190oder191 (l : Fortfuehrungslage) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool !l.verjaehrt) (Wertung.oder (Wertung.ofBool (z1Fortfuehrung l)) (z2Fortfuehrung l)))

/-- § 193 Abs 3: Die Fortführung eines nach § 192 beendeten Ermittlungsverfahrens kann die Staatsanwaltschaft anordnen, wenn sie sich die spätere Verfolgung vorbehalten hat (§ 192 Abs 2, also innerhalb der Frist) oder die Voraussetzungen des Abs 2 Z 2 vorliegen. Z 1 und die Verjährung gelten hier nicht.
    * @key p193/abs3 -/
def fortfuehrungNach192 (l : Fortfuehrungslage) (vorbehalten : Bool) (innerhalbDerFrist : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder (Wertung.und (Wertung.ofBool vorbehalten) innerhalbDerFrist) (z2Fortfuehrung l))

/-- Brücke zu `StPO.Beendigung`: Die Fortführung folgt der Art der Einstellung: nach §§ 190 und 191 Abs 2, nach § 192 Abs 3; ohne Einstellung (Diversion, Weiterverfolgung) ist nichts zu fortzuführen. -/
def fortfuehrungNach (a : Beendigung.Ausgang) (l : Fortfuehrungslage) (vorbehalten : Bool) (innerhalbDerFrist : Wertung) : Ausgang :=
  match a with
  | .einstellung190 | .einstellung191 => fortfuehrungNach190oder191 l
  | .einstellung192 => fortfuehrungNach192 l vorbehalten innerhalbDerFrist
  | .diversion | .weiterVerfolgung => .nichtGeregelt

/-- Brücke zu `StPO.Rechtsmittelschranken` (RS0129011): Eine Einstellung nach § 190, deren formlose Fortführung nach Abs 2 Z 1 nicht mehr möglich ist (der Beschuldigte wurde vernommen oder es wurde Zwang ausgeübt), ist endgültig und sperrt die neue Verfolgung wegen derselben Tat (`Rechtsmittelschranken.neuerlicheVerfolgung`); ist Z 1 noch möglich, bleibt sie fortführbar und die Frage offen. Fortführung nach Abs 2 Z 2 oder nach den §§ 195 f nimmt die Sperre (`imAusnahmeverfahren` dort). -/
def endeNachEinstellung190 (l : Fortfuehrungslage) : Rechtsmittelschranken.Ende :=
  if z1Fortfuehrung l then .einstellungFortfuehrbar else .einstellungEndgueltig

/-- Rechtsprechung zu § 193 (RS0133234): Nicht nur die Beendigung, auch jede nochmalige Führung des Verfahrens nach der Beendigung braucht entweder eine den Strafverfolgungswillen unmissverständlich zum Ausdruck bringende Anordnung der Staatsanwaltschaft oder eine auf Fortführung, Wiederaufnahme oder Erneuerung gerichtete Entscheidung des Gerichts (notwendige Bedingung).
    * @key p193/abs3 -/
def nochmaligeFuehrungGedeckt (anordnungDerStaatsanwaltschaft entscheidungDesGerichts : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (anordnungDerStaatsanwaltschaft || entscheidungDesGerichts))

/-! ## § 194: Verständigungen -/

/-- Anlass der Verständigung: Einstellung oder Fortführung. -/
inductive Anlass where
  | einstellung
  | fortfuehrung
  deriving DecidableEq, Repr

/-- Wer zu verständigen sein kann (§ 194 Abs 1 und 3): der Beschuldigte, die Kriminalpolizei, die zur Einbringung eines Antrags auf Fortführung berechtigten Personen (§ 195 Abs 1), das Gericht, wenn es mit dem Verfahren befasst war, und der Rechtsschutzbeauftragte. -/
inductive Adressat where
  | beschuldigter
  | kriminalpolizei
  | antragsberechtigter
  | gericht
  | rechtsschutzbeauftragter
  deriving DecidableEq, Repr

/-- Die zwei Lesarten der Z 1 des Abs 3 (siehe Spannungen): Genügen die ungeklärten Rechtsfragen allein oder nur im Verfahren, das die Katalogvoraussetzung erfüllt? -/
inductive Z1Lesart where
  | rechtsfragenAllein
  | nurImKatalogverfahren
  deriving DecidableEq, Repr

/-- § 194 Abs 3 Z 1: Das Verfahren wurde von der WKStA nach §§ 20a oder 20b oder von einer anderen Staatsanwaltschaft wegen der dort genannten Delikte geführt (Merkmal des Katalogverfahrens) und es besteht wegen der Bedeutung der Straftat oder der Person des Beschuldigten ein besonderes öffentliches Interesse, oder es wurden noch nicht hinreichend geklärte Rechtsfragen von grundsätzlicher Bedeutung beurteilt.
    * @key p194/abs3/z1 -/
def z1Verfahren (lesart : Z1Lesart) (inKatalogverfahren : Bool) (besonderesOeffentlichesInteresse ungeklaerteRechtsfragen : Wertung) : Wertung :=
  match lesart with
  | .rechtsfragenAllein =>
    Wertung.oder (Wertung.und (Wertung.ofBool inKatalogverfahren) besonderesOeffentlichesInteresse) ungeklaerteRechtsfragen
  | .nurImKatalogverfahren =>
    Wertung.und (Wertung.ofBool inKatalogverfahren) (Wertung.oder besonderesOeffentlichesInteresse ungeklaerteRechtsfragen)

/-- Ob das Landesgericht im Hauptverfahren als Geschworenen- oder Schöffengericht zuständig wäre; Brücke zu `StPO.SachlicheZustaendigkeit.zustaendigkeit`. Eine Tat ohne gerichtliche Strafdrohung ist keine Straftat im Sinn der StPO (nein). -/
def kollegialgerichtZustaendig (t : Anklagetat) : Wertung :=
  match zustaendigkeit .geschworenengericht t, zustaendigkeit .schoeffengericht t with
  | .besteht, _ => .ja
  | _, .besteht => .ja
  | .offen, _ => .offen
  | _, .offen => .offen
  | _, _ => .nein

/-- § 194 Abs 3 Z 2: Das Verfahren wurde wegen einer Straftat geführt, für die im Hauptverfahren das Landesgericht als Geschworenen- oder Schöffengericht zuständig wäre, und es war kein Opfer im Sinn des § 65 Z 1 beteiligt. ‚Sonst‘ ist als ‚im Übrigen‘ gelesen (siehe Spannungen).
    * @key p194/abs3/z2 -/
def z2Verfahren (t : Anklagetat) (opferBeteiligt : Bool) : Wertung :=
  Wertung.und (kollegialgerichtZustaendig t) (Wertung.ofBool !opferBeteiligt)

/-- § 194 Abs 3 Satz 1 und Schlussteil Satz 1: Von der Einstellung eines Ermittlungsverfahrens nach Z 1 oder Z 2 ist überdies der Rechtsschutzbeauftragte unter Anführung des Grundes der Einstellung samt einer Begründung nach Abs 2 zu verständigen. Pflicht; nur bei Einstellung, nicht bei Fortführung.
    * @key p194/abs3/satz1 -/
def rechtsschutzbeauftragterZuVerstaendigen (anlass : Anlass) (z1 z2 : Wertung) : Ausgang :=
  if anlass = .einstellung then vonWertungHinreichend (Wertung.oder z1 z2) else .nichtGeregelt

/-- § 194 Abs 1: Von der Einstellung und der Fortführung hat die Staatsanwaltschaft neben dem Beschuldigten und der Kriminalpolizei alle zur Einbringung eines Antrags auf Fortführung berechtigten Personen zu verständigen (Satz 1); das Gericht ist zu verständigen, wenn es mit dem Verfahren befasst war (Satz 2). Ein Zustellnachweis ist in keinem Fall erforderlich: Die Verständigung ist mit ihrer Vornahme erfüllt, einen Eingabewert für einen Nachweis gibt es nicht. Der Rechtsschutzbeauftragte folgt Abs 3 (`rechtsschutzbeauftragterZuVerstaendigen`, nur bei Einstellung).
    * @key p194/abs1/satz1
    * @key p194/abs1/satz2 -/
def zuVerstaendigen (anlass : Anlass) (a : Adressat) (gerichtBefasst : Bool) (rechtsschutzbeauftragterFall : Wertung) : Ausgang :=
  match a with
  | .beschuldigter | .kriminalpolizei | .antragsberechtigter => .besteht
  | .gericht => if gerichtBefasst then .besteht else .nichtGeregelt
  | .rechtsschutzbeauftragter => rechtsschutzbeauftragterZuVerstaendigen anlass rechtsschutzbeauftragterFall .nein

/-- Der Inhalt einer Verständigung von der Einstellung (Abs 2 und 3). -/
inductive Inhalt where
  /-- Der Grund der Einstellung (§§ 190 bis 192). -/
  | grundDerEinstellung
  /-- Der Vorbehalt späterer Verfolgung (§ 192 Abs 2), gegebenenfalls. -/
  | vorbehalt
  /-- Die Möglichkeit eines Antrags auf Fortführung und seine Voraussetzungen. -/
  | antragsmoeglichkeitUndVoraussetzungen
  /-- Der Hinweis, dass binnen 14 Tagen eine Begründung verlangt werden kann. -/
  | begruendungsverlangen
  /-- Die Begründung nach Abs 2 selbst. -/
  | begruendung
  deriving DecidableEq, Repr

/-- § 194 Abs 2 und Abs 3: Was eine Verständigung von der Einstellung enthalten muss. Satz 1: der Grund der Einstellung, gegebenenfalls der Vorbehalt. Satz 2: Antragsberechtigte überdies Möglichkeit und Voraussetzungen des Antrags und den Hinweis auf das Begründungsverlangen binnen 14 Tagen. Satz 3: Der Beschuldigte wird gleichfalls über sein Recht, eine Begründung zu verlangen, informiert. Abs 3: Der Rechtsschutzbeauftragte erhält überdies die Begründung. Pflichten (`besteht`); sonst nicht geregelt.
    * @key p194/abs2/satz1
    * @key p194/abs2/satz2
    * @key p194/abs2/satz3
    * @key p194/abs3/s1/satz1 -/
def geschuldeterInhalt (anlass : Anlass) (a : Adressat) (vorbehaltSpaeterVerfolgung : Bool) : Inhalt → Ausgang
  | .grundDerEinstellung => if anlass = .einstellung then .besteht else .nichtGeregelt
  | .vorbehalt => if anlass = .einstellung ∧ vorbehaltSpaeterVerfolgung = true then .besteht else .nichtGeregelt
  | .antragsmoeglichkeitUndVoraussetzungen => if anlass = .einstellung ∧ a = .antragsberechtigter then .besteht else .nichtGeregelt
  | .begruendungsverlangen =>
    if anlass = .einstellung ∧ (a = .antragsberechtigter ∨ a = .beschuldigter) then .besteht else .nichtGeregelt
  | .begruendung => if anlass = .einstellung ∧ a = .rechtsschutzbeauftragter then .besteht else .nichtGeregelt

/-- Ob das Verlangen einer Begründung binnen 14 Tagen eingeht: Beginn ist die Verständigung (der Text nennt keinen Beginn), ihr Tag zählt nicht mit; Tagesfrist nach § 84, das Ende verschiebt sich auf den nächsten Werktag. -/
def begruendungVerlangenRechtzeitig (k : Fristkalender) (verstaendigung eingang : Tag) : Bool :=
  tagesfristRechtzeitig k verstaendigung 14 eingang

/-- § 194 Abs 3 Schlussteil Satz 2, erster Teil: Auf Verlangen des Rechtsschutzbeauftragten ist ihm der Ermittlungsakt zu übersenden.
    * @key p194/abs3/s1/satz2 -/
def aktZuUebersenden (verlangtVomRechtsschutzbeauftragten : Bool) : Ausgang :=
  if verlangtVomRechtsschutzbeauftragten then .besteht else .nichtGeregelt

/-- Die zwei Lesarten der sechs Monate (siehe Spannungen): ab dem Einlangen des Aktes oder ab der Verständigung. -/
inductive Sechsmonatsfrist where
  | abEinlangenDesAktes
  | abVerstaendigung
  deriving DecidableEq, Repr

/-- § 194 Abs 3 Schlussteil Satz 2, zweiter Teil: Mit dem Einlangen des Aktes wird die Frist zur Einbringung eines Antrags auf Fortführung auf sechs Monate verlängert. Das Ende nach Monaten führt beide Enden (§ 84 Abs 1 Z 5 offen), je nach Lesart ab dem Einlangen oder ab der Verständigung.
    * @key p194/abs3/s1/satz2 -/
def sechsMonateEnde (k : Fristkalender) (lesart : Sechsmonatsfrist) (verstaendigung einlangenAkt : { d : Datum // d.gueltig = true }) : Ende :=
  match lesart with
  | .abEinlangenDesAktes => endeMitOderOhneVerschiebung k (einlangenAkt.val.plusMonate 6).toTag
  | .abVerstaendigung => endeMitOderOhneVerschiebung k (verstaendigung.val.plusMonate 6).toTag

/-! ## Beispiele -/

/-- Beispiele zu § 192 Abs 1: Mehrere Straftaten und Z 1 (alle drei Teile) genügen; ohne mehrere Straftaten oder bei fehlendem Merkmal gibt es kein Verbot (`nichtGeregelt`); offene Wertung bleibt offen; Z 1a verlangt alle drei Merkmale; Z 2 im Ausland (bestraft, keine strengere Strafe) und bei Auslieferung. -/
theorem absehen_einstellung_beispiele :
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafen := .ja, keinEinflussAufRechtsfolgen := .ja, keinEinflussAufDiversion := .ja } = .besteht ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := false, keinEinflussAufStrafen := .ja, keinEinflussAufRechtsfolgen := .ja, keinEinflussAufDiversion := .ja } = .nichtGeregelt ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafen := .ja, keinEinflussAufRechtsfolgen := .nein, keinEinflussAufDiversion := .ja } = .nichtGeregelt ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafen := .ja, keinEinflussAufRechtsfolgen := .offen, keinEinflussAufDiversion := .ja } = .offen ∧
    absehenZulaessig .vorbehalt false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafrahmen := .ja, betraechtlicherAufwand := .ja, verzoegerungDerHauptsache := .ja } = .besteht ∧
    absehenZulaessig .vorbehalt false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafrahmen := .ja, betraechtlicherAufwand := .ja, verzoegerungDerHauptsache := .nein } = .nichtGeregelt ∧
    absehenZulaessig .vorbehalt false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafrahmen := .ja, betraechtlicherAufwand := .nein, verzoegerungDerHauptsache := .ja } = .nichtGeregelt ∧
    absehenZulaessig .vorbehalt false { muster192 with mehrereStraftaten := true, keinEinflussAufStrafrahmen := .nein, betraechtlicherAufwand := .ja, verzoegerungDerHauptsache := .ja } = .nichtGeregelt ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, imAuslandBestraft := true, keineStrengereStrafe := .ja } = .besteht ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, imAuslandBestraft := true, keineStrengereStrafe := .nein } = .nichtGeregelt ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, ausgeliefert := true, nichtInsGewicht := .ja } = .besteht ∧
    absehenZulaessig .endgueltig false { muster192 with mehrereStraftaten := true, ausgeliefert := true, keineStrengereStrafe := .ja } = .nichtGeregelt := by
  decide

/-- Befund (§ 192 Abs 2 Satz 2): Ein abermaliger Vorbehalt ist nach einer Wiederaufnahme für jede Lage ausgeschlossen; das endgültige Absehen bleibt davon unberührt. -/
theorem vorbehalt_nur_einmal (l : Lage192) :
    absehenZulaessig .vorbehalt true l = .ausgeschlossen ∧
      absehenZulaessig .endgueltig true l = absehenZulaessig .endgueltig false l := by
  simp [absehenZulaessig, abermaligerVorbehalt]

/-- Beispiele zur Frist des Vorbehalts (Kalender `argKalender .offen`): Inländischer Abschluss am Donnerstag, 10. Dezember 2026: Ende nach drei Monaten am Mittwoch, 10. März 2027, steht fest, am letzten Tag ja, einen Tag später nein; ausländischer Abschluss am selben Tag: Ende ein Jahr später (Freitag, 10. Dezember 2027); Abschluss am Sonntag, 13. Dezember 2026: rechnerisches Ende Samstag, 13. März 2027, nach Z 5 Montag, 15. März 2027, dazwischen offen. -/
theorem wiederaufnahme_einstellung_beispiele :
    wiederaufnahmeEnde (argKalender .offen) .inlaendisch ⟨⟨2026, 12, 10⟩, by decide⟩ = .am (tagNr 2027 3 10) ∧
    wiederaufnahmeInFrist (argKalender .offen) .inlaendisch ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 10) = .ja ∧
    wiederaufnahmeInFrist (argKalender .offen) .inlaendisch ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 3 11) = .nein ∧
    wiederaufnahmeEnde (argKalender .offen) .auslaendisch ⟨⟨2026, 12, 10⟩, by decide⟩ = .am (tagNr 2027 12 10) ∧
    wiederaufnahmeEnde (argKalender .offen) .inlaendisch ⟨⟨2026, 12, 13⟩, by decide⟩ = .offen (tagNr 2027 3 13) (tagNr 2027 3 15) ∧
    wiederaufnahmeInFrist (argKalender .offen) .inlaendisch ⟨⟨2026, 12, 13⟩, by decide⟩ (tagNr 2027 3 14) = .offen := by
  decide +kernel

/-- Beispiele zu § 193 Abs 1: Nach der Einstellung sind weitere Ermittlungen ausgeschlossen, außer sie sind für die Entscheidung über die Fortführung erforderlich; vor der Einstellung ist nichts geregelt; die Freilassung ist nur bei festgehaltenem Beschuldigten anzuordnen; die Grenzen prüft der Einspruch, nicht der Fortführungsantrag. -/
theorem ermittlungen_nach_einstellung_beispiele :
    weitereErmittlungen true .ja = .besteht ∧
    weitereErmittlungen true .nein = .ausgeschlossen ∧
    weitereErmittlungen true .offen = .offen ∧
    weitereErmittlungen false .nein = .nichtGeregelt ∧
    freilassungAnzuordnen true true = .besteht ∧
    freilassungAnzuordnen true false = .nichtGeregelt ∧
    freilassungAnzuordnen false true = .nichtGeregelt ∧
    grenzePruefbarIm .einspruchWegenRechtsverletzung = .besteht ∧
    grenzePruefbarIm .antragAufFortfuehrung = .ausgeschlossen := by
  decide

/-- Beispiele zu § 193 Abs 2 und 3: Ohne Vernehmung und Zwang genügt Z 1; nach Vernehmung oder Zwang nur Z 2 (beide Teile); Verjährung nimmt die Ermächtigung; nach § 192 gilt Z 1 nicht, nur Vorbehalt in der Frist oder Z 2. -/
theorem fortfuehrung_einstellung_beispiele :
    fortfuehrungNach190oder191 musterFortfuehrung = .besteht ∧
    fortfuehrungNach190oder191 { musterFortfuehrung with vernommen := true } = .nichtGeregelt ∧
    fortfuehrungNach190oder191 { musterFortfuehrung with zwangAusgeuebt := true } = .nichtGeregelt ∧
    fortfuehrungNach190oder191 { musterFortfuehrung with vernommen := true, neueTatsachenOderBeweismittel := .ja, geeignetBestrafungOderDiversion := .ja } = .besteht ∧
    fortfuehrungNach190oder191 { musterFortfuehrung with vernommen := true, neueTatsachenOderBeweismittel := .ja, geeignetBestrafungOderDiversion := .nein } = .nichtGeregelt ∧
    fortfuehrungNach190oder191 { musterFortfuehrung with vernommen := true, neueTatsachenOderBeweismittel := .ja, geeignetBestrafungOderDiversion := .offen } = .offen ∧
    fortfuehrungNach190oder191 { musterFortfuehrung with verjaehrt := true } = .nichtGeregelt ∧
    fortfuehrungNach192 musterFortfuehrung true .ja = .besteht ∧
    fortfuehrungNach192 musterFortfuehrung true .nein = .nichtGeregelt ∧
    fortfuehrungNach192 musterFortfuehrung true .offen = .offen ∧
    fortfuehrungNach192 musterFortfuehrung false .ja = .nichtGeregelt ∧
    fortfuehrungNach192 { musterFortfuehrung with neueTatsachenOderBeweismittel := .ja, geeignetBestrafungOderDiversion := .ja } false .nein = .besteht := by
  decide

/-- Befund (§ 193 Abs 3): Z 1 des Abs 2 gilt für die Fortführung nach § 192 nicht: Ohne neue Tatsachen und ohne Vorbehalt in der Frist ist die Fortführung nicht ermächtigt, auch wenn der Beschuldigte weder vernommen noch Zwang ausgeübt wurde. -/
theorem z1_gilt_nicht_nach_192 (l : Fortfuehrungslage) (h : z2Fortfuehrung l = .nein) (f : Wertung) :
    fortfuehrungNach192 l false f = .nichtGeregelt := by
  simp [fortfuehrungNach192, h, Wertung.und, Wertung.oder, Wertung.ofBool, vonWertungHinreichend]

/-- Brücke zu `StPO.Beendigung` (§§ 190, 191, 192): Die Art der Einstellung bestimmt die Fortführungsvorschrift. Eine Einstellung nach § 190 (rechtlich unzulässig, Beendigung.ausgang) kann ohne Vernehmung und Zwang nach Abs 2 fortgeführt werden; dieselbe Lage nach § 192 (vom Aufrufer als Einstellung gemeldet) nicht; bei Diversion ist nichts geregelt. -/
theorem bruecke_einstellung_fortfuehrung :
    fortfuehrungNach (Beendigung.ausgang { rechtlichUnzulaessig := true } false false { drohung := .freiheitsstrafeMonate 0 6 }) musterFortfuehrung false .nein = .besteht ∧
    fortfuehrungNach .einstellung191 musterFortfuehrung false .nein = .besteht ∧
    fortfuehrungNach .einstellung192 musterFortfuehrung false .nein = .nichtGeregelt ∧
    fortfuehrungNach .einstellung192 musterFortfuehrung true .ja = .besteht ∧
    fortfuehrungNach .diversion musterFortfuehrung true .ja = .nichtGeregelt ∧
    fortfuehrungNach .weiterVerfolgung musterFortfuehrung true .ja = .nichtGeregelt := by
  decide

/-- Beispiele zur Sperrwirkung (RS0129011, Brücke zu `Rechtsmittelschranken.neuerlicheVerfolgung`) und zur Anordnung (RS0133234): Nach Einstellung nach § 190 und Vernehmung oder Zwang ist die neue Verfolgung ausgeschlossen, ohne beides bleibt sie offen; im Ausnahmeverfahren (Z 2, §§ 195 f) entscheiden deren Vorschriften; die nochmalige Führung braucht eine Anordnung oder Entscheidung. -/
theorem sperrwirkung_einstellung_beispiele :
    Rechtsmittelschranken.neuerlicheVerfolgung (endeNachEinstellung190 { musterFortfuehrung with vernommen := true }) true .ja false = .ausgeschlossen ∧
    Rechtsmittelschranken.neuerlicheVerfolgung (endeNachEinstellung190 { musterFortfuehrung with zwangAusgeuebt := true }) true .ja false = .ausgeschlossen ∧
    Rechtsmittelschranken.neuerlicheVerfolgung (endeNachEinstellung190 musterFortfuehrung) true .ja false = .offen ∧
    Rechtsmittelschranken.neuerlicheVerfolgung (endeNachEinstellung190 { musterFortfuehrung with vernommen := true }) true .ja true = .nichtGeregelt ∧
    nochmaligeFuehrungGedeckt false false = .ausgeschlossen ∧
    nochmaligeFuehrungGedeckt true false = .nichtGeregelt ∧
    nochmaligeFuehrungGedeckt false true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 194 Abs 1: Beschuldigter, Kriminalpolizei und Antragsberechtigte werden bei Einstellung und Fortführung verständigt; das Gericht nur, wenn es befasst war; der Rechtsschutzbeauftragte nur bei Einstellung und nur im Fall der Z 1 oder 2. -/
theorem verstaendigung_einstellung_beispiele :
    zuVerstaendigen .einstellung .beschuldigter false .nein = .besteht ∧
    zuVerstaendigen .fortfuehrung .kriminalpolizei false .nein = .besteht ∧
    zuVerstaendigen .fortfuehrung .antragsberechtigter false .nein = .besteht ∧
    zuVerstaendigen .einstellung .gericht true .nein = .besteht ∧
    zuVerstaendigen .einstellung .gericht false .nein = .nichtGeregelt ∧
    zuVerstaendigen .einstellung .rechtsschutzbeauftragter false .ja = .besteht ∧
    zuVerstaendigen .einstellung .rechtsschutzbeauftragter false .nein = .nichtGeregelt ∧
    zuVerstaendigen .fortfuehrung .rechtsschutzbeauftragter false .ja = .nichtGeregelt ∧
    zuVerstaendigen .einstellung .rechtsschutzbeauftragter false .offen = .offen := by
  decide

/-- Beispiele zum Inhalt (Abs 2, Abs 3) und zur Frist des Begründungsverlangens (Kalender `argKalender .offen`): Der Grund steht in jeder Verständigung von der Einstellung; der Vorbehalt nur, wenn einer erklärt wurde; Möglichkeit und Voraussetzungen des Antrags nur für Antragsberechtigte; das Begründungsverlangen für Antragsberechtigte und den Beschuldigten; die Begründung selbst für den Rechtsschutzbeauftragten. Verständigung am Donnerstag, 10. Dezember 2026: das Verlangen ist bis Donnerstag, 24. Dezember 2026 rechtzeitig, am 25. Dezember zu spät; Verständigung am Freitag, 11. Dezember 2026: Das Ende fiele auf den Feiertag Freitag, 25. Dezember, und verschiebt sich auf Montag, 28. Dezember 2026 (rechtzeitig), am 29. Dezember zu spät. -/
theorem inhalt_einstellung_beispiele :
    geschuldeterInhalt .einstellung .kriminalpolizei false .grundDerEinstellung = .besteht ∧
    geschuldeterInhalt .fortfuehrung .beschuldigter false .grundDerEinstellung = .nichtGeregelt ∧
    geschuldeterInhalt .einstellung .beschuldigter true .vorbehalt = .besteht ∧
    geschuldeterInhalt .einstellung .beschuldigter false .vorbehalt = .nichtGeregelt ∧
    geschuldeterInhalt .einstellung .antragsberechtigter false .antragsmoeglichkeitUndVoraussetzungen = .besteht ∧
    geschuldeterInhalt .einstellung .beschuldigter false .antragsmoeglichkeitUndVoraussetzungen = .nichtGeregelt ∧
    geschuldeterInhalt .einstellung .beschuldigter false .begruendungsverlangen = .besteht ∧
    geschuldeterInhalt .einstellung .antragsberechtigter false .begruendungsverlangen = .besteht ∧
    geschuldeterInhalt .einstellung .kriminalpolizei false .begruendungsverlangen = .nichtGeregelt ∧
    geschuldeterInhalt .einstellung .rechtsschutzbeauftragter false .begruendung = .besteht ∧
    geschuldeterInhalt .einstellung .antragsberechtigter false .begruendung = .nichtGeregelt ∧
    begruendungVerlangenRechtzeitig (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) = true ∧
    begruendungVerlangenRechtzeitig (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 25) = false ∧
    begruendungVerlangenRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = true ∧
    begruendungVerlangenRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 29) = false := by
  decide +kernel

/-- Beispiele zum Rechtsschutzbeauftragten (Abs 3): Ein Verfahren ohne Katalogbezug, aber mit ungeklärten Rechtsfragen fällt nur in der Lesart ‚Rechtsfragen allein‘ unter Z 1; Z 2 verlangt ein Kollegialgericht (hier ein Schöffengericht bei 61 Monaten Höchstmaß, ein Einzelrichter bei 24 Monaten) und kein Opfer; der Akt ist nur auf Verlangen zu übersenden; die sechs Monate enden je nach Lesart ab dem Einlangen (Aktseingang Donnerstag, 17. Dezember 2026, Ende Donnerstag, 17. Juni 2027, Werktag) oder ab der Verständigung (10. Dezember 2026, Ende 10. Juni 2027). -/
theorem rechtsschutzbeauftragter_beispiele :
    z1Verfahren .rechtsfragenAllein false .nein .ja = .ja ∧
    z1Verfahren .nurImKatalogverfahren false .nein .ja = .nein ∧
    z1Verfahren .nurImKatalogverfahren true .nein .ja = .ja ∧
    z1Verfahren .rechtsfragenAllein true .ja .nein = .ja ∧
    z1Verfahren .rechtsfragenAllein true .nein .nein = .nein ∧
    z2Verfahren (muster (.freiheitsstrafeMonate 0 61)) false = .ja ∧
    z2Verfahren (muster (.freiheitsstrafeMonate 0 61)) true = .nein ∧
    z2Verfahren (muster (.freiheitsstrafeMonate 0 24)) false = .nein ∧
    kollegialgerichtZustaendig (muster .lebenslang) = .ja ∧
    kollegialgerichtZustaendig { muster (.freiheitsstrafeMonate 61 100) with ausnuetzungAmtsstellung := .offen } = .offen ∧
    kollegialgerichtZustaendig { muster (.freiheitsstrafeMonate 0 50) with ausnuetzungAmtsstellung := .offen } = .offen ∧
    rechtsschutzbeauftragterZuVerstaendigen .einstellung .nein .ja = .besteht ∧
    rechtsschutzbeauftragterZuVerstaendigen .einstellung .nein .nein = .nichtGeregelt ∧
    aktZuUebersenden true = .besteht ∧
    aktZuUebersenden false = .nichtGeregelt ∧
    sechsMonateEnde (argKalender .offen) .abEinlangenDesAktes ⟨⟨2026, 12, 10⟩, by decide⟩ ⟨⟨2026, 12, 17⟩, by decide⟩ = .am (tagNr 2027 6 17) ∧
    sechsMonateEnde (argKalender .offen) .abVerstaendigung ⟨⟨2026, 12, 10⟩, by decide⟩ ⟨⟨2026, 12, 17⟩, by decide⟩ = .am (tagNr 2027 6 10) := by
  decide +kernel

end AustrianLawLean.StPO.EinstellungFortfuehrung
