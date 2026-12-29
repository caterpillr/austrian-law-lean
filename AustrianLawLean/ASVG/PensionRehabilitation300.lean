import AustrianLawLean.ASVG.RehaKur154a
import AustrianLawLean.Grundlagen.Datum

/-!
# Rehabilitation, Übergangsgeld und Gesundheitsvorsorge der Pensionsversicherung (§§ 300 bis 307h ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 300 (`NOR40279634`), § 301
(`NOR40190822`), § 302 (`NOR40211783`), § 303 (`NOR40191777`), § 304 (`NOR12093829`), § 305 (`NOR40125024`), § 306 (`NOR40229981`),
§ 306a (`NOR40229987`), § 307 (`NOR12093832`), § 307a (`NOR40191778`), § 307b (`NOR12093834`), § 307c (`NOR40211082`), § 307d
(`NOR40264358`), § 307e (`NOR40021994`), § 307f (`NOR12093838`), § 307g (`NOR40278476`), § 307h (`NOR40154330`).

Zitate:
* **§ 301 Abs 1 ASVG:** „nach pflichtgemäßem Ermessen.“
* **§ 303 ASVG:** „auf deren Antrag nach pflichtgemäßem Ermessen erbracht.“
* **§ 306 Abs 1 ASVG:** „wenn kein Anspruch auf Rehabilitationsgeld (§ 143a) oder Umschulungsgeld (§ 39b AlVG) besteht.“
  „gebührt ab Beginn der 27. Woche“
* **§ 306 Abs 2 ASVG:** „um 10 vH und für jeden sonstigen Angehörigen um 5 vH.“
* **§ 307 ASVG:** „besteht kein Anspruch auf eine Leistung aus einem Versicherungsfall der geminderten Arbeitsfähigkeit“
* **§ 307b ASVG:** „so sind, wenn ihm diese Maßnahmen unter Berücksichtigung der Dauer und des Umfanges seiner Ausbildung sowie der von ihm bisher ausgeübten Tätigkeit zumutbar sind, das Übergangsgeld und allfällige Zuschüsse und Zulagen zu versagen.“
* **§ 307d Abs 1 ASVG:** „Versicherten und Pensionisten geeignete Maßnahmen der Gesundheitsvorsorge gewähren.“
* **§ 307e Abs 2 ASVG:** „höchstens im Ausmaß des Dreißigfachen der um ein Sechstel ihres Betrages erhöhten Höchstbeitragsgrundlage“
* **§ 307g Abs 3a ASVG:** „die Anwesenheit einer Person ihres Vertrauens zu ermöglichen.“
* **§ 307h ASVG:** „innerhalb von sechs Wochen erstellt werden können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §300‘: 8, ‚§302‘: 1, ‚§303‘: 5, ‚§305‘: 2, ‚§306‘: 8, ‚§307‘: 2, ‚§307b‘: 2,
‚§307d‘: 1, übrige §§ 304, 306a, 307a, 307c, 307e bis 307h: je höchstens 1, teils 0). VwGH und VfGH nicht abgefragt.
* **OGH RS0084894** (`ECLI:AT:OGH0002:1994:RS0084894`): »Der Versicherungsträger ist verpflichtet, die Leistungen der Rehabilitation nach pflichtgemäßem Ermessen zu erbringen, er hat jedoch keinen Bescheid zu erlassen.«
* **OGH RS0117386** (`ECLI:AT:OGH0002:2003:RS0117386`): »Bei Pflichtleistungen ohne individuellen Rechtsanspruch kann in Ansehung dieser Leistungen gegen eine Ermessensentscheidung des Versicherungsträgers beim Arbeits- und Sozialgericht Klage wegen gesetzwidriger Ermessensübung erhoben werden« Kein Bescheid (RS0084894) heißt also nicht: kein Rechtsschutz; bei Kuren (RS0108711, keine Pflichtleistung) greift der Satz nicht. Die Klage ist nicht modelliert.
* **OGH RS0108711** (`ECLI:AT:OGH0002:1997:RS0108711`): »Bei der Gewährung von Kuraufenthalten handelt es sich in allen Fällen (auch in denen des § 155 ASVG) nicht um Pflichtleistungen der Versicherungsträger«.
* **OGH RS0116252** (`ECLI:AT:OGH0002:2002:RS0116252`): »Dem entsprechend besteht für Pensionisten auch kein Anspruch auf Übergangsgeld.«
* **OGH RS0113477** (`ECLI:AT:OGH0002:2000:RS0113477`): »gebührt das Übergangsgeld nur für die konkrete Dauer der Maßnahme.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **28 Tage bei der Kur:** § 307d Abs 6 verweist für die Höhe auf § 154a Abs 7 Satz 2 bis 4; die 28 Tage stehen im letzten Satz. § 302
  Abs 4 Satz 2 nennt sie für die Rehabilitation selbst. Für die Kur führt das Modell beide Lesarten (`RehaKur154a.KurLesart`).
