import AustrianLawLean.ForstG.Waldbrandkosten
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Forstgesetz 1975: Waldfeststellung, anmeldepflichtige Forststraße und Bestellung der Forstorgane (§§ 5, 64, 115)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 5 (`NOR40152115`), seit 21. Juni 2013 (davor `NOR40029261`: zehn Jahre, ohne die angemeldete Rodung; `NOR12132134`, bis 31. Mai
2002: fünfzehn Jahre), § 64 (`NOR40029337`), seit 1. Juni 2002, § 91 Abs 2 (`NOR12132222`, seit 1. Jänner 1976), § 115 (`NOR40152139`), seit
21. Juni 2013.

## Geltungsbeginn

§ 5 gilt in dieser Fassung seit 21. Juni 2013; die Funktion dazu gibt für frühere Tage `none`. Die Fristen des § 115 sind seit 1. Juni
2002 (`NOR40029355`) dieselben; davor `none`. § 64 gilt in dieser Fassung
seit 1. Juni 2002 (§ 179 Abs 5a). Die Sechswochenfrist des § 64 Abs 2 ist eine Entscheidungsfrist der Behörde: im Frühjahr 2020 rechnet
sie § 2 Abs 1 Z 2 COVID-19-VwBG nicht ein und verlängert sie um sechs Wochen (`Grundlagen.GrundverkehrFrist.behoerdenfrist`). Die
Sechsmonatsfrist des § 115 ist eine Pflicht des Waldeigentümers, keine Frist in einem Verfahren; dafür rechnet das Modell 2020 keine
Verlängerung (**Lesart**).

Zitate:
* **§ 5 Abs 1 ForstG:** „Bestehen Zweifel, ob“ „eine Grundfläche Wald ist oder“ „ein bestimmter Bewuchs in der Kampfzone des Waldes
  oder als Windschutzanlage den Bestimmungen dieses Bundesgesetzes unterliegt,“ „so hat die Behörde von Amts wegen oder auf Antrag eines gemäß § 19 Abs. 1 Berechtigten ein
  Feststellungsverfahren durchzuführen.“
* **§ 5 Abs 2 ForstG:** „Stellt die Behörde fest, dass die Grundfläche zum Zeitpunkt der Antragstellung oder innerhalb der
  vorangegangenen zehn Jahre Wald im Sinne dieses Bundesgesetzes war, so hat sie mit Bescheid auszusprechen, dass es sich bei dieser
  Grundfläche um Wald im Sinne dieses Bundesgesetzes handelt.“ „die Voraussetzungen des ersten Satzes nicht zutreffen oder“ „eine
  dauernde Rodungsbewilligung erteilt oder eine angemeldete dauernde Rodung gemäß § 17a durchgeführt wurde,“ „und ist inzwischen keine
  Neubewaldung erfolgt, so hat die Behörde mit Bescheid auszusprechen, dass es sich bei dieser Grundfläche nicht um Wald im Sinne dieses
  Bundesgesetzes handelt.“
* **§ 5 Abs 2a ForstG:** „ist die Dauer der befristeten Rodung in den Zeitraum von zehn Jahren (Abs. 2 Z 1) nicht einzurechnen.“
* **§ 64 Abs 1 ForstG:** „Die Errichtung von Forststraßen, die keiner Bewilligung gemäß § 62 bedürfen, hat der Bauwerber spätestens sechs
  Wochen vor dem Trassenfreihieb der Behörde zu melden.“
* **§ 64 Abs 2 ForstG:** „Die Behörde hat die Errichtung der angemeldeten Forststraße mit Bescheid zu untersagen, wenn die Errichtung den
  Grundsätzen der §§ 60 und 61 widerspricht.“ „Ergeht ein Bescheid nicht innerhalb von sechs Wochen ab der Anmeldung, so gilt die
  Errichtung der angemeldeten Forststraße als genehmigt. § 91 Abs. 2 gilt sinngemäß.“
* **§ 91 Abs 2 ForstG:** „Verhindern die Witterungsverhältnisse die Vornahme erforderlicher Erhebungen an Ort und Stelle, so darf die
  Behörde die sechswöchige Frist bis zum voraussichtlichen Wegfallen der Verhinderung verlängern.“
