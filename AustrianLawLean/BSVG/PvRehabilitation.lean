import AustrianLawLean.GSVG.PvRehabilitation
import AustrianLawLean.BSVG.PvErwerbsunfaehigkeit
import AustrianLawLean.BSVG.PvAusgleichszulageBetrieb

/-!
# BSVG: Rehabilitation der Pensionsversicherung (§§ 150 bis 160)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 150 (`NOR40280107`), § 150a (`NOR40125280`), § 151 (`NOR40114630`), § 152 (`NOR40211483`), § 153
(`NOR40006250`), § 154 (`NOR40080835`), § 155 (`NOR40125282`), § 156 (`NOR40230077`), § 156a (`NOR40230079`), § 157
(`NOR40006254`), § 158 (`NOR40211480`), § 159 (`NOR40006256`), § 160 (`NOR40006257`). BGBl. I Nr. 146/2026 ändert keinen
dieser Paragraphen (nur § 24 Abs 6).

§ 150 Abs 1 Satz 2 (Alterspension) gilt seit dem Tag nach der Kundmachung des BGBl. I Nr. 62/2026 (§ 422 Abs 1); die
RIS-Fassung `NOR40280107` beginnt am 30. Juli 2026. Für frühere Tage ist die Frage nach der Alterspension offen.

Personenkreis: Versicherte und Pensionisten der Pensionsversicherung der Bauern und deren Angehörige; kein
Geburtsjahrgang.

**Vergleich mit dem GSVG:** §§ 150 bis 160 gleichen §§ 157 bis 168 GSVG bis auf Verweise, mit einem Unterschied beim
Übergangsgeld: § 156 Abs 1 Satz 2 BSVG lässt es bei medizinischen Maßnahmen erst ab der neunten Woche gebühren; das GSVG
kennt keine solche Wartezeit. Bei § 156 Abs 4 zählt Einkommen aus dem Betrieb nach § 140 Abs 5 und 6 BSVG. Gerechnetes ist
aus `GSVG.PvRehabilitation` importiert; die Anspruchsvoraussetzungen des § 122 kommen aus
`BSVG.PvErwerbsunfaehigkeit.rehaAnspruch`.

Zitate:
* **§ 150 Abs 1 BSVG:** „umfasst die Rehabilitation ausschließlich Maßnahmen der medizinischen Rehabilitation gemäß § 152
  Abs. 1 Z 1 und 1a BSVG.“
* **§ 150a Abs 1 BSVG:** „Der Versicherungsträger gewährt diese Maßnahmen – unbeschadet des § 122 – nach pflichtgemäßem
  Ermessen.“
* **§ 156 Abs 1 BSVG:** „Übergangsgeld für die Dauer der Gewährung von medizinischen Maßnahmen der Rehabilitation gebührt ab
  Beginn der neunten Woche ab Gewährung dieser Maßnahmen.“
* **§ 156 Abs 4 BSVG:** „Hinsichtlich der Ermittlung des Erwerbseinkommens aus einem land(forst)wirtschaftlichen Betrieb ist
  § 140 Abs. 5 und 6 entsprechend anzuwenden.“
* **§ 157 BSVG:** „besteht kein Anspruch auf eine Leistung aus dem Versicherungsfall der Erwerbsunfähigkeit.“
* **§ 159 BSVG:** „das Übergangsgeld und allfällige Zuschüsse und Zulagen zu versagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze je Paragraph): `BSVG §150` 1 Treffer, `§157` 1 Treffer (derselbe);
§§ 150a bis 156a und 158 bis 160 je 0 Treffer. Volltext, VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0086009** (`ECLI:AT:OGH0002:1987:RS0086009`): »Wird ein Versicherter nach Gewährung einer Rehabilitationsmaßnahme
  nach § 150 Abs 1 BSVG (hier: eines Darlehens) während der Laufzeit des Darlehens (auch bei Bedachtnahme auf die damit
  widmungsgemäß angeschafften Arbeitsgeräte) dauernd erwerbsunfähig, dann ist die Rehabilitation gescheitert. Ab diesem
  Zeitpunkt kann ein Anspruch aus dem Versicherungsfall der dauernden Erwerbsunfähigkeit bestehen.« (zur früheren Fassung;
  eingearbeitet in `pensionWaehrendReha`).