* **Beginn der 27. Woche:** Ob der Tag des Versicherungsfalls mitzählt, sagt § 306 nicht; am Grenztag ist das Ergebnis offen.

## Befunde

* **Kein Anspruch (`asvg_reha_nie_anspruch`):** Rehabilitation und Gesundheitsvorsorge der Pensionsversicherung sind Ermessen.
* **Übergangsgeld (`asvg_uebergangsgeld_ohne_reha_geld`):** Es setzt voraus, dass weder Rehabilitationsgeld noch Umschulungsgeld zusteht.
* **Vertrauensperson (`asvg_vertrauensperson`):** Bei der Begutachtung zur geminderten Arbeitsfähigkeit ist auf Wunsch eine
  Vertrauensperson zuzulassen; die Kosten trägt man selbst.

## Annahmen und Lesarten

* Die Gewährung ist nach dem Ermessen nie zugesagt; das Ergebnis ist ‚offen‘, wo die Person in Betracht kommt.
* Die Zuzahlung rechnet `RehaKur154a.zuzahlung` (Verweis auf § 154a Abs 7).
* Beträge in Cent.

## Mutation

Die übrigen Überlebenden vertauschen die Argumente von ‚und‘ (`angehoerigenReha`, `versagung`) und sind gleichwertig.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p300/abs1/satz3: Aufhebungsvermerk zu Abs 2.
* @nicht-modelliert 10008147/p300/abs3: Umschreibung der Ziele der Rehabilitation; keine Rechtsfolge.
* @nicht-modelliert 10008147/p300/abs4: Abgrenzung der Aufgaben gegenüber den §§ 155 und 307d, dort gerechnet.
* @nicht-modelliert 10008147/p301/abs1/satz1: Verweis auf die Maßnahmen der §§ 302 bis 304.
* @nicht-modelliert 10008147/p302/abs1/satz1: Einleitungssatz der Maßnahmenliste.
* @nicht-modelliert 10008147/p302/abs1/z1b: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p302/abs1/z2: Katalog der Maßnahmen.
* @nicht-modelliert 10008147/p302/abs1/z3: Katalog der Maßnahmen und Aufhebungsvermerk zu Z 4.
* @nicht-modelliert 10008147/p302/abs1/s1: Reise- und Transportkosten nach Satzung (‚können‘).
* @nicht-modelliert 10008147/p302/abs2/satz2: Befugnis, die Maßnahmen an sich zu ziehen; Wirkung in Satz 4 gerechnet.
* @nicht-modelliert 10008147/p302/abs2/satz3: Eintritt in die Rechte und Pflichten der Krankenversicherung nach dem Ansichziehen.
* @nicht-modelliert 10008147/p302/abs3: Grundsatzbestimmung für das Landesrecht.
* @nicht-modelliert 10008147/p303/t1/satz2: Verweis auf § 198, siehe `RehabilitationUnfall198`.
* @nicht-modelliert 10008147/p303/t1/satz3: Beispiele (‚insbesondere‘) der beruflichen Maßnahmen.
* @nicht-modelliert 10008147/p304/abs1: Umschreibung der sozialen Maßnahmen; keine Rechtsfolge.
* @nicht-modelliert 10008147/p305/t1: Informations-, Beratungs- und Mitwirkungspflicht; die Folge mangelnder Mitwirkung steht in § 307b.
* @nicht-modelliert 10008147/p306/abs2/satz2: Jährliche Anpassung mit dem Anpassungsfaktor: Eingabe ist der angepasste Betrag.
* @nicht-modelliert 10008147/p306/abs4/satz2: Ermittlung land- und forstwirtschaftlichen Einkommens nach § 292 Abs 5 und 7: Eingabe.
* @nicht-modelliert 10008147/p307a/abs1: Übertragung an die Krankenversicherung und Kostenersatz zwischen Trägern.
* @nicht-modelliert 10008147/p307a/abs2: Übertragung an das Arbeitsmarktservice und Kostenersatz zwischen Trägern.
* @nicht-modelliert 10008147/p307a/abs3: Pauschalvereinbarung zwischen Trägern.
* @nicht-modelliert 10008147/p307a/abs4: Kostenersatz an das Arbeitsmarktservice.
* @nicht-modelliert 10008147/p307a/abs5: Übertragungspflicht und Kostenersatz zwischen Träger und Arbeitsmarktservice.
* @nicht-modelliert 10008147/p307c: Koordinations- und Richtlinienauftrag an Träger und Dachverband.
* @nicht-modelliert 10008147/p307d/abs2: Beispiele (‚insbesondere‘) und Verweis auf § 155 Abs 3; die Zuzahlung regelt Abs 6.
* @nicht-modelliert 10008147/p307d/abs3: Nutzung der Anstalten für Diagnosen.
* @nicht-modelliert 10008147/p307d/abs5: Übertragung an die Krankenversicherung und Kostenersatz zwischen Trägern.
* @nicht-modelliert 10008147/p307e/abs1/satz2: Auszahlungsweg (‚kann‘).
* @nicht-modelliert 10008147/p307e/abs2/satz1: Verweis auf die Höhe nach § 195 Abs 2 bis 6, siehe `Unfallheilbehandlung189`.
* @nicht-modelliert 10008147/p307e/abs3: Verweis auf § 143 Abs 1 Z 3 (Ruhen).
* @nicht-modelliert 10008147/p307f/t1/satz1: Die Unterbringung berührt den Pensionsanspruch nicht (außer Ruhen nach § 90).
* @nicht-modelliert 10008147/p307g/abs1: Einrichtung des Kompetenzzentrums Begutachtung.
* @nicht-modelliert 10008147/p307g/abs2: Begutachtungsstandards.
* @nicht-modelliert 10008147/p307g/abs3: Begutachtungsgrundsätze.
* @nicht-modelliert 10008147/p307g/abs3a/satz3: Informationspflicht über die Vertrauensperson.
* @nicht-modelliert 10008147/p307g/abs4: Akademie für Begutachtung.
* @nicht-modelliert 10008147/p307g/abs5: Übertragung und Kostenersatz zwischen Trägern.
-/

