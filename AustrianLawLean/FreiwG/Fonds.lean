import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Anerkennungsfonds für freiwilliges Engagement (§§ 36 bis 41 FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 36 (`NOR40254786`), § 37 (`NOR40254787`), § 38 (`NOR40254788`), § 39
(`NOR40254789`), § 41 (`NOR40254791`). § 39 ab 1. Jänner 2027 (`NOR40282481`, BGBl. I Nr. 126/2026) berichtigt nur die Schreibweise. Frühere Fassungen, im RIS gelesen: §§ 36 bis 41 bis 31. 8. 2023; § 36
Abs 1a besteht erst seit 2020 (BGBl. I Nr. 41/2020, § 46 Abs 12).

Zitate:
* **§ 36 Abs 2 FreiwG:** „Empfänger bzw. Empfängerinnen von Zuwendungen aus dem Fonds können 1. österreichische
  Staatsbürger bzw. Staatsbürgerinnen oder Menschen, die ihren ständigen Aufenthalt im Bundesgebiet haben, oder
  2. inländische juristische Personen sein.“
* **§ 38 Abs 1 und 2 FreiwG:** „Auf die Gewährung von Zuwendungen besteht kein Rechtsanspruch.“ …
  „Zuwendungen dürfen nur auf Grund eines Antrages, eines Vorschlags des Bundesministers bzw. der Bundesministerin
  für Soziales, Gesundheit, Pflege und Konsumentenschutzes oder des Österreichischen Freiwilligenrats gewährt
  werden und sind stets an den Nachweis der widmungsgemäßen Verwendung zu binden.“
* **§ 39 Z 1 FreiwG:** „er vom Empfänger bzw. von der Empfängerin der Zuwendung über wesentliche Umstände
  unvollständig oder falsch unterrichtet wird;“
* **§ 39 Z 4 FreiwG:** „vom Empfänger bzw. von der Empfängerin der Zuwendung die Überprüfung der widmungsgemäßen
  Verwendung vereitelt wird.“

## Geltungsbeginn

§§ 36 bis 41 gelten in der geltenden Fassung seit 1. 9. 2023 (§ 46 Abs 16), in der Sache seit 1. 6. 2012 (Abs 1;
die früheren Fassungen weichen in den modellierten Regeln nur durch Bezeichnungen ab). § 36 Abs 1a gilt seit dem
15. 5. 2020 (§ 46 Abs 12; im RIS ab diesem Tag, `NOR40222975`).

## Lesarten

* **§ 39 Z 2:** Nicht durchgeführt genügt ohne Verschulden; bei nicht rechtzeitiger Durchführung braucht es
  Verschulden („nicht oder durch Verschulden … nicht rechtzeitig“, **Lesart**).
* **§ 39 Z 3:** Widmungswidrige Verwendung ohne Verschulden, nicht eingehaltene Bedingungen nur bei Verschulden.
* **§ 39** ordnet an, was der Fonds sich vor der Gewährung auszubedingen hat. `klauselGrund` sagt, ob ein Fall unter
  diese Klausel fällt, nicht, ob eine Rückforderung im Einzelfall durchsetzbar ist.
* **Juristische Person „inländisch“**: Tatsache; **ständiger Aufenthalt** natürlicher Personen ebenso.
* Die innovativen Maßnahmen, besonderen Aktivitäten oder Initiativen (§ 36 Abs 1) sind eine Wertung.
* **§ 36 Abs 1a** („können auch … gewährt werden“) liest das Modell als eigenen Zweck neben Abs 1: Im
  Notstandszusammenhang braucht es für anerkannte Träger und Freiwilligenorganisationen (juristische Personen) den
  Beitrag nach Abs 1 nicht (**Lesart**).
* **Gemeinnützigkeit (§ 36 Abs 3):** „ausschließlich gemeinnützigen Zwecken“ ist eine Wertung für jede Zuwendung.
* **Richtlinien (§ 37):** Ob die Voraussetzungen der Richtlinien erfüllt sind, prüft das Modell nicht;
  `gesetzlicheSchranken` sagt nur, ob die Schranken der §§ 36 und 38 eingehalten sind.
* **Verschulden** an der Verspätung und an der verletzten Bedingung sind zwei getrennte Wertungen.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG §36"`, `"FreiwG §38"` und `"FreiwG §39"` bei Justiz, VwGH und BVwG (je 0
Treffer). Keine Rechtsprechung gefunden.

