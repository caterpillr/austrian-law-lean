import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Abgabenbehörden, Zuständigkeit und doppelte Besteuerung (§§ 48 bis 64 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 48 (`NOR40230785`), § 49 (`NOR40224283`), § 50 (`NOR40217473`), § 51
(`NOR40217487`), § 52 (`NOR40246278`), § 53 (`NOR40217488`), § 54 (`NOR40246279`), § 54a (`NOR40271081`), § 55 (`NOR40217490`), § 56
(`NOR40246283`), § 57 (`NOR40217492`), § 58 (`NOR40217493`), § 59 (`NOR40217494`), § 60 (`NOR40230788`), § 61 (`NOR40274625`, bis
31. Dezember 2025 `NOR40263541`), § 62 (`NOR40224287`), § 63 (`NOR40254845`), § 64 (`NOR40263542`), Gesetzesnummer `10003940`. Die §§ 49 bis 63
gelten in neuer Gestalt seit 1. Jänner 2021 (§ 323 Abs 63); die Grenze von 12,5 Millionen Euro in § 61 Abs 1 Z 1 und 2 seit 1. Jänner 2026
(§ 323 Abs 86).

Zitate:
* **§ 48 Abs 3 Satz 2:** „Im Fall der Z 1 darf der Bescheid frühestens nach Ablauf von 50 Tagen ab dem Tag erlassen werden, der dem Tag folgt,
  an dem der betroffenen Person bzw. der Person, die ihren Fall unterbreitet hat, mitgeteilt worden ist, dass das Verständigungsverfahren
  ergebnislos geendet hat.“
* **§ 52:** „Über einen Zuständigkeitsstreit zwischen Abgabenbehörden des Bundes entscheidet der Bundesminister für Finanzen.“
* **§ 53 Satz 2:** „Langen bei ihnen Anbringen ein, für deren Behandlung sie nicht zuständig sind, haben sie diese ohne unnötigen Aufschub auf
  Gefahr des Einschreiters an die zuständige Stelle weiterzuleiten oder den Einschreiter an diese zu verweisen.“
* **§ 54a Abs 1 Z 1:** „Wenn das Anbringen innerhalb offener Frist beim Finanzamt Österreich eingebracht und an die zuständige Einrichtung der
  Bundesfinanzverwaltung gerichtet ist, gilt es als bei der zuständigen Einrichtung der Bundesfinanzverwaltung als innerhalb offener Frist
  eingebracht.“
* **§ 57 Abs 1:** „Ein Finanzamt kann aus Gründen der Zweckmäßigkeit, insbesondere zur Vereinfachung oder Beschleunigung des Verfahrens, die
  Erhebung einer Abgabe auf das andere Finanzamt mit Bescheid befristet oder unbefristet übertragen, sofern nicht überwiegende Interessen der
  Partei entgegenstehen.“
* **§ 57 Abs 4 BAO** (BGBl. I Nr. 129/2026, § 323 Abs 93 BAO, ab 1. Jänner 2027; die RIS-Gesamtfassung zeigte das am 30. Dezember 2026 noch nicht, gelesen ist die Kundmachung; Art 13 Z 4): *Das aufgrund eines Bescheides gemäß Abs. 1 oder 2 zuständige Finanzamt kann auf Antrag oder von Amts wegen den Bescheid gemäß Abs. 1 oder 2, der zu seiner Zuständigkeit geführt hat, aufheben, wenn die Gründe für die Übertragung der Zuständigkeit weggefallen sind.*
* **§ 48 Abs 1 Satz 1 BAO ab 2027** (Art 13 Z 1): Statt „für Zwecke der Festsetzung von Beschwerdezinsen (§ 205a) oder“ heißt es „zum Zweck“: der Antrag dient nur noch der Aussetzung der Einhebung (§ 212a).
* **§ 63 Abs 1 und 2 BAO ab 2027** (Art 13 Z 5): In Z 10 entfällt „im Zeitraum der Fixpreisphase gemäß § 9 Z 1 NEHG 2022,“, Z 11 nennt § 7 CBAM-VG 2023, neu ist Z 12 *die Vollziehung der in § 49 Abs. 2 des Emissionszertifikategesetzes 2011 – EZG 2011, BGBl. I Nr. 118/2011 in der Fassung des Bundesgesetzes BGBl. I Nr. 196/2023, genannten Aufgaben durch das Amt für den nationalen Emissionszertifikatehandel.* Abs 2 Satz 2 nennt neben dem Altlastenbeitrag auch die Vollziehung des CO2-Grenzausgleichssystems.
* **§ 58 Satz 1:** „Die Zuständigkeit des einen Finanzamtes endet in dem Zeitpunkt, in dem das andere Finanzamt von den seine Zuständigkeit
  begründenden Voraussetzungen Kenntnis erlangt.“
* **§ 58 Satz 3:** „Solange er nicht verständigt worden ist, kann er Anbringen an jedes Finanzamt richten.“
* **§ 61 Abs 1 Z 1:** „Abgabepflichtige, die einen Gewerbebetrieb, eine Betriebsstätte oder einen wirtschaftlichen Geschäftsbetrieb unterhalten,
  wenn entweder die beiden zuletzt gemäß Abs. 5 bekannt gegebenen Umsatzerlöse (§ 189a Z 5 des Unternehmensgesetzbuches – UGB, dRGBl.
  S. 219/1897) oder die in den beiden zuletzt abgegebenen Steuererklärungen gemäß § 21 Abs. 4 UStG 1994 erklärten Umsätze gemäß § 1 Abs. 1 Z 1
  UStG 1994 jeweils mehr als 12,5 Millionen Euro überschritten haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §53"`, `"BAO §60"` und `"BAO §61"` abgefragt, je die ersten zehn gelesen.

* **VwGH Ra 2019/13/0111** (`ECLI:AT:VWGH:2021:RA2019130111.L07`): »Nach der ständigen Rechtsprechung des VwGH haben Behörden und VwG ihre
  sachliche und örtliche Zuständigkeit von Amts wegen wahrzunehmen.«
* **VwGH Ro 2026/15/0015** (`ECLI:AT:VWGH:2026:RO2026150015.J04`): »Umstände, die möglicherweise gegen die Zuständigkeit der Abgabenbehörde
  sprechen, aber erst nach Bescheiderlassung bekannt werden, führen nicht dazu, dass die Abgabenbehörde, die die Entscheidung gefällt hat,
  nachträglich unzuständig wird«. Zu §§ 58, 60, 61.
* **VwGH Ra 2025/16/0033** (`ECLI:AT:VWGH:2025:RA2025160033.L01`): Für die Festsetzung nicht vorschriftsmäßig entrichteter Gebühren ist das
  Finanzamt Österreich zuständig (§ 60 Abs 1 iVm § 61 Abs 2 Z 2).

Justiz: OGH-Rechtssätze zu §§ 49, 50 und 52 betreffen Fassungen vor 2021 (RS0049280, RS0053196, RS0114305). VwGH zu § 50 (Trefferliste): die ersten Treffer betreffen § 50 in der Fassung bis 2020 (Zuständigkeit); zu § 54a kein Treffer. Nicht
abgefragt: VfGH.

## Vermutete Fehler im Gesetz

Zwei Stellen sehen nach Redaktionsversehen aus; sie stehen auf der Seite ‚Vermutete Fehler‘ (`site/fehler/bao-323-abs-86-sofern.md`
und `site/fehler/bao-83-abs-1-verweis-86-abs-1.md`): Nach § 323 Abs 86 Satz 2 tritt das Finanzamt Österreich an die Stelle, ‚sofern‘
der neue Tatbestand erfüllt ist; gemeint ist wohl das Gegenteil. Das Modell rechnet den Wechsel nicht.

## Befunde

* **Befund:** Die Grunderwerbsteuer, die Gebühren und die Versicherungssteuer bleiben auch bei Großbetrieben beim Finanzamt Österreich
  (`bao_grunderwerbsteuer_immer_faoe`).
* **Befund:** Wer ein Schreiben für den Großbetrieb, das Betrugsbekämpfungsamt oder den Emissionshandel rechtzeitig beim Finanzamt
  Österreich abgibt und richtig adressiert, hat die Frist gewahrt; für Zollsachen gilt das nicht (`bao_anbringen_beim_faoe`).

**Annahmen:** §§ 49 bis 63 gelten in dieser Gestalt seit 1. Jänner 2021, § 54a Abs 1 seit 1. Juli 2022; für frühere Tage antwortet
das Modell nicht. Die 50 Tage des § 48 Abs 3: ab dem Ablauf der rohen 50 Tage bis einen Tag nach dem nach § 108 Abs 3
verschobenen Ende lässt das Modell den Tag offen (Lesart). Die zwei letzten Umsätze liegen als Zahlen in Euro vor. ‚Zweckmäßig‘ und ‚überwiegende Interessen‘ sind Eingaben.

## Nicht modelliert

* Die Verordnungen über Sitz und Zollstellen, das ABB-Gesetz, das Zentrale-Services-Recht, die Zuständigkeit der Länder und Gemeinden im
  Einzelnen und die Aufgaben nach dem Abzugsteuerrecht.

## Stellen

@nicht-modelliert p50: Zuständigkeit folgt aus dem Aufgabenbereich, den das Landes- oder Gemeinderecht festlegt; kein eigenes Tatbestandsmerkmal.
@nicht-modelliert p51: Zuständigkeit folgt aus dem Aufgabenbereich, den Gesetz, Staatsvertrag oder Verordnung festlegen; kein eigenes Tatbestandsmerkmal.
@nicht-modelliert p55: Zuständigkeit folgt aus dem Aufgabenbereich, den Gesetz oder Verordnung festlegen; kein eigenes Tatbestandsmerkmal.
@nicht-modelliert p54a/abs1/z2: Digitalisieren und Zur-Verfügung-Stellen: Pflicht der Organe ohne Folge für die Frist (die steht in Z 1).
@nicht-modelliert p54a/abs1/z3: Datenschutzrechtliche Befugnis zu der Pflicht der Z 2.
@nicht-modelliert p52/t1/satz2: Anmerkung zum aufgehobenen Abs 2, kein Normtext.
@nicht-modelliert p54/abs3: Organwalterschaft: Zurechnung der Organe zur zuständigen Einrichtung.
@nicht-modelliert p54/abs4: Sonstige Befugnisse bleiben unberührt.
@nicht-modelliert p56/abs2: Leitung der Finanzämter: organisatorisch.
@nicht-modelliert p56/abs3: Bereichsleiter: organisatorisch.
@nicht-modelliert p61/abs5: Bekanntgabe der Umsatzerlöse in der Erklärung: Verfahrenspflicht.
@nicht-modelliert p61/abs6: Informationen der FMA: organisatorisch.
@nicht-modelliert p62/abs1: Wirkungsbereich und Sitz des Zollamtes: organisatorisch.
@nicht-modelliert p62/abs2: Leitung des Zollamtes: organisatorisch.
@nicht-modelliert p62/abs3: Bereichsleiter: organisatorisch.
@nicht-modelliert p62/abs4: Zollstellen: organisatorisch.
@nicht-modelliert p64/abs1: Wirkungsbereich und Sitz der Zentralen Services: organisatorisch.
@nicht-modelliert p64/abs2: Aufgaben der Zentralen Services: organisatorisch, ohne Außenwirkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48 bis 64 BAO, VwGH Ro 2026/15/0015 | `bao_grunderwerbsteuer_immer_faoe`, `bao_grossbetrieb_grenze`, `bao_anbringen_beim_faoe`, `bao_fuenfzig_tage`

namespace AustrianLawLean.BAO.Zustaendigkeit49

open AustrianLawLean.AVG.Fristen (Tag Kalender kalender2026)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BAO.Fristen (Frist rohEnde fristEnde)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Doppelte Besteuerung (§ 48) -/

/-- § 48 Abs 1: Darf der Feststellungsbescheid über die strittige Abgabe auf Antrag ergehen?
    @key p48/abs1, p48/abs1/z1, p48/abs1/z2, p48/abs1/s1 -/
def antragsbescheid (antrag streitbeilegungsbeschwerde verstaendigungAndereGrundlage sachverhaltVerwirklicht : Bool) : Bool :=
  antrag && (streitbeilegungsbeschwerde || (verstaendigungAndereGrundlage && sachverhaltVerwirklicht))

/-- Wozu der Antrag nach § 48 Abs 1 dient. -/
inductive Zweck48 where
  | beschwerdezinsen
  | aussetzung
  deriving DecidableEq, Repr

/-- § 48 Abs 1: Nennt der Absatz den Zweck? Bis 2026 Beschwerdezinsen (§ 205a) oder Aussetzung (§ 212a), ab 2027 nur
    die Aussetzung. -/
def zweckGenannt (tag : Datum) : Zweck48 → Bool
  | .aussetzung => true
  | .beschwerdezinsen => Datum.lt tag ⟨2027, 1, 1⟩

theorem bao_zweck48 :
    zweckGenannt ⟨2026, 12, 31⟩ .beschwerdezinsen = true ∧ zweckGenannt ⟨2027, 1, 1⟩ .beschwerdezinsen = false ∧
    zweckGenannt ⟨2027, 1, 1⟩ .aussetzung = true := by decide

/-- § 48 Abs 2: Feststellung der Einigung, abschließenden Entscheidung oder des Schiedsergebnisses von Amts wegen, solange noch kein
    Erkenntnis des Verwaltungsgerichts vorliegt.
    @key p48/abs2, p48/abs2/z1, p48/abs2/z1/satz1, p48/abs2/z1/lita, p48/abs2/z1/litb, p48/abs2/z2, p48/abs2/z3 -/
def ergebnisbescheid (ergebnisVorhanden vwgHatEntschieden : Bool) : Bool := ergebnisVorhanden && !vwgHatEntschieden

/-- § 48 Abs 3 Satz 1: Endedatum feststellen, wenn ein Bescheid nach Abs 1 noch besteht und keiner nach Abs 2 zu erlassen ist.
    @key p48/abs3/satz1, p48/abs3/z1/satz1, p48/abs3/z1/lita, p48/abs3/z1/litb, p48/abs3/z2, p48/abs3/z3,
    @key p48/abs3/s1/satz1 -/
def enddatumBescheid (verfahrenBeendet abs1Besteht abs2ZuErlassen : Bool) : Bool :=
  verfahrenBeendet && abs1Besteht && !abs2ZuErlassen

/-- Ob ein Bescheid schon erlassen werden darf. -/
inductive Zulaessig where
  /-- Ja. -/
  | ja
  /-- Noch nicht. -/
  | nein
  /-- Offen: die Zählung der Tage lässt den Tag offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 3 Satz 2 und 3: Frühestens nach Ablauf von 50 Tagen ab dem Tag nach der Mitteilung, dass das Verständigungsverfahren
    ergebnislos geendet hat. `verstaendigungsverfahren`: ein Fall der Z 1; `ergebnislos`: so hat es geendet. `antragSchiedsgericht`:
    Ein Antrag auf Schiedsgericht wurde in dieser Frist gestellt, dann erst, wenn sicher ist, dass keines eingesetzt wird. Zwischen dem
    rohen Ende der 50 Tage und dem Tag nach dem verschobenen Ende bleibt der Tag offen (Lesart). `none`: kein Fall des Satzes 2.
    @key p48/abs3/s1/satz2, p48/abs3/s1/satz3 -/
def fruehestens (k : Kalender) (mitteilung erlassung : Datum) (verstaendigungsverfahren ergebnislos antragSchiedsgericht
    keinSchiedsgerichtSicher : Bool) : Option Zulaessig :=
  if !(verstaendigungsverfahren && ergebnislos) then none
  else if antragSchiedsgericht then some (if keinSchiedsgerichtSicher then .ja else .nein)
  else
    let ende := fristEnde k (.tage 50) mitteilung
    some (if erlassung.toTag ≤ rohEnde (.tage 50) mitteilung then .nein else if ende + 1 < erlassung.toTag then .ja else .offen)

theorem bao_fuenfzig_tage :
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 21⟩ true true false false = some .nein ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 22⟩ true true false false = some .offen ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 4, 23⟩ true true false false = some .ja ∧
    fruehestens kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 25⟩ true true false false = some .nein ∧
    fruehestens kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 26⟩ true true false false = some .offen ∧
    fruehestens kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 28⟩ true true false false = some .offen ∧
    fruehestens kalender2026 ⟨2026, 3, 6⟩ ⟨2026, 4, 29⟩ true true false false = some .ja ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ true true true false = some .nein ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true true true true = some .ja ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ false true false false = none ∧
    fruehestens kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ true false false false = none := by decide

/-- Ob der Bundesminister für Finanzen nach Abs 5 anordnen darf. -/
inductive Anordnung where
  /-- Er darf (Ermessen). -/
  | imErmessen
  /-- Nicht nach Abs 5. -/
  | nichtNachAbs5
  /-- Ob es erforderlich ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 5: Ausscheiden oder Anrechnen durch Anordnung. `abs1Anwendbar`; `mehrereStaaten`: der Abgabenhoheit mehrerer Staaten
    unterworfen; `erforderlich`: zur Ausgleichung der Besteuerung oder für Gegenseitigkeit; `bundesabgabeDurchBund`: eine
    bundesrechtlich geregelte Abgabe, die Abgabenbehörden des Bundes erheben (Satz 2).
    @key p48/abs5, p48/abs5/satz1, p48/abs5/satz2 -/
def anordnungNachAbs5 (abs1Anwendbar mehrereStaaten bundesabgabeDurchBund : Bool) (erforderlich : Wertung) : Anordnung :=
  if abs1Anwendbar || !mehrereStaaten || !bundesabgabeDurchBund then .nichtNachAbs5
  else match erforderlich with
    | .ja => .imErmessen
    | .nein => .nichtNachAbs5
    | .offen => .offen

theorem bao_anordnung_abs5 :
    anordnungNachAbs5 false true true .ja = .imErmessen ∧ anordnungNachAbs5 true true true .ja = .nichtNachAbs5 ∧
    anordnungNachAbs5 false false true .ja = .nichtNachAbs5 ∧ anordnungNachAbs5 false true false .ja = .nichtNachAbs5 ∧
    anordnungNachAbs5 false true true .nein = .nichtNachAbs5 ∧ anordnungNachAbs5 false true true .offen = .offen := by decide

/-- § 48 Abs 4: Aufhebung des Ergebnisbescheids: mitgeteilte mangelnde Unabhängigkeit, oder Kenntnis von unvollständiger
    Ausübung des Besteuerungsrechts innerhalb von sieben Jahren ab der Bekanntgabe.
    @key p48/abs4/satz1, p48/abs4/z2/satz1, p48/abs4/z1, p48/abs4/z2/lita, p48/abs4/z2/litb, p48/abs4/z2/litc, p48/abs4/z2/s1 -/
def aufhebung (unabhaengigkeitVerneint besteuerungsrechtNichtAusgeuebt : Bool) (bekanntgabe kenntnis : Datum) : Bool :=
  unabhaengigkeitVerneint ||
    (besteuerungsrechtNichtAusgeuebt && decide (kenntnis.toTag ≤ rohEnde (.jahre 7) bekanntgabe))

theorem bao_sieben_jahre_aufhebung :
    aufhebung false true ⟨2020, 3, 2⟩ ⟨2027, 3, 2⟩ = true ∧ aufhebung false true ⟨2020, 3, 2⟩ ⟨2027, 3, 3⟩ = false ∧
    aufhebung true false ⟨2000, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ aufhebung false false ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ = false ∧
    antragsbescheid true true false false = true ∧ antragsbescheid true false true false = false ∧
    antragsbescheid true false true true = true ∧ antragsbescheid false true true true = false ∧
    ergebnisbescheid true false = true ∧ ergebnisbescheid true true = false ∧ ergebnisbescheid false false = false ∧
    enddatumBescheid true true false = true ∧ enddatumBescheid true true true = false ∧
    enddatumBescheid true false false = false := by decide

/-! ## Die Behörden (§§ 49 bis 55, 64) -/

/-- Die Einrichtungen nach § 49. -/
inductive Einrichtung where
  /-- Bundesminister für Finanzen. -/
  | bmf
  /-- Finanzamt Österreich. -/
  | finanzamtOesterreich
  /-- Finanzamt für Großbetriebe. -/
  | finanzamtGrossbetriebe
  /-- Zollamt Österreich. -/
  | zollamt
  /-- Amt für Betrugsbekämpfung. -/
  | betrugsbekaempfung
  /-- Zentrale Services. -/
  | zentraleServices
  /-- Prüfdienst für Lohnabgaben und Beiträge. -/
  | pruefdienst
  deriving DecidableEq, Repr

/-- § 49 Z 1: Abgabenbehörden des Bundes (lit a bis c), im Unterschied zu den anderen Einrichtungen der Bundesfinanzverwaltung.
    § 50 nennt für Länder und Gemeinden die mit der Erhebung betrauten Behörden, §§ 51 und 55 die Zuständigkeit nach Gesetz,
    Staatsvertrag oder Verordnung.
    @key p49/t1/satz1, p49/z1/satz1, p49/z1/lita, p49/z1/litb, p49/z1/litc, p49/z2, p49/z3, p49/z4 -/
def abgabenbehoerdeDesBundes : Einrichtung → Bool
  | .bmf | .finanzamtOesterreich | .finanzamtGrossbetriebe | .zollamt => true
  | .betrugsbekaempfung | .zentraleServices | .pruefdienst => false

/-- § 52: Wer entscheidet den Streit? Nur zwischen Abgabenbehörden des Bundes sagt es das Gesetz.
    @key p52/t1/satz1 -/
def streitEntscheidet (beideBehoerdenDesBundes : Bool) : Option Einrichtung :=
  if beideBehoerdenDesBundes then some .bmf else none

/-- § 53 Satz 1 und 2: Was tut die unzuständige Behörde mit einem Anbringen? `ja`: sie muss weiterleiten oder verweisen. Die
    Zuständigkeit nimmt sie von Amts wegen wahr.
    @key p53/t1/satz1, p53/t1/satz2 -/
def pflichtWeiterleitenOderVerweisen (zustaendig : Bool) : Bool := !zustaendig

/-- § 54 Abs 1: Aufsicht, Beistand und Beweissicherung darf jede Abgabenbehörde des Bundes. `none`: § 54 gibt diese Befugnis nicht
    (andere Befugnisse bleiben unberührt, Abs 4).
    @key p54/abs1/satz1, p54/abs1/s1, p54/abs1/z1, p54/abs1/z2, p54/abs1/z3 -/
def darfAufsichtsmassnahme (e : Einrichtung) : Option Bool := if abgabenbehoerdeDesBundes e then some true else none

/-- § 54 Abs 2: Bei Gefahr im Verzug auch fremde Amtshandlungen (dann unverzüglich informieren). `none`: nach § 54 weder
    zuständig noch bei Gefahr im Verzug befugt (andere Befugnisse bleiben unberührt, Abs 4).
    @key p54/abs2, p54/abs2/z1, p54/abs2/z2, p54/abs2/z3, p54/abs2/s1 -/
def darfFremdeAmtshandlung (e : Einrichtung) (zustaendig gefahrImVerzug : Bool) : Option Bool :=
  if zustaendig || (abgabenbehoerdeDesBundes e && gefahrImVerzug) then some true else none

/-- § 54a Abs 1: Gilt ein Anbringen beim Finanzamt Österreich als rechtzeitig beim zuständigen Amt? `ziel`: die Einrichtung, für die
    es bestimmt ist; beim Zollamt nur das Amt für den nationalen Emissionszertifikatehandel (`emissionshandelSache`). `none`: § 54a
    sagt dazu nichts (eine andere Regel, etwa § 53, gilt) oder der Tag liegt vor dem 1. Juli 2022 (§ 323 Abs 73).
    @key p54a/abs1, p54a/abs1/z1 -/
def alsRechtzeitigBeimZielAmt (tag : Datum) (ziel : Einrichtung)
    (emissionshandelSache schriftlich beimFaoeInOffenerFrist anZielGerichtet : Bool) : Option Bool :=
  if Datum.lt tag ⟨2022, 7, 1⟩ then none
  else
    let ok := schriftlich && beimFaoeInOffenerFrist && anZielGerichtet
    let erfasst := match ziel with
      | .finanzamtGrossbetriebe | .betrugsbekaempfung => true
      | .zollamt => emissionshandelSache
      | _ => false
    if erfasst && ok then some true else none

theorem bao_anbringen_beim_faoe :
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .finanzamtGrossbetriebe false true true true = some true ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .zollamt true true true true = some true ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .zollamt false true true true = none ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .betrugsbekaempfung false true true true = some true ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .finanzamtOesterreich false true true true = none ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .finanzamtGrossbetriebe false false true true = none ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .finanzamtGrossbetriebe false true false true = none ∧
    alsRechtzeitigBeimZielAmt ⟨2026, 3, 1⟩ .finanzamtGrossbetriebe false true true false = none ∧
    alsRechtzeitigBeimZielAmt ⟨2022, 7, 1⟩ .finanzamtGrossbetriebe false true true true = some true ∧
    alsRechtzeitigBeimZielAmt ⟨2022, 6, 30⟩ .finanzamtGrossbetriebe false true true true = none := by decide

/-- Wessen Organe Barzahlungen entgegennehmen (§ 54a Abs 2). -/
def nimmtBarzahlungen (e : Einrichtung) : Bool := e = .finanzamtOesterreich || e = .betrugsbekaempfung

/-- § 54a Abs 2: Haben die Organe der `stelle` die Barzahlung auch für die Einrichtung `fuer` entgegenzunehmen? `some false`: das
    Zollamt ist ausgenommen. `none`: Abs 2 trifft die Stelle nicht, oder `fuer` ist die Stelle selbst.
    @key p54a/abs2, p54a/abs2/satz1 -/
def barzahlungFuer (stelle fuer : Einrichtung) : Option Bool :=
  if !nimmtBarzahlungen stelle || stelle = fuer then none else some (decide (fuer ≠ .zollamt))

/-- Die Fälle, in denen Organe einer anderen Stelle mitwirken (§ 54a Abs 4 bis 6). -/
inductive Mitwirkung where
  /-- Abs 4: Erledigung eines Antrags auf Auskunftsbescheid (§ 118). -/
  | auskunftsbescheid (organ : Einrichtung)
  /-- Abs 5: Verständigungs- oder Schiedsverfahren. -/
  | verstaendigungsverfahren (organ : Einrichtung)
  /-- Abs 6: ämterübergreifende Zusammenarbeit an Aufgaben, die mehrere Abgabenbehörden betreffen. -/
  | aemteruebergreifend (mehrereBehoerdenBetroffen : Bool)
  deriving DecidableEq, Repr

/-- § 54a Abs 4 bis 6: Dient die Offenbarung personenbezogener Daten gegenüber den mitwirkenden Organen der Durchführung eines
    Abgabenverfahrens? In den Abs 4 und 5 Organe einer anderen Abgabenbehörde des Bundes. `none`: diese Bestimmungen sagen dazu
    nichts.
    @key p54a/abs4, p54a/abs4/satz1, p54a/abs4/satz2, p54a/abs5, p54a/abs5/satz1, p54a/abs5/satz2, p54a/abs6 -/
def offenbarungDientVerfahren : Mitwirkung → Option Bool
  | .auskunftsbescheid e => if abgabenbehoerdeDesBundes e then some true else none
  | .verstaendigungsverfahren e => if abgabenbehoerdeDesBundes e then some true else none
  | .aemteruebergreifend b => if b then some true else none

theorem bao_mitwirkung :
    barzahlungFuer .finanzamtOesterreich .finanzamtGrossbetriebe = some true ∧
    barzahlungFuer .betrugsbekaempfung .finanzamtOesterreich = some true ∧
    barzahlungFuer .finanzamtOesterreich .zollamt = some false ∧
    barzahlungFuer .finanzamtOesterreich .finanzamtOesterreich = none ∧
    barzahlungFuer .finanzamtGrossbetriebe .finanzamtOesterreich = none ∧
    offenbarungDientVerfahren (.auskunftsbescheid .finanzamtGrossbetriebe) = some true ∧
    offenbarungDientVerfahren (.auskunftsbescheid .pruefdienst) = none ∧
    offenbarungDientVerfahren (.verstaendigungsverfahren .zollamt) = some true ∧
    offenbarungDientVerfahren (.verstaendigungsverfahren .zentraleServices) = none ∧
    offenbarungDientVerfahren (.aemteruebergreifend true) = some true ∧
    offenbarungDientVerfahren (.aemteruebergreifend false) = none := by decide

theorem bao_behoerden :
    abgabenbehoerdeDesBundes .zollamt = true ∧ abgabenbehoerdeDesBundes .bmf = true ∧
    abgabenbehoerdeDesBundes .betrugsbekaempfung = false ∧ abgabenbehoerdeDesBundes .pruefdienst = false ∧
    abgabenbehoerdeDesBundes .zentraleServices = false ∧ darfAufsichtsmassnahme .finanzamtOesterreich = some true ∧
    darfAufsichtsmassnahme .betrugsbekaempfung = none ∧
    darfFremdeAmtshandlung .finanzamtOesterreich false true = some true ∧
    darfFremdeAmtshandlung .finanzamtOesterreich false false = none ∧
    darfFremdeAmtshandlung .pruefdienst false true = none ∧ darfFremdeAmtshandlung .pruefdienst true false = some true ∧
    streitEntscheidet true = some .bmf ∧ streitEntscheidet false = none ∧ pflichtWeiterleitenOderVerweisen false = true ∧
    pflichtWeiterleitenOderVerweisen true = false := by decide

/-! ## Die Finanzämter: Übertragung und Übergang (§§ 56 bis 59) -/

/-- § 56 Abs 1 Satz 1: Beide Finanzämter wirken im ganzen Bundesgebiet, eine örtliche Zuständigkeit gibt es für sie nicht.
    `none`: § 56 sagt nur etwas zu den Finanzämtern.
    @key p56/abs1 -/
def oertlichBeschraenkt : Einrichtung → Option Bool
  | .finanzamtOesterreich | .finanzamtGrossbetriebe => some false
  | _ => none

/-- § 57 Abs 1: Darf das Finanzamt übertragen (kann)? `ueberwiegendeInteressen`: überwiegende Interessen der Partei stehen entgegen.
    @key p57/abs1 -/
def darfUebertragen (zweckmaessig ueberwiegendeInteressen : Bool) : Bool := zweckmaessig && !ueberwiegendeInteressen

/-- § 57 Abs 2: Die Übertragung auf Antrag ist möglich, wenn das andere Amt wahrscheinlich später zuständig wird.
    @key p57/abs2 -/
def aufAntragUebertragbar (antrag wahrscheinlichSpaeter : Bool) : Bool := antrag && wahrscheinlichSpaeter

/-- Welches Finanzamt am Tag zuständig ist: das bisherige, das andere oder keines von beiden bekannt. -/
inductive Amtswechsel where
  /-- Noch das bisherige. -/
  | bisheriges
  /-- Schon das andere. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 57 Abs 4 (ab 2027): Kann das aufgrund der Übertragung zuständige Finanzamt den Übertragungsbescheid aufheben?
    Nur, wenn die Gründe weggefallen sind, dann im Ermessen (`offen`); sonst nein. Vor 2027 gibt es Abs 4 nicht (`none`). -/
def uebertragungAufheben (tag : Datum) (gruendeWeggefallen : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2027, 1, 1⟩ then none else some (if gruendeWeggefallen then .offen else .nein)

theorem bao_uebertragung_aufheben :
    uebertragungAufheben ⟨2027, 1, 1⟩ true = some .offen ∧ uebertragungAufheben ⟨2027, 1, 1⟩ false = some .nein ∧
    uebertragungAufheben ⟨2026, 12, 31⟩ true = none := by decide

/-- § 57 Abs 3 und § 58 Satz 1: Bei Übertragung geht die Zuständigkeit mit der Bekanntgabe des Bescheids über (§ 58 gilt nicht),
    sonst mit der Kenntnis des anderen Amtes von den Voraussetzungen.
    @key p57/abs3, p58/t1/satz1 -/
def zustaendigAm (uebertragung : Bool) (bekanntgabe kenntnis tag : Tag) : Amtswechsel :=
  if (if uebertragung then bekanntgabe else kenntnis) ≤ tag then .anderes else .bisheriges

/-- § 58 Satz 2 und 3: An welches Finanzamt darf der Abgabepflichtige Anbringen richten? `true`: an jedes.
    @key p58/t1/satz2, p58/t1/satz3 -/
def anJedesFinanzamt (uebergang verstaendigt : Bool) : Bool := uebergang && !verstaendigt

/-- § 59: Im Beschwerdeverfahren über eigene Bescheide bleibt das bisherige Finanzamt zuständig.
    @key p59 -/
def zustaendigImBeschwerdeverfahren (eigenerBescheid : Bool) (nachWechsel : Amtswechsel) : Amtswechsel :=
  if eigenerBescheid then .bisheriges else nachWechsel

theorem bao_uebertragung :
    darfUebertragen true false = true ∧ darfUebertragen true true = false ∧ darfUebertragen false false = false ∧
    aufAntragUebertragbar true true = true ∧ aufAntragUebertragbar true false = false ∧ aufAntragUebertragbar false true = false ∧
    zustaendigAm true 100 50 99 = .bisheriges ∧ zustaendigAm true 100 50 100 = .anderes ∧
    zustaendigAm false 100 50 49 = .bisheriges ∧ zustaendigAm false 100 50 50 = .anderes ∧
    anJedesFinanzamt true false = true ∧ anJedesFinanzamt true true = false ∧ anJedesFinanzamt false false = false ∧
    zustaendigImBeschwerdeverfahren true .anderes = .bisheriges ∧ zustaendigImBeschwerdeverfahren false .anderes = .anderes ∧
    oertlichBeschraenkt .finanzamtOesterreich = some false ∧ oertlichBeschraenkt .finanzamtGrossbetriebe = some false ∧
    oertlichBeschraenkt .zollamt = none := by decide

/-! ## Wer ist Großbetrieb (§ 61 Abs 1) -/

/-- Die Merkmale eines Abgabepflichtigen nach § 61 Abs 1; Beträge in Euro. -/
structure Pflichtiger where
  /-- Unterhält einen Gewerbebetrieb, eine Betriebsstätte oder einen wirtschaftlichen Geschäftsbetrieb (Z 1). -/
  betrieb : Bool
  /-- Die beiden zuletzt bekannt gegebenen Umsatzerlöse (Z 1). -/
  erloese1 : Nat
  erloese2 : Nat
  /-- Die in den beiden letzten Umsatzsteuererklärungen erklärten Umsätze (Z 1 und 2). -/
  umsatz1 : Nat
  umsatz2 : Nat
  /-- War zuvor Großbetrieb, und ein Fall der Z 1 lit a bis d liegt vor. -/
  insolvenzfall : Bool
  /-- Körperschaft des öffentlichen Rechts (Z 2). -/
  koerperschaftOeffentlich : Bool
  /-- Z 3 (multinationale Gruppe), 4 (Nationalbank), 5 (Finanzaufsicht), 6 (Privatstiftung), 7 (Stiftung/Fonds), 8 (gemeinnützige
      Bauvereinigung). -/
  multinational : Bool
  nationalbank : Bool
  beaufsichtigt : Bool
  privatstiftung : Bool
  stiftungOderFonds : Bool
  gemeinnuetzigeBauvereinigung : Bool
  /-- Teil einer Unternehmensgruppe (§ 9 KStG), deren Träger oder Mitglied nach Z 1 bis 3, 5 bis 8 oder 10 zählt oder den Sitz im
      Ausland hat (Z 9). -/
  gruppeMitGrossem : Bool
  /-- Teil einer Organschaft, deren Organträger oder Organ nach Z 1 bis 3 oder 5 bis 9 zählt (Z 10). -/
  organschaftMitGrossem : Bool
  /-- Begleitende Kontrolle rechtskräftig festgestellt (Z 11). -/
  begleitendeKontrolle : Bool
  /-- Geschäftseinheit, Joint Venture oder dessen Einheit nach dem MinBestG (Z 12). -/
  mindestbesteuerung : Bool
  deriving DecidableEq, Repr

/-- § 61 Abs 1 Z 1 und 2: die Grenze in Euro nach dem Stichtag: bis 2025 10 Millionen, ab 2026 12,5 Millionen. -/
def grenzeGrossbetrieb (tag : Datum) : Nat := if Datum.lt tag ⟨2026, 1, 1⟩ then 10000000 else 12500000

/-- Beide Werte jeweils mehr als die Grenze. -/
def beideUeber (g a b : Nat) : Bool := decide (g < a) && decide (g < b)

/-- § 61 Abs 1 Z 1: Betrieb und entweder die Umsatzerlöse oder die erklärten Umsätze beide über der Grenze; in den Insolvenzfällen
    bleibt ein Unterschreiten unbeachtlich.
    @key p61/abs1/z1, p61/abs1/z1/lita, p61/abs1/z1/litb, p61/abs1/z1/litc, p61/abs1/z1/litd -/
def umsatzmerkmal (tag : Datum) (p : Pflichtiger) : Bool :=
  p.betrieb && (beideUeber (grenzeGrossbetrieb tag) p.erloese1 p.erloese2 || beideUeber (grenzeGrossbetrieb tag) p.umsatz1 p.umsatz2 ||
    p.insolvenzfall)

/-- § 61 Abs 1 Z 2: Körperschaft öffentlichen Rechts mit beiden erklärten Umsätzen über der Grenze (samt Betrieben gewerblicher Art).
    @key p61/abs1/z2 -/
def oeffentlichesMerkmal (tag : Datum) (p : Pflichtiger) : Bool :=
  p.koerperschaftOeffentlich && beideUeber (grenzeGrossbetrieb tag) p.umsatz1 p.umsatz2

/-- § 61 Abs 1: Gehört der Pflichtige zum Finanzamt für Großbetriebe? `none`: vor dem 1. Jänner 2021 (§ 323 Abs 63).
    @key p61/abs1/satz1, p61/abs1/z3, p61/abs1/z4, p61/abs1/z5, p61/abs1/z6, p61/abs1/z7, p61/abs1/z8, p61/abs1/z9, p61/abs1/z9/lita,
    @key p61/abs1/z9/litb, p61/abs1/z10, p61/abs1/z11, p61/abs1/z12, p61/abs1 -/
def grossbetrieb (tag : Datum) (p : Pflichtiger) : Option Bool :=
  if Datum.lt tag ⟨2021, 1, 1⟩ then none
  else some (umsatzmerkmal tag p || oeffentlichesMerkmal tag p || p.multinational || p.nationalbank || p.beaufsichtigt ||
    p.privatstiftung || p.stiftungOderFonds || p.gemeinnuetzigeBauvereinigung || p.gruppeMitGrossem || p.organschaftMitGrossem ||
    p.begleitendeKontrolle || p.mindestbesteuerung)

/-- Ein kleiner Betrieb ohne jedes Merkmal. -/
def musterPflichtiger : Pflichtiger :=
  ⟨true, 0, 0, 0, 0, false, false, false, false, false, false, false, false, false, false, false, false⟩

/-- Beispiel: eine Körperschaft öffentlichen Rechts ohne Betrieb mit großen Umsätzen. -/
def musterKoerperschaft : Pflichtiger :=
  { musterPflichtiger with betrieb := false, koerperschaftOeffentlich := true, umsatz1 := 20000000, umsatz2 := 20000000 }

theorem bao_grossbetrieb_grenze :
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 12500000, umsatz2 := 13000000 } = some false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 12500001, umsatz2 := 12500001 } = some true ∧
    grossbetrieb ⟨2025, 12, 31⟩ { musterPflichtiger with umsatz1 := 10000001, umsatz2 := 10000001 } = some true ∧
    grossbetrieb ⟨2025, 12, 31⟩ { musterPflichtiger with umsatz1 := 10000000, umsatz2 := 10000001 } = some false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 10000001, umsatz2 := 10000001 } = some false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with erloese1 := 20000000, erloese2 := 20000000 } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with erloese1 := 20000000, umsatz2 := 20000000 } = some false ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with insolvenzfall := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with betrieb := false, umsatz1 := 20000000, umsatz2 := 20000000 } = some false ∧
    grossbetrieb ⟨2026, 1, 1⟩ musterKoerperschaft = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with umsatz1 := 12500001, umsatz2 := 12500000 } = some false ∧
    grossbetrieb ⟨2026, 1, 1⟩ musterPflichtiger = some false ∧
    grossbetrieb ⟨2021, 1, 1⟩ { musterPflichtiger with multinational := true } = some true ∧
    grossbetrieb ⟨2020, 12, 31⟩ { musterPflichtiger with multinational := true } = none := by decide

