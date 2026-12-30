import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.Abzugsteuer

/-!
# Abzugsteuer auf Entgelte für Leitungsrechte und Hochwasserschutz (§ 107 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 107 (`NOR40282709`).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 107 `NOR40263377`.

Einkünfte aus der Einräumung von Leitungsrechten an Infrastrukturbetreiber und von Rechten für Hochwasserschutzanlagen unterliegen einer Abzugsteuer von 10 % und sind mit ihr grundsätzlich abgegolten; auf Antrag gilt die Regelbesteuerung.
Das Modul ergänzt `EStG.Abzugsteuer` (Abzugsteuer bei beschränkter Steuerpflicht, §§ 99 bis 101): Die Haftung des Abzugsverpflichteten und die ausnahmsweise Vorschreibung an den Empfänger (Abs 6, Abs 10) haben denselben Wortlaut wie § 100 Abs 2 und 3, deshalb wird
`Abzugsteuer.inanspruchnahme` wiederverwendet (Satz `vorschreibung_wie_paragraph_100`).

Zitate:
* **§ 107 EStG 1988:**
  * § 107 Abs 1 Satz 1: „Einkünfte gemäß § 21, § 22, § 23, § 27, § 28 oder § 29 Z 3 in Zusammenhang mit“
  * § 107 Abs 1 Z 1: „dem einem Infrastrukturbetreiber gemäß Abs. 2 Z 1 eingeräumten Recht, Grund und Boden zur Errichtung und zum Betrieb von ober- oder unterirdischen Leitungen im öffentlichen Interesse (Abs. 3 Z 1) zu nutzen, sowie“
  * § 107 Abs 1 Z 2 Satz 1: „dem einem Rechtsträger gemäß Abs. 2 Z 2 eingeräumten Recht, Grund und Boden nach Maßgabe der Bestimmungen des Wasserrechtsgesetzes – WRG 1959, BGBl. Nr. 215/1959, zur Abwehr von Hochwasserschäden durch Retentionsflächen, Retentionsanlagen und Schutz- und Regulierungswasserbauten (Hochwasserschutzanlagen) im öffentlichen Interesse (Abs. 3 Z 2) zu nutzen,“
  * § 107 Abs 1 Schlussteil: „unterliegen einer Abzugsteuer und sind bei der Berechnung der Einkommensteuer des von der Rechtseinräumung unmittelbar betroffenen Grundstückseigentümers oder -bewirtschafters weder beim Gesamtbetrag der Einkünfte noch beim Einkommen (§ 2 Abs. 2) zu berücksichtigen, sofern nicht die Regelbesteuerung (Abs. 11) beantragt wird.“
  * § 107 Abs 2 Z 1 Satz 1: „Infrastrukturbetreiber sind:“
  * § 107 Abs 2 Z 1 lit a: „Elektrizitätsunternehmen (§ 6 Abs. 1 Z 29 Elektrizitätswirtschaftsgesetz – ElWG, BGBl. I Nr. 91/2025);“
  * § 107 Abs 2 Z 1 lit b: „Erdgasunternehmen (§ 7 Abs. 1 Z 16 Gaswirtschaftsgesetz 2011 – GWG 2011, BGBl. I Nr. 107/2011);“
  * § 107 Abs 2 Z 1 lit c: „dem Mineralrohstoffgesetz – MinroG, BGBl. I Nr. 38/1999, unterliegende Unternehmen, die Leitungsanlagen zum Zwecke des Transportes gasförmiger oder flüssiger Kohlenwasserstoffe betreiben;“
  * § 107 Abs 2 Z 1 lit d: „Fernwärmeversorgungsunternehmen; das sind Unternehmen, die zum Zwecke der entgeltlichen Versorgung Dritter Anlagen zur Erzeugung, Leitung und Verteilung von Fernwärme (Fernwärmeanlagen) betreiben.“
  * § 107 Abs 2 Z 2 Satz 1: „Rechtsträger gemäß Abs. 1 Z 2 sind:“
  * § 107 Abs 2 Z 2 lit a: „Gebietskörperschaften;“
  * § 107 Abs 2 Z 2 lit b: „Wassergenossenschaften (§§ 73 ff WRG 1959);“
  * § 107 Abs 2 Z 2 lit c: „Wasserverbände (§§ 87 ff WRG 1959);“
  * § 107 Abs 2 Z 2 lit d: „juristische Personen des Privatrechts, an denen eine Körperschaft gemäß lit. a bis c mehrheitlich beteiligt ist und deren Zweck die Errichtung oder der Betrieb einer Hochwasserschutzanlage ist;“
  * § 107 Abs 2 Z 2 lit e: „Elektrizitätsunternehmen (Z 1 lit. a).“
  * § 107 Abs 3 Satz 1: „Die Nutzung von Grund und Boden liegt unter folgenden Voraussetzungen im öffentlichen Interesse:“
  * § 107 Abs 3 Z 1: „Bei Maßnahmen im Zusammenhang mit der Einräumung von Leitungsrechten (Abs. 1 Z 1), wenn diese von Infrastrukturbetreibern zur Errichtung und zum Betrieb von ober- oder unterirdischen Leitungen insbesondere nach Maßgabe der Bestimmungen des ElWG, des GWG 2011 oder des MinroG durchgeführt werden.“
  * § 107 Abs 3 Z 2: „Bei Maßnahmen zur Abwehr von Hochwasserschäden (Abs. 1 Z 2), wenn die Dienstbarkeit von der Wasserrechtsbehörde zwangsweise eingeräumt wurde oder eingeräumt hätte werden können, weil dies überwiegende Vorteile im allgemeinen Interesse erwarten lässt (§ 63 lit. b WRG 1959).“
  * § 107 Abs 4 Satz 1: „Bemessungsgrundlage für die Abzugsteuer ist der bezahlte Betrag vor Berücksichtigung der Abzugsteuer, unabhängig davon, ob und in welchem Umfang dieser Betrag die Rechtseinräumung, die Abgeltung einer gemäß § 3 Abs. 1 Z 33 steuerfreien Wertminderung oder sonstige Zahlungen (z. B. Entschädigungen für Ertragsausfälle, Wirtschaftserschwernisse, Wegebenützung, für eine temporäre Nutzung einer Liegenschaft als Lagerplatz, für die Abgeltung von Räumungskosten und Folgeschäden oder für Ausgleichs- und Ersatzmaßnahmen) betrifft.“
  * § 107 Abs 4 Satz 2: „Die Umsatzsteuer ist nicht Teil der Bemessungsgrundlage.“
  * § 107 Abs 5: „Die Abzugsteuer beträgt 10%.“
  * § 107 Abs 6 Satz 1: „Schuldner der Abzugsteuer ist der Empfänger der Einkünfte.“
  * § 107 Abs 6 Satz 2: „Der Abzugsverpflichtete (Abs. 7) haftet für die Entrichtung der Abzugsteuer.“
  * § 107 Abs 7 Satz 1: „Abzugsverpflichteter ist der Schuldner der Einkünfte.“
  * § 107 Abs 7 Satz 2: „Der Abzugsverpflichtete hat die Abzugsteuer bei jeder Zahlung einzubehalten und die in einem Kalenderjahr einbehaltenen Steuerbeträge in einem Gesamtbetrag spätestens am 15. Februar des Folgejahres an das Finanzamt abzuführen, das für die Erhebung der Umsatzsteuer des Abzugsverpflichteten zuständig ist oder zuständig wäre.“
  * § 107 Abs 7 Satz 3: „Wird die Zahlung nicht durch den Schuldner der Einkünfte selbst, sondern durch eine andere dafür zuständige Einrichtung vorgenommen, kann die Einbehaltung und Abfuhr der Steuer sowie die Anmeldung (Abs. 8) auch durch diese Einrichtung erfolgen.“
  * § 107 Abs 8 Satz 1: „Der Abzugsverpflichtete hat innerhalb der Frist des Abs. 7 dem Finanzamt eine Anmeldung elektronisch zu übermitteln, in der die Empfänger der Einkünfte zu bezeichnen und die auf diese entfallenden Steuerbeträge anzugeben sind.“
  * § 107 Abs 8 Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, den weiteren Inhalt der Anmeldung und das Verfahren der elektronischen Übermittlung mit Verordnung festzulegen.“
  * § 107 Abs 8 Satz 3: „Der Empfänger der Einkünfte hat dem Abzugsverpflichteten für Zwecke der Anmeldung folgende Daten bekannt zu geben:“
  * § 107 Abs 8 Z 1: „Vor- und Familienname, Firma bzw. sonstige Bezeichnung;“
  * § 107 Abs 8 Z 2: „Wohnsitz oder Sitz;“
  * § 107 Abs 8 Z 3: „Falls vorhanden: Steuernummer;“
  * § 107 Abs 8 Z 4 Satz 1: „Bei natürlichen Personen: Die Sozialversicherungsnummer, wenn keine Steuernummer angegeben wird.“
  * § 107 Abs 8 Z 4 Satz 2: „Besteht keine Sozialversicherungsnummer, ist das Geburtsdatum anzugeben.“
  * § 107 Abs 9: „Mit der Entrichtung der Abzugsteuer durch den Abzugsverpflichteten oder Steuerschuldner gilt vorbehaltlich des Abs. 11 die Einkommensteuer in Bezug auf Einkünfte gemäß Abs. 1 als abgegolten.“
  * § 107 Abs 10 Satz 1: „Dem Empfänger der Einkünfte ist die Abzugsteuer ausnahmsweise vorzuschreiben, wenn“
  * § 107 Abs 10 Z 1: „der Abzugsverpflichtete die geschuldeten Beträge nicht vorschriftsmäßig gekürzt hat und die Haftung nach Abs. 6 nicht oder nur erschwert durchsetzbar wäre oder“
  * § 107 Abs 10 Z 2: „der Empfänger weiß, dass der Abzugsverpflichtete die einbehaltene Abzugsteuer nicht vorschriftsmäßig abgeführt hat, und dies dem Finanzamt nicht unverzüglich mitteilt.“
  * § 107 Abs 11 Satz 1: „Auf Antrag ist auf Einkünfte, von denen eine Abzugsteuer einbehalten worden ist, der allgemeine Steuertarif anzuwenden (Regelbesteuerungsoption).“
  * § 107 Abs 11 Satz 2: „Sofern der Steuerpflichtige die Berücksichtigung der Einkünfte nicht in der von ihm nachzuweisenden Höhe beantragt, sind diese mit 33% der auf das Veranlagungsjahr bezogenen Bemessungsgrundlage (Abs. 4) anzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 107 (0 Treffer; 0 Treffer heißt nur: unter der Norm „EStG 1988 §107“ ist im RIS (Justiz) nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gelesen).

