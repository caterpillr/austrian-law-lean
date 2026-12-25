import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.UGB.UeberwachungUebermittlungspflicht
import AustrianLawLean.AktG.Inkrafttreten262

/-!
# Aktiengesellschaft: Übermittlung an das zentrale europäische Zugangsportal (§§ 78f bis 78h AktG)

Das Modul prüft, ob eine börsennotierte Aktiengesellschaft bestimmte Unterlagen zugleich mit ihrer Veröffentlichung an die Sammelstelle für das
zentrale europäische Zugangsportal (ESAP, ein öffentliches Sammelportal der EU für Finanzangaben) übermitteln muss, was der Übermittlung fehlt und wie
das Firmenbuchgericht sie durchsetzt. Die Pflicht gilt erst für Angaben, die nach dem 9. Jänner 2030 zu veröffentlichen sind (§ 262 Abs 49); davor
antwortet das Modul nicht. Die Durchsetzung ist wie bei § 281c UGB gebaut (`UGB.UeberwachungUebermittlungspflicht`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 78f (`NOR40279675`), § 78g (`NOR40279676`), § 78h (`NOR40279677`), § 262 (`NOR40279674`).

Zitate:
* **§ 78f AktG:**
  * § 78f Abs 1 Satz 1: „Der Vorstand einer börsenotierten Gesellschaft hat folgende Unterlagen gleichzeitig mit ihrer Veröffentlichung auf der Internetseite der Gesellschaft der Sammelstelle (§ 78g) zu übermitteln, um diese Informationen im zentralen europäischen Zugangsportal (European Single Access Point, ESAP) zugänglich zu machen:“
  * § 78f Abs 1 Z 1: „die Vergütungspolitik (§§ 78a und 78b),“
  * § 78f Abs 1 Z 2: „den Vergütungsbericht (§§ 78c bis 78e),“
  * § 78f Abs 1 Z 3: „die Bekanntmachung von Geschäften mit nahestehenden Unternehmen und Personen (§ 95a Abs. 5 und 8) sowie“
  * § 78f Abs 1 Z 4: „die Bekanntmachung der in der Hauptversammlung gefassten Beschlüsse und des Abstimmungsergebnisses (§ 128 Abs. 2).“
  * § 78f Abs 1 Schlussteil Satz 1: „Die Übermittlung an die Sammelstelle hat durch Einreichung der Informationen bei dem für die Gesellschaft zuständigen Firmenbuchgericht zu erfolgen.“
  * § 78f Abs 1 Schlussteil Satz 2: „Die Informationen sind nicht in die Urkundensammlung aufzunehmen.“
  * § 78f Abs 2: „Informationen sind in einem datenextrahierbaren Format im Sinne von Art. 2 Abs. 3 der Verordnung (EU) 2023/2859 zur Einrichtung eines zentralen europäischen Zugangsportals für den zentralisierten Zugriff auf öffentlich verfügbare, für Finanzdienstleistungen, Kapitalmärkte und Nachhaltigkeit relevante Informationen, ABl. Nr. L 2023/2859 vom 20. 12. 2023 (ESAP-Verordnung), oder, sofern nach Unionsrecht oder nationalem Recht vorgeschrieben, in einem maschinenlesbaren Format gemäß Art. 2 Abs. 4 der ESAP-Verordnung zu übermitteln.“
  * § 78f Abs 3 Satz 1: „Die Übermittlung hat folgende Metadaten zu enthalten:“
  * § 78f Abs 3 Z 1: „alle Namen der Gesellschaft, auf die sich die Informationen beziehen,“
  * § 78f Abs 3 Z 2: „die Rechtsträgerkennung der Gesellschaft gemäß Art. 7 Abs. 4 lit. b der ESAP-Verordnung,“
  * § 78f Abs 3 Z 3: „die Größenklasse der Gesellschaft gemäß Art. 7 Abs. 4 lit. d der ESAP-Verordnung,“
  * § 78f Abs 3 Z 4: „den Wirtschaftszweig bzw. die Wirtschaftszweige der wirtschaftlichen Tätigkeiten der Gesellschaft gemäß Art. 7 Abs. 4 lit. e der ESAP-Verordnung,“
  * § 78f Abs 3 Z 5: „die Art der Informationen gemäß der Einstufung in Art. 7 Abs. 4 lit. c der ESAP-Verordnung sowie“
  * § 78f Abs 3 Z 6: „die Angabe, ob die Informationen personenbezogene Daten enthalten.“
  * § 78f Abs 3 Schlussteil: „Für die Zwecke von Z 2 sind die Unternehmen verpflichtet, sich eine Rechtsträgerkennung ausstellen zu lassen.“
  * § 78f Abs 4: „Die Bundesministerin für Justiz kann durch Verordnung nähere Vorgaben zu Art und Form der Übermittlung festlegen, insbesondere die zu verwendenden Dateiformate, anzugebende Metadaten sowie Vorgaben zur Identifizierung und Authentifizierung.“
* **§ 78g AktG:**
  * § 78g Abs 1 Satz 1: „Sammelstelle für die Zugänglichmachung der Informationen nach § 78f über das ESAP ist die Bundesministerin für Justiz, die sich dazu der Bundesrechenzentrum GmbH als Auftragsverarbeiter zu bedienen hat (§ 89f GOG).“
  * § 78g Abs 1 Satz 2: „Für den Zeitpunkt der Übermittlung gilt § 89d Abs. 1 GOG sinngemäß.“
  * § 78g Abs 1 Satz 3: „Für die Frage der Verantwortung für eine Datenverfremdung gilt § 89e GOG sinngemäß.“
  * § 78g Abs 2: „Die Bundesministerin für Justiz ist auch Sammelstelle für andere Informationen nach der Richtlinie 2007/36/EG über die Ausübung bestimmter Rechte von Aktionären in börsennotierten Gesellschaften, ABl. Nr. L 184 vom 14.7.2007 S. 17, die Gesellschaften mit Sitz in Österreich freiwillig über das ESAP zugänglich machen.“
* **§ 78h AktG:**
  * § 78h Abs 1: „Das für die Gesellschaft zuständige Firmenbuchgericht hat die Einhaltung der Übermittlungspflicht nach § 78f zu überwachen und die Übermittlung gegebenenfalls nach § 24 FBG zu erzwingen.“
  * § 78h Abs 2 Satz 1: „Soweit Unterlagen nicht den Vorschriften des § 78f Abs. 2 und 3 sowie allfälliger delegierter Rechtsakte oder Verordnungen nach § 78f Abs. 4 entsprechen, ist der Vorstand aufzufordern, die Unterlagen den Vorschriften entsprechend binnen vier Wochen nach Zustellung der Aufforderung zu übermitteln.“
  * § 78h Abs 2 Satz 2: „Wenn die Frist verstrichen ist, ohne dass die Unterlagen den Vorschriften entsprechend übermittelt wurden, hat das Firmenbuchgericht nach § 24 FBG vorzugehen, bis die Unterlagen vorschriftsgemäß übermittelt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, ‚AktG § 78f‘ null Treffer; §§ 78g und 78h nicht abgefragt (neue Bestimmungen vom Juli 2026).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* In Kraft seit dem 30. Juli 2026, anzuwenden erst auf Angaben, die nach dem 9. Jänner 2030 zu veröffentlichen sind (§ 262 Abs 49); für heutige Veröffentlichungen gibt jede Funktion deshalb `none`.

## Befunde

* **Erst ab 2030 (`anwendung78f_beispiele`):** Die neue Pflicht steht schon im Gesetz, greift aber erst für Veröffentlichungen nach dem 9. Jänner 2030.
* **Welche Unterlagen (`unterlagen78f_beispiele`):** Vergütungspolitik, Vergütungsbericht, Bekanntmachung von Geschäften mit Nahestehenden und die Beschlüsse der Hauptversammlung samt Abstimmungsergebnis.
* **Wie (`maengel78f_beispiele`):** Gleichzeitig mit der Veröffentlichung, beim Firmenbuchgericht, in einem datenextrahierbaren Format, mit den Angaben zur Gesellschaft (Namen, Rechtsträgerkennung, Größenklasse, Wirtschaftszweig, Art der Information, personenbezogene Daten ja oder nein).
* **Durchsetzung (`aufforderung78h_nur_format_und_metadaten`):** Nur wenn Format, Metadaten oder die näheren Vorgaben nicht passen, fordert das Gericht auf; verspätet oder am falschen Ort allein genügt dafür nicht. Nach vier Wochen ab Zustellung folgt das Vorgehen nach § 24 FBG.

**Annahmen:** (1) Die Fristberechnung der vier Wochen folgt `UGB.UeberwachungUebermittlungspflicht` (gleicher Aufbau: ‚binnen vier Wochen nach Zustellung der Aufforderung‘); die Zwangsstrafe selbst richtet sich nach § 24 FBG.

## Nicht modelliert

* @nicht-modelliert p78f/abs4: Verordnungsermächtigung; ohne eigene Rechtsfolge.
* @nicht-modelliert p78g/abs1/satz1: Zuständigkeit der Sammelstelle (Bundesministerin für Justiz, Bundesrechenzentrum); Organisation.
* @nicht-modelliert p78g/abs1/satz2: Verweis auf § 89d Abs 1 GOG (Zeitpunkt der Übermittlung).
* @nicht-modelliert p78g/abs1/satz3: Verweis auf § 89e GOG (Verantwortung für Datenverfremdung).
* @nicht-modelliert p78g/abs2: Freiwillige Angaben nach der Richtlinie 2007/36/EG; ohne Pflicht.
* Die Zwangsstrafen nach § 24 FBG selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78f, 78g, 78h AktG | `anwendung78f_beispiele`, `unterlagen78f_beispiele`, `aufforderung78h_beispiele`

namespace AustrianLawLean.AktG.ZugangsportalVorstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.UGB.UeberwachungUebermittlungspflicht (aufzufordern aufforderungsfristEnde nachAufforderungRechtzeitig
  zwangsstrafverfahrenNachAufforderung)

/-- Anwendbar nur auf Informationen, die nach dem 9. Jänner 2030 zu veröffentlichen sind (§ 262 Abs 49). -/
def anwendbar78f (veroeffentlichung : Datum) : Bool := decide (Inkrafttreten262.anwendbarNach262 .abs49 veroeffentlichung = .besteht)

/-- Die Antwort gilt nur bei anwendbarer Veröffentlichung. -/
def giltAn {α : Type} (veroeffentlichung : Datum) (x : α) : Option α := if anwendbar78f veroeffentlichung then some x else none

/-- Art der Unterlage. -/
inductive Unterlage78f where
  /-- Vergütungspolitik (§§ 78a, 78b). -/
  | verguetungspolitik
  /-- Vergütungsbericht (§§ 78c bis 78e). -/
  | verguetungsbericht
  /-- Bekanntmachung von Geschäften mit Nahestehenden (§ 95a Abs 5 und 8). -/
  | nahestehende
  /-- Beschlüsse der Hauptversammlung und Abstimmungsergebnis (§ 128 Abs 2). -/
  | hauptversammlungsbeschluesse
  /-- Andere Unterlage. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 78f Abs 1:** Ist die Unterlage an die Sammelstelle zu übermitteln? Nur bei börsennotierten Gesellschaften für die vier genannten Arten.
    * @key p78f/abs1/satz1
    * @key p78f/abs1/z1
    * @key p78f/abs1/z2
    * @key p78f/abs1/z3
    * @key p78f/abs1/z4 -/
def uebermittlungspflicht78f (veroeffentlichung : Datum) (boersennotiert : Bool) (u : Unterlage78f) : Option Ausgang :=
  giltAn veroeffentlichung (if boersennotiert && (u != .andere) then .besteht else .nichtGeregelt)

/-- Was an einer Übermittlung fehlen kann. -/
inductive Mangel78f where
  /-- Nicht gleichzeitig mit der Veröffentlichung auf der Internetseite. -/
  | nichtGleichzeitig
  /-- Nicht beim zuständigen Firmenbuchgericht eingereicht. -/
  | falscheStelle
  /-- Nicht im datenextrahierbaren (oder vorgeschriebenen maschinenlesbaren) Format. -/
  | format
  /-- Namen der Gesellschaft fehlen. -/
  | namen
  /-- Rechtsträgerkennung fehlt. -/
  | rechtstraegerkennung
  /-- Größenklasse fehlt. -/
  | groessenklasse
  /-- Wirtschaftszweig fehlt. -/
  | wirtschaftszweig
  /-- Art der Information fehlt. -/
  | artDerInformation
  /-- Angabe zu personenbezogenen Daten fehlt. -/
  | angabePersonenbezug
  /-- Vorgaben delegierter Rechtsakte oder einer Verordnung nach § 78f Abs 4 sind nicht eingehalten. -/
  | vorgaben
  deriving DecidableEq, Repr

/-- Eine Übermittlung. -/
structure Uebermittlung78f where
  gleichzeitig : Bool
  beimFirmenbuchgericht : Bool
  datenextrahierbar : Bool
  /-- Ein maschinenlesbares Format ist nach Unions- oder nationalem Recht vorgeschrieben. -/
  maschinenlesbarVorgeschrieben : Bool
  maschinenlesbar : Bool
  namen : Bool
  rechtstraegerkennung : Bool
  groessenklasse : Bool
  wirtschaftszweig : Bool
  artDerInformation : Bool
  angabePersonenbezug : Bool
  /-- Den delegierten Rechtsakten und Verordnungen nach § 78f Abs 4 entsprochen (§ 78h Abs 2 Satz 1). -/
  entsprichtVorgaben : Bool
  deriving DecidableEq, Repr

/-- Erfüllt das Format § 78f Abs 2? Datenextrahierbar, oder, wenn vorgeschrieben, maschinenlesbar. -/
def formatErfuellt78f (u : Uebermittlung78f) : Bool :=
  if u.maschinenlesbarVorgeschrieben then u.maschinenlesbar else u.datenextrahierbar

/-- **§ 78f Abs 1 Schlussteil, Abs 2 und 3:** Fehlendes an der Übermittlung (die Rechtsträgerkennung muss man sich ausstellen lassen).
    * @key p78f/abs1/s1/satz1
    * @key p78f/abs2
    * @key p78f/abs3/satz1
    * @key p78f/abs3/z1
    * @key p78f/abs3/z2
    * @key p78f/abs3/z3
    * @key p78f/abs3/z4
    * @key p78f/abs3/z5
    * @key p78f/abs3/z6
    * @key p78f/abs3/s1 -/
def maengel78f (veroeffentlichung : Datum) (u : Uebermittlung78f) : Option (List Mangel78f) :=
  giltAn veroeffentlichung
    ((if u.gleichzeitig then [] else [.nichtGleichzeitig])
     ++ (if u.beimFirmenbuchgericht then [] else [.falscheStelle])
     ++ (if formatErfuellt78f u then [] else [.format])
     ++ (if u.namen then [] else [.namen])
     ++ (if u.rechtstraegerkennung then [] else [.rechtstraegerkennung])
     ++ (if u.groessenklasse then [] else [.groessenklasse])
     ++ (if u.wirtschaftszweig then [] else [.wirtschaftszweig])
     ++ (if u.artDerInformation then [] else [.artDerInformation])
     ++ (if u.angabePersonenbezug then [] else [.angabePersonenbezug])
     ++ (if u.entsprichtVorgaben then [] else [.vorgaben]))

/-- Gehört der Mangel zu den in § 78h Abs 2 Satz 1 genannten Vorschriften (§ 78f Abs 2 und 3, delegierte Rechtsakte und Verordnungen nach Abs 4)?
    Gleichzeitigkeit und Einreichungsstelle stehen in § 78f Abs 1 und gehören nicht dazu. -/
def aufforderungsgrund78h : Mangel78f → Bool
  | .nichtGleichzeitig | .falscheStelle => false
  | _ => true

/-- **§ 78f Abs 1 Schlussteil Satz 2:** Die Informationen kommen nicht in die Urkundensammlung.
    * @key p78f/abs1/s1/satz2 -/
def inUrkundensammlung78f (veroeffentlichung : Datum) : Option Bool := giltAn veroeffentlichung false

/-- **§ 78h Abs 1 und Abs 2 Satz 1:** Entsprechen die Unterlagen nicht § 78f Abs 2 und 3 samt delegierten Rechtsakten und Verordnungen nach Abs 4, ist
    der Vorstand aufzufordern (Bauart wie § 281c UGB). Mängel nach Abs 1 lösen die Aufforderung nicht aus.
    * @key p78h/abs1
    * @key p78h/abs2/satz1 -/
def aufzufordern78h (veroeffentlichung : Datum) (u : Uebermittlung78f) : Option Bool :=
  (maengel78f veroeffentlichung u).map (fun l => aufzufordern (l.filter aufforderungsgrund78h).isEmpty)

/-- **§ 78h Abs 2 Satz 1:** Ende der Frist von vier Wochen nach Zustellung der Aufforderung.
    * @key p78h/abs2/satz1 -/
def fristEnde78h (veroeffentlichung zustellung : Datum) : Option Datum :=
  giltAn veroeffentlichung (aufforderungsfristEnde zustellung)

/-- **§ 78h Abs 2 Satz 2:** Ist die Frist am Tag `heute` verstrichen, ohne dass vorschriftsgemäß übermittelt wurde, geht das Gericht nach § 24 FBG vor.
    * @key p78h/abs2/satz2 -/
def zwangsverfahren78h (veroeffentlichung zustellung heute : Datum) (vorschriftsgemaessUebermittelt : Bool) : Option Wertung :=
  giltAn veroeffentlichung (zwangsstrafverfahrenNachAufforderung zustellung heute vorschriftsgemaessUebermittelt)

/-! ## Sätze und Beispiele -/

/-- Heute gilt das Modul noch nicht; ab dem 10. Jänner 2030 schon. -/
theorem anwendung78f_beispiele :
    uebermittlungspflicht78f ⟨2026, 12, 24⟩ true .verguetungspolitik = none ∧
    uebermittlungspflicht78f ⟨2030, 1, 9⟩ true .verguetungspolitik = none ∧
    uebermittlungspflicht78f ⟨2030, 1, 10⟩ true .verguetungspolitik = some .besteht := by decide

/-- Die vier Unterlagen, nur bei Börsennotierung. -/
theorem unterlagen78f_beispiele :
    uebermittlungspflicht78f ⟨2030, 3, 1⟩ true .verguetungsbericht = some .besteht ∧
    uebermittlungspflicht78f ⟨2030, 3, 1⟩ true .nahestehende = some .besteht ∧
    uebermittlungspflicht78f ⟨2030, 3, 1⟩ true .hauptversammlungsbeschluesse = some .besteht ∧
    uebermittlungspflicht78f ⟨2030, 3, 1⟩ true .andere = some .nichtGeregelt ∧
    uebermittlungspflicht78f ⟨2030, 3, 1⟩ false .verguetungsbericht = some .nichtGeregelt ∧
    inUrkundensammlung78f ⟨2030, 3, 1⟩ = some false := by decide

private def vollstaendig : Uebermittlung78f := ⟨true, true, true, false, false, true, true, true, true, true, true, true⟩

/-- Jede Angabe fehlt einmal; das Format richtet sich nach der Vorschrift. -/
theorem maengel78f_beispiele :
    maengel78f ⟨2030, 3, 1⟩ vollstaendig = some [] ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with gleichzeitig := false, beimFirmenbuchgericht := false } = some [.nichtGleichzeitig, .falscheStelle] ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with datenextrahierbar := false } = some [.format] ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with maschinenlesbarVorgeschrieben := true } = some [.format] ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with maschinenlesbarVorgeschrieben := true, maschinenlesbar := true, datenextrahierbar := false } = some [] ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with namen := false, rechtstraegerkennung := false, groessenklasse := false } =
      some [.namen, .rechtstraegerkennung, .groessenklasse] ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with wirtschaftszweig := false, artDerInformation := false, angabePersonenbezug := false } =
      some [.wirtschaftszweig, .artDerInformation, .angabePersonenbezug] := by decide