## Spannungen

### § 157 BSVG und die gescheiterte Rehabilitation
**Art:** Einschränkung (Rechtsprechung).
**Wortlaut:** Für die Dauer der Gewährung von Maßnahmen der Rehabilitation besteht kein Anspruch auf eine Leistung aus dem
Versicherungsfall der Erwerbsunfähigkeit.
**Rechtsprechung:** OGH RS0086009: ist die Rehabilitation gescheitert, kann ab da ein Anspruch bestehen, auch während ein
Darlehen läuft.
**Modell:** Bei gescheiterter oder ungeklärter Rehabilitation ist das Ergebnis offen, nicht nein.

**Wortlautfragen ohne eigenen Rechtssatz**
* § 156 Abs 1 Satz 2 spricht von der „neunten Woche ab Gewährung dieser Maßnahmen“; ob Unterbrechungen mitzählen, sagt er
  nicht.
* § 156 Abs 4 Satz 1 nennt Erwerbseinkommen „bzw.“ Geldleistungen nach dem AlVG oder eine Beihilfe; das Modell zieht alle
  ab, die es gibt.

## Befunde

* **Bei medizinischen Maßnahmen gibt es Übergangsgeld erst ab der neunten Woche (`bsvg_reha_uebergangsgeld_neunte_woche`).**
* **Ab Pensionsalter nur medizinische Rehabilitation, seit 30. Juli 2026 (`bsvg_reha_alterspension`).**
* **Berufliche Rehabilitation nach § 122 ist ein Anspruch, die übrige Ermessen (`bsvg_reha_anspruch_nach_122`).**

## Annahmen und Lesarten

* Neunte Woche: gezählt ab dem ersten Tag der Maßnahme; Tag 57 ist der erste Tag der neunten Woche. Zählweise als Annahme.
* Übergangsgeld für Personen, die eine Pension beziehen, ohne versichert zu sein: der Text nennt „dem Versicherten“; offen.
* Alterspensionisten: ob auch bei ihnen die Arbeitskraft gesunken sein muss, sagt Satz 2 nicht; gerechnet ohne diese
  Voraussetzung (wie beim ASVG und GSVG).
* Die Berechnungsgrundlage wird in Hundertstelcent gerechnet (keine Rundung); der Anpassungsfaktor ist in Tausendsteln.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die aus dem GSVG übernommenen Regeln tragen keine eigenen Mutanten.
Überlebende, alle gleichwertig: Vertauschungen in `angehoerigenReha` und `versagung` (Und-Verknüpfungen), in `angepasst`
(Produkt) und bei AlVG-Leistung und Beihilfe in `uebergangsgeld` (Summe) sowie dort der Anlass an der übernommenen
GSVG-Funktion (medizinisch und Ausbildung werden gleich gerechnet).

## Nicht modelliert