**Wortlautfragen:**
* Abs 2 sagt „Infrastrukturbetreiber sind:“ und „Rechtsträger gemäß Abs. 1 Z 2 sind:“ mit einer Aufzählung, ohne ausdrücklich „nur“ zu sagen. Das Modell behandelt ein nicht genanntes Unternehmen als `none` (nicht geregelt), nicht als Nicht-Infrastrukturbetreiber (`istInfrastrukturbetreiber`).
* Abs 2 Z 2 lit e: „Elektrizitätsunternehmen (Z 1 lit. a)“ steht unter den Rechtsträgern für Hochwasserschutz; die Verweisung auf Z 1 lit a (Infrastrukturbetreiber) bedeutet dasselbe Elektrizitätsunternehmen wie in Z 1 lit a.
* Abs 3 Z 2: „zwangsweise eingeräumt wurde oder eingeräumt hätte werden können“: Das erste ist eine Tatsache, das zweite eine Wertung (Rechtsfrage der Wasserrechtsbehörde); beide sind getrennte Eingaben (`oeffentlichesInteresseHochwasser`).
* Abs 4: Bemessungsgrundlage ist der bezahlte Betrag „unabhängig davon, ob und in welchem Umfang dieser Betrag die Rechtseinräumung“, die Abgeltung einer steuerfreien Wertminderung oder sonstige Zahlungen betrifft; die Umsatzsteuer gehört nicht dazu.
  Das Modell nimmt den bezahlten Betrag brutto und zieht die Umsatzsteuer ab (`bemessungsgrundlage`). Satz `bemessung_unabhaengig_von_aufteilung` zeigt, dass die Aufteilung auf die drei Zwecke nichts ändert.