* **§ 115 Abs 1 ForstG:** „In Pflichtbetrieben hat der Waldeigentümer die gemäß den §§ 113 und 114 vorgesehenen Forstorgane binnen sechs
  Monaten, gerechnet ab dem Zeitpunkt des Entstehens der Verpflichtung, zu bestellen und diese Organe innerhalb eines Monats nach der
  Bestellung, jedenfalls aber drei Tage nach Dienstantritt, der Behörde zu melden.“
* **§ 115 Abs 2 ForstG:** „Die Behörde hat die sechsmonatige Frist auf Grund eines noch vor deren Ablauf eingebrachten Antrages des
  Waldeigentümers um ein halbes Jahr zu verlängern, wenn der Waldeigentümer nachzuweisen vermag, daß ihm eine Bestellung innerhalb der
  Frist gemäß Abs. 1 nicht möglich ist, weil entsprechende Forstorgane auf dem Arbeitsmarkt nicht zur Verfügung stehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 auf der RIS-Webseite nach der Norm: VwGH zu § 5 ForstG 177 Treffer (die 20 neuesten Rechtssätze gelesen),
zu § 64 2 Treffer (beide gelesen), zu § 115 keine Treffer beim VwGH und beim OGH.

* **VwGH Ra 2024/10/0119** (30. 9. 2025, `ECLI:AT:VWGH:2025:RA2024100119.L01`): Es kommt darauf an, ob zu irgendeinem Zeitpunkt
  innerhalb der zehn Jahre Wald vorlag; bei einem von Amts wegen eingeleiteten Verfahren zählen die zehn Jahre ab der Einleitung.
  Deshalb ist `antrag` in `feststellung` der maßgebende Tag: Antragstellung, bei amtswegigem Verfahren die Einleitung.
* **VwGH Ra 2023/10/0438** (23. 9. 2025, `ECLI:AT:VWGH:2025:RA2023100438.L03`): Wer eine mit einer befristeten Rodungsbewilligung
  verbundene Auflage zur Wiederbewaldung nicht befolgt hat, kann sich im Feststellungsverfahren nicht darauf berufen, die Fläche
  werde seit mehr als zehn Jahren anders genutzt (`auflage_missachtet_bleibt_wald`).
* Zum forstpolizeilichen Auftrag (Zeitpunkt der Einleitung jenes Verfahrens) siehe `ForstG.Wald` (VwGH Ro 2014/10/0047).
* **VwGH 89/10/0219** (27. 3. 1991, `ECLI:AT:VWGH:1991:1989100219.X03`): Die maschinelle Verbreiterung, Planierung und Entfernung von
  Gesträuch ist der Trassenfreihieb des § 64.

## Lesarten

* § 5 Abs 2: Der Schlussteil „und ist inzwischen keine Neubewaldung erfolgt“ bezieht sich auf beide Ziffern. Die Ziffer 2 (dauernde
  Rodung) geht dem ersten Satz vor.
* Die Zehnjahresfrist: War die Fläche zuletzt am Tag `letzterWaldTag` Wald, liegt das noch innerhalb der zehn Jahre, wenn der Antrag
  spätestens zehn Jahre nach diesem Tag gestellt wird, verlängert um die Tage einer befristeten Rodung.
* § 5: Die Auflage zur Wiederbewaldung ist eine eigene Eingabe; ist offen, ob sie missachtet wurde, gilt nur „Wald“ als sicher.
* § 64 Abs 2: Die Genehmigungswirkung setzt eine vollständige Anmeldung voraus (Abs 1 Satz 2 und 3); bei unvollständiger ist offen. Ob das
  Ende der sechs Wochen an einem freien Tag rückt, ist offen.
* § 115 Abs 2: „um ein halbes Jahr zu verlängern“ kann heißen, sechs Monate an das Ende der ersten Frist anzuhängen oder zwölf Monate ab
  dem Entstehen zu rechnen; an Monatsenden weichen beide ab, dazwischen offen.
* § 115 Abs 1: Die Meldefrist „innerhalb eines Monats nach der Bestellung, jedenfalls aber drei Tage nach Dienstantritt“ liest das Modell so,
  dass beide Grenzen eingehalten sein müssen; liegt die Meldung zwischen den beiden Enden, ist offen.