* @nicht-modelliert p150/abs1/satz3: Aufhebungsvermerk zu Abs 2.
* @nicht-modelliert p150/abs4: Kur und Gesundheitsvorsorge (§§ 100 und 161) zählen nicht zur Rehabilitation; ihre Leistungen haben eigene Regeln.
* @nicht-modelliert p152/abs1/z3/satz2: Aufhebungsvermerk zu Z 4.
* @nicht-modelliert p152/abs3: Grundsatzbestimmung zu den Beziehungen zu fondsfinanzierten Krankenanstalten; Folge regeln die Landesgesetze.
* @nicht-modelliert p153/abs1: Ziel der beruflichen Maßnahmen, ohne eigene Rechtsfolge.
* @nicht-modelliert p153/abs2/satz1: Einleitung einer Aufzählung mit ‚insbesondere‘, keine abschließende Liste.
* @nicht-modelliert p153/abs2/z1/satz2: Die Ausbildung dauert, solange das Ziel zu erwarten ist; Prognose ohne Zahl oder Frist.
* @nicht-modelliert p153/abs2/z2: Darlehen und Hilfsmaßnahmen nach Ermessen, ohne Höhe und Voraussetzungen.
* @nicht-modelliert p153/abs2/z3: Hilfe zur Arbeitssuche nach Ermessen, ohne Voraussetzungen.
* @nicht-modelliert p154/abs1: Auffangbegriff der sozialen Maßnahmen über die medizinischen und beruflichen hinaus, ohne eigene Grenze.
* @nicht-modelliert p154/abs2/satz1: Einleitung einer Aufzählung mit ‚insbesondere‘; Kann-Leistungen unter Bedachtnahme auf die wirtschaftlichen Verhältnisse.
* @nicht-modelliert p154/abs2/z1: Darlehen zur Adaptierung der Wohnung nach Ermessen, ohne Höhe.
* @nicht-modelliert p154/abs3: Zuschüsse an Einrichtungen für Versehrtensport, keine Leistung an die versicherte Person.
* @nicht-modelliert p154/abs4: Zuschüsse an Einrichtungen für Beschäftigung im Integrativen Betrieb, keine Leistung an die versicherte Person.
* @nicht-modelliert p155/t1/satz1: Informations- und Beratungspflicht des Trägers ohne eigene Rechtsfolge.
* @nicht-modelliert p155/t1/satz2: Mitwirkungspflicht; die Folge des Entziehens rechnet `versagung` nach § 159.
* @nicht-modelliert p158/abs1/satz2: Kostenersatz zwischen Versicherungsträgern.
* @nicht-modelliert p158/abs2/satz2: Kostenersatz an die durchführenden Einrichtungen.
* @nicht-modelliert p158/abs2/satz3: Pauschbeträge zur Abgeltung zwischen den Stellen.
* @nicht-modelliert p158/abs3: Pauschbeträge zur Abgeltung zwischen den Stellen.
* @nicht-modelliert p160/t1/satz1: Koordinierungspflicht des Trägers ohne Rechtsfolge für Versicherte.
* @nicht-modelliert p160/t1/satz2: Verweis auf § 307c ASVG zur Koordinierung zwischen den Stellen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 150 bis 160 BSVG (Rehabilitation: Anspruch, Angehörige, medizinisch, Übergangsgeld, Versagung), OGH RS0086009 | `bsvg_reha_uebergangsgeld_neunte_woche`, `bsvg_reha_alterspension`, `bsvg_reha_anspruch_nach_122`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvRehabilitation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.PensionRehabilitation300 (Massnahme Traeger)
open AustrianLawLean.GSVG.PvRehabilitation (Person Angehoerigkeit Medizinisch)

/-! ## §§ 150 und 150a: Aufgaben und Anspruch -/

/-- § 150 Abs 1 Satz 1 und 2: Gehört die Maßnahme zu den Aufgaben? Bei Versicherten und Erwerbsunfähigkeitspensionisten muss die
    Arbeitskraft infolge einer Beeinträchtigung gesunken sein; Alterspensionisten nur medizinische Maßnahmen nach § 152 Abs 1
    Z 1 und 1a.
    @key p150/abs1/satz1
    @key p150/abs1/satz2 -/
def aufgabenbereich (tag : Datum) (p : Person) (m : Massnahme) (arbeitskraftHerabgesunken : Wertung) : Wertung :=
  GSVG.PvRehabilitation.aufgabenbereich tag p m arbeitskraftHerabgesunken

