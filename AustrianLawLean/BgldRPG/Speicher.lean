import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumOrdnung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Batteriespeicher (§§ 22h, 22i Bgld. RPG 2019)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der am 31. Dezember 2026 geltenden Fassung, CC BY 4.0. Burgenländisches Raumplanungsgesetz 2019,
Gesetzesnummer `20001224`: § 22h (`LBG40029754`, seit 29. Oktober 2026), § 22i (`LBG40029755`, seit 29. Oktober 2026); zur Begriffsbestimmung § 2a Abs 1
Z 5, 6 (`LBG40029836`, seit 22. Dezember 2026). Die Rechenzentren (§§ 22j, 22k) stehen in `BgldRPG/Rechenzentren.lean`.

Zitate (wörtlich):
* **§ 22h Abs 1 Satz 2:** „Batterie-Energiespeicheranlagen in, an oder auf Gebäuden bleiben von den Bestimmungen dieses Paragraphen unberührt.“
* **§ 22h Abs 2 letzter Satz:** „Die durch die Batterie-Energiespeicheranlage sowie die weiteren Anlagenkomponenten neu versiegelte Fläche darf 0,5 % der jeweiligen gemäß § 22d Abs. 3 festgelegten Eignungszonenfläche oder der jeweiligen Widmungsfläche nicht überschreiten.“
* **§ 22i Abs 2 Satz 1:** „Eine dauernde Einstellung des Betriebes liegt jedenfalls vor, wenn die Batterie-Energiespeicheranlage über einen Zeitraum von mehr als zwei Jahren nicht betrieben wurde und nicht glaubhaft gemacht wird, dass der Betrieb innerhalb angemessener Frist wieder aufgenommen wird.“

Verhältnis zum Erneuerbaren-Ausbau-Beschleunigungsgesetz (EABG, ab 1. 1. 2027): Das EABG ordnet für Energieanlagen das
Genehmigungs- und Anzeigeverfahren neu; es ist nicht anzuwenden, wenn ein erforderliches Genehmigungsverfahren vor dem
1. Jänner 2027 eingeleitet wurde (§ 63 Abs 1 Satz 1, § 62 Abs 2 Satz 2). Ob es Widmungs- und Flächenregeln der §§ 22h,
22i verdrängt, ist hier nicht geprüft.

## Geltungsbeginn

§ 59 Abs 18 (LGBl. Nr. 72/2026) ordnet für §§ 22h, 22i den der Kundmachung folgenden Tag an; laut RIS ab 29. Oktober 2026. Davor
antwortet jede Prüfung `nichtGeregelt` bzw. `none`. Übergangsbestimmungen für bestehende Anlagen nennt § 56 dafür nicht; ob §
22i bestehende Speicher oder Stillstandszeiten vor diesem Tag trifft, entscheidet das Modell nicht (`offen`). § 56 Abs 12 (bereits
gewidmete Flächen) macht ein `unzulaessig` außerhalb der Speicherzone höchstens `offen`; die 0,5 % und die Widmung mit Zusatz bleiben.

## Rechtsprechung

Die Bestimmungen sind neu; in der nächtlichen Sammlung des RIS zum Gesetz (31. Dezember 2026) kein Rechtssatz dazu.

## Befunde

* **Windhybrid und Alleinstellung brauchen die Speicherzone (`windhybrid_nur_speicherzone`):** Ein Speicher an einer Windkraftanlage
  darf nach Abs 3 nur in einer Batterie-Energiespeicher-Eignungszone stehen, auch wenn er in einer Windkraft-Eignungszone liegt.
* **Zwei Jahre sind nicht genug (`genau_zwei_jahre`):** Die Vermutung der dauernden Einstellung setzt mehr als zwei Jahre Stillstand
  voraus; am Tag genau zwei Jahre nach dem letzten Betrieb greift sie noch nicht.

## Annahmen (Lesarten)