* Abs 11 Satz 2: „Sofern der Steuerpflichtige die Berücksichtigung der Einkünfte nicht in der von ihm nachzuweisenden Höhe beantragt“: Das Modell liest: Wird keine nachgewiesene Höhe beantragt, gelten 33 % der Bemessungsgrundlage als Einkünfte (`einkuenfteBeiRegelbesteuerung`).

## Befunde

* **Die Abzugsteuer beträgt 10 % des bezahlten Betrages ohne Umsatzsteuer (`abzugsteuer_beispiel`):** 12 000 Euro bezahlt, davon 2 000 Euro Umsatzsteuer: Bemessungsgrundlage 10 000 Euro, Abzugsteuer 1 000 Euro.
* **Die Aufteilung der Zahlung auf Rechtseinräumung, Wertminderung und sonstige Zahlungen ist ohne Bedeutung (`bemessung_unabhaengig_von_aufteilung`).**
* **Die Regelbesteuerung ersetzt die Abgeltung (`abgeltung_nur_ohne_option`):** Mit Entrichtung der Abzugsteuer gilt die Einkommensteuer als abgegolten, es sei denn, die Regelbesteuerung wird beantragt; ohne Entrichtung sagt Abs 9 nichts.
* **Ohne Nachweis gelten 33 % der Bemessungsgrundlage als Einkünfte (`einkuenfte_ohne_nachweis_33`).**