-- Modultabelle: §§ 300 bis 307h ASVG, OGH RS0084894, RS0116252 | `asvg_reha_nie_anspruch`, `asvg_uebergangsgeld_ohne_reha_geld`, `asvg_vertrauensperson`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.PensionRehabilitation300

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wer eine Maßnahme der Pensionsversicherung für sich begehrt; Angehörige und Waisenpensionsbezieher mit Behinderung
    beurteilt `angehoerigenReha` (§ 301 Abs 2). -/
inductive Person where
  | versichert
  | rehabilitationsgeld
  /-- Pension aus geminderter Arbeitsfähigkeit ohne Knappschaftspension. -/
  | pensionGemindert
  | knappschaftspension
  | alterspension
  deriving DecidableEq, Repr

/-- Art der Maßnahme (§§ 302 bis 304). -/
inductive Massnahme where
  /-- § 302 Abs 1 Z 1: Rehabilitationsklinik. -/
  | klinik
  /-- § 302 Abs 1 Z 1a: ambulant oder telerehabilitativ. -/
  | ambulant
  | andereMedizinisch
  | beruflich
  | sozial
  deriving DecidableEq, Repr

/-- § 300 Abs 1: Ob die Maßnahme im Aufgabenbereich liegt. Bei Versicherten, Rehabilitationsgeld und Invaliditätspension muss die
    Arbeitskraft infolge einer Beeinträchtigung herabgesunken sein; Alterspensionisten nur Z 1 und 1a.
    @key 10008147/p300/abs1/satz1
    @key 10008147/p300/abs1/satz2
    @key 10008147/p302/abs1/z1
    @key 10008147/p302/abs1/z1a -/
def aufgabenbereich (p : Person) (m : Massnahme) (arbeitskraftHerabgesunken : Wertung) : Wertung :=
  match p with
  | .versichert | .rehabilitationsgeld | .pensionGemindert => arbeitskraftHerabgesunken
  | .alterspension => if m = .klinik ∨ m = .ambulant then ja else nein
  | .knappschaftspension => nein