theorem bao_grossbetrieb_merkmale :
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with multinational := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with nationalbank := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with beaufsichtigt := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with privatstiftung := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with stiftungOderFonds := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with gemeinnuetzigeBauvereinigung := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with gruppeMitGrossem := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with organschaftMitGrossem := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with begleitendeKontrolle := true } = some true ∧
    grossbetrieb ⟨2026, 1, 1⟩ { musterPflichtiger with mindestbesteuerung := true } = some true := by decide

/-! ## Welches Amt erhebt (§§ 60 bis 63) -/

/-- Die Aufgaben des Zollamts Österreich (§ 63 Abs 1). `andere`/`bmf`: soweit eine andere Behörde bzw. der Bundesminister zuständig
    ist, gilt die Z nicht. -/
inductive ZollAufgabe where
  /-- Z 1: Zollrecht. -/
  | zollrecht
  /-- Z 2: Gemeinsame Marktordnung. -/
  | marktordnung (andereBehoerdeZustaendig : Bool)
  /-- Z 3: Verbrauchsteuern. -/
  | verbrauchsteuern
  /-- Z 4: Einfuhrumsatzsteuer nach § 26 Abs 3 UStG. -/
  | einfuhrumsatzsteuer
  /-- Z 5: Barmittelkontrolle. -/
  | barmittel
  /-- Z 6: Kraftfahrzeugsteuer für ausländische Fahrzeuge im grenzüberschreitenden Verkehr. -/
  | kfzGrenzverkehr
  /-- Z 7: §§ 2a und 7 TNRSG. -/
  | tnrsg (bmfZustaendig : Bool)
  /-- Z 8: Tabakmonopolgesetz. -/
  | tabakmonopol (bmfZustaendig : Bool)
  /-- Z 9: Altlastenbeitrag. -/
  | altlasten
  /-- Z 10: NEHG 2022 in der Fixpreisphase. -/
  | emissionszertifikate (inFixpreisphase : Bool)
  /-- Z 11: CO2-Grenzausgleich. -/
  | co2Grenzausgleich
  /-- Z 12 (ab 2027): Aufgaben nach § 49 Abs 2 EZG 2011. -/
  | emissionszertifikategesetz
  deriving DecidableEq, Repr