theorem bsvg_reha_alterspension :
    aufgabenbereich ⟨2026, 7, 30⟩ .alterspension .klinik nein = ja ∧
    aufgabenbereich ⟨2027, 1, 1⟩ .alterspension .ambulant nein = ja ∧
    aufgabenbereich ⟨2027, 1, 1⟩ .alterspension .beruflich ja = nein ∧
    aufgabenbereich ⟨2026, 7, 29⟩ .alterspension .klinik ja = offen ∧
    aufgabenbereich ⟨2027, 1, 1⟩ .versichert .beruflich ja = ja ∧
    aufgabenbereich ⟨2027, 1, 1⟩ .erwerbsunfaehigkeitspension .klinik nein = nein := by decide

/-- § 150a Abs 1 mit § 122: Anspruch auf eine Maßnahme. Berufliche Maßnahmen für Versicherte sind ein Anspruch, wenn § 122
    erfüllt ist (`anspruch122`, aus `BSVG.PvErwerbsunfaehigkeit.rehaAnspruch`); sonst Ermessen (offen), außerhalb der Aufgaben
    ausgeschlossen.
    @key p150a/abs1/satz1
    @key p150a/abs1/satz2 -/
def anspruch (tag : Datum) (p : Person) (m : Massnahme) (arbeitskraftHerabgesunken anspruch122 : Wertung) : Wertung :=
  GSVG.PvRehabilitation.anspruch tag p m arbeitskraftHerabgesunken anspruch122

theorem bsvg_reha_anspruch_nach_122 :
    anspruch ⟨2027, 1, 1⟩ .versichert .beruflich ja
      (BSVG.PvErwerbsunfaehigkeit.rehaAnspruch ⟨2027, 1, 1⟩ true ja) = ja ∧
    anspruch ⟨2027, 1, 1⟩ .versichert .beruflich ja
      (BSVG.PvErwerbsunfaehigkeit.rehaAnspruch ⟨2027, 1, 1⟩ false ja) = offen ∧
    anspruch ⟨2027, 1, 1⟩ .versichert .klinik ja ja = offen ∧ anspruch ⟨2027, 1, 1⟩ .versichert .beruflich nein ja = nein ∧
    anspruch ⟨2027, 1, 1⟩ .alterspension .beruflich ja ja = nein := by decide +kernel

/-- § 150 Abs 3: Die Rehabilitation umfasst medizinische und berufliche Maßnahmen, soziale nur, soweit zu ihrer Ergänzung
    erforderlich.
    @key p150/abs3 -/
def rehaUmfasst (m : Massnahme) (zurErgaenzungErforderlich : Wertung) : Wertung :=
  GSVG.PvRehabilitation.rehaUmfasst m zurErgaenzungErforderlich

/-- § 150a Abs 2: Maßnahmen für Angehörige und behinderte Waisenpensionisten: nur Klinik (§ 152 Abs 1 Z 1) oder soziale
    Maßnahmen (§ 154), nur wenn sonst Auslagen entstünden, die die wirtschaftlichen Verhältnisse übersteigen.
    @key p150a/abs2 -/
def angehoerigenReha (m : Massnahme) (behinderung uebersteigtVerhaeltnisse : Wertung) : Wertung :=
  GSVG.PvRehabilitation.angehoerigenReha m behinderung uebersteigtVerhaeltnisse

theorem bsvg_reha_angehoerige :
    angehoerigenReha .klinik ja ja = offen ∧ angehoerigenReha .klinik ja nein = nein ∧
    angehoerigenReha .beruflich ja ja = nein ∧ angehoerigenReha .ambulant ja ja = nein ∧
    rehaUmfasst .sozial nein = nein ∧ rehaUmfasst .sozial ja = ja := by decide

/-! ## § 151: Angehörige -/

/-- § 151: Ehegatten und eingetragene Partner, Kinder im Sinne des § 78, und eine haushaltsführende Person nach mindestens zehn
    Monaten, wenn kein arbeitsfähiger Partner im Haushalt lebt; aus diesem Grund nur eine.
    @key p151/abs1
    @key p151/abs2/satz1
    @key p151/abs2/satz2 -/
def angehoeriger (a : Angehoerigkeit) : Wertung := GSVG.PvRehabilitation.angehoeriger a