## Befunde

* **Verschulden zählt nicht bei allen Gründen gleich (`verschulden_nur_teilweise`).** Ein ohne Verschulden nicht
  durchgeführtes Vorhaben fällt unter § 39 Z 2, eine ohne Verschulden verspätete Durchführung nicht.

## Nicht modelliert

* Rechtspersönlichkeit, Sitz und Gemeinnützigkeit des Fonds (§ 36 Abs 3), Höhe und Art der Zuwendungen nach den
  Richtlinien (§ 37 Abs 1), das Einbringen der Ansuchen (§ 40), die abgabenrechtliche Stellung (§ 42), Verwaltung
  und Kosten (§§ 43, 44). Die Mittel des § 41: Die Zuwendung des Bundes steht in `FreiwG.Organisation`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36 bis 39 FreiwG | `verschulden_nur_teilweise`, `natuerliche_person_ohne_bezug`

namespace AustrianLawLean.FreiwG.Fonds

open Grundlagen Grundlagen.Wertung

/-! ## Empfänger (§ 36 Abs 1, 1a und 2) -/

/-- Wer eine Zuwendung bekommen soll. -/
inductive Empfaenger where
  /-- Natürliche Person mit österreichischer Staatsbürgerschaft oder ständigem Aufenthalt im Bundesgebiet. -/
  | natuerlich (staatsbuerger staendigerAufenthalt : Bool)
  /-- Juristische Person; `inlaendisch`: mit dem Inland verbunden (Tatsache). -/
  | juristisch (inlaendisch : Bool)
  deriving DecidableEq, Repr

/-- § 36 Abs 2: Kann die Person Empfängerin sein? -/
def Empfaenger.zulaessig : Empfaenger → Bool
  | .natuerlich s a => s || a
  | .juristisch i => i

/-- Juristische Person? Anerkannte Träger und Freiwilligenorganisationen (§ 36 Abs 1a) sind juristische Personen
    (§ 3 Abs 1, § 8 Abs 1). -/
def Empfaenger.istJuristisch : Empfaenger → Bool
  | .natuerlich _ _ => false
  | .juristisch _ => true

/-- Eine natürliche Person ohne Staatsbürgerschaft und ohne ständigen Aufenthalt kann es nicht sein. -/
theorem natuerliche_person_ohne_bezug : (Empfaenger.natuerlich false false).zulaessig = false := rfl

example : (Empfaenger.natuerlich true false).zulaessig = true ∧
    (Empfaenger.natuerlich false true).zulaessig = true ∧
    (Empfaenger.juristisch true).zulaessig = true ∧ (Empfaenger.juristisch false).zulaessig = false := by decide

/-! ## Gewährung (§§ 36, 38) -/

/-- § 38 Abs 2: Worauf die Gewährung beruhen muss. -/
inductive Anlass where
  /-- Antrag. -/
  | antrag
  /-- Vorschlag der Bundesministerin oder des Bundesministers. -/
  | vorschlagMinister
  /-- Vorschlag des Österreichischen Freiwilligenrates. -/
  | vorschlagRat
  deriving DecidableEq, Repr

/-- Eine beabsichtigte Zuwendung. -/
structure Zuwendung where
  /-- Empfängerin oder Empfänger. -/
  empfaenger : Empfaenger
  /-- § 38 Abs 2: Antrag oder Vorschlag; `none`: keiner. -/
  anlass : Option Anlass
  /-- § 38 Abs 2: an den Nachweis der widmungsgemäßen Verwendung gebunden. -/
  nachweisGebunden : Bool
  /-- § 36 Abs 1: innovative Maßnahmen, besondere Aktivitäten oder Initiativen (Wertung). -/
  beitragZumEngagement : Wertung := .offen
  /-- § 36 Abs 3: dient ausschließlich gemeinnützigen Zwecken (Wertung). -/
  gemeinnuetzig : Wertung := .offen
  /-- § 36 Abs 1a: Zusammenhang mit Elementarereignis, Unglücksfall oder Notstand (Tatsache). -/
  notstandsZusammenhang : Bool
  /-- § 36 Abs 1a: Empfängerin ist anerkannter Träger oder Freiwilligenorganisation (Tatsache). -/
  traegerOderOrganisation : Bool
  deriving DecidableEq, Repr