(1) „mehr als zwei Jahre“: ab dem Tag nach dem Ablauf von zwei Jahren seit dem letzten Betrieb. (2) Für Stand-alone-Anlagen bis
25 MWh treten die Zonenbindung (Satz 1) und die Sonderwidmung (Satz 2) zusammen. (3) „jedenfalls“ (§ 22i) nennt
einen Fall; fehlt er, folgt daraus nicht, dass der Betrieb nicht dauernd eingestellt ist (`offen`). (4) Ein
Speicher an einer Photovoltaikanlage, der nur in einer Speicher-Eignungszone liegt, ist `offen`; außerhalb jeder genannten Fläche
`unzulaessig` („nach Maßgabe der folgenden Bestimmungen zulässig“, Abs 1 Satz 1). (5) Dient ein Speicher zugleich einem Betrieb
(Abs 5), gelten beide Absätze; wo der eine erlaubt und der andere verbietet (etwa Alleinstellung in der Photovoltaik-Zone oder
Hybridanlage auf Sonderwidmung ohne Zone), ist das Ergebnis `offen`. Die 0,5 % des Abs 2 bleiben für Photovoltaik-Hybride.

## Nicht modelliert

Der Inhalt der Verordnung über Speicher-Eignungszonen (§ 22h Abs 7, 8) und ihre Kenntlichmachung (Abs 9), das öffentliche Interesse (Abs 10),
der Rückbauumfang (§ 22i Abs 1), Zuständigkeit (§ 22i Abs 3), Form und Höhe der Sicherheit (§ 22i Abs 4, 6 bis 9), die
Zusammenrechnung (§ 22h Abs 6).
-/

-- Modultabelle: Batteriespeicher (§§ 22h, 22i Bgld. RPG 2019): Zulässigkeit, 0,5 % Versiegelung, 25 MWh, Stillstand über zwei Jahre | `windhybrid_nur_speicherzone`, `genau_zwei_jahre`

namespace AustrianLawLean.BgldRPG.Speicher

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def beginnSpeicher : Datum := ⟨2026, 10, 29⟩

/-! ## § 22h: Zulässigkeit der Batteriespeicher -/

/-- Art der Anlage (§ 2a Abs 1 Z 5, 6; Abs 2 bis 4). Ob sie einem Betrieb dient (Abs 5), ist ein eigenes Merkmal. -/
inductive Art where
  | hybridPhotovoltaik | hybridWind | standAlone
  deriving DecidableEq, Repr

/-- § 2a Abs 1 Z 5 und 6: Hybridanlage, wenn gemeinsamer Netzanschlusspunkt, gemeinsames Betriebsmanagement und ein unmittelbarer
    technischer oder energiewirtschaftlicher Bezug zur Erzeugungsanlage bestehen; sonst Stand-alone.
    @key 20001224/p2a/abs1/z5
    @key 20001224/p2a/abs1/z6
    @nicht-modelliert 20001224/p2a/abs2: Verweisregel für sonstige Begriffe.
    @nicht-modelliert 20001224/p2a/abs1/satz1, 20001224/p2a/abs1/z1, 20001224/p2a/abs1/z2, 20001224/p2a/abs1/z3, 20001224/p2a/abs1/z4, 20001224/p2a/abs1/z7, 20001224/p2a/abs1/z8: Begriffsbestimmungen; die Einordnung ist Eingabe (die Rechenzentren stehen in `BgldRPG/Rechenzentren.lean`). -/
def istHybrid (gemeinsamerNetzanschluss gemeinsamesManagement unmittelbarerBezug : Bool) : Bool :=
  gemeinsamerNetzanschluss && gemeinsamesManagement && unmittelbarerBezug