theorem bsvg_reha_angehoeriger :
    angehoeriger .ehegatteOderPartner = ja ∧ angehoeriger (.kind offen) = offen ∧
    angehoeriger (.haushaltsfuehrend true 10 false false) = ja ∧ angehoeriger (.haushaltsfuehrend true 9 false false) = nein ∧
    angehoeriger (.haushaltsfuehrend true 11 true false) = nein ∧ angehoeriger (.haushaltsfuehrend true 11 false true) = nein := by
  decide

/-! ## § 152: medizinische Maßnahmen -/

/-- § 152 Abs 1: Gehört die Leistung zu den medizinischen Maßnahmen?
    @key p152/abs1/satz1
    @key p152/abs1/z1
    @key p152/abs1/z1a
    @key p152/abs1/z2
    @key p152/abs1/z3/satz1 -/
def medizinischUmfasst (m : Medizinisch) : Wertung := GSVG.PvRehabilitation.medizinischUmfasst m

/-- § 152 Abs 1 Schlussteil: Reise- und Transportkosten können nach der Satzung übernommen werden.
    @key p152/abs1/s1 -/
def reisekosten (beiZ1bis3OderAnpassung : Bool) : Wertung := GSVG.PvRehabilitation.reisekosten beiZ1bis3OderAnpassung

/-- § 152 Abs 2 Satz 1: Der Pensionsversicherungsträger gewährt, soweit nicht eine Krankenversicherung gewährt.
    @key p152/abs2/satz1 -/
def zustaendig (ausKrankenversicherung : Bool) : Traeger := GSVG.PvRehabilitation.zustaendig ausKrankenversicherung

/-- § 152 Abs 2 Satz 2 bis 4: Ab dem angezeigten Tag der Übernahme kein Anspruch mehr gegen die andere Krankenversicherung.
    @key p152/abs2/satz2
    @key p152/abs2/satz3
    @key p152/abs2/satz4 -/
def anspruchGegenKrankenkasse (uebernahmeAb : Option Datum) (tag : Datum) : Wertung :=
  GSVG.PvRehabilitation.anspruchGegenKrankenkasse uebernahmeAb tag

/-- § 152 Abs 4 mit § 96a Abs 7 Satz 2 bis 4: Zuzahlung (Cent) für einen Aufenthalt in einer Rehabilitationsanstalt nach
    Abs 1 Z 1, höchstens 28 Tage je Kalenderjahr; bei besonderer sozialer Schutzbedürftigkeit nach Richtlinien weniger (`none`).
    @key p152/abs4/satz1
    @key p152/abs4/satz2 -/
def zuzahlung (jahr einkommenMonat bisherImJahr neu : Nat) (inKrankenanstaltZ1 sozialSchutzbeduerftig : Bool) : Option Nat :=
  GSVG.PvRehabilitation.zuzahlung jahr einkommenMonat bisherImJahr neu inKrankenanstaltZ1 sozialSchutzbeduerftig

theorem bsvg_reha_zuzahlung :
    zuzahlung 2027 100000 0 7 true false = some 8099 ∧ zuzahlung 2027 100000 20 20 true false = some 9256 ∧
    zuzahlung 2027 100000 28 5 true false = some 0 ∧ zuzahlung 2027 100000 0 7 false false = some 0 ∧
    zuzahlung 2027 100000 0 7 true true = none ∧ reisekosten true = offen ∧ reisekosten false = nein ∧
    zustaendig true = .krankenversicherung ∧ zustaendig false = .pensionsversicherung ∧
    anspruchGegenKrankenkasse (some ⟨2027, 2, 1⟩) ⟨2027, 2, 1⟩ = nein ∧
    medizinischUmfasst (.aerztlicheHilfe offen) = offen ∧ medizinischUmfasst .ambulant = ja := by decide +kernel

/-! ## §§ 153 und 154: berufliche und soziale Maßnahmen -/