/-- §§ 36 und 38 am Tag `stichtag` (`none` vor dem 1. 6. 2012; Abs 1a erst seit 15. 5. 2020): Sind die gesetzlichen Schranken eingehalten? Empfängerkreis, Antrag oder Vorschlag und
    Nachweisbindung sind Voraussetzungen; dazu die Gemeinnützigkeit und entweder der Zweck des § 36 Abs 1 (Wertung)
    oder der Notstandsfall des Abs 1a (Lesart). Die Richtlinien (§ 37) sind nicht geprüft; ein Anspruch besteht nie
    (§ 38 Abs 1). -/
def Zuwendung.gesetzlicheSchranken (stichtag : Datum) (z : Zuwendung) : Option Wertung :=
  if Datum.lt stichtag ⟨2012, 6, 1⟩ then none
  else some (
    if !z.empfaenger.zulaessig || z.anlass.isNone || !z.nachweisGebunden then .nein
    else Wertung.und z.gemeinnuetzig
      (if Datum.le ⟨2020, 5, 15⟩ stichtag && z.notstandsZusammenhang && z.traegerOderOrganisation &&
          z.empfaenger.istJuristisch then .ja
       else z.beitragZumEngagement))

/-- Eine Zuwendung, deren Voraussetzungen bis auf den Zweck feststehen. -/
def musterZuwendung : Zuwendung :=
  { empfaenger := .juristisch true, anlass := some .antrag, nachweisGebunden := true, gemeinnuetzig := .ja,
    notstandsZusammenhang := false, traegerOderOrganisation := false }

/-- Ohne Antrag und Vorschlag keine Zuwendung, gleich was sonst vorliegt. -/
theorem ohne_anlass_nein (t : Datum) (z : Zuwendung) (ht : Datum.lt t ⟨2012, 6, 1⟩ = false) (h : z.anlass = none) :
    z.gesetzlicheSchranken t = some .nein := by
  simp [Zuwendung.gesetzlicheSchranken, ht, h]

example : musterZuwendung.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .offen ∧
    { musterZuwendung with beitragZumEngagement := .ja }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .ja ∧
    { musterZuwendung with beitragZumEngagement := .nein }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .nein ∧
    { musterZuwendung with anlass := none }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .nein ∧
    { musterZuwendung with anlass := some .vorschlagRat, beitragZumEngagement := .ja }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .ja ∧
    { musterZuwendung with nachweisGebunden := false, beitragZumEngagement := .ja }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .nein ∧
    { musterZuwendung with empfaenger := .juristisch false, beitragZumEngagement := .ja }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .nein ∧
    { musterZuwendung with notstandsZusammenhang := true, traegerOderOrganisation := true }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .ja ∧
    { musterZuwendung with notstandsZusammenhang := true }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .offen ∧
    { musterZuwendung with traegerOderOrganisation := true }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .offen ∧
    { musterZuwendung with gemeinnuetzig := .offen, beitragZumEngagement := .ja }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .offen ∧
    { musterZuwendung with gemeinnuetzig := .nein, beitragZumEngagement := .ja }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .nein ∧
    { musterZuwendung with
        empfaenger := .natuerlich true true, notstandsZusammenhang := true,
        traegerOderOrganisation := true }.gesetzlicheSchranken ⟨2026, 1, 1⟩ = some .offen := by decide

/-- Die Grenzen: vor 2012 nichts, der Notstandsfall erst ab 15. 5. 2020. -/
def notstandsZuwendung : Zuwendung :=
  { musterZuwendung with notstandsZusammenhang := true, traegerOderOrganisation := true }

example : notstandsZuwendung.gesetzlicheSchranken ⟨2012, 5, 31⟩ = none ∧
    notstandsZuwendung.gesetzlicheSchranken ⟨2020, 5, 14⟩ = some .offen ∧
    notstandsZuwendung.gesetzlicheSchranken ⟨2020, 5, 15⟩ = some .ja := by decide

/-! ## Richtlinien (§ 37 Abs 2) -/