/-- Die Angaben zum Speicher. Flächen in m², Kapazität in kWh. -/
structure Anlage where
  stichtag : Datum
  art : Art
  /-- Abs 5: Dient die Anlage dem Betrieb einer Betriebsstätte oder kommunalen Einrichtung? -/
  dientBetrieb : Bool
  imGebaeude : Bool
  /-- In einer Eignungszone nach § 22d Abs 3 (Photovoltaik). -/
  inPvZone : Bool
  /-- In einer Batterie-Energiespeicher-Eignungszone (Abs 7). -/
  inSpeicherZone : Bool
  /-- Abs 3 Satz 2: innerhalb einer Windkraft-Eignungszone (§ 22f) oder auf einer Grünfläche mit Sonderwidmung für
      Windkraftanlagen. -/
  aufWindflaeche : Bool
  /-- Grünfläche mit Sonderwidmung für Photovoltaik oder Erneuerbare Energie (§ 40 Abs 2). -/
  gruenPvOderErneuerbar : Bool
  /-- Grünfläche-Sonderwidmung für Erneuerbare Energie mit Zusatz Batterie-Energiespeicheranlagen (Abs 4 Satz 2). -/
  gruenMitZusatzSpeicher : Bool
  /-- Fläche der Zone oder der Widmung, auf die sich die 0,5 % beziehen. -/
  bezugsflaecheM2 : Nat
  versiegeltNeuM2 : Nat
  /-- Nutzbare Speicherkapazität, nach Abs 6 zusammengerechnet. -/
  kapazitaetKwh : Nat
  /-- Abs 4 Satz 3: Widerspricht die Bewilligung der Verordnung über die Speicher-Eignungszonen (Abs 7)? -/
  widersprichtVerordnung : Wertung
  /-- § 56 Abs 12: Fläche beim Inkrafttreten der Eignungszonen schon gewidmet und Anlage der Widmung entsprechend? -/
  altwidmung : Wertung

inductive Ergebnis where
  /-- § 22h steht nicht entgegen; die Bewilligung nach den Landesvorschriften bleibt nötig. -/
  | keinHindernis
  | unzulaessig
  /-- Der Text regelt den Fall nicht eindeutig. -/
  | offen
  /-- In, an oder auf Gebäuden: § 22h gilt nicht. -/
  | nichtErfasst
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- 0,5 % der Bezugsfläche: versiegelt ≤ 5/1000 der Bezugsfläche. -/
def versiegelungZulaessig (a : Anlage) : Bool := decide (1000 * a.versiegeltNeuM2 ≤ 5 * a.bezugsflaecheM2)

/-- Abs 2 bis 4 nach der Art der Anlage. -/
def nachArt (a : Anlage) : Ergebnis :=
  let ja (b : Bool) : Ergebnis := if b then .keinHindernis else .unzulaessig
  match a.art with
    | .hybridPhotovoltaik =>
      -- Abs 2 sagt „dürfen“ für PV-Zone und Sonderwidmung; eine Speicherzone allein nennt er nicht.
      if a.inPvZone || a.gruenPvOderErneuerbar then ja (versiegelungZulaessig a)
      else if a.inSpeicherZone then .offen else .unzulaessig
    | .hybridWind => ja a.inSpeicherZone
    | .standAlone => ja (a.inSpeicherZone && (decide (25000 < a.kapazitaetKwh) || a.gruenMitZusatzSpeicher))

/-- Abs 2 bis 5 zusammen: Abs 5 verlangt für betriebliche Speicher außerhalb der Photovoltaik-Zone eine Speicherzone; widerspricht
    das dem Ergebnis nach der Art, ist der Fall `offen`. -/
def mitBetrieb (a : Anlage) : Ergebnis :=
  if !a.dientBetrieb then nachArt a
  else if !(a.inPvZone || a.inSpeicherZone) then (if nachArt a = .unzulaessig then .unzulaessig else .offen)
  else if a.inPvZone && a.art == .standAlone && nachArt a == .unzulaessig then .offen
  else nachArt a

/-- § 22h Abs 4 Satz 3: Bewilligungen nach Landesrecht sind nur zulässig, wenn sie der Verordnung nach Abs 7 nicht widersprechen.
    Der Satz steht im Absatz zu Stand-alone-Anlagen, spricht aber allgemein von Bewilligungen: Bei Stand-alone-Anlagen führt ein
    Widerspruch zu `unzulaessig`, bei Hybridanlagen (andere Lesart) zu `offen`. Ein offener Widerspruch macht ein `keinHindernis`
    offen; ohne Widerspruch ändert der Satz nichts.
    @key 20001224/p22h/abs4/satz3 -/
def mitVerordnung (a : Anlage) (e : Ergebnis) : Ergebnis :=
  match a.widersprichtVerordnung with
  | .nein => e
  | .ja => if a.art = .standAlone then .unzulaessig else if e = .unzulaessig then e else .offen
  | .offen => if e = .keinHindernis then .offen else e