/-- Die Abgabe oder Aufgabe, um die es geht (§§ 60 bis 63). -/
inductive Aufgabe where
  /-- Eine Bundesabgabe oder Aufgabe, die in keiner der Listen steht (etwa Einkommen-, Körperschaft- oder Umsatzsteuer). -/
  | allgemein
  /-- § 60 Abs 2 Z 1: Vorsteuererstattung im Ausland für inländische Unternehmer. -/
  | vorsteuererstattungInlaender
  /-- Z 2: Umsatzsteuer ausländischer Unternehmer ohne Betriebsstätte und Grundbesitznutzung im Inland. -/
  | umsatzsteuerAuslaender
  /-- Z 3: Rückerstattung der Kühlgeräteentsorgungsbeiträge. -/
  | kuehlgeraete
  /-- Z 4: Kraftfahrzeugsteuer bei widerrechtlicher Verwendung. -/
  | kfzWiderrechtlich
  /-- Z 5: Anzeige nach § 120 Abs 1 oder Antrag auf UID-Nummer. -/
  | anzeigeOderUid (nochKeineSteuernummer : Bool)
  /-- Z 6: Lohnsteuer von Arbeitgebern ohne Betriebsstätte im Inland. -/
  | lohnsteuerOhneBetriebsstaette
  /-- § 61 Abs 2 Z 2: Gebühren nach dem Gebührengesetz. -/
  | gebuehren
  /-- Z 3: Konsulargebühren. -/
  | konsulargebuehren
  /-- Z 4: Gerichts- und Justizverwaltungsgebühren. -/
  | gerichtsgebuehren
  /-- Z 5: Grunderwerbsteuer. -/
  | grunderwerbsteuer
  /-- Z 6: Abgabe von land- und forstwirtschaftlichen Betrieben. -/
  | abgabeLandForst
  /-- Z 7: Bodenwertabgabe. -/
  | bodenwertabgabe
  /-- Z 8: Versicherungssteuer. -/
  | versicherungssteuer
  /-- Z 9: Feuerschutzsteuer. -/
  | feuerschutzsteuer
  /-- Z 10: Flugabgabe. -/
  | flugabgabe
  /-- Z 11: Finanzierungsbeitrag nach § 1 Abs 4 GSpG. -/
  | finanzierungsbeitragGSpG
  /-- Z 12: Konzessionsabgabe. -/
  | konzessionsabgabe
  /-- Z 13: Spielbankenabgabe. -/
  | spielbankenabgabe
  /-- Z 14: Glücksspielabgaben. -/
  | gluecksspielabgaben
  /-- Z 15: Gebühren nach § 59a GSpG. -/
  | gebuehrenGSpG
  /-- § 61 Abs 3 Z 1: Abzugsteuern samt Vorschreibung der KESt nach § 95 Abs 4 EStG. -/
  | abzugsteuern
  /-- Z 2: Kontrolle nach § 18a UStG. -/
  | kontrolleAufzeichnungen18a
  /-- § 61 Abs 4 Z 1: völkerrechtliche Rückzahlung. -/
  | voelkerrechtlicheRueckzahlung
  /-- Z 2: Rückzahlung oder Erstattung der KESt oder Abzugsteuer in den genannten Fällen. -/
  | kestRueckzahlung
  /-- Z 3: Körperschaftsteuer an ausländische Pensionskassen. -/
  | koestPensionskassenAusland
  /-- Z 4: Mittelstandsfinanzierungsgesellschaften. -/
  | mittelstandsfinanzierung
  /-- Z 5: pauschale Erstattung nach §§ 108, 108a, 108g EStG. -/
  | pauschaleErstattung
  /-- Z 7: Verständigungs- oder Schiedsverfahren; `vomPflichtigenAngeregt`; `ausgenommeneSchiedsaufgabe`: Ernennung der
      Schiedsrichter, Einsetzung, Verträge, Kosten, allgemeine Geschäftsordnung. -/
  | verstaendigungOderSchieds (vomPflichtigenAngeregt ausgenommeneSchiedsaufgabe : Bool)
  /-- Aufgabe des Zollamts. -/
  | zoll (z : ZollAufgabe)
  deriving DecidableEq, Repr