/-- § 37 Abs 2: Die Richtlinien haben Voraussetzungen, Art und Höhe zu regeln. -/
def richtlinienInhaltVollstaendig (voraussetzungen art hoehe : Bool) : Bool := voraussetzungen && art && hoehe

example : richtlinienInhaltVollstaendig true true true = true ∧
    richtlinienInhaltVollstaendig false true true = false ∧ richtlinienInhaltVollstaendig true false true = false ∧
    richtlinienInhaltVollstaendig true true false = false := by decide

/-! ## Vorbehalt der Rückzahlung (§ 39) -/

/-- Was vorgefallen ist. -/
structure Vorfall where
  /-- Z 1: über wesentliche Umstände unvollständig oder falsch unterrichtet. -/
  falschUnterrichtet : Bool
  /-- Z 2: das geförderte Vorhaben wird nicht durchgeführt. -/
  nichtDurchgefuehrt : Bool
  /-- Z 2: nicht rechtzeitig durchgeführt. -/
  verspaetet : Bool
  /-- Z 3: Zuwendung widmungswidrig verwendet. -/
  widmungswidrig : Bool
  /-- Z 3: Bedingungen nicht eingehalten. -/
  bedingungVerletzt : Bool
  /-- Z 2: Verschulden an der Verspätung (Wertung). -/
  verschuldenVerspaetung : Wertung := .offen
  /-- Z 3: Verschulden an der Nichteinhaltung der Bedingungen (Wertung). -/
  verschuldenBedingung : Wertung := .offen
  /-- Z 4: Überprüfung der widmungsgemäßen Verwendung vereitelt. -/
  pruefungVereitelt : Bool
  deriving DecidableEq, Repr

/-- § 39: Fällt der Vorfall unter eine der vier Ziffern, für die die Rückzahlung (oder das Unterbleiben der
    Auszahlung) auszubedingen ist? Feststehende Gründe gehen den offenen Verschuldensfragen vor. -/
def Vorfall.klauselGrund (v : Vorfall) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (v.falschUnterrichtet || v.nichtDurchgefuehrt || v.widmungswidrig || v.pruefungVereitelt))
    (Wertung.oder (Wertung.und (Wertung.ofBool v.verspaetet) v.verschuldenVerspaetung)
      (Wertung.und (Wertung.ofBool v.bedingungVerletzt) v.verschuldenBedingung))

/-- Nichts vorgefallen. -/
def musterVorfall : Vorfall :=
  { falschUnterrichtet := false, nichtDurchgefuehrt := false, verspaetet := false, widmungswidrig := false,
    bedingungVerletzt := false, pruefungVereitelt := false }

/-- **Satz (Verschulden):** Ohne Verschulden ist eine Nichtdurchführung ein Grund, eine Verspätung nicht. -/
theorem verschulden_nur_teilweise :
    { musterVorfall with nichtDurchgefuehrt := true, verschuldenVerspaetung := .nein }.klauselGrund = .ja ∧
    { musterVorfall with verspaetet := true, verschuldenVerspaetung := .nein }.klauselGrund = .nein ∧
    { musterVorfall with verspaetet := true, verschuldenVerspaetung := .ja }.klauselGrund = .ja ∧
    { musterVorfall with verspaetet := true }.klauselGrund = .offen ∧
    { musterVorfall with bedingungVerletzt := true, verschuldenBedingung := .nein }.klauselGrund = .nein ∧
    { musterVorfall with bedingungVerletzt := true, verschuldenBedingung := .ja }.klauselGrund = .ja ∧
    { musterVorfall with widmungswidrig := true }.klauselGrund = .ja := by decide

/-- Das Verschulden an der Verspätung trägt nicht die verletzte Bedingung und umgekehrt. -/
example : musterVorfall.klauselGrund = .nein ∧
    { musterVorfall with
        verspaetet := true, verschuldenVerspaetung := .nein, verschuldenBedingung := .ja }.klauselGrund = .nein ∧
    { musterVorfall with
        bedingungVerletzt := true, verschuldenBedingung := .nein, verschuldenVerspaetung := .ja }.klauselGrund = .nein ∧
    { musterVorfall with falschUnterrichtet := true }.klauselGrund = .ja ∧
    { musterVorfall with pruefungVereitelt := true }.klauselGrund = .ja := by decide

end AustrianLawLean.FreiwG.Fonds