## Nicht modelliert

Wer im Einzelnen nach § 19 Abs 1 antragsberechtigt ist (Eingabe in `antragFuehrtZuVerfahren`), die Parteistellung nach § 19 Abs 4, die Anhörung der Agrarbehörde (§ 5 Abs 3), die Grundsätze der §§ 60 und 61 als Gründe der
Untersagung (Eingabe), die Bewilligungspflicht nach § 62 (Eingabe), Inhalt der Meldung im Einzelnen (Eingabe), wer ein Pflichtbetrieb ist
(§§ 113, 114).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 64 und 115 ForstG (Waldfeststellung mit Zehnjahresfrist, Meldung und Genehmigungsfiktion bei Forststraßen, Bestellung und Meldung der Forstorgane) | `rodung_geht_vor`, `auflage_missachtet_bleibt_wald`, `strasse_genehmigt_nach_sechs_wochen`

namespace AustrianLawLean.ForstG.Feststellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ForstG.Waldbrandkosten (rechtzeitig)

/-- § 5 in der geltenden Fassung: erster Tag. -/
def inKraft : Datum := ⟨2013, 6, 21⟩

/-- § 115 Abs 1 und 2 mit denselben Fristen: erster Tag. -/
def inKraftOrgane : Datum := ⟨2002, 6, 1⟩

/-- § 64 in der geltenden Fassung: erster Tag. -/
def inKraftStrasse : Datum := ⟨2002, 6, 1⟩

/-! ## Anlass und Antrag (§ 5 Abs 1) -/

/-- § 5 Abs 1: Muss die Behörde auf den Antrag hin ein Feststellungsverfahren durchführen? Es braucht Zweifel, ob die Fläche Wald ist
    (lit a) oder ob ein Bewuchs in der Kampfzone oder als Windschutzanlage unter das Gesetz fällt (lit b), und einen Antragsteller, der
    nach § 19 Abs 1 berechtigt ist (Waldeigentümer, dinglich oder obligatorisch Berechtigte mit dessen Zustimmung und die weiteren dort
    Genannten; die Berechtigung ist Eingabe). Ein `nein` sagt nur, dass kein Antrag das Verfahren verlangt: Von Amts wegen kann die
    Behörde bei Zweifeln dennoch verpflichtet sein.
    @key 10010371/p5/abs1/satz1
    @key 10010371/p5/abs1/lita
    @key 10010371/p5/abs1/litb
    @key 10010371/p5/abs1/s1/satz1
    @nicht-modelliert 10010371/p5/abs1/s1/satz2: Parteistellung im Verfahren sinngemäß nach § 19 Abs 4, keine Frist und kein Betrag -/
def antragFuehrtZuVerfahren (zweifelWald zweifelBewuchs berechtigt : Wertung) : Wertung :=
  Wertung.und (Wertung.oder zweifelWald zweifelBewuchs) berechtigt

/-! @nicht-modelliert 10010371/p5/abs3: Anhörung der Agrarbehörde. -/

/-! ## Waldfeststellung (§ 5) -/

/-- § 5 Abs 2 Satz 1 und Abs 2a: War die Fläche zum Zeitpunkt der Antragstellung oder in den zehn Jahren davor Wald? `letzterWaldTag`
    ist der letzte Tag, an dem sie es war; `rodungTage` die Dauer einer befristeten Rodung, die nicht eingerechnet wird.
    @key 10010371/p5/abs2/satz1
    @key 10010371/p5/abs2a -/
def waldImZeitraum (antrag letzterWaldTag : Datum) (rodungTage : Nat) : Bool :=
  Datum.le antrag (Datum.plusTage (Datum.plusJahre letzterWaldTag 10) rodungTage)

/-- Ergebnis des Feststellungsbescheids. -/
inductive Bescheid where
  | wald | keinWald | offen
  deriving DecidableEq, Repr