/-- § 63 Abs 1: Ist es eine Aufgabe, die das Zollamt nach Z 1 bis 12 hat? Eine Z mit ‚soweit nicht‘ oder Zeitraum gilt nur ohne
    die Einschränkung. Ab 2027 gilt Z 10 ohne die Fixpreisphase und gibt es Z 12.
    @key p63/abs1/satz1, p63/abs1/z1, p63/abs1/z2, p63/abs1/z3, p63/abs1/z4, p63/abs1/z5, p63/abs1/z6, p63/abs1/z7, p63/abs1/z8, p63/abs1/z9,
    @key p63/abs1/z10, p63/abs1/z11 -/
def zollamtAufgabe (tag : Datum) : ZollAufgabe → Bool
  | .marktordnung andere => !andere
  | .tnrsg bmf | .tabakmonopol bmf => !bmf
  | .emissionszertifikate fix => fix || !Datum.lt tag ⟨2027, 1, 1⟩
  | .emissionszertifikategesetz => !Datum.lt tag ⟨2027, 1, 1⟩
  | _ => true

/-- § 63 Abs 2: Jungholz und Mittelberg gehören nicht zum Zollamt Österreich, außer beim Altlastenbeitrag und ab 2027 auch
    beim CO2-Grenzausgleichssystem.
    @key p63/abs2 -/