/-- § 22h Abs 1 bis 5 (ohne den Inhalt der Eignungszonen-Verordnung), mit § 56 Abs 12. `keinHindernis` heißt nur, dass
    § 22h nicht entgegensteht.
    @key 20001224/p22h/abs1
    @key 20001224/p22h/abs2
    @key 20001224/p22h/abs3
    @key 20001224/p22h/abs4/satz1-2
    @key 20001224/p22h/abs5/satz1
    @nicht-modelliert 20001224/p22h/abs6: Zusammenrechnung; `kapazitaetKwh` ist der zusammengerechnete Wert.
    @nicht-modelliert 20001224/p22h/abs7: Verordnungsermächtigung und Kriterien der Speicher-Eignungszonen.
    @nicht-modelliert 20001224/p22h/abs8: Mögliche Inhalte der Verordnung.
    @nicht-modelliert 20001224/p22h/abs9: Kenntlichmachung im Flächenwidmungsplan.
    @nicht-modelliert 20001224/p22h/abs10: Öffentliches Interesse, ohne eigene Entscheidung. -/
def zulaessig (a : Anlage) : Ergebnis :=
  if Datum.lt a.stichtag beginnSpeicher then .nichtGeregelt
  else if a.imGebaeude then .nichtErfasst
  else
    -- Abs 3 Satz 2: auf Windkraftflächen brauchen alle Speicher die Speicherzone. Dient der Speicher zugleich einem Betrieb
    -- in der Photovoltaik-Zone, kollidiert das mit Abs 5 (`offen`).
    let e : Ergebnis :=
      if a.aufWindflaeche && !a.inSpeicherZone then (if a.dientBetrieb && a.inPvZone then .offen else .unzulaessig)
      else mitBetrieb a
    -- § 56 Abs 12 hebt nur das Erfordernis der Zone auf, nicht die 0,5 % oder die Widmung mit Zusatz.
    mitVerordnung a
      (if e = .unzulaessig ∧ a.altwidmung ≠ .nein ∧ !a.inSpeicherZone
          ∧ (a.art ≠ .hybridPhotovoltaik ∨ versiegelungZulaessig a = true) then .offen
        else e)

/-- § 22h Abs 5 Satz 2 und 3: Dient eine Batterieanlage einer Betriebsstätte oder kommunalen Einrichtung? Überwiegender selbständiger
    Energiehandel begründet keinen Zusammenhang; sonst `ja`, wenn sie überwiegend der Eigenversorgung, dem Lastmanagement, der
    Versorgungssicherheit oder der netzdienlichen Betriebsführung dient; das sind nur Beispiele (‚insbesondere‘), sonst `offen`.
    @key 20001224/p22h/abs5/satz2, 20001224/p22h/abs5/satz3 -/
def dientBetriebsstaette (ueberwiegendBetrieblich ueberwiegendHandel : Wertung) : Wertung :=
  match ueberwiegendHandel, ueberwiegendBetrieblich with
  | .ja, _ => .nein
  | .nein, .ja => .ja
  | _, _ => .offen

/-! ## § 22i: Rückbau und Sicherheitsleistung -/

/-- Für Anlagen, die nach § 22i Abs 1 zurückzubauen sind (auf Freiflächen; das setzt die Funktion voraus). § 22i Abs 2: dauernde Einstellung nach mehr als zwei Jahren Stillstand ohne glaubhafte Wiederaufnahme. `ja`, wenn beide
    Voraussetzungen vorliegen, sonst `offen` (nur ein Jedenfalls-Fall). `offen` auch für Anlagen, die vor dem 29. Oktober 2026 errichtet
    wurden, und für Stillstand, der vorher begann.
    @key 20001224/p22i/abs2/satz1 -/
def speicherEingestellt (stichtag errichtungsbeginn letzterBetrieb : Datum) (wiederaufnahmeGlaubhaft : Wertung) : Option Wertung :=
  if Datum.lt stichtag beginnSpeicher then none
  else if Datum.lt errichtungsbeginn beginnSpeicher || Datum.lt letzterBetrieb beginnSpeicher then some .offen
  else some (match Wertung.und (if Datum.lt (letzterBetrieb.plusJahre 2) stichtag then .ja else .nein) wiederaufnahmeGlaubhaft.nicht with
    | .ja => .ja
    | _ => .offen)