/-- Die nachgewiesenen Tatsachen. -/
structure Flaeche where
  /-- War die Fläche im Zeitraum des Satzes 1 Wald? -/
  waldImZeitraum : Wertung := .offen
  /-- Dauernde Rodungsbewilligung oder durchgeführte angemeldete dauernde Rodung? -/
  dauerndeRodung : Wertung := .offen
  /-- Ist inzwischen eine Neubewaldung erfolgt? -/
  neubewaldung : Wertung := .offen
  /-- Wurde eine Auflage zur Wiederbewaldung aus einer befristeten Rodungsbewilligung nicht befolgt? -/
  auflageMissachtet : Wertung := .offen

/-- § 5 Abs 2: Die dauernde Rodung ohne Neubewaldung geht vor; sonst entscheidet, ob die Fläche im Zeitraum Wald war. Eine missachtete
    Wiederbewaldungsauflage hindert das „nicht Wald“ wegen Zeitablaufs (VwGH Ra 2023/10/0438). `antrag` ist der maßgebende Tag
    (Antragstellung, amtswegig die Einleitung, VwGH Ra 2024/10/0119; läuft ein Verfahren zu einem forstpolizeilichen Auftrag, dessen Einleitung,
    VwGH Ro 2014/10/0047, siehe `ForstG.Wald`). `none` vor dem 21. Juni 2013.
    @key 10010371/p5/abs2/satz2
    @key 10010371/p5/abs2/z1
    @key 10010371/p5/abs2/z2
    @key 10010371/p5/abs2/s1 -/
def feststellung (antrag : Datum) (f : Flaeche) : Option Bescheid :=
  if Datum.lt antrag inKraft then none
  else some (
    match Wertung.und f.dauerndeRodung (Wertung.nicht f.neubewaldung), f.waldImZeitraum, f.auflageMissachtet with
    | .ja, _, _ => .keinWald
    | .nein, .ja, _ => .wald
    | .nein, _, .ja => .wald
    | _, .nein, .nein => if f.neubewaldung = .nein then .keinWald else .offen
    | _, _, _ => .offen)

/- Ohne Wald im Zeitraum, ohne Neubewaldung und Auflage: kein Wald, gleich wie die offene Rodungsfrage ausgeht. -/
example : feststellung ⟨2026, 6, 1⟩ { waldImZeitraum := .nein, dauerndeRodung := .offen, neubewaldung := .nein, auflageMissachtet := .nein } =
    some .keinWald := by decide +kernel

/-! ## Anmeldepflichtige Forststraße (§ 64) -/

/-- § 64 Abs 1 Satz 1: Ist die Meldung am Tag `meldung` rechtzeitig vor dem Trassenfreihieb am Tag `freihieb`? Sechs Wochen sind 42 Tage.
    Liegt der 42. Tag davor auf einem freien Tag, ist zwischen ihm und dem vorangehenden Werktag offen (zurückberechnete Frist an eine
    Behörde, `Fristfunktion.rueckwaertsBehoerde`). `none` vor dem 1. Juni 2002.
    @key 10010371/p64/abs1/satz1 -/
def meldungRechtzeitig (meldung freihieb : Datum) : Option Wertung :=
  if Datum.lt meldung inKraftStrasse || Datum.lt freihieb inKraftStrasse then none
  else some ((AustrianLawLean.Grundlagen.Fristende.Fristfunktion.rueckwaertsBehoerde.ende
    (AustrianLawLean.Grundlagen.Fristende.argKalender) (freihieb.toTag - 42)).rechtzeitig meldung.toTag)

/-- Stand der angemeldeten Forststraße. -/
inductive Strasse where
  | genehmigt | untersagt | wartet | bewilligungspflichtig | offen
  deriving DecidableEq, Repr

/-- Die Lage nach der Anmeldung. -/
structure Anmeldung where
  /-- Tag der Anmeldung. -/
  meldung : Datum
  /-- Bedarf die Straße der Bewilligung nach § 62? -/
  bewilligungspflichtig : Wertung := .offen
  /-- Namen der Fachkräfte, Angaben zum Vorhaben und Lageskizze vollständig (Abs 1 Satz 2 und 3)? -/
  vollstaendig : Wertung := .offen
  /-- Tag eines ergangenen Untersagungsbescheids. -/
  untersagung : Option Datum
  /-- Ende einer Verlängerung nach § 91 Abs 2 wegen der Witterung, sonst `none`. -/
  verlaengertBis : Option Datum