**Annahmen:**
* Beträge in Cent. Die Steuer rundet das Modell wie in `EStG.Abzugsteuer` kaufmännisch auf Cent (§ 204 BAO; dort gelesen, hier auf § 107 übertragen, der Text selbst sagt nichts zur Rundung).
* Ob die Einkünfte unter § 21, 22, 23, 27, 28 oder 29 Z 3 fallen, ob der Schuldner Infrastrukturbetreiber oder Rechtsträger ist und ob die Nutzung im öffentlichen Interesse liegt, sind Eingaben (die letzte als Wertung).
* Der 15. Februar des Folgejahres ist ein Kalendertag; eine Verschiebung bei Wochenende oder Feiertag regelt § 107 nicht.

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 82 Mutanten, 73 gültig, 70 getötet, 3 überlebt (9 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine. Ohne gültigen Mutanten ist `anmeldungRechtzeitig` (ein Datumsvergleich ohne Zahl im Rumpf, jede Abwandlung erzeugt einen Fehler in der Definition). Die drei Überlebenden vertauschen die Argumente von `Wertung.und` beziehungsweise `Wertung.oder` (`oeffentlichesInteresseLeitung`, `oeffentlichesInteresseHochwasser`, `abzugsteuerpflichtig`); beide Verknüpfungen sind kommutativ, die Mutanten sind äquivalent.

## Nicht modelliert

* @nicht-modelliert p107/abs7/satz3: Organisationsnorm: Zahlt eine andere dafür zuständige Einrichtung, kann diese einbehalten, abführen und anmelden; keine Zahl, Frist oder Ausnahme über die Frist des Satzes 2 hinaus
* @nicht-modelliert p107/abs8/satz1: Anmeldung: Inhalt (Empfänger und Steuerbeträge) und elektronische Form; die Frist ist in `anmeldungRechtzeitig` modelliert
* @nicht-modelliert p107/abs8/satz2: Verordnungsermächtigung für den weiteren Inhalt der Anmeldung und das Verfahren der elektronischen Übermittlung

**Änderung BGBl. I Nr. 129/2026** (§ 107, `NOR40282709`, seit 29. Dezember 2026): Die Verweise auf das Elektrizitätswirtschaftsgesetz (ElWG, BGBl. I Nr. 91/2025) ersetzen jene auf das ElWOG 2010; die Rechnung bleibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 107 EStG 1988 | `interesse_hochwasser`, `abzugsteuer_beispiel`, `vorschreibung_wie_paragraph_100`

namespace AustrianLawLean.EStG.Leitungsrechte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EStG

/-! ## Abs 1: Einkünfte -/

/-- Die Einkunftsarten, die § 107 Abs 1 Satz 1 nennt. -/
inductive Einkunftsart where
  /-- § 21 (Land- und Forstwirtschaft). -/
  | s21
  /-- § 22 (selbständige Arbeit). -/
  | s22
  /-- § 23 (Gewerbebetrieb). -/
  | s23
  /-- § 27 (Kapitalvermögen). -/
  | s27
  /-- § 28 (Vermietung und Verpachtung). -/
  | s28
  /-- § 29 Z 3 (sonstige Einkünfte). -/
  | s29z3
  /-- Eine andere Einkunftsart. -/
  | andere
  deriving DecidableEq, Repr

/-- § 107 Abs 1 Satz 1: Einkünfte gemäß § 21, § 22, § 23, § 27, § 28 oder § 29 Z 3 (im Zusammenhang mit den Rechtseinräumungen der Z 1 und Z 2). Für andere Einkunftsarten sagt Satz 1 nichts (`none`).
    @key p107/abs1/satz1 -/
def erfasst : Einkunftsart → Option Bool
  | .andere => none
  | _ => some true

/-- § 107 Abs 2 Z 1 lit a bis d: die Infrastrukturbetreiber. -/
inductive Infrastrukturbetreiber where
  /-- Lit a: Elektrizitätsunternehmen (§ 7 Abs 1 Z 11 ElWOG 2010). -/
  | elektrizitaetsunternehmen
  /-- Lit b: Erdgasunternehmen (§ 7 Abs 1 Z 16 GWG 2011). -/
  | erdgasunternehmen
  /-- Lit c: dem MinroG unterliegende Unternehmen mit Leitungsanlagen für gasförmige oder flüssige Kohlenwasserstoffe. -/
  | kohlenwasserstoffleitung
  /-- Lit d: Fernwärmeversorgungsunternehmen (entgeltliche Versorgung Dritter). -/
  | fernwaerme
  /-- Ein anderes Unternehmen. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 107 Abs 2 Z 1: Infrastrukturbetreiber sind die vier genannten Unternehmensarten; für ein anderes Unternehmen sagt die Aufzählung nichts (`none`).
    @key p107/abs1/z1
    @key p107/abs2/z1/satz1
    @key p107/abs2/z1/lita
    @key p107/abs2/z1/litb
    @key p107/abs2/z1/litc
    @key p107/abs2/z1/litd -/
def istInfrastrukturbetreiber : Infrastrukturbetreiber → Option Bool
  | .sonstiges => none
  | _ => some true

/-- § 107 Abs 2 Z 2 lit a bis e: die Rechtsträger für Hochwasserschutz; bei der juristischen Person des Privatrechts (lit d) muss eine Körperschaft nach lit a bis c mehrheitlich beteiligt und der Zweck die Errichtung oder der Betrieb einer Hochwasserschutzanlage sein. -/
inductive Rechtstraeger where
  /-- Lit a: Gebietskörperschaften. -/
  | gebietskoerperschaft
  /-- Lit b: Wassergenossenschaften (§§ 73 ff WRG 1959). -/
  | wassergenossenschaft
  /-- Lit c: Wasserverbände (§§ 87 ff WRG 1959). -/
  | wasserverband
  /-- Lit d: juristische Person des Privatrechts mit den zwei Merkmalen der lit d. -/
  | juristischePersonPrivatrecht (mehrheitlichKoerperschaftBeteiligt zweckHochwasserschutzanlage : Bool)
  /-- Lit e: Elektrizitätsunternehmen (Z 1 lit a). -/
  | elektrizitaetsunternehmen
  /-- Ein anderer Rechtsträger. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 107 Abs 2 Z 2: ob jemand Rechtsträger ist: die Fälle lit a bis c und e sind es; lit d nur mit beiden Merkmalen; für andere sagt die Aufzählung nichts (`none`).
    @key p107/abs2/z2/satz1
    @key p107/abs2/z2/lita
    @key p107/abs2/z2/litb
    @key p107/abs2/z2/litc
    @key p107/abs2/z2/litd
    @key p107/abs2/z2/lite -/
def istRechtstraeger : Rechtstraeger → Option Bool
  | .juristischePersonPrivatrecht m z => some (m && z)
  | .sonstiger => none
  | _ => some true

/-- **Satz (die Aufzählungen):** Die vier Infrastrukturbetreiber und die fünf Rechtsträgerarten sind erfasst; die juristische Person des Privatrechts braucht beide Merkmale; ein sonstiges Unternehmen ist weder bejaht noch verneint. -/
theorem aufzaehlungen :
    istInfrastrukturbetreiber .elektrizitaetsunternehmen = some true ∧ istInfrastrukturbetreiber .erdgasunternehmen = some true ∧
    istInfrastrukturbetreiber .kohlenwasserstoffleitung = some true ∧ istInfrastrukturbetreiber .fernwaerme = some true ∧
    istInfrastrukturbetreiber .sonstiges = none ∧
    istRechtstraeger .gebietskoerperschaft = some true ∧ istRechtstraeger .wassergenossenschaft = some true ∧
    istRechtstraeger .wasserverband = some true ∧ istRechtstraeger .elektrizitaetsunternehmen = some true ∧
    istRechtstraeger (.juristischePersonPrivatrecht true true) = some true ∧
    istRechtstraeger (.juristischePersonPrivatrecht true false) = some false ∧
    istRechtstraeger (.juristischePersonPrivatrecht false true) = some false ∧
    istRechtstraeger .sonstiger = none ∧ erfasst .s21 = some true ∧ erfasst .s29z3 = some true ∧ erfasst .andere = none := by decide

/-! ## Abs 3: öffentliches Interesse -/

/-- § 107 Abs 3 Z 1: Die Nutzung von Grund und Boden für Leitungen liegt im öffentlichen Interesse, wenn die Maßnahmen von Infrastrukturbetreibern zur Errichtung und zum Betrieb von ober- oder unterirdischen Leitungen insbesondere nach Maßgabe von ElWOG, GWG oder MinroG durchgeführt werden
    (Wertung, ob die Maßnahme so durchgeführt wird).
    @key p107/abs3/satz1
    @key p107/abs3/z1 -/
def oeffentlichesInteresseLeitung (betreiber : Infrastrukturbetreiber) (massnahmeFuerLeitungsbetrieb : Wertung) : Wertung :=
  Wertung.und (match istInfrastrukturbetreiber betreiber with | some true => .ja | _ => .offen) massnahmeFuerLeitungsbetrieb

/-- § 107 Abs 3 Z 2: Bei Maßnahmen zur Abwehr von Hochwasserschäden liegt die Nutzung im öffentlichen Interesse, wenn die Dienstbarkeit von der Wasserrechtsbehörde zwangsweise eingeräumt wurde (Tatsache) oder eingeräumt hätte werden können (Wertung), weil dies überwiegende Vorteile im allgemeinen Interesse erwarten lässt.
    @key p107/abs3/z2 -/
def oeffentlichesInteresseHochwasser (zwangsweiseEingeraeumt : Bool) (haetteEingeraeumtWerdenKoennen : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool zwangsweiseEingeraeumt) haetteEingeraeumtWerdenKoennen

/-- **Satz (öffentliches Interesse):** Die tatsächliche zwangsweise Einräumung genügt, auch wenn die Frage der Möglichkeit offen ist; ohne Zwang entscheidet die Wertung. -/
theorem interesse_hochwasser :
    oeffentlichesInteresseHochwasser true .offen = .ja ∧ oeffentlichesInteresseHochwasser false .offen = .offen ∧
    oeffentlichesInteresseHochwasser false .ja = .ja ∧ oeffentlichesInteresseHochwasser false .nein = .nein ∧
    oeffentlichesInteresseLeitung .fernwaerme .ja = .ja ∧ oeffentlichesInteresseLeitung .fernwaerme .nein = .nein ∧
    oeffentlichesInteresseLeitung .sonstiges .ja = .offen ∧ oeffentlichesInteresseLeitung .erdgasunternehmen .offen = .offen := by decide

/-- Wer Gegenstand der Abzugsteuer ist: das Recht, das eingeräumt wird (Z 1 an einen Infrastrukturbetreiber, Z 2 an einen Rechtsträger). -/
inductive Rechtseinraeumung where
  /-- Z 1: Leitungsrecht für einen Infrastrukturbetreiber. -/
  | leitungsrecht (betreiber : Infrastrukturbetreiber) (massnahmeFuerLeitungsbetrieb : Wertung)
  /-- Z 2: Recht für eine Hochwasserschutzanlage zugunsten eines Rechtsträgers. -/
  | hochwasserschutz (traeger : Rechtstraeger) (zwangsweiseEingeraeumt : Bool) (haetteEingeraeumtWerdenKoennen : Wertung)
  deriving DecidableEq, Repr

/-- § 107 Abs 1: Die Einkünfte unterliegen der Abzugsteuer, wenn sie von einer erfassten Einkunftsart sind und mit einer Rechtseinräumung nach Z 1 oder Z 2 zusammenhängen, die im öffentlichen Interesse liegt. Ein feststehendes „nein“ eines Merkmals ergibt „nein“,
    ein offenes Merkmal bei sonst erfüllten ergibt „offen“ (Kleene-Logik der `Wertung`).
    @key p107/abs1/z2/satz1
    @key p107/abs1/s1 -/
def abzugsteuerpflichtig (art : Einkunftsart) (r : Rechtseinraeumung) : Wertung :=
  Wertung.und (match erfasst art with | some true => .ja | _ => .offen)
    (match r with
      | .leitungsrecht b m => oeffentlichesInteresseLeitung b m
      | .hochwasserschutz t z h =>
          Wertung.und (match istRechtstraeger t with | some true => .ja | some false => .nein | none => .offen) (oeffentlichesInteresseHochwasser z h))

/-! ## Abs 4 bis 7: Bemessung, Satz, Schuldner, Frist -/

/-- Die Zahlung an den Empfänger, aufgeteilt nach dem Zweck (Abs 4), in Cent einschließlich Umsatzsteuer. -/
structure Zahlung where
  /-- Für die Rechtseinräumung. -/
  fuerRechtseinraeumung : Nat
  /-- Für die Abgeltung einer steuerfreien Wertminderung (§ 3 Abs 1 Z 33). -/
  fuerWertminderung : Nat
  /-- Sonstige Zahlungen (Ertragsausfälle, Wegebenützung, Lagerplatz, Räumungskosten, Ausgleichsmaßnahmen und Ähnliches). -/
  sonstige : Nat
  deriving DecidableEq, Repr

/-- § 107 Abs 4: Bemessungsgrundlage der Abzugsteuer ist der bezahlte Betrag vor Berücksichtigung der Abzugsteuer, gleichgültig, wofür er bezahlt wird; die Umsatzsteuer ist nicht Teil der Bemessungsgrundlage.
    @key p107/abs4/satz1
    @key p107/abs4/satz2 -/
def bemessungsgrundlage (z : Zahlung) (umsatzsteuer : Nat) : Nat := z.fuerRechtseinraeumung + z.fuerWertminderung + z.sonstige - umsatzsteuer

/-- § 107 Abs 5: Die Abzugsteuer beträgt 10 % der Bemessungsgrundlage (kaufmännisch auf Cent gerundet, Annahme).
    @key p107/abs5 -/
def abzugsteuer (bemessung : Nat) : Nat := Abzugsteuer.rundeKaufm (bemessung * 10) 100

/-- **Satz (Beispiel):** 12 000 Euro bezahlt, davon 2 000 Euro Umsatzsteuer: Bemessungsgrundlage 10 000 Euro, Abzugsteuer 1 000 Euro; 0,05 Euro Bemessung ergeben 0,01 Euro (aufgerundet bei 0,5 Cent). -/
theorem abzugsteuer_beispiel :
    bemessungsgrundlage ⟨1000000, 100000, 100000⟩ 200000 = 1000000 ∧ abzugsteuer 1000000 = 100000 ∧
    abzugsteuer 5 = 1 ∧ abzugsteuer 4 = 0 ∧ abzugsteuer 0 = 0 := by decide

/-- **Satz (Aufteilung ohne Bedeutung):** Die Bemessungsgrundlage hängt nur von der Summe der Zahlung und der Umsatzsteuer ab, nicht davon, wofür gezahlt wird. -/
theorem bemessung_unabhaengig_von_aufteilung (a b c a' b' c' u : Nat) (h : a + b + c = a' + b' + c') :
    bemessungsgrundlage ⟨a, b, c⟩ u = bemessungsgrundlage ⟨a', b', c'⟩ u := by
  unfold bemessungsgrundlage
  simp only
  omega

/-- § 107 Abs 6 Satz 1 und 2, Abs 7 Satz 1: Schuldner der Abzugsteuer ist der Empfänger der Einkünfte; der Abzugsverpflichtete (der Schuldner der Einkünfte) haftet für ihre Entrichtung. Wer zahlt die Steuer an das Finanzamt, wenn nicht vorschriftsmäßig einbehalten wurde: `Abzugsteuer.inanspruchnahme` (Abs 10, wie § 100 Abs 3).
    @key p107/abs6/satz1
    @key p107/abs6/satz2
    @key p107/abs7/satz1
    @key p107/abs10/satz1
    @key p107/abs10/z1
    @key p107/abs10/z2 -/
def inanspruchnahme (nichtGekuerzt haftungErschwert weissNichtAbgefuehrt unverzueglichMitgeteilt : Bool) : Abzugsteuer.Inanspruchnahme :=
  Abzugsteuer.inanspruchnahme nichtGekuerzt haftungErschwert weissNichtAbgefuehrt unverzueglichMitgeteilt

/-- **Satz (Vorschreibung wie § 100 Abs 3):** Der Empfänger wird nur in den zwei Fällen des Abs 10 in Anspruch genommen, sonst haftet der Schuldner der Einkünfte. -/
theorem vorschreibung_wie_paragraph_100 :
    inanspruchnahme true true false false = .empfaenger ∧ inanspruchnahme true false false false = .schuldnerHaftet ∧
    inanspruchnahme false true false false = .schuldnerHaftet ∧ inanspruchnahme false false true false = .empfaenger ∧
    inanspruchnahme false false true true = .schuldnerHaftet ∧ inanspruchnahme false false false false = .schuldnerHaftet := by decide

/-- § 107 Abs 7 Satz 2: Der Abzugsverpflichtete hat die in einem Kalenderjahr einbehaltenen Steuerbeträge in einem Gesamtbetrag spätestens am 15. Februar des Folgejahres an das Finanzamt abzuführen (das für die Umsatzsteuer des Abzugsverpflichteten zuständige).
    @key p107/abs7/satz2 -/
def abfuhrTermin (jahr : Nat) : Datum := ⟨jahr + 1, 2, 15⟩

/-- § 107 Abs 8 Satz 1: Innerhalb der Frist des Abs 7 ist dem Finanzamt eine Anmeldung zu übermitteln: rechtzeitig, wenn sie spätestens am 15. Februar des Folgejahres eingereicht wird. -/
def anmeldungRechtzeitig (jahr : Nat) (eingereicht : Datum) : Bool := eingereicht.le (abfuhrTermin jahr)

/-- **Satz (Grenzfall 15. Februar):** Für Zahlungen 2026 ist der 15. Februar 2027 der letzte Tag, der 16. Februar 2027 zu spät. -/
theorem frist_15_februar :
    abfuhrTermin 2026 = ⟨2027, 2, 15⟩ ∧ anmeldungRechtzeitig 2026 ⟨2027, 2, 15⟩ = true ∧ anmeldungRechtzeitig 2026 ⟨2027, 2, 16⟩ = false := by decide

/-! ## Abs 8 Satz 3: Angaben des Empfängers -/

/-- Welche Kennung der Empfänger dem Abzugsverpflichteten bekanntgibt. -/
inductive Kennung where
  /-- Die Steuernummer (Z 3, falls vorhanden). -/
  | steuernummer
  /-- Die Sozialversicherungsnummer (Z 4 Satz 1). -/
  | sozialversicherungsnummer
  /-- Das Geburtsdatum (Z 4 Satz 2). -/
  | geburtsdatum
  deriving DecidableEq, Repr

/-- § 107 Abs 8 Satz 3 Z 3 und 4: Falls vorhanden die Steuernummer; bei natürlichen Personen ohne Steuernummer die Sozialversicherungsnummer, und besteht keine, das Geburtsdatum. Für eine juristische Person ohne Steuernummer verlangt die Ziffer keine weitere Kennung (`none`).
    @key p107/abs8/satz3
    @key p107/abs8/z1
    @key p107/abs8/z2
    @key p107/abs8/z3
    @key p107/abs8/z4/satz1
    @key p107/abs8/z4/satz2 -/
def kennung (natuerlichePerson hatSteuernummer hatSozialversicherungsnummer : Bool) : Option Kennung :=
  if hatSteuernummer then some .steuernummer
  else if natuerlichePerson then (if hatSozialversicherungsnummer then some .sozialversicherungsnummer else some .geburtsdatum)
  else none

/-- **Satz (Kennung):** Mit Steuernummer diese; ohne sie bei natürlichen Personen die Sozialversicherungsnummer, ohne diese das Geburtsdatum; ohne Steuernummer bei einer juristischen Person verlangt der Text nichts weiter. -/
theorem kennung_reihenfolge :
    kennung true true true = some .steuernummer ∧ kennung false true false = some .steuernummer ∧
    kennung true false true = some .sozialversicherungsnummer ∧ kennung true false false = some .geburtsdatum ∧
    kennung false false true = none ∧ kennung false false false = none := by decide

/-! ## Abs 9 und 11: Abgeltung und Regelbesteuerung -/

/-- § 107 Abs 9 und Abs 1 Schlussteil: Mit der Entrichtung der Abzugsteuer gilt die Einkommensteuer für die Einkünfte als abgegolten, vorbehaltlich der Regelbesteuerung (Abs 11); die Einkünfte sind dann weder im Gesamtbetrag der Einkünfte noch im Einkommen zu berücksichtigen.
    Ohne Entrichtung sagt Abs 9 nichts (`none`).
    @key p107/abs9 -/
def abgegolten (abzugsteuerEntrichtet regelbesteuerungBeantragt : Bool) : Option Bool :=
  if abzugsteuerEntrichtet then some !regelbesteuerungBeantragt else none

/-- **Satz (Abgeltung nur ohne Option):** -/
theorem abgeltung_nur_ohne_option :
    abgegolten true false = some true ∧ abgegolten true true = some false ∧ abgegolten false false = none ∧ abgegolten false true = none := by decide

/-- § 107 Abs 11 Satz 1 und 2: Auf Antrag wird auf die Einkünfte, von denen die Abzugsteuer einbehalten wurde, der allgemeine Steuertarif angewendet; beantragt der Steuerpflichtige die Berücksichtigung nicht in der von ihm nachzuweisenden Höhe, sind die Einkünfte mit 33 % der
    Bemessungsgrundlage anzusetzen (kaufmännisch gerundet, Annahme). Das Ergebnis sind die anzusetzenden Einkünfte in Cent.
    @key p107/abs11/satz1
    @key p107/abs11/satz2 -/
def einkuenfteBeiRegelbesteuerung (nachgewieseneHoehe : Option Nat) (bemessung : Nat) : Nat :=
  match nachgewieseneHoehe with
  | some h => h
  | none => Abzugsteuer.rundeKaufm (bemessung * 33) 100

/-- **Satz (33 Prozent ohne Nachweis):** Ohne nachgewiesene Höhe 33 % von 10 000 Euro: 3 300 Euro; mit Nachweis die nachgewiesene Höhe (auch wenn sie höher ist). -/
theorem einkuenfte_ohne_nachweis_33 :
    einkuenfteBeiRegelbesteuerung none 1000000 = 330000 ∧ einkuenfteBeiRegelbesteuerung (some 200000) 1000000 = 200000 ∧
    einkuenfteBeiRegelbesteuerung (some 900000) 1000000 = 900000 ∧ einkuenfteBeiRegelbesteuerung none 1 = 0 ∧ einkuenfteBeiRegelbesteuerung none 2 = 1 := by decide

/-- **Satz (Prüfung der Abzugsteuerpflicht):** Ein Elektrizitätsunternehmen mit Leitungsrecht im öffentlichen Interesse: `ja`; ein sonstiges Unternehmen: offen; ein Rechtsträger, der sicher keiner ist (juristische Person ohne Mehrheit):
    `nein`; eine nicht erfasste Einkunftsart: offen. -/
theorem abzugsteuerpflichtig_beispiele :
    abzugsteuerpflichtig .s28 (.leitungsrecht .elektrizitaetsunternehmen .ja) = .ja ∧
    abzugsteuerpflichtig .s28 (.leitungsrecht .elektrizitaetsunternehmen .nein) = .nein ∧
    abzugsteuerpflichtig .s28 (.leitungsrecht .sonstiges .ja) = .offen ∧
    abzugsteuerpflichtig .s21 (.hochwasserschutz .wasserverband true .offen) = .ja ∧
    abzugsteuerpflichtig .s21 (.hochwasserschutz (.juristischePersonPrivatrecht false true) true .ja) = .nein ∧
    abzugsteuerpflichtig .s21 (.hochwasserschutz .sonstiger true .ja) = .offen ∧
    abzugsteuerpflichtig .andere (.leitungsrecht .fernwaerme .ja) = .offen ∧
    abzugsteuerpflichtig .s23 (.hochwasserschutz .gebietskoerperschaft false .nein) = .nein := by decide

end AustrianLawLean.EStG.Leitungsrechte