/-- § 300 Abs 1 und § 301 Abs 1 Satz 2: Gewährung: außerhalb des Aufgabenbereichs nie, sonst Ermessen (also offen).
    @key 10008147/p301/abs1/satz2 -/
def gewaehrung (p : Person) (m : Massnahme) (arbeitskraftHerabgesunken : Wertung) : Wertung :=
  if aufgabenbereich p m arbeitskraftHerabgesunken = nein then nein else offen

/-- Befund: Die Gewährung ist nie ein Anspruch; Alterspensionisten bekommen nur medizinische Maßnahmen in Klinik oder ambulant. -/
theorem asvg_reha_nie_anspruch :
    (∀ p m w, gewaehrung p m w ≠ ja) ∧ aufgabenbereich .versichert .klinik nein = nein ∧
    aufgabenbereich .rehabilitationsgeld .beruflich ja = ja ∧ aufgabenbereich .alterspension .klinik nein = ja ∧
    aufgabenbereich .alterspension .ambulant offen = ja ∧ aufgabenbereich .alterspension .beruflich ja = nein ∧
    aufgabenbereich .alterspension .andereMedizinisch ja = nein ∧ aufgabenbereich .knappschaftspension .klinik ja = nein ∧
    gewaehrung .pensionGemindert .sozial ja = offen ∧ gewaehrung .versichert .klinik offen = offen ∧
    gewaehrung .versichert .klinik nein = nein := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
  intro p m w; unfold gewaehrung; split <;> simp

/-- § 301 Abs 2: Maßnahmen für Angehörige und Waisenpensionisten mit Behinderung: nur Klinik (§ 302 Abs 1 Z 1) oder soziale
    Maßnahmen (§ 304), nur, wenn sonst Auslagen entstünden, die die wirtschaftlichen Verhältnisse des Versicherten übersteigen.
    @key 10008147/p301/abs2 -/
def angehoerigenReha (m : Massnahme) (behinderung uebersteigtVerhaeltnisse : Wertung) : Wertung :=
  if (m = .klinik ∨ m = .sozial) then
    (if Wertung.und behinderung uebersteigtVerhaeltnisse = nein then nein else offen)
  else nein

theorem asvg_angehoerigen_reha :
    angehoerigenReha .klinik ja ja = offen ∧ angehoerigenReha .sozial ja offen = offen ∧ angehoerigenReha .klinik ja nein = nein ∧
    angehoerigenReha .klinik nein ja = nein ∧ angehoerigenReha .beruflich ja ja = nein := by decide

/-- Wer die medizinischen Maßnahmen bezahlt. -/
inductive Traeger where
  | pensionsversicherung
  | krankenversicherung
  deriving DecidableEq, Repr

/-- § 302 Abs 2 Satz 1: Die Pensionsversicherung gewährt die Maßnahmen, soweit sie nicht aus der Krankenversicherung gewährt werden.
    @key 10008147/p302/abs2/satz1 -/
def zustaendig (ausKrankenversicherung : Bool) : Traeger :=
  if ausKrankenversicherung then .krankenversicherung else .pensionsversicherung

/-- § 302 Abs 2 Satz 4: Ab dem angezeigten Tag der Übernahme kein Anspruch mehr gegen den Krankenversicherungsträger.
    @key 10008147/p302/abs2/satz4 -/
def anspruchGegenKrankenkasse (uebernahmeAb : Option Datum) (tag : Datum) : Wertung :=
  match uebernahmeAb with
  | some u => if Datum.lt tag u then offen else nein
  | none => offen