/-! @nicht-modelliert 10010371/p64/abs1/satz2: Inhalt der Meldung (Fachkräfte, technische Angaben, Baubeginn, Dauer); ob er vorliegt, ist
    die Eingabe `vollstaendig`. -/

/-! @nicht-modelliert 10010371/p64/abs1/satz3: Lageskizze als Beilage; ob sie vorliegt, ist Teil der Eingabe `vollstaendig`. -/

/-! @nicht-modelliert 10010371/p64/abs2/satz3: § 91 Abs 2 erlaubt, die Frist wegen der Witterung zu verlängern; das Ende der Verlängerung ist
    die Eingabe `verlaengertBis`. -/

/-- § 64 Abs 2: Stand der Straße am Tag `heute`. Ergeht innerhalb der Frist (sechs Wochen, verlängert nach § 91 Abs 2) keine
    Untersagung, gilt die Errichtung als genehmigt.
    @key 10010371/p64/abs2/satz2
    @nicht-modelliert 10010371/p64/abs2/satz1: Untersagungsgründe nach den Grundsätzen der §§ 60 und 61 sind Wertungen; ein ergangener
    Bescheid ist die Eingabe `untersagung` -/
def stand (a : Anmeldung) (heute : Datum) : Option Strasse :=
  if Datum.lt a.meldung inKraftStrasse then none
  else some (
    let ende := match a.verlaengertBis with
      | some v => GrundverkehrFrist.spaeter (Datum.plusTage a.meldung 42) v
      | none => Datum.plusTage a.meldung 42
    match a.bewilligungspflichtig with
    | .ja => .bewilligungspflichtig
    | .offen => .offen
    | .nein =>
      let inFrist := match a.untersagung with
        | some u => GrundverkehrFrist.behoerdenfrist a.meldung ende u
        | none => .nein
      match inFrist with
      | .ja => .untersagt
      | .offen => .offen
      | .nein =>
        match GrundverkehrFrist.behoerdenfrist a.meldung ende heute with
        | .ja => .wartet
        | .offen => .offen
        | .nein =>
          match a.vollstaendig with
          | .ja => .genehmigt
          | _ => .offen)

/-! ## Bestellung und Meldung der Forstorgane (§ 115) -/

/-- § 115 Abs 1 Satz 1 und Abs 2: Ist die Bestellung am Tag `bestellung` fristgerecht? `entstehen`: Tag, an dem die Pflicht entstand.
    `antrag`: Tag eines Verlängerungsantrags; `keineOrgane`: Entsprechende Forstorgane sind auf dem Arbeitsmarkt nicht zu haben. Die
    Verlängerung gilt nur, wenn der Antrag vor Ablauf der sechs Monate eingebracht wurde (bei einem Ende am freien Tag am nächsten Werktag;
    im Frühjahr 2020 bis zum verlängerten Ende `offen`). `none` vor dem 1. Juni 2002.
    @key 10010371/p115/abs1/satz1
    @key 10010371/p115/abs2 -/
def bestellungRechtzeitig (entstehen bestellung : Datum) (antrag : Option Datum) (keineOrgane : Wertung := .offen) : Option Wertung :=
  if Datum.lt entstehen inKraftOrgane then none
  else
    let erstes := Datum.plusMonate entstehen 6
    let verlaengert : Wertung := match antrag with
      | some t => Wertung.und (GrundverkehrFrist.antragsfrist entstehen erstes t) keineOrgane
      | none => .nein
    let kurz := rechtzeitig erstes bestellung
    let lang := Wertung.und (rechtzeitig (Datum.plusMonate entstehen 12) bestellung)
      (rechtzeitig (Datum.plusMonate erstes 6) bestellung)
    let langOder := Wertung.oder (rechtzeitig (Datum.plusMonate entstehen 12) bestellung)
      (rechtzeitig (Datum.plusMonate erstes 6) bestellung)
    some (match verlaengert with
      | .nein => kurz
      | .ja => if lang = .ja then .ja else if langOder = .nein then .nein else .offen
      | .offen => if kurz = .ja then .ja else if langOder = .nein then .nein else .offen)