set_option maxRecDepth 40000 in
/-- Aufforderung nur bei Mangel; vier Wochen ab Zustellung; danach Zwang. -/
theorem aufforderung78h_beispiele :
    aufzufordern78h ⟨2030, 3, 1⟩ vollstaendig = some false ∧
    aufzufordern78h ⟨2030, 3, 1⟩ { vollstaendig with datenextrahierbar := false } = some true ∧
    fristEnde78h ⟨2030, 3, 1⟩ ⟨2030, 4, 1⟩ = some ⟨2030, 4, 29⟩ ∧
    zwangsverfahren78h ⟨2030, 3, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 4, 29⟩ false = some .nein ∧
    zwangsverfahren78h ⟨2030, 3, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 5, 30⟩ false = some .ja ∧
    zwangsverfahren78h ⟨2030, 3, 1⟩ ⟨2030, 4, 1⟩ ⟨2030, 5, 30⟩ true = some .nein := by decide

/-- Aufforderung nur für Format, Metadaten und Vorgaben: Ein Verstoß allein gegen § 78f Abs 1 (nicht gleichzeitig, falsche Stelle) löst sie nicht aus. -/
theorem aufforderung78h_nur_format_und_metadaten :
    aufzufordern78h ⟨2030, 3, 1⟩ { vollstaendig with gleichzeitig := false } = some false ∧
    aufzufordern78h ⟨2030, 3, 1⟩ { vollstaendig with beimFirmenbuchgericht := false } = some false ∧
    aufzufordern78h ⟨2030, 3, 1⟩ { vollstaendig with namen := false } = some true ∧
    aufzufordern78h ⟨2030, 3, 1⟩ { vollstaendig with entsprichtVorgaben := false } = some true ∧
    maengel78f ⟨2030, 3, 1⟩ { vollstaendig with entsprichtVorgaben := false } = some [.vorgaben] := by decide

end AustrianLawLean.AktG.ZugangsportalVorstand