/-- § 22i Abs 4, 5: Muss vor Beginn der Errichtung eine Sicherheitsleistung erbracht werden? Nein, wenn eine gleichwertige Sicherheit nach
    anderen Landesvorschriften den ganzen Sicherungszweck deckt (Abs 5: „insoweit“; eine teilweise Deckung lässt die Pflicht für den Rest
    bestehen). `offen`, wenn die Errichtung vor dem 29. Oktober 2026 begann.
    @key 20001224/p22i/abs4/satz1
    @key 20001224/p22i/abs5
    @nicht-modelliert 20001224/p22i/abs1: Umfang von Rückbau und Wiederherstellung.
    @nicht-modelliert 20001224/p22i/abs2/satz2: Feststellung des Rückbaus mit Bescheid und Fristsetzung: Verfahrensschritt ohne Zahl.
    @nicht-modelliert 20001224/p22i/abs3: Zuständige Behörde.
    @nicht-modelliert 20001224/p22i/abs4/satz2: Form der Sicherheit (grundsätzlich Bankgarantie): Verfahrensvorgabe ohne eigene Entscheidung.
    @nicht-modelliert 20001224/p22i/abs6: Andere Sicherheit auf Antrag (Wertung der Gleichwertigkeit).
    @nicht-modelliert 20001224/p22i/abs7: Höhe der Sicherheitsleistung.
    @nicht-modelliert 20001224/p22i/abs8: Ersatzvornahme und Freigabe.
    @nicht-modelliert 20001224/p22i/abs9: Rechtsnachfolge. -/
def sicherheitNoetig (stichtag errichtungsbeginn : Datum) (aufFreiflaeche : Bool) (andereDecktGanzenZweck : Wertung) : Option Wertung :=
  if Datum.lt stichtag beginnSpeicher then none
  else if !aufFreiflaeche then some .nein
  else if Datum.lt errichtungsbeginn beginnSpeicher then some .offen
  else some andereDecktGanzenZweck.nicht

/-- § 22i Abs 4 Satz 3: Die Bewilligung darf erst konsumiert werden, wenn die Sicherheitsleistung in der festgesetzten Höhe vorliegt.
    `ja` heißt nur, dass dieser Satz nicht entgegensteht. Wo keine Sicherheit nötig ist (`sicherheitNoetig`), steht er nie entgegen.
    @key 20001224/p22i/abs4/satz3 -/
def konsumierenErlaubt (stichtag errichtungsbeginn : Datum) (aufFreiflaeche : Bool) (andereDecktGanzenZweck : Wertung)
    (liegtVor : Bool) : Option Wertung :=
  (sicherheitNoetig stichtag errichtungsbeginn aufFreiflaeche andereDecktGanzenZweck).map fun n =>
    match n with
    | .nein => .ja
    | .ja => if liegtVor then .ja else .nein
    | .offen => if liegtVor then .ja else .offen

/-! ## Befunde und Beispiele -/

/-- Ein Muster: Speicher an einer Photovoltaikanlage in der Eignungszone, 0,5 % versiegelt. -/
def musterSpeicher : Anlage :=
  { stichtag := ⟨2027, 1, 1⟩
    art := .hybridPhotovoltaik
    dientBetrieb := false
    imGebaeude := false
    inPvZone := true
    inSpeicherZone := false
    aufWindflaeche := false
    gruenPvOderErneuerbar := false
    gruenMitZusatzSpeicher := false
    bezugsflaecheM2 := 100000
    versiegeltNeuM2 := 500
    kapazitaetKwh := 20000
    widersprichtVerordnung := .nein
    altwidmung := .nein }

/-- 500 m² von 100 000 m² sind 0,5 % und zulässig, ein m² mehr nicht. -/
theorem versiegelung_grenze :
    zulaessig musterSpeicher = .keinHindernis ∧ zulaessig { musterSpeicher with versiegeltNeuM2 := 501 } = .unzulaessig := by
  decide +kernel