/-! @nicht-modelliert 10010371/p115/abs1/satz2: Inhalt der Meldung (Dienstbereich, Ausmaß, weitere Bestellungen), ohne Frist und ohne eigene
    Rechtsfolge. -/

/-- § 115 Abs 1 Satz 1: Ist die Meldung am Tag `meldung` rechtzeitig? Innerhalb eines Monats nach der Bestellung und spätestens drei Tage
    nach Dienstantritt. -/
def forstorganMeldung (bestellung dienstantritt meldung : Datum) : Option Wertung :=
  if Datum.lt bestellung inKraftOrgane then none
  else
    let monat := rechtzeitig (Datum.plusMonate bestellung 1) meldung
    let drei := rechtzeitig (Datum.plusTage dienstantritt 3) meldung
    some (match monat, drei with
      | .ja, .ja => .ja
      | .nein, .nein => .nein
      | _, _ => .offen)

/-! ## Sätze -/

/-- Ohne Zweifel und ohne Berechtigung führt ein Antrag nicht zu einem Verfahren; mit beiden schon. -/
theorem antrag_braucht_zweifel_und_berechtigung :
    antragFuehrtZuVerfahren .nein .nein .ja = .nein ∧ antragFuehrtZuVerfahren .ja .nein .nein = .nein ∧
      antragFuehrtZuVerfahren .ja .nein .ja = .ja ∧ antragFuehrtZuVerfahren .nein .ja .ja = .ja ∧
      antragFuehrtZuVerfahren .offen .nein .ja = .offen := by decide


/-- Eine dauernde Rodung ohne Neubewaldung führt zu „nicht Wald“, auch wenn die Fläche im Zeitraum Wald war. -/
theorem rodung_geht_vor (a : Datum) (w : Wertung) (h : Datum.lt a inKraft = false) :
    feststellung a { waldImZeitraum := w, dauerndeRodung := .ja, neubewaldung := .nein, auflageMissachtet := .nein } = some .keinWald := by
  cases w <;> simp [feststellung, h, Wertung.und, Wertung.nicht]

/-- War die Fläche im Zeitraum Wald und gab es keine dauernde Rodung, ist sie Wald, gleich ob neu bewaldet wurde. -/
theorem wald_ohne_rodung (a : Datum) (n : Wertung) (h : Datum.lt a inKraft = false) :
    feststellung a { waldImZeitraum := .ja, dauerndeRodung := .nein, neubewaldung := n } = some .wald := by
  cases n <;> simp [feststellung, h, Wertung.und]

/-- **Rechtsprechungssatz** (VwGH Ra 2023/10/0438, `ECLI:AT:VWGH:2025:RA2023100438.L03`): Wurde eine Wiederbewaldungsauflage missachtet
    und liegt keine dauernde Rodung vor, bleibt die Fläche Wald, auch wenn sie im Zeitraum nicht mehr bestockt war. -/
theorem auflage_missachtet_bleibt_wald (a : Datum) (w : Wertung) (h : Datum.lt a inKraft = false) :
    feststellung a { waldImZeitraum := w, dauerndeRodung := .nein, neubewaldung := .nein, auflageMissachtet := .ja } = some .wald := by
  cases w <;> simp [feststellung, h, Wertung.und]

/-- Die zehn Jahre an der Grenze, mit und ohne befristete Rodung. -/
theorem forst_zehn_jahre :
    waldImZeitraum ⟨2026, 5, 4⟩ ⟨2016, 5, 4⟩ 0 = true ∧ waldImZeitraum ⟨2026, 5, 5⟩ ⟨2016, 5, 4⟩ 0 = false ∧
      waldImZeitraum ⟨2026, 5, 5⟩ ⟨2016, 5, 4⟩ 365 = true := by decide +kernel

/-- Beispiel: vollständige Anmeldung einer Forststraße am 2. März 2026. -/
def beispielAnmeldung : Anmeldung :=
  { meldung := ⟨2026, 3, 2⟩, bewilligungspflichtig := .nein, vollstaendig := .ja, untersagung := none, verlaengertBis := none }