def imZollgebiet (tag : Datum) (jungholzOderMittelberg : Bool) (z : ZollAufgabe) : Bool :=
  !jungholzOderMittelberg || z = .altlasten || (z = .co2Grenzausgleich && !Datum.lt tag ⟨2027, 1, 1⟩)

/-- § 61 Abs 1 Z 5 bis 8 (für § 60 Abs 2 Z 5). -/
def istZiffer5Bis8 (p : Pflichtiger) : Bool :=
  p.beaufsichtigt || p.privatstiftung || p.stiftungOderFonds || p.gemeinnuetzigeBauvereinigung

/-- § 60, § 61 Abs 2 bis 4 und § 63: Welches Amt ist zuständig? `none`: die Bestimmungen nennen keines (Jungholz und Mittelberg bei
    Zollaufgaben, eine Zollziffer mit ‚soweit nicht‘, die Schiedsaufgaben, die § 61 Abs 4 Z 7 ausnimmt, oder ein nicht angeregtes
    Verständigungsverfahren) oder der Tag liegt vor dem 1. Jänner 2021.
    @key p60/abs1/satz1, p60/abs2/satz1, p60/abs2/z5/satz1, p60/abs2/z5/s1, p61/abs2/satz1, p61/abs2/satz2,
    @key p61/abs2/s1, p61/abs3/satz1, p61/abs4/satz1, p61/abs4/z7/satz1, p61/abs4/z7/s1,
    @key p60/abs1/z1, p60/abs1/z2, p60/abs2/z1, p60/abs2/z1/lita, p60/abs2/z1/litb, p60/abs2/z1/litc, p60/abs2/z1/s1, p60/abs2/z2,
    @key p60/abs2/z3, p60/abs2/z4, p60/abs2/z5, p60/abs2/z5/lita, p60/abs2/z5/litb, p60/abs2/z6, p61/abs2, p61/abs2/z1,
    @key p61/abs2/z2, p61/abs2/z3, p61/abs2/z4, p61/abs2/z5, p61/abs2/z6, p61/abs2/z7, p61/abs2/z8, p61/abs2/z9, p61/abs2/z10,
    @key p61/abs2/z11, p61/abs2/z12, p61/abs2/z13, p61/abs2/z14, p61/abs2/z15, p61/abs3, p61/abs3/z1, p61/abs3/z2, p61/abs4,
    @key p61/abs4/z1, p61/abs4/z2, p61/abs4/z3, p61/abs4/z4, p61/abs4/z5, p61/abs4/z7, p61/abs4/z7/lita, p61/abs4/z7/litb,
    @key p60/abs1 -/