theorem asvg_uebernahme_verdraengt_kasse :
    anspruchGegenKrankenkasse (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = nein ∧
    anspruchGegenKrankenkasse (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = offen ∧ anspruchGegenKrankenkasse none ⟨2027, 3, 1⟩ = offen ∧
    zustaendig true = .krankenversicherung ∧ zustaendig false = .pensionsversicherung := by decide +kernel

/-- § 302 Abs 4: Zuzahlung beim Klinikaufenthalt je Tag (Cent), Höhe nach § 154a Abs 7 Satz 2 bis 4; `none` bei besonderer
    sozialer Schutzbedürftigkeit oder unbelegtem Jahr.
    @key 10008147/p302/abs4/satz1 -/
def zuzahlungProTag (jahr einkommenMonat : Nat) (sozialSchutzbeduerftig : Bool) : Option Nat :=
  RehaKur154a.zuzahlung jahr einkommenMonat true sozialSchutzbeduerftig

/-- § 302 Abs 4 Satz 2: Zu zahlende Tage: höchstens 28 je Person und Kalenderjahr.
    @key 10008147/p302/abs4/satz2 -/
def zuzahlungsTage (bisherImJahr neu : Nat) : Nat := RehaKur154a.zuzahlungspflichtigeTage bisherImJahr neu

theorem asvg_pv_zuzahlung_2027 :
    zuzahlungProTag 2027 100000 false = some 1157 ∧ zuzahlungProTag 2027 300000 false = some 2811 ∧
    zuzahlungProTag 2027 100000 true = none ∧ zuzahlungsTage 0 35 = 28 ∧ zuzahlungsTage 21 14 = 7 := by decide

/-- § 303 Satz 1: Berufliche Maßnahmen nur auf Antrag von versicherten Personen und Rehabilitationsgeldbeziehern, nach Ermessen;
    für Pensionisten aus geminderter Arbeitsfähigkeit ist offen, ob sie ‚versichert‘ sind.
    @key 10008147/p303/t1/satz1 -/
def beruflicheMassnahmen (p : Person) (antrag : Bool) : Wertung :=
  if !antrag then nein
  else match p with
    | .versichert | .rehabilitationsgeld | .pensionGemindert => offen
    | _ => nein

theorem asvg_beruflich_nur_auf_antrag :
    beruflicheMassnahmen .versichert false = nein ∧ beruflicheMassnahmen .versichert true = offen ∧
    beruflicheMassnahmen .alterspension true = nein := by decide

/-- Zuschussarten des § 201 Abs 2. -/
inductive Zuschussart where
  | z1
  | z2litB
  | andere
  deriving DecidableEq, Repr

/-- § 304 Abs 2: Bei sozialen Maßnahmen der Pensionsversicherung gibt es die Zuschüsse des § 201 Abs 2 Z 1 und Z 2 lit b nicht.
    @key 10008147/p304/abs2 -/
def sozialerZuschuss : Zuschussart → Wertung
  | .z1 | .z2litB => nein
  | .andere => offen

/-- § 304 Abs 3: Höchstbetrag der Förderungen eines Trägers je Geschäftsjahr: 0,005 vT der Beitragserträge.
    @key 10008147/p304/abs3 -/
def foerderHoechstbetrag (beitragsErtraege : Nat) : Nat := beitragsErtraege * 5 / 1000000

theorem asvg_soziale_massnahmen :
    sozialerZuschuss .z1 = nein ∧ sozialerZuschuss .z2litB = nein ∧ sozialerZuschuss .andere = offen ∧
    foerderHoechstbetrag 1000000000 = 5000 ∧ foerderHoechstbetrag 199999999 = 999 := by decide

/-- Art der Maßnahme für das Übergangsgeld. -/
inductive Uebergangsanlass where
  | medizinisch
  /-- Ausbildung nach § 198 Abs 2 Z 1. -/
  | ausbildung
  | andere
  deriving DecidableEq, Repr

/-- § 306 Abs 1 Satz 1: Übergangsgeld während medizinischer Maßnahmen oder einer Ausbildung, nur ohne Anspruch auf
    Rehabilitations- oder Umschulungsgeld; nicht für Pensionisten (RS0116252).
    @key 10008147/p306/abs1/satz1 -/
def uebergangsgeldDemGrunde (a : Uebergangsanlass) (rehageld umschulungsgeld pensionist : Bool) : Wertung :=
  if rehageld || umschulungsgeld || pensionist then nein
  else match a with
    | .andere => nein
    | _ => ja

theorem asvg_uebergangsgeld_ohne_reha_geld :
    (∀ a u p, uebergangsgeldDemGrunde a true u p = nein) ∧ (∀ a r p, uebergangsgeldDemGrunde a r true p = nein) ∧
    uebergangsgeldDemGrunde .medizinisch false false false = ja ∧ uebergangsgeldDemGrunde .ausbildung false false false = ja ∧
    uebergangsgeldDemGrunde .andere false false false = nein ∧ uebergangsgeldDemGrunde .medizinisch false false true = nein := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide⟩
  · intro a u p; simp [uebergangsgeldDemGrunde]
  · intro a r p; cases r <;> simp [uebergangsgeldDemGrunde]

/-- § 306 Abs 1 Satz 2: Bei medizinischen Maßnahmen gebührt es ab Beginn der 27. Woche nach dem letzten Eintritt der
    Arbeitsunfähigkeit; am Tag 182 ist offen, ob die Woche schon begonnen hat.
    @key 10008147/p306/abs1/satz2 -/
def abWoche27 (eintritt tag : Datum) : Wertung :=
  if Datum.lt tag (eintritt.plusTage 182) then nein
  else if Datum.lt tag (eintritt.plusTage 183) then offen
  else ja

theorem asvg_uebergangsgeld_woche_27 :
    abWoche27 ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ = nein ∧ abWoche27 ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = offen ∧
    abWoche27 ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = ja := by decide +kernel

/-- § 306 Abs 2 Satz 1: Höhe (Cent je Monat): die Pension aus geminderter Arbeitsfähigkeit, für Ehegatten oder eingetragene
    Partner um 10 vH, für jeden weiteren Angehörigen um 5 vH erhöht; als Hundertstel gerechnet.
    @key 10008147/p306/abs2/satz1 -/
def berechnungsgrundlageHundertstel (pension : Nat) (partner : Bool) (sonstige : Nat) : Nat :=
  pension * (100 + (if partner then 10 else 0) + 5 * sonstige)

/-- § 306 Abs 3: Mindestens der Richtsatz; ist das Krankengeld höher, mindestens dieses (alle Werte in Hundertstelcent).
    @key 10008147/p306/abs3 -/
def mindestens (grundlage richtsatz krankengeld : Nat) : Nat := max grundlage (max richtsatz krankengeld)

/-- § 306 Abs 4 Satz 1: Anzurechnen sind Erwerbseinkommen, Wiedereingliederungsgeld, Leistungen nach dem AlVG und die Beihilfe
    des Arbeitsmarktservice; nie unter 0.
    @key 10008147/p306/abs4/satz1 -/
def auszahlung (gebuehrt erwerb wiedereingliederung alvg beihilfe : Nat) : Nat :=
  gebuehrt - (erwerb + wiedereingliederung + alvg + beihilfe)

theorem asvg_uebergangsgeld_hoehe :
    berechnungsgrundlageHundertstel 100000 true 2 = 12000000 ∧ berechnungsgrundlageHundertstel 100000 false 0 = 10000000 ∧
    mindestens 10000000 13515700 0 = 13515700 ∧ mindestens 14000000 13515700 0 = 14000000 ∧
    mindestens 10000000 13515700 15000000 = 15000000 ∧ auszahlung 1000 100 200 300 100 = 300 ∧ auszahlung 100 500 0 0 0 = 0 := by
  decide

/-- § 306 Abs 5: Beitrag zum Unterhalt während der Ausbildung: nur, soweit anzunehmen ist, dass andere Einkünfte die bisherige
    Lebensführung nicht decken; sonst nie.
    @key 10008147/p306/abs5 -/
def unterhaltsbeitrag (andereEinkuenfteReichen : Wertung) : Wertung := if andereEinkuenfteReichen = ja then nein else offen

/-- § 306 Abs 6: Beitrag während der Rehabilitation eines Angehörigen nur bei erheblicher Mehrbelastung.
    @key 10008147/p306/abs6 -/
def angehoerigenBeitrag (erheblicheMehrbelastung : Wertung) : Wertung := if erheblicheMehrbelastung = nein then nein else offen

theorem asvg_unterhaltsbeitraege :
    unterhaltsbeitrag ja = nein ∧ unterhaltsbeitrag nein = offen ∧ unterhaltsbeitrag offen = offen ∧
    angehoerigenBeitrag nein = nein ∧ angehoerigenBeitrag ja = offen := by decide

/-- § 306a: Übergangsgeld während einer beruflichen Ausbildung wird nicht auf die Notstandshilfe angerechnet.
    @key 10008147/p306a/t1 -/
def aufNotstandshilfeAngerechnet (beruflicheAusbildung : Bool) : Wertung := if beruflicheAusbildung then nein else offen

theorem asvg_ausbildung_nicht_auf_notstandshilfe :
    aufNotstandshilfeAngerechnet true = nein ∧ aufNotstandshilfeAngerechnet false = offen := by decide

/-- § 307: Pensionsanspruch während Rehabilitationsmaßnahmen: aus geminderter Arbeitsfähigkeit keiner, außer die Leistung ist
    vorher angefallen oder es ist eine Knappschaftspension (hier sagt der Satz nichts).
    @key 10008147/p307/t1/satz1
    @key 10008147/p307/t1/satz2 -/
def pensionWaehrendReha (knappschaft vorherAngefallen : Bool) : Wertung :=
  if vorherAngefallen then ja else if knappschaft then offen else nein

theorem asvg_pension_waehrend_reha :
    pensionWaehrendReha false false = nein ∧ pensionWaehrendReha false true = ja ∧ pensionWaehrendReha true false = offen ∧
    pensionWaehrendReha true true = ja := by decide

/-- § 307b: Versagung von Übergangsgeld und Zuschüssen: wer sich entzieht oder den Zweck vereitelt oder gefährdet, verliert sie,
    wenn die Maßnahme zumutbar ist.
    @key 10008147/p307b/t1 -/
def versagung (entzogenOderVereitelt zumutbar : Wertung) : Wertung := Wertung.und entzogenOderVereitelt zumutbar

theorem asvg_versagung_nur_bei_zumutbarkeit :
    versagung ja ja = ja ∧ versagung ja nein = nein ∧ versagung nein ja = nein ∧ versagung ja offen = offen := by decide

/-- Wer eine Maßnahme der Gesundheitsvorsorge bekommen kann. -/
inductive Vorsorgeperson where
  | versichertOderPension
  | angehoerige
  deriving DecidableEq, Repr

/-- § 307d Abs 1 und 4: Versicherte und Pensionisten ‚können‘ Maßnahmen bekommen; Angehörige nur bei Gefahr einer
    tuberkulösen Erkrankung.
    @key 10008147/p307d/abs1
    @key 10008147/p307d/abs4 -/
def gesundheitsvorsorge (p : Vorsorgeperson) (tbcGefahr : Wertung) : Wertung :=
  match p with
  | .versichertOderPension => offen
  | .angehoerige => if tbcGefahr = nein then nein else offen

theorem asvg_kur_nie_anspruch :
    (∀ p w, gesundheitsvorsorge p w ≠ ja) ∧ gesundheitsvorsorge .angehoerige nein = nein ∧
    gesundheitsvorsorge .angehoerige ja = offen ∧ gesundheitsvorsorge .versichertOderPension nein = offen := by
  refine ⟨?_, by decide, by decide, by decide⟩
  intro p w; cases p <;> cases w <;> decide

/-- § 307d Abs 6: Zuzahlung bei Kur oder Unterbringung je Tag (Cent); bei bloßem Zuschuss keine.
    @key 10008147/p307d/abs6 -/
def kurZuzahlungProTag (jahr einkommenMonat : Nat) (nurZuschuss sozialSchutzbeduerftig : Bool) : Option Nat :=
  if nurZuschuss then some 0 else RehaKur154a.zuzahlung jahr einkommenMonat true sozialSchutzbeduerftig

/-- § 307d Abs 6 (Verweis auf § 154a Abs 7 Satz 2 bis 4): Zu zahlende Tage bei der Kur; ob 28 Tage gelten, sagt der Verweis
    nicht (Lesart als Parameter). -/
def kurTage (l : RehaKur154a.KurLesart) (bisherImJahr neu : Nat) (nurZuschuss : Bool) : Nat :=
  RehaKur154a.kurTage l bisherImJahr neu nurZuschuss

theorem asvg_pv_kur_zuzahlung :
    kurZuzahlungProTag 2027 100000 false false = some 1157 ∧ kurZuzahlungProTag 2027 100000 true false = some 0 ∧
    kurZuzahlungProTag 2027 100000 false true = none ∧ kurTage .wortlaut 20 22 false = 22 ∧
    kurTage .entsprechend 20 22 false = 8 := by decide

/-- Geldleistung während der Unterbringung. -/
inductive Unterbringungsgeld where
  | familiengeld
  | taggeld
  deriving DecidableEq, Repr

/-- § 307f Satz 2: Familien- und Taggeld entfallen für Bezieher einer eigenen Pension (außer pflichtversicherte oder ruhende
    nach § 90) und für Bezieher von Sonderunterstützung.
    @key 10008147/p307f/t1/satz2 -/
def unterbringungsgeldAusgeschlossen (eigenePension pflichtversichert ruhtNach90 sonderunterstuetzung : Bool) : Bool :=
  sonderunterstuetzung || (eigenePension && !(pflichtversichert || ruhtNach90))

theorem asvg_pensionist_kein_taggeld :
    unterbringungsgeldAusgeschlossen true false false false = true ∧ unterbringungsgeldAusgeschlossen true true false false = false ∧
    unterbringungsgeldAusgeschlossen true false true false = false ∧ unterbringungsgeldAusgeschlossen false false false true = true ∧
    unterbringungsgeldAusgeschlossen false false false false = false := by decide

/-- § 307e Abs 1 Satz 1: Nur wenn ein Krankengeldanspruch nach § 139 Abs 1 bis 4 weggefallen ist: Familiengeld bei Angehörigen,
    sonst Taggeld. Nicht für die nach § 307f Satz 2 Ausgeschlossenen.
    @key 10008147/p307e/abs1/satz1 -/
def unterbringungsgeld (untergebracht krankengeldWeggefallen hatAngehoerige eigenePension pflichtversichert ruhtNach90
    sonderunterstuetzung : Bool) : Option Unterbringungsgeld :=
  if untergebracht && krankengeldWeggefallen
      && !unterbringungsgeldAusgeschlossen eigenePension pflichtversichert ruhtNach90 sonderunterstuetzung then
    some (if hatAngehoerige then .familiengeld else .taggeld)
  else none

/-- § 307e Abs 2 Satz 2: Bemessungsgrundlage für Weiter- und Selbstversicherte: 30 mal Beitragsgrundlage, höchstens 30 mal
    (Höchstbeitragsgrundlage plus ein Sechstel), also 35 mal die Höchstbeitragsgrundlage je Tag.
    @key 10008147/p307e/abs2/satz2 -/
def bemessungsgrundlageFreiwillige (beitragsgrundlageTag hbgTag : Nat) : Nat := min (30 * beitragsgrundlageTag) (35 * hbgTag)

theorem asvg_unterbringungsgeld :
    unterbringungsgeld true true true false false false false = some .familiengeld ∧
    unterbringungsgeld true true false false false false false = some .taggeld ∧
    unterbringungsgeld true false true false false false false = none ∧
    unterbringungsgeld false true true false false false false = none ∧
    unterbringungsgeld true true true true false false false = none ∧
    unterbringungsgeld true true true true true false false = some .familiengeld ∧
    unterbringungsgeld true true true true false true false = some .familiengeld ∧
    unterbringungsgeld true true false false false false true = none ∧
    bemessungsgrundlageFreiwillige 10000 24700 = 300000 ∧ bemessungsgrundlageFreiwillige 30000 24700 = 864500 := by decide

/-- Gegenstand der Begutachtung. -/
inductive Gegenstand where
  /-- Versicherungsfall der geminderten Arbeitsfähigkeit oder damit zusammenhängende berufliche Rehabilitation. -/
  | gemindertOderReha
  | anderes
  deriving DecidableEq, Repr

/-- Anwesenheit der Vertrauensperson. -/
inductive Vertrauensperson where
  /-- Zuzulassen, Kosten werden nicht ersetzt. -/
  | zuErmoeglichenKostenSelbst
  | keinePflicht
  deriving DecidableEq, Repr

/-- § 307g Abs 3a Satz 1 und 2: Auf Wunsch eine Vertrauensperson bei der Untersuchung.
    @key 10008147/p307g/abs3a/satz1
    @key 10008147/p307g/abs3a/satz2 -/
def vertrauensperson (gewuenscht : Bool) (g : Gegenstand) : Vertrauensperson :=
  if gewuenscht && g == .gemindertOderReha then .zuErmoeglichenKostenSelbst else .keinePflicht

theorem asvg_vertrauensperson :
    vertrauensperson true .gemindertOderReha = .zuErmoeglichenKostenSelbst ∧
    vertrauensperson false .gemindertOderReha = .keinePflicht ∧ vertrauensperson true .anderes = .keinePflicht := by decide

/-- § 307h: Nach Antrag wegen auslaufenden Krankengelds müssen Gutachten innerhalb von sechs Wochen erstellt werden können;
    Fristbeginn nennt der Text nicht (Ergebnis: Wochen).
    @key 10008147/p307h/t1 -/
def gutachtenWochen (antragWegenKrankengeldEnde : Bool) : Option Nat := if antragWegenKrankengeldEnde then some 6 else none

theorem asvg_gutachten_sechs_wochen : gutachtenWochen true = some 6 ∧ gutachtenWochen false = none := by decide

end AustrianLawLean.ASVG.PensionRehabilitation300