/-- § 153 Abs 2 Z 1 Satz 1: Ausbildung für einen neuen Beruf nur, soweit im bisherigen oder einem zumutbaren wesentlich
    beeinträchtigt; dann nach Ermessen.
    @key p153/abs2/z1/satz1 -/
def ausbildungNeuerBeruf (wesentlichBeeintraechtigt : Wertung) : Wertung :=
  GSVG.PvRehabilitation.ausbildungNeuerBeruf wesentlichBeeintraechtigt

/-- § 154 Abs 2 Z 2: Zuschuss zum Führerschein und Darlehen für ein Auto nur, wenn das öffentliche Verkehrsmittel wegen der
    Behinderung nicht zumutbar ist; auch dann Ermessen.
    @key p154/abs2/z2/satz1
    @key p154/abs2/z2/lita
    @key p154/abs2/z2/litb -/
def autoHilfe (oeffentlichesNichtZumutbar : Wertung) : Wertung := GSVG.PvRehabilitation.autoHilfe oeffentlichesNichtZumutbar

/-- § 154 Abs 5: Höchstbetrag der Förderungen je Geschäftsjahr: 0,005 vT der Beitragserträge.
    @key p154/abs5 -/
def foerderHoechstbetrag (beitragsErtraege : Nat) : Nat := GSVG.PvRehabilitation.foerderHoechstbetrag beitragsErtraege

theorem bsvg_reha_beruflich_sozial :
    ausbildungNeuerBeruf nein = nein ∧ ausbildungNeuerBeruf ja = offen ∧ autoHilfe nein = nein ∧ autoHilfe ja = offen ∧
    foerderHoechstbetrag 200000000 = 1000 := by decide

/-! ## § 156: Übergangsgeld -/

/-- Anlass des Übergangsgeldes. -/
inductive Anlass where
  | medizinisch
  /-- Ausbildung nach § 153 Abs 2 Z 1. -/
  | ausbildung
  /-- Berufliche Maßnahme nach § 122. -/
  | beruflichNach122
  /-- Andere Maßnahmen, etwa soziale oder Darlehen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 156 Abs 1 Satz 2 und 3: Ab welchem Tag gebührt Übergangsgeld? Bei medizinischen Maßnahmen ab Beginn der neunten Woche ab
    ihrem Beginn (Tag 57), bei Maßnahmen nach § 122 ab dem Stichtag (§ 104 Abs 2), bei der Ausbildung ab dem Beginn.
    @key p156/abs1/satz2
    @key p156/abs1/satz3 -/
def uebergangsgeldAb (a : Anlass) (massnahmeBeginn stichtag : Datum) : Option Datum :=
  match a with
  | .medizinisch => some (massnahmeBeginn.plusTage 56)
  | .ausbildung => some massnahmeBeginn
  | .beruflichNach122 => some stichtag
  | .andere => none

/-- § 156 Abs 1: Anspruch dem Grunde nach am Tag `tag`: für Versicherte während medizinischer Maßnahmen, einer Ausbildung oder
    einer beruflichen Maßnahme nach § 122, frühestens ab `uebergangsgeldAb`. Für Pensionisten, die nicht versichert sind, offen.
    Das Ende der Maßnahme prüft die Funktion nicht: `inDauer` sagt, ob sie an diesem Tag noch läuft.
    @key p156/abs1/satz1 -/
def uebergangsgeldDemGrunde (a : Anlass) (versichert inDauer : Bool) (massnahmeBeginn stichtag tag : Datum) : Wertung :=
  match uebergangsgeldAb a massnahmeBeginn stichtag with
  | none => nein
  | some ab => if !inDauer || tag.lt ab then nein else if versichert then ja else offen