def amt (tag : Datum) (p : Pflichtiger) (jungholzOderMittelberg : Bool) (a : Aufgabe) : Option Einrichtung :=
  if Datum.lt tag ⟨2021, 1, 1⟩ then none
  else
    let nachGroesse : Option Einrichtung :=
      (grossbetrieb tag p).map fun g => if g then .finanzamtGrossbetriebe else .finanzamtOesterreich
    match a with
    | .zoll z => if zollamtAufgabe tag z && imZollgebiet tag jungholzOderMittelberg z then some .zollamt else none
    | .allgemein | .abzugsteuern | .kontrolleAufzeichnungen18a => nachGroesse
    | .anzeigeOderUid keine => if keine && istZiffer5Bis8 p then some .finanzamtOesterreich else nachGroesse
    | .voelkerrechtlicheRueckzahlung | .kestRueckzahlung | .koestPensionskassenAusland | .mittelstandsfinanzierung
    | .pauschaleErstattung => some .finanzamtGrossbetriebe
    | .verstaendigungOderSchieds angeregt ausgenommen =>
      if angeregt && !ausgenommen then some .finanzamtGrossbetriebe else none
    | .vorsteuererstattungInlaender | .umsatzsteuerAuslaender | .kuehlgeraete | .kfzWiderrechtlich
    | .lohnsteuerOhneBetriebsstaette | .gebuehren | .konsulargebuehren | .gerichtsgebuehren | .grunderwerbsteuer
    | .abgabeLandForst | .bodenwertabgabe | .versicherungssteuer | .feuerschutzsteuer | .flugabgabe | .finanzierungsbeitragGSpG
    | .konzessionsabgabe | .spielbankenabgabe | .gluecksspielabgaben | .gebuehrenGSpG => some .finanzamtOesterreich