/-- Windhybrid: nur die Speicherzone hilft, nicht die Photovoltaikzone oder die Sonderwidmung. -/
theorem windhybrid_nur_speicherzone :
    zulaessig { musterSpeicher with art := .hybridWind, gruenPvOderErneuerbar := true } = .unzulaessig
      ∧ zulaessig { musterSpeicher with art := .hybridWind, inSpeicherZone := true } = .keinHindernis := by decide +kernel

/-- Stand-alone: bis 25 MWh braucht es den Zusatz, darüber genügt die Zone; ohne Zone nie. -/
theorem standalone_grenze :
    zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true, kapazitaetKwh := 25000 } = .unzulaessig
      ∧ zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true, kapazitaetKwh := 25001 } = .keinHindernis
      ∧ zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true, kapazitaetKwh := 25000, gruenMitZusatzSpeicher := true } = .keinHindernis
      ∧ zulaessig { musterSpeicher with art := .standAlone, kapazitaetKwh := 90000 } = .unzulaessig := by decide +kernel

/-- Ein PV-Speicher nur in der Speicherzone ist offen, ganz ohne genannte Fläche unzulässig. -/
example : zulaessig { musterSpeicher with inPvZone := false, inSpeicherZone := true } = .offen
    ∧ zulaessig { musterSpeicher with inPvZone := false } = .unzulaessig
    ∧ zulaessig { musterSpeicher with inPvZone := false, gruenPvOderErneuerbar := true } = .keinHindernis := by decide +kernel

/-- Betriebliche Speicher: Alleinstellung in der Photovoltaik-Zone und Hybridanlage auf Sonderwidmung ohne Zone sind offen; die 0,5 %
    bleiben. Speicher im Gebäude erfasst § 22h nicht; vor dem 29. Oktober 2026 ist nichts geregelt. -/
theorem betrieblich_und_gebaeude :
    zulaessig { musterSpeicher with dientBetrieb := true, art := .standAlone } = .offen
      ∧ zulaessig { musterSpeicher with dientBetrieb := true, art := .standAlone, inPvZone := false } = .unzulaessig
      ∧ zulaessig { musterSpeicher with dientBetrieb := true, inPvZone := false, gruenPvOderErneuerbar := true } = .offen
      ∧ zulaessig { musterSpeicher with dientBetrieb := true } = .keinHindernis
      ∧ zulaessig { musterSpeicher with dientBetrieb := true, versiegeltNeuM2 := 501 } = .unzulaessig
      ∧ zulaessig { musterSpeicher with imGebaeude := true, inPvZone := false } = .nichtErfasst
      ∧ zulaessig { musterSpeicher with stichtag := ⟨2026, 10, 28⟩ } = .nichtGeregelt
      ∧ zulaessig { musterSpeicher with stichtag := ⟨2026, 10, 29⟩ } = .keinHindernis := by decide +kernel

/-- Zwei Jahre: am Jahrestag noch nicht „mehr als zwei Jahre“, einen Tag später schon; alte Anlagen und alter Stillstand sind offen. -/
theorem genau_zwei_jahre :
    speicherEingestellt ⟨2029, 3, 1⟩ ⟨2026, 11, 1⟩ ⟨2027, 3, 1⟩ .nein = some .offen
      ∧ speicherEingestellt ⟨2029, 3, 2⟩ ⟨2026, 11, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja
      ∧ speicherEingestellt ⟨2029, 3, 2⟩ ⟨2026, 11, 1⟩ ⟨2027, 3, 1⟩ .ja = some .offen
      ∧ speicherEingestellt ⟨2029, 3, 2⟩ ⟨2024, 1, 1⟩ ⟨2027, 3, 1⟩ .nein = some .offen
      ∧ speicherEingestellt ⟨2027, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2023, 1, 1⟩ .nein = some .offen
      ∧ speicherEingestellt ⟨2026, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2023, 1, 1⟩ .nein = none := by decide +kernel

/-- § 22h Abs 3 Satz 2: Auch ein Photovoltaik-Hybrid auf einer Windkraftfläche braucht die Speicherzone. -/
theorem windflaeche_braucht_speicherzone :
    zulaessig { musterSpeicher with aufWindflaeche := true } = .unzulaessig
      ∧ zulaessig { musterSpeicher with aufWindflaeche := true, inSpeicherZone := true } = .keinHindernis := by decide +kernel

