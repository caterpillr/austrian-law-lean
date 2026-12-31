import AustrianLawLean.ASVG.PensionRehabilitation300
import AustrianLawLean.GSVG.KvAnstalt
import AustrianLawLean.GSVG.PvAusgleichszulage
import AustrianLawLean.GSVG.PvErwerbsunfaehigkeit

/-!
# GSVG: Rehabilitation der Pensionsversicherung (§§ 157 bis 168)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 157 (`NOR40280103`),
§ 158 (`NOR40125220`), § 159 (`NOR40114557`), § 160 (`NOR40211378`), § 161 (`NOR12098658`), § 162 (`NOR40080815`),
§ 163 (`NOR40125222`), § 164 (`NOR40229976`), § 164a (`NOR40229977`), § 165 (`NOR12098662`), § 166 (`NOR40210908`),
§ 167 (`NOR12098664`), § 168 (`NOR12098665`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

§ 157 Abs 1 Satz 2 (Alterspension) gilt seit dem Tag nach der Kundmachung des BGBl. I Nr. 62/2026 (§ 428 Abs 1); die RIS-Fassung
`NOR40280103` beginnt am 30. Juli 2026. Für frühere Tage ist die Frage nach der Alterspension `offen`: die Vorfassung
(`NOR40125219`, ergänzend gelesen) nennt Bezieher einer Alterspension nicht.

Personenkreis: Versicherte und Pensionisten der Pensionsversicherung nach dem GSVG; kein Geburtsjahrgang. Zuständigkeit,
Zuzahlung, Übergangsgeld während Ausbildung, Nichtanrechnung, Versagung und Reisekosten stimmen mit dem ASVG (§§ 301 bis
307b ASVG) und § 99a GSVG überein und sind importiert. Eigens gerechnet ist, was abweicht, vor allem das Übergangsgeld:
keine 27-Wochen-Grenze und kein Rehabilitationsgeld, dafür ein Anspruch ab dem Stichtag bei Maßnahmen nach § 131.

Zitate:
* **§ 157 Abs 1 GSVG:** „umfasst die Rehabilitation ausschließlich Maßnahmen der medizinischen Rehabilitation gemäß § 160
  Abs. 1 Z 1 und 1a GSVG.“
* **§ 158 Abs 1 GSVG:** „Der Versicherungsträger gewährt diese Maßnahmen – unbeschadet des § 131 – nach pflichtgemäßem
  Ermessen.“
* **§ 159 Abs 2 GSVG:** „die seit mindestens zehn Monaten mit ihm (ihr) in Hausgemeinschaft lebt“
* **§ 164 Abs 1 GSVG:** „für die Dauer der Gewährung von medizinischen Maßnahmen der Rehabilitation oder einer Ausbildung gemäß
  § 161 Abs. 2 Z. 1 ein Übergangsgeld zu leisten.“
* **§ 164 Abs 3 GSVG:** „mindestens im Ausmaß des jeweils in Betracht kommenden Richtsatzes“
* **§ 165 GSVG:** „besteht kein Anspruch auf eine Leistung aus dem Versicherungsfall der Erwerbsunfähigkeit.“
* **§ 167 GSVG:** „so sind, wenn ihm diese Maßnahmen … zumutbar sind, das Übergangsgeld und allfällige Zuschüsse und Zulagen zu
  versagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §164` 1 Treffer (gelesen). Zu §§ 157 bis 163, 165 bis 168 nicht abgefragt.
VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0134884** (`ECLI:AT:OGH0002:2024:RS0134884`): Das Ruhen des Krankengeldes nach § 143 Abs 1 Z 4 ASVG ist auf das
  Übergangsgeld nach dem GSVG nicht analog anzuwenden. Betrifft das Krankengeld nach dem ASVG, nicht dieses Modul.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 164 Abs 4 Satz 1 nennt Erwerbseinkommen „bzw.“ Geldleistungen nach dem AlVG oder eine Beihilfe; das Modell zieht alle ab,
  die es gibt.
* § 159 nennt keine Vollwaisen und Waisenpensionisten; § 158 Abs 2 nennt Bezieher von Waisenpensionen gesondert.

## Befunde

* **Berufliche Rehabilitation nach § 131 ist ein Anspruch, die übrige Ermessen (`gsvg_reha_anspruch_nach_131`).**
* **Alterspensionisten bekommen seit 30. Juli 2026 nur medizinische Maßnahmen (`gsvg_reha_alterspension`).**
* **Das Übergangsgeld sinkt nicht unter den Richtsatz und wird um Erwerbseinkommen gekürzt (`gsvg_uebergangsgeld_faelle`).**

## Annahmen und Lesarten

* Alterspensionisten: ob auch bei ihnen die Arbeitskraft gesunken sein muss, sagt Satz 2 nicht; gerechnet wie
  `ASVG.PensionRehabilitation300` ohne diese Voraussetzung.
* Übergangsgeld für Personen, die eine Pension beziehen, ohne versichert zu sein: der Text nennt „dem Versicherten“; `offen`.
* Die Berechnungsgrundlage wird in Hundertstelcent gerechnet (keine Rundung); der Anpassungsfaktor ist in Tausendsteln.
* Bei der Zuzahlung zählen nur die unter § 160 Abs 4 eingehobenen Tage gegen die 28; ob Tage nach § 99a mitzählen, ist offen.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die importierten Regeln tragen keine eigenen Mutanten. Das Ergebnis:
* Zwei Überlebende vertauschen die Argumente einer Und-Verknüpfung (`angehoerigenReha`, `versagung`): gleichwertig; daher haben
  beide keinen Killer und `gsvg_reha_angehoerige` keinen brechenden Mutanten.
* `anspruchGegenKrankenkasse`, `foerderHoechstbetrag`, `unterhaltsbeitrag` und `angehoerigenBeitrag` sind reine Weitergaben an
  die ASVG-Regeln und erlauben keinen gültigen Mutanten.

## Nicht modelliert

* @nicht-modelliert p157/abs1/satz3: Aufhebungsvermerk zu Abs 2.
* @nicht-modelliert p157/abs4: Kur und Gesundheitsvorsorge (§§ 100 und 169) zählen nicht zur Rehabilitation; ihre Zuzahlung und Leistungen haben eigene Regeln.
* @nicht-modelliert p160/abs1/z3/satz2: Aufhebungsvermerk zu Z 4.
* @nicht-modelliert p160/abs3: Grundsatzbestimmung zu den Beziehungen zu fondsfinanzierten Krankenanstalten; Folge regeln die Landesgesetze.
* @nicht-modelliert p161/abs1: Ziel der beruflichen Maßnahmen, ohne eigene Rechtsfolge.
* @nicht-modelliert p161/abs2/satz1: Einleitung einer Aufzählung mit ‚insbesondere‘, keine abschließende Liste.
* @nicht-modelliert p161/abs2/z1/satz2: Die Ausbildung dauert, solange das Ziel zu erwarten ist; Prognose ohne Zahl oder Frist.
* @nicht-modelliert p161/abs2/z2: Darlehen und Hilfsmaßnahmen nach Ermessen, ohne Höhe und Voraussetzungen.
* @nicht-modelliert p161/abs2/z3: Hilfe zur Arbeitssuche nach Ermessen, ohne Voraussetzungen.
* @nicht-modelliert p162/abs1: Auffangbegriff der sozialen Maßnahmen über die medizinischen und beruflichen hinaus, ohne eigene Grenze.
* @nicht-modelliert p162/abs2/satz1: Einleitung einer Aufzählung mit ‚insbesondere‘; Kann-Leistungen unter Bedachtnahme auf die wirtschaftlichen Verhältnisse.
* @nicht-modelliert p162/abs2/z1: Darlehen zur Adaptierung der Wohnung nach Ermessen, ohne Höhe.
* @nicht-modelliert p162/abs3: Zuschüsse an Einrichtungen für Versehrtensport, keine Leistung an die versicherte Person.
* @nicht-modelliert p162/abs4: Zuschüsse an Einrichtungen für Beschäftigung im Integrativen Betrieb, keine Leistung an die versicherte Person.
* @nicht-modelliert p163/t1/satz1: Informations- und Beratungspflicht des Trägers ohne eigene Rechtsfolge.
* @nicht-modelliert p163/t1/satz2: Mitwirkungspflicht; die Folge des Entziehens rechnet `versagung` nach § 167.
* @nicht-modelliert p166/abs1/satz2: Kostenersatz zwischen Versicherungsträgern.
* @nicht-modelliert p166/abs2/satz2: Kostenersatz an die durchführenden Einrichtungen.
* @nicht-modelliert p166/abs2/satz3: Pauschbeträge zur Abgeltung zwischen den Stellen.
* @nicht-modelliert p166/abs3: Pauschbeträge zur Abgeltung zwischen den Stellen.
* @nicht-modelliert p168/t1/satz1: Koordinierungspflicht des Trägers ohne Rechtsfolge für Versicherte.
* @nicht-modelliert p168/t1/satz2: Verweis auf § 307c ASVG zur Koordinierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157 bis 168 GSVG (Rehabilitation: Anspruch, medizinisch, Zuzahlung, Übergangsgeld, Versagung), OGH RS0134884 | `gsvg_reha_anspruch_nach_131`, `gsvg_reha_alterspension`, `gsvg_uebergangsgeld_faelle`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvRehabilitation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.PensionRehabilitation300 (Massnahme Traeger)

/-! ## §§ 157 und 158: Aufgaben und Anspruch -/

/-- Wer die Maßnahme für sich begehrt; Angehörige beurteilt `angehoerigenReha`. -/
inductive Person where
  | versichert
  /-- Pension aus dem Versicherungsfall der Erwerbsunfähigkeit. -/
  | erwerbsunfaehigkeitspension
  | alterspension
  deriving DecidableEq, Repr

/-- Beginn des § 157 Abs 1 Satz 2 (Alterspensionisten). -/
def beginnAlterspension : Datum := ⟨2026, 7, 30⟩

/-- § 157 Abs 1: Gehört die Maßnahme zu den Aufgaben? Bei Versicherten und Erwerbsunfähigkeitspensionisten muss die Arbeitskraft
    infolge einer Beeinträchtigung gesunken sein; Alterspensionisten nur medizinische Maßnahmen nach § 160 Abs 1 Z 1 und 1a.
    @key p157/abs1/satz1
    @key p157/abs1/satz2 -/
def aufgabenbereich (tag : Datum) (p : Person) (m : Massnahme) (arbeitskraftHerabgesunken : Wertung) : Wertung :=
  match p with
  | .versichert | .erwerbsunfaehigkeitspension => arbeitskraftHerabgesunken
  | .alterspension =>
    if tag.lt beginnAlterspension then offen else if m = .klinik ∨ m = .ambulant then ja else nein

theorem gsvg_reha_alterspension :
    aufgabenbereich ⟨2026, 7, 30⟩ .alterspension .klinik nein = ja ∧
    aufgabenbereich ⟨2026, 7, 30⟩ .alterspension .ambulant nein = ja ∧
    aufgabenbereich ⟨2026, 7, 30⟩ .alterspension .beruflich ja = nein ∧
    aufgabenbereich ⟨2026, 7, 29⟩ .alterspension .klinik ja = offen ∧
    aufgabenbereich ⟨2027, 1, 1⟩ .versichert .beruflich ja = ja ∧
    aufgabenbereich ⟨2027, 1, 1⟩ .erwerbsunfaehigkeitspension .klinik nein = nein := by decide

/-- § 158 Abs 1 mit § 131: Anspruch auf eine Maßnahme. Berufliche Maßnahmen für Versicherte sind ein Anspruch, wenn § 131
    erfüllt ist (`anspruch131`, aus `GSVG.PvErwerbsunfaehigkeit.rehaAnspruch`); sonst Ermessen (`offen`), außerhalb der Aufgaben
    ausgeschlossen.
    @key p158/abs1/satz1
    @key p158/abs1/satz2 -/
def anspruch (tag : Datum) (p : Person) (m : Massnahme) (arbeitskraftHerabgesunken anspruch131 : Wertung) : Wertung :=
  match aufgabenbereich tag p m arbeitskraftHerabgesunken with
  | nein => nein
  | a => if m = .beruflich ∧ p = .versichert ∧ anspruch131 = ja ∧ a = ja then ja else offen

theorem gsvg_reha_anspruch_nach_131 :
    anspruch ⟨2027, 1, 1⟩ .versichert .beruflich ja
      (GSVG.PvErwerbsunfaehigkeit.rehaAnspruch ⟨2027, 1, 1⟩ ja nein ⟨0, 0, 0, 0⟩ 20) = ja ∧
    anspruch ⟨2027, 1, 1⟩ .versichert .beruflich ja
      (GSVG.PvErwerbsunfaehigkeit.rehaAnspruch ⟨2027, 1, 1⟩ nein nein ⟨0, 0, 0, 0⟩ 20) = offen ∧
    anspruch ⟨2027, 1, 1⟩ .versichert .klinik ja ja = offen ∧ anspruch ⟨2027, 1, 1⟩ .versichert .beruflich nein ja = nein ∧
    anspruch ⟨2027, 1, 1⟩ .versichert .beruflich offen ja = offen ∧
    anspruch ⟨2027, 1, 1⟩ .erwerbsunfaehigkeitspension .beruflich ja ja = offen ∧
    anspruch ⟨2027, 1, 1⟩ .alterspension .beruflich ja ja = nein := by decide +kernel

/-- § 157 Abs 3: Die Rehabilitation umfasst medizinische und berufliche Maßnahmen, soziale nur, soweit zu ihrer Ergänzung
    erforderlich.
    @key p157/abs3 -/
def rehaUmfasst (m : Massnahme) (zurErgaenzungErforderlich : Wertung) : Wertung :=
  if m = .sozial then zurErgaenzungErforderlich else ja

theorem gsvg_reha_umfang :
    rehaUmfasst .sozial nein = nein ∧ rehaUmfasst .sozial ja = ja ∧ rehaUmfasst .sozial offen = offen ∧
    rehaUmfasst .beruflich nein = ja := by decide

/-- § 158 Abs 2: Maßnahmen für Angehörige und behinderte Waisenpensionisten: nur Klinik (§ 160 Abs 1 Z 1) oder soziale
    Maßnahmen (§ 162), nur wenn sonst Auslagen entstünden, die die wirtschaftlichen Verhältnisse übersteigen.
    @key p158/abs2 -/
def angehoerigenReha (m : Massnahme) (behinderung uebersteigtVerhaeltnisse : Wertung) : Wertung :=
  PensionRehabilitation300.angehoerigenReha m behinderung uebersteigtVerhaeltnisse

theorem gsvg_reha_angehoerige :
    angehoerigenReha .klinik ja ja = offen ∧ angehoerigenReha .klinik ja nein = nein ∧
    angehoerigenReha .beruflich ja ja = nein := by decide

/-! ## § 159: Angehörige -/

/-- Wer als Angehörige oder Angehöriger in Frage kommt. -/
inductive Angehoerigkeit where
  | ehegatteOderPartner
  /-- Kind im Sinne des § 83. -/
  | kind (im83 : Wertung)
  /-- Elternteil, Kind, Enkel oder Geschwister, die den Haushalt führen; `imKreis`: zur Verwandtschaft des Abs 2 gehörig;
      `monate`: seit so vielen Monaten in Hausgemeinschaft und unentgeltlich den Haushalt führend; `partnerArbeitsfaehigImHaushalt`:
      ein arbeitsfähiger Ehegatte oder Partner lebt mit; `schonJemand`: eine andere Person ist schon aus diesem Grund Angehörige. -/
  | haushaltsfuehrend (imKreis : Bool) (monate : Nat) (partnerArbeitsfaehigImHaushalt schonJemand : Bool)
  deriving DecidableEq, Repr

/-- § 159: Ehegatten und eingetragene Partner, Kinder im Sinne des § 83, und eine haushaltsführende Person nach mindestens zehn
    Monaten, wenn kein arbeitsfähiger Partner im Haushalt lebt; aus diesem Grund nur eine.
    @key p159/abs1
    @key p159/abs2/satz1
    @key p159/abs2/satz2 -/
def angehoeriger : Angehoerigkeit → Wertung
  | .ehegatteOderPartner => ja
  | .kind w => w
  | .haushaltsfuehrend kreis monate partner schon => ofBool (kreis && decide (10 ≤ monate) && !partner && !schon)

theorem gsvg_reha_angehoeriger :
    angehoeriger .ehegatteOderPartner = ja ∧ angehoeriger (.kind offen) = offen ∧
    angehoeriger (.haushaltsfuehrend true 10 false false) = ja ∧ angehoeriger (.haushaltsfuehrend true 9 false false) = nein ∧
    angehoeriger (.haushaltsfuehrend true 10 true false) = nein ∧ angehoeriger (.haushaltsfuehrend true 10 false true) = nein ∧
    angehoeriger (.haushaltsfuehrend false 24 false false) = nein := by decide

/-! ## § 160: medizinische Maßnahmen -/

/-- Art der medizinischen Maßnahme nach § 160 Abs 1. -/
inductive Medizinisch where
  | krankenanstalt
  | ambulant
  | hilfsmittel
  /-- Ärztliche Hilfe, Heilmittel und Heilbehelfe; `imZusammenhang`: unmittelbar im Anschluss oder im Zusammenhang mit einer
      Maßnahme der Z 1 oder 2 erforderlich. -/
  | aerztlicheHilfe (imZusammenhang : Wertung)
  deriving DecidableEq, Repr

/-- § 160 Abs 1: Gehört die Leistung zu den medizinischen Maßnahmen?
    @key p160/abs1/satz1
    @key p160/abs1/z1
    @key p160/abs1/z1a
    @key p160/abs1/z2
    @key p160/abs1/z3/satz1 -/
def medizinischUmfasst : Medizinisch → Wertung
  | .krankenanstalt => ja
  | .ambulant => ja
  | .hilfsmittel => ja
  | .aerztlicheHilfe w => w

theorem gsvg_reha_medizinisch :
    medizinischUmfasst .krankenanstalt = ja ∧ medizinischUmfasst .ambulant = ja ∧ medizinischUmfasst .hilfsmittel = ja ∧
    medizinischUmfasst (.aerztlicheHilfe nein) = nein ∧
    medizinischUmfasst (.aerztlicheHilfe offen) = offen := by decide

/-- § 160 Abs 1 Schlussteil: Reise- und Transportkosten ‚können‘ nach der Satzung übernommen werden.
    @key p160/abs1/s1 -/
def reisekosten (beiZ1bis3OderAnpassung : Bool) : Wertung := GSVG.KvAnstalt.rehaReisekosten beiZ1bis3OderAnpassung

/-- § 160 Abs 2 Satz 1: Der Pensionsversicherungsträger gewährt, soweit nicht eine Krankenversicherung gewährt.
    @key p160/abs2/satz1 -/
def zustaendig (ausKrankenversicherung : Bool) : Traeger := PensionRehabilitation300.zustaendig ausKrankenversicherung

/-- § 160 Abs 2 Satz 2 bis 4: Ab dem angezeigten Tag der Übernahme kein Anspruch mehr gegen die andere Krankenversicherung.
    @key p160/abs2/satz2
    @key p160/abs2/satz3
    @key p160/abs2/satz4 -/
def anspruchGegenKrankenkasse (uebernahmeAb : Option Datum) (tag : Datum) : Wertung :=
  PensionRehabilitation300.anspruchGegenKrankenkasse uebernahmeAb tag

/-- § 160 Abs 4 mit § 99a Abs 7 Satz 2 bis 4: Zuzahlung (Cent) für einen Aufenthalt in einer Rehabilitationsanstalt nach
    Abs 1 Z 1, höchstens 28 Tage je Kalenderjahr; bei besonderer sozialer Schutzbedürftigkeit nach Richtlinien weniger (`none`).
    Für andere Maßnahmen verlangt der Absatz keine.
    @key p160/abs4/satz1
    @key p160/abs4/satz2 -/
def zuzahlung (jahr einkommenMonat bisherImJahr neu : Nat) (inKrankenanstaltZ1 sozialSchutzbeduerftig : Bool) : Option Nat :=
  GSVG.KvAnstalt.zuzahlungRehaGesamt jahr einkommenMonat bisherImJahr neu inKrankenanstaltZ1 sozialSchutzbeduerftig

theorem gsvg_reha_zuzahlung_pv :
    zuzahlung 2027 193295 0 1 true false = some 1157 ∧ zuzahlung 2027 193296 0 1 true false = some 1983 ∧
    zuzahlung 2027 300000 0 35 true false = some 78708 ∧ zuzahlung 2027 300000 28 14 true false = some 0 ∧
    zuzahlung 2027 300000 0 14 false false = some 0 ∧ zuzahlung 2027 300000 0 14 true true = none ∧
    zuzahlung 2028 300000 0 14 true false = none ∧ zustaendig true = .krankenversicherung ∧
    reisekosten true = offen := by decide

/-! ## §§ 161 und 162: berufliche und soziale Maßnahmen -/

/-- § 161 Abs 2 Z 1 Satz 1: Ausbildung für einen neuen Beruf nur, soweit im bisherigen oder einem zumutbaren wesentlich
    beeinträchtigt; dann nach Ermessen.
    @key p161/abs2/z1/satz1 -/
def ausbildungNeuerBeruf (wesentlichBeeintraechtigt : Wertung) : Wertung :=
  if wesentlichBeeintraechtigt = nein then nein else offen

theorem gsvg_reha_neuer_beruf :
    ausbildungNeuerBeruf nein = nein ∧ ausbildungNeuerBeruf ja = offen ∧ ausbildungNeuerBeruf offen = offen := by decide

/-- § 162 Abs 2 Z 2: Zuschuss zum Führerschein und Darlehen für ein Auto nur, wenn das öffentliche Verkehrsmittel wegen der
    Behinderung nicht zumutbar ist; auch dann Ermessen.
    @key p162/abs2/z2/satz1
    @key p162/abs2/z2/lita
    @key p162/abs2/z2/litb -/
def autoHilfe (oeffentlichesNichtZumutbar : Wertung) : Wertung := if oeffentlichesNichtZumutbar = nein then nein else offen

/-- § 162 Abs 5: Höchstbetrag der Förderungen je Geschäftsjahr: 0,005 vT der Beitragserträge.
    @key p162/abs5 -/
def foerderHoechstbetrag (beitragsErtraege : Nat) : Nat := PensionRehabilitation300.foerderHoechstbetrag beitragsErtraege

theorem gsvg_reha_auto :
    autoHilfe nein = nein ∧ autoHilfe ja = offen ∧ foerderHoechstbetrag 1000000000 = 5000 := by decide

/-! ## § 164: Übergangsgeld -/

/-- Anlass des Übergangsgeldes. -/
inductive Anlass where
  | medizinisch
  /-- Ausbildung nach § 161 Abs 2 Z 1. -/
  | ausbildung
  /-- Berufliche Maßnahme nach § 131. -/
  | beruflichNach131
  /-- Andere Maßnahmen, etwa soziale oder Darlehen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 164 Abs 1: Anspruch dem Grunde nach für Versicherte während medizinischer Maßnahmen, einer Ausbildung oder einer
    beruflichen Maßnahme nach § 131; andere Anlässe nennt der Absatz nicht. Für Pensionisten, die nicht versichert sind, `offen`.
    @key p164/abs1/satz1
    @key p164/abs1/satz2 -/
def uebergangsgeldDemGrunde (a : Anlass) (versichert : Bool) : Wertung :=
  if a = .andere then nein else if versichert then ja else offen

/-- § 164 Abs 1: Ab wann: bei Maßnahmen nach § 131 ab dem Stichtag, sonst für die Dauer der Gewährung. -/
def uebergangsgeldAb (a : Anlass) (massnahmeBeginn stichtag : Datum) : Option Datum :=
  match a with
  | .beruflichNach131 => some stichtag
  | .andere => none
  | _ => some massnahmeBeginn

/-- § 164 Abs 2: Berechnungsgrundlage in Hundertstelcent: die Erwerbsunfähigkeitspension, die zu diesem Zeitpunkt gebührt hätte,
    für den Ehegatten oder eingetragenen Partner um 10, je weiteren Angehörigen (§ 83) um 5 vH erhöht.
    @key p164/abs2/satz1
    @key p164/abs2/satz2 -/
def berechnungsgrundlage (pension : Nat) (partner : Bool) (sonstige : Nat) : Nat :=
  PensionRehabilitation300.berechnungsgrundlageHundertstel pension partner sonstige

/-- § 164 Abs 2 letzter Satz: Anpassung mit dem Anpassungsfaktor (Tausendstel) ab 1. Jänner; Ergebnis in Hunderttausendstelcent,
    nichts gerundet. -/
def angepasst (betragHundertstel faktorTausendstel : Nat) : Nat := betragHundertstel * faktorTausendstel

/-- § 164 Abs 4: Angerechnet werden Erwerbseinkommen, Leistungen nach dem AlVG und die Beihilfe des Arbeitsmarktservice; nie
    unter 0. Alle Werte in Hundertstelcent.
    @key p164/abs4/satz1 -/
def auszahlung (gebuehrt erwerb alvg beihilfe : Nat) : Nat := PensionRehabilitation300.auszahlung gebuehrt erwerb 0 alvg beihilfe

/-- § 164 Abs 4 Satz 2: Erwerbseinkommen aus einem land(forst)wirtschaftlichen Betrieb nach § 149 Abs 5 und 6.
    @key p164/abs4/satz2 -/
def erwerbAusBetrieb (versicherungswertCent anteil ganz : Nat) : Option Nat :=
  GSVG.PvAusgleichszulage.landwirtschaftEinkommen versicherungswertCent anteil ganz

/-- § 164 Abs 1 bis 4 (Eingaben in Cent je Monat, Ergebnis in Hundertstelcent): Übergangsgeld: Berechnungsgrundlage, mindestens
    der maßgebende Richtsatz, abzüglich der Anrechnungen; `none` ohne Anspruch oder wenn offen.
    @key p164/abs3 -/
def uebergangsgeld (a : Anlass) (versichert : Bool) (pension : Nat) (partner : Bool) (sonstige richtsatz erwerb alvg beihilfe : Nat) :
    Option Nat :=
  if uebergangsgeldDemGrunde a versichert = ja then
    some (auszahlung (PensionRehabilitation300.mindestens (berechnungsgrundlage pension partner sonstige) (richtsatz * 100) 0)
      (erwerb * 100) (alvg * 100) (beihilfe * 100))
  else none

theorem gsvg_uebergangsgeld_faelle :
    uebergangsgeld .medizinisch true 200000 true 2 135157 0 0 0 = some 24000000 ∧
    uebergangsgeld .medizinisch true 100000 false 0 135157 0 0 0 = some 13515700 ∧
    uebergangsgeld .ausbildung true 200000 false 0 135157 50000 10000 5000 = some 13500000 ∧
    uebergangsgeld .beruflichNach131 true 100000 false 0 135157 200000 0 0 = some 0 ∧
    uebergangsgeld .andere true 200000 false 0 135157 0 0 0 = none ∧
    uebergangsgeld .medizinisch false 200000 false 0 135157 0 0 0 = none ∧
    uebergangsgeld .medizinisch true 0 false 0 0 0 0 0 = some 0 ∧
    uebergangsgeldDemGrunde .medizinisch false = offen ∧ uebergangsgeldDemGrunde .andere false = nein ∧
    uebergangsgeldAb .beruflichNach131 ⟨2027, 5, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧
    uebergangsgeldAb .medizinisch ⟨2027, 5, 1⟩ ⟨2027, 3, 1⟩ = some ⟨2027, 5, 1⟩ ∧
    uebergangsgeldAb .andere ⟨2027, 5, 1⟩ ⟨2027, 3, 1⟩ = none ∧
    angepasst 13515700 1033 = 13961718100 ∧ erwerbAusBetrieb 100000 1 2 = some 35000 := by decide

/-- § 164 Abs 5: Beitrag zum Unterhalt während der Ausbildung, soweit anderes Einkommen die bisherige Lebensführung nicht
    deckt.
    @key p164/abs5 -/
def unterhaltsbeitrag (andereEinkuenfteReichen : Wertung) : Wertung :=
  PensionRehabilitation300.unterhaltsbeitrag andereEinkuenfteReichen

/-- § 164 Abs 6: Beitrag während der Rehabilitation eines Angehörigen nur bei erheblicher Mehrbelastung.
    @key p164/abs6 -/
def angehoerigenBeitrag (erheblicheMehrbelastung : Wertung) : Wertung :=
  PensionRehabilitation300.angehoerigenBeitrag erheblicheMehrbelastung

/-- § 164a: Übergangsgeld während einer beruflichen Ausbildung wird nicht auf die Notstandshilfe angerechnet.
    @key p164a/t1 -/
def aufNotstandshilfeAngerechnet (beruflicheAusbildung : Bool) : Wertung :=
  PensionRehabilitation300.aufNotstandshilfeAngerechnet beruflicheAusbildung

theorem gsvg_uebergangsgeld_beitraege :
    unterhaltsbeitrag ja = nein ∧ unterhaltsbeitrag nein = offen ∧ angehoerigenBeitrag nein = nein ∧
    aufNotstandshilfeAngerechnet true = nein := by decide

/-! ## §§ 165 bis 167: Pension, Übertragung, Versagung -/

/-- § 165: Während der Rehabilitation kein Anspruch auf eine Erwerbsunfähigkeitsleistung; eine vorher angefallene bleibt.
    @key p165/t1/satz1
    @key p165/t1/satz2 -/
def pensionWaehrendReha (vorherAngefallen : Bool) : Wertung := PensionRehabilitation300.pensionWaehrendReha false vorherAngefallen

/-- § 166 Abs 1 und 2: Darf die Durchführung übertragen werden? Medizinische Maßnahmen an die Krankenversicherung einer nicht
    beim Träger versicherten Person, berufliche an eine Einrichtung oder das Arbeitsmarktservice; soziale nennt der Text nicht.
    @key p166/abs1/satz1
    @key p166/abs2/satz1 -/
def uebertragbar (m : Massnahme) (beimTraegerKrankenversichert : Bool) : Wertung :=
  match m with
  | .beruflich => offen
  | .sozial => offen
  | _ => if beimTraegerKrankenversichert then nein else offen

/-- § 167: Versagung von Übergangsgeld und Zuschüssen bei Entziehen oder Vereiteln, wenn die Maßnahme zumutbar ist.
    @key p167/t1 -/
def versagung (entzogenOderVereitelt zumutbar : Wertung) : Wertung := PensionRehabilitation300.versagung entzogenOderVereitelt zumutbar

theorem gsvg_reha_pension_und_versagung :
    pensionWaehrendReha false = nein ∧ pensionWaehrendReha true = ja ∧ uebertragbar .klinik true = nein ∧
    uebertragbar .klinik false = offen ∧ uebertragbar .beruflich true = offen ∧ uebertragbar .sozial true = offen ∧
    versagung ja ja = ja ∧ versagung ja nein = nein ∧ versagung ja offen = offen ∧ versagung nein ja = nein := by decide

end AustrianLawLean.GSVG.PvRehabilitation