/-- Beispiel: ein großer Betrieb. -/
def musterGrossbetrieb : Pflichtiger := { musterPflichtiger with umsatz1 := 20000000, umsatz2 := 20000000 }

/-- Grunderwerbsteuer, Gebühren und Versicherungssteuer gehören ab 2021 immer zum Finanzamt Österreich. -/
theorem bao_grunderwerbsteuer_immer_faoe (tag : Datum) (p : Pflichtiger) (j : Bool) (a : Aufgabe)
    (h : Datum.lt tag ⟨2021, 1, 1⟩ = false)
    (ha : a = .grunderwerbsteuer ∨ a = .gebuehren ∨ a = .versicherungssteuer) :
    amt tag p j a = some .finanzamtOesterreich := by
  rcases ha with rfl | rfl | rfl <;> simp [amt, h]

theorem bao_amt_beispiele :
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .allgemein = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false .allgemein = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .umsatzsteuerAuslaender = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false .abzugsteuern = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false .voelkerrechtlicheRueckzahlung = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ { musterPflichtiger with privatstiftung := true } false (.anzeigeOderUid true) = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ { musterPflichtiger with privatstiftung := true } false (.anzeigeOderUid false) = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ { musterPflichtiger with stiftungOderFonds := true } false (.anzeigeOderUid true) = some .finanzamtOesterreich ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.verstaendigungOderSchieds true false) = some .finanzamtGrossbetriebe ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.verstaendigungOderSchieds true true) = none ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.verstaendigungOderSchieds false false) = none ∧
    amt ⟨2026, 3, 1⟩ { musterPflichtiger with multinational := true } false .allgemein = some .finanzamtGrossbetriebe ∧
    amt ⟨2020, 12, 31⟩ musterPflichtiger false .allgemein = none := by decide