/-- § 56 Abs 12 heilt weder zu viel versiegelte Fläche in der Zone noch die fehlende Widmung mit Zusatz in der Speicherzone. -/
example : zulaessig { musterSpeicher with versiegeltNeuM2 := 50000, altwidmung := .ja } = .unzulaessig
    ∧ zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true, altwidmung := .ja } = .unzulaessig := by
  decide +kernel

/-- Eine schon gewidmete Fläche macht das Verbot außerhalb der Zone offen (§ 56 Abs 12). -/
theorem altwidmung_macht_offen :
    zulaessig { musterSpeicher with art := .standAlone, altwidmung := .ja } = .offen
      ∧ zulaessig { musterSpeicher with art := .standAlone } = .unzulaessig := by decide +kernel

/-- **§ 22h Abs 4 Satz 3:** Ein Widerspruch zur Verordnung sperrt Stand-alone-Anlagen, macht Hybridanlagen offen; ein offener
    Widerspruch macht `keinHindernis` offen. -/
theorem verordnung_widerspruch :
    zulaessig { musterSpeicher with art := .standAlone, inSpeicherZone := true, gruenMitZusatzSpeicher := true, widersprichtVerordnung := .ja } = .unzulaessig
      ∧ zulaessig { musterSpeicher with widersprichtVerordnung := .ja } = .offen
      ∧ zulaessig { musterSpeicher with widersprichtVerordnung := .offen } = .offen
      ∧ zulaessig { musterSpeicher with versiegeltNeuM2 := 501, widersprichtVerordnung := .ja } = .unzulaessig
      ∧ zulaessig { musterSpeicher with versiegeltNeuM2 := 501, widersprichtVerordnung := .offen } = .unzulaessig := by decide +kernel

/-- § 22h Abs 5: Handel sperrt; sonst ja bei überwiegend betrieblicher Nutzung, sonst offen. -/
theorem dient_betriebsstaette_beispiel :
    dientBetriebsstaette .ja .nein = .ja ∧ dientBetriebsstaette .ja .ja = .nein ∧ dientBetriebsstaette .nein .nein = .offen
      ∧ dientBetriebsstaette .offen .nein = .offen ∧ dientBetriebsstaette .ja .offen = .offen := by decide

/-- § 22i Abs 4 Satz 3: ohne die Sicherheit kein Konsum; keine nötig, dann nie entgegen. -/
theorem konsumieren_beispiel :
    konsumierenErlaubt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .nein false = some .nein
      ∧ konsumierenErlaubt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .nein true = some .ja
      ∧ konsumierenErlaubt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .ja false = some .ja
      ∧ konsumierenErlaubt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false .nein false = some .ja
      ∧ konsumierenErlaubt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .offen false = some .offen
      ∧ konsumierenErlaubt ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true .nein false = none := by decide +kernel

/-- Hybrid ist nur, wer alle drei Merkmale hat. -/
theorem hybrid_braucht_alle_drei :
    istHybrid true true true = true ∧ istHybrid false true true = false ∧ istHybrid true false true = false
      ∧ istHybrid true true false = false := by decide

/-- Sicherheitsleistung: auf Freiflächen ja, außer eine gleichwertige besteht schon. -/
example : sicherheitNoetig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .nein = some .ja ∧ sicherheitNoetig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .ja = some .nein
    ∧ sicherheitNoetig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false .nein = some .nein ∧ sicherheitNoetig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .offen = some .offen
    ∧ sicherheitNoetig ⟨2027, 1, 1⟩ ⟨2024, 1, 1⟩ true .nein = some .offen
    ∧ sicherheitNoetig ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ true .nein = none := by decide +kernel

/-- Liegt die Sicherheit vor, hindert der Satz auch bei offener Notwendigkeit nicht. -/
example : konsumierenErlaubt ⟨2027, 1, 1⟩ ⟨2026, 11, 1⟩ true .offen true = some .ja := by decide +kernel

end AustrianLawLean.BgldRPG.Speicher