theorem bsvg_reha_uebergangsgeld_neunte_woche :
    uebergangsgeldDemGrunde .medizinisch true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 25⟩ = nein ∧
    uebergangsgeldDemGrunde .medizinisch true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩ = ja ∧
    uebergangsgeldDemGrunde .ausbildung true true ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = ja ∧
    uebergangsgeldDemGrunde .ausbildung true true ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 28⟩ = nein ∧
    uebergangsgeldDemGrunde .beruflichNach122 true true ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = ja ∧
    uebergangsgeldDemGrunde .beruflichNach122 true true ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = nein ∧
    uebergangsgeldDemGrunde .ausbildung false true ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = offen ∧
    uebergangsgeldDemGrunde .ausbildung true false ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = nein ∧
    uebergangsgeldDemGrunde .andere true true ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = nein := by decide +kernel

/-- § 156 Abs 2 Satz 1 und 2: Berechnungsgrundlage in Hundertstelcent: die Erwerbsunfähigkeitspension, die zu diesem Zeitpunkt
    gebührt hätte, für den Ehegatten oder eingetragenen Partner um 10, je weiteren Angehörigen (§ 78) um 5 vH erhöht.
    @key p156/abs2/satz1
    @key p156/abs2/satz2 -/
def berechnungsgrundlage (pension : Nat) (partner : Bool) (sonstige : Nat) : Nat :=
  GSVG.PvRehabilitation.berechnungsgrundlage pension partner sonstige

/-- § 156 Abs 2 letzter Satz: Anpassung mit dem Anpassungsfaktor (Tausendstel) ab 1. Jänner; nichts gerundet. -/
def angepasst (betragHundertstel faktorTausendstel : Nat) : Nat :=
  GSVG.PvRehabilitation.angepasst betragHundertstel faktorTausendstel

/-- § 156 Abs 4 Satz 2: Erwerbseinkommen aus einem land(forst)wirtschaftlichen Betrieb wie bei der Ausgleichszulage (§ 140 Abs 5
    und 6), in Cent je Monat.
    @key p156/abs4/satz2 -/
def erwerbAusBetrieb (jahr einheitswert anteil ganz : Nat) (bereitsBeruecksichtigt : Bool) : Option Nat :=
  BSVG.PvAusgleichszulageBetrieb.betriebsEinkommen jahr einheitswert anteil ganz bereitsBeruecksichtigt

/-- § 156 Abs 1 bis 4 (Eingaben in Cent je Monat, Ergebnis in Hundertstelcent): Übergangsgeld: Berechnungsgrundlage, mindestens
    der maßgebende Richtsatz, abzüglich Erwerbseinkommen, AlVG-Leistungen und AMS-Beihilfe. `none`, wenn am Tag `tag` kein
    Anspruch besteht oder er offen ist.
    @key p156/abs3
    @key p156/abs4/satz1 -/
def uebergangsgeld (a : Anlass) (versichert inDauer : Bool) (massnahmeBeginn stichtag tag : Datum) (pension : Nat)
    (partner : Bool) (sonstige richtsatz erwerb alvg beihilfe : Nat) : Option Nat :=
  if uebergangsgeldDemGrunde a versichert inDauer massnahmeBeginn stichtag tag = ja then
    GSVG.PvRehabilitation.uebergangsgeld .medizinisch true pension partner sonstige richtsatz erwerb alvg beihilfe
  else none

theorem bsvg_reha_uebergangsgeld_faelle :
    uebergangsgeld .medizinisch true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 26⟩ 150000 true 1 100000 20000 10000 5000
      = some 13750000 ∧
    uebergangsgeld .medizinisch true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 25⟩ 150000 true 1 100000 20000 10000 5000 = none ∧
    uebergangsgeld .ausbildung true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 50000 false 0 100000 30000 0 0 = some 7000000 ∧
    uebergangsgeld .ausbildung true true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 50000 false 0 100000 60000 50000 1000 = some 0 ∧
    uebergangsgeld .ausbildung false true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 50000 false 0 100000 0 0 0 = none ∧
    berechnungsgrundlage 100000 true 2 = 12000000 ∧ angepasst 1000000 1029 = 1029000000 ∧
    erwerbAusBetrieb 2027 5000 1 2 false = some 48752 := by decide +kernel