theorem bao_zollamt :
    amt ⟨2026, 3, 1⟩ musterGrossbetrieb false (.zoll .zollrecht) = some .zollamt ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger true (.zoll .zollrecht) = none ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger true (.zoll .altlasten) = some .zollamt ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.zoll (.marktordnung true)) = none ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.zoll (.marktordnung false)) = some .zollamt ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.zoll (.tnrsg true)) = none ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.zoll (.tabakmonopol false)) = some .zollamt ∧
    amt ⟨2026, 3, 1⟩ musterPflichtiger false (.zoll (.emissionszertifikate false)) = none ∧
    zollamtAufgabe ⟨2026, 3, 1⟩ .co2Grenzausgleich = true ∧ imZollgebiet ⟨2026, 3, 1⟩ false .zollrecht = true ∧
    imZollgebiet ⟨2026, 3, 1⟩ true .zollrecht = false ∧ imZollgebiet ⟨2026, 3, 1⟩ true .altlasten = true ∧
    imZollgebiet ⟨2026, 12, 31⟩ true .co2Grenzausgleich = false ∧ imZollgebiet ⟨2027, 1, 1⟩ true .co2Grenzausgleich = true ∧
    zollamtAufgabe ⟨2026, 12, 31⟩ (.emissionszertifikate false) = false ∧
    zollamtAufgabe ⟨2027, 1, 1⟩ (.emissionszertifikate false) = true ∧
    zollamtAufgabe ⟨2026, 12, 31⟩ .emissionszertifikategesetz = false ∧
    zollamtAufgabe ⟨2027, 1, 1⟩ .emissionszertifikategesetz = true ∧
    amt ⟨2027, 1, 1⟩ musterPflichtiger true (.zoll .co2Grenzausgleich) = some .zollamt := by decide

/-- § 61 Abs 7: Änderungen in der Liste der Bauvereinigungen sind innerhalb einer Woche zu übermitteln. Ist die Übermittlung
    rechtzeitig?
    @key p61/abs7 -/
def bauvereinigungsMeldungRechtzeitig (k : Kalender) (aenderung uebermittlung : Datum) : Bool :=
  decide (uebermittlung.toTag ≤ fristEnde k (.wochen 1) aenderung)

theorem bao_bauvereinigung_woche :
    bauvereinigungsMeldungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = true ∧
    bauvereinigungsMeldungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = false := by decide

end AustrianLawLean.BAO.Zustaendigkeit49