/-- Nach Ablauf der sechs Wochen (13. April 2026) gilt die Straße als genehmigt, davor wartet der Bauwerber. -/
theorem strasse_genehmigt_nach_sechs_wochen :
    stand beispielAnmeldung ⟨2026, 4, 13⟩ = some .wartet ∧ stand beispielAnmeldung ⟨2026, 4, 14⟩ = some .genehmigt := by
  decide +kernel

/-- Ist die Anmeldung unvollständig, wird die Fiktion nicht behauptet. -/
theorem unvollstaendig_offen :
    stand { beispielAnmeldung with vollstaendig := .nein } ⟨2026, 4, 14⟩ = some .offen := by decide +kernel

/-- Die Verlängerung wegen der Witterung verschiebt die Fiktion. -/
theorem witterung_verlaengert :
    stand { beispielAnmeldung with verlaengertBis := some ⟨2026, 6, 1⟩ } ⟨2026, 4, 14⟩ = some .wartet := by decide +kernel

/-- Eine Untersagung innerhalb der Frist wirkt, eine danach nicht mehr. -/
theorem forststrasse_untersagung_in_der_frist :
    stand { beispielAnmeldung with untersagung := some ⟨2026, 4, 10⟩ } ⟨2026, 5, 1⟩ = some .untersagt ∧
      stand { beispielAnmeldung with untersagung := some ⟨2026, 4, 20⟩ } ⟨2026, 5, 1⟩ = some .genehmigt := by decide +kernel

/-- Sechs Wochen vor dem Trassenfreihieb: am 42. Tag davor ja, am 41. Tag nein. -/
theorem meldung_sechs_wochen :
    meldungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧ meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 13⟩ = some .nein := by
  decide +kernel

/-- Ohne Antrag bleibt es bei sechs Monaten; mit rechtzeitigem Antrag und fehlenden Forstorganen sind es zwölf; ein Antrag nach Ablauf
    der sechs Monate verlängert nicht. -/
theorem bestellung_sechs_oder_zwoelf :
    bestellungRechtzeitig ⟨2026, 1, 13⟩ ⟨2026, 7, 14⟩ none = some .nein ∧
      bestellungRechtzeitig ⟨2026, 1, 13⟩ ⟨2026, 7, 14⟩ (some ⟨2026, 7, 10⟩) .ja = some .ja ∧
      bestellungRechtzeitig ⟨2026, 1, 13⟩ ⟨2026, 7, 14⟩ (some ⟨2026, 7, 14⟩) .ja = some .nein := by decide +kernel

/-- Am Monatsende weichen die beiden Rechnungen der Verlängerung ab: Entsteht die Pflicht am 31. August, endet die erste Frist am
    28. Februar, die verlängerte am 28. oder am 31. August. -/
theorem verlaengerung_monatsende_offen :
    bestellungRechtzeitig ⟨2025, 8, 31⟩ ⟨2026, 8, 31⟩ (some ⟨2026, 2, 27⟩) .ja = some .offen := by decide +kernel

/-- Die Meldung muss beide Grenzen einhalten: Zwischen dem dritten Tag nach Dienstantritt und dem Monatsende ist offen. -/
theorem meldung_beide_grenzen :
    forstorganMeldung ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 12⟩ = some .ja ∧
      forstorganMeldung ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2026, 3, 20⟩ = some .offen ∧
      forstorganMeldung ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨2026, 4, 8⟩ = some .nein := by decide +kernel

example : feststellung ⟨2013, 6, 20⟩ {} = none := by decide
example : feststellung ⟨2026, 1, 1⟩ { waldImZeitraum := .nein, dauerndeRodung := .nein, neubewaldung := .nein, auflageMissachtet := .nein } =
    some .keinWald := by
  decide +kernel
example : feststellung ⟨2026, 1, 1⟩ { waldImZeitraum := .nein, dauerndeRodung := .nein, neubewaldung := .ja, auflageMissachtet := .nein } = some .offen := by
  decide +kernel
example : stand { beispielAnmeldung with bewilligungspflichtig := .ja } ⟨2026, 4, 14⟩ = some .bewilligungspflichtig := by decide +kernel

end AustrianLawLean.ForstG.Feststellung