/-- § 156 Abs 5: Beitrag zum Unterhalt während der Ausbildung, soweit anderes Einkommen die bisherige Lebensführung nicht
    deckt.
    @key p156/abs5 -/
def unterhaltsbeitrag (andereEinkuenfteReichen : Wertung) : Wertung :=
  GSVG.PvRehabilitation.unterhaltsbeitrag andereEinkuenfteReichen

/-- § 156 Abs 6: Beitrag während der Rehabilitation eines Angehörigen nur bei erheblicher Mehrbelastung.
    @key p156/abs6 -/
def angehoerigenBeitrag (erheblicheMehrbelastung : Wertung) : Wertung :=
  GSVG.PvRehabilitation.angehoerigenBeitrag erheblicheMehrbelastung

/-- § 156a: Übergangsgeld während einer beruflichen Ausbildung wird nicht auf die Notstandshilfe angerechnet.
    @key p156a/t1 -/
def aufNotstandshilfeAngerechnet (beruflicheAusbildung : Bool) : Wertung :=
  GSVG.PvRehabilitation.aufNotstandshilfeAngerechnet beruflicheAusbildung

theorem bsvg_reha_beitraege_und_notstandshilfe :
    unterhaltsbeitrag ja = nein ∧ unterhaltsbeitrag nein = offen ∧ angehoerigenBeitrag nein = nein ∧
    angehoerigenBeitrag ja = offen ∧ aufNotstandshilfeAngerechnet true = nein ∧ aufNotstandshilfeAngerechnet false = offen := by
  decide

/-! ## §§ 157 bis 159: Pension, Übertragung, Versagung -/

/-- § 157: Während der Rehabilitation kein Anspruch auf eine Erwerbsunfähigkeitsleistung; eine vorher angefallene bleibt.
    `gescheitert`: die Rehabilitation hat ihr Ziel nicht erreicht (RS0086009); dann ist der Anspruch offen.
    @key p157/t1/satz1
    @key p157/t1/satz2 -/
def pensionWaehrendReha (vorherAngefallen : Bool) (gescheitert : Wertung) : Wertung :=
  if gescheitert = nein ∨ vorherAngefallen = true then PensionRehabilitation300.pensionWaehrendReha false vorherAngefallen
  else offen

theorem bsvg_reha_pension :
    pensionWaehrendReha false nein = nein ∧ pensionWaehrendReha true nein = ja ∧ pensionWaehrendReha true offen = ja ∧
    pensionWaehrendReha false ja = offen ∧ pensionWaehrendReha false offen = offen := by decide

/-- § 158 Abs 1 und 2: Darf die Durchführung übertragen werden? Medizinische Maßnahmen an die Krankenversicherung einer nicht
    beim Träger versicherten Person, berufliche an eine Einrichtung oder das Arbeitsmarktservice; soziale nennt der Text nicht.
    @key p158/abs1/satz1
    @key p158/abs2/satz1 -/
def uebertragbar (m : Massnahme) (beimTraegerKrankenversichert : Bool) : Wertung :=
  GSVG.PvRehabilitation.uebertragbar m beimTraegerKrankenversichert

/-- § 159: Versagung von Übergangsgeld und Zuschüssen bei Entziehen oder Vereiteln, wenn die Maßnahme zumutbar ist.
    @key p159/t1 -/
def versagung (entzogenOderVereitelt zumutbar : Wertung) : Wertung :=
  GSVG.PvRehabilitation.versagung entzogenOderVereitelt zumutbar

theorem bsvg_reha_uebertragung_versagung :
    uebertragbar .klinik true = nein ∧ uebertragbar .klinik false = offen ∧ uebertragbar .beruflich true = offen ∧
    versagung ja ja = ja ∧ versagung ja nein = nein ∧ versagung nein ja = nein ∧ versagung offen ja = offen := by decide

end AustrianLawLean.BSVG.PvRehabilitation
