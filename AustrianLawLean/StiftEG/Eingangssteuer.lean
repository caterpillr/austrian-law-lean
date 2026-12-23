import AustrianLawLean.PSG.Grunderwerb

/-!
# Stiftungseingangssteuer (StiftEG §§ 1, 2, 3, 5)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Stiftungseingangssteuergesetz (StiftEG;
BGBl. I Nr. 85/2008, Gesetzesnummer 20005867). § 1 (`NOR40195859`), § 2 (`NOR40269910`, ab 1. 1. 2026),
§ 3 (`NOR40133329`), § 5 (`NOR40269911`).

Zitate:
* **§ 1 Abs 1 StiftEG:** „Der Stiftungseingangssteuer nach diesem Bundesgesetz unterliegen
  unentgeltliche Zuwendungen an eine privatrechtliche Stiftung oder an damit vergleichbare
  Vermögensmassen.“
* **§ 1 Abs 2 StiftEG:** „Die Steuerpflicht ist gegeben, wenn 1. der Zuwendende oder 2. die Stiftung
  oder die damit vergleichbare Vermögensmasse (der Erwerber) im Zeitpunkt der Zuwendung einen Wohnsitz,
  den gewöhnlichen Aufenthalt, den Sitz oder den Ort der Geschäftsleitung im Inland haben.“
* **§ 1 Abs 3 Satz 1 StiftEG:** „Steuerschuldner ist der Erwerber.“
* **§ 1 Abs 5 Satz 1 StiftEG:** „Die Steuer ist vom zugewendeten Vermögen nach Abzug von Schulden und
  Lasten, die in wirtschaftlicher Beziehung zum zugewendeten Vermögen stehen, zu berechnen.“
* **§ 1 Abs 6 StiftEG:** „Steuerfrei bleiben 1. Zuwendungen an – inländische juristische Personen, die
  gemeinnützige, mildtätige oder kirchliche Zwecke verfolgen, […] 2. Zuwendungen öffentlich-rechtlicher
  Körperschaften; 3. Zuwendungen von Todes wegen von Kapitalvermögen im Sinne des § 27 Abs. 3 und 4 des
  Einkommensteuergesetzes 1988, ausgenommen Anteile an in- und ausländischen Kapitalgesellschaften, wenn
  auf die daraus bezogenen Einkünfte ein besonderer Steuersatz gemäß § 27a Abs. 1 des
  Einkommensteuergesetzes 1988 anwendbar ist. 4. Zuwendungen an betriebliche Privatstiftungen im Sinne
  des § 4d Z 1 Einkommensteuergesetz 1988. 5. Zuwendungen von Grundstücken im Sinne des § 2 des
  Grunderwerbsteuergesetzes 1987.“
* **§ 2 Abs 1 StiftEG:** „Die Steuer beträgt 3,5 vH der Zuwendungen. Davon abweichend beträgt die
  Steuer 25 vH bei Zuwendungen, wenn a) die Stiftung oder vergleichbare Vermögensmasse nicht mit einer
  Privatstiftung nach dem Privatstiftungsgesetz oder mit einer unter § 5 Z 6 des
  Körperschaftsteuergesetzes 1988 fallenden Stiftung vergleichbar ist oder b) sämtliche Dokumente in der
  jeweils geltenden Fassung, die die innere Organisation der Stiftung oder vergleichbaren
  Vermögensmasse, die Vermögensverwaltung oder die Vermögensverwendung betreffen (wie insbesondere
  Stiftungsurkunde, Stiftungszusatzurkunden und damit vergleichbare Unterlagen), nicht spätestens im
  Zeitpunkt der Fälligkeit der Stiftungseingangssteuer dem Finanzamt für Großbetriebe offen gelegt
  worden sind oder c) die Stiftung oder vergleichbare Vermögensmasse nicht einer dem § 5 des
  Privatstiftungsgesetzes entsprechenden gesetzlichen Verpflichtung unterliegt, die Begünstigten
  mitzuteilen oder d) die Stiftung oder vergleichbare Vermögensmasse nicht unter Vorlage der
  Stiftungsurkunde (Statut) in das Firmenbuch oder ein vergleichbares ausländisches öffentliches
  Register eingetragen ist oder e) mit dem Ansässigkeitsstaat der Stiftung oder vergleichbaren
  Vermögensmasse keine umfassende Amts- und Vollstreckungshilfe besteht.“
* **§ 3 Abs 1 StiftEG:** „Der Steuerschuldner hat die Steuer selbst zu berechnen und bis zum 15. Tag
  (Fälligkeitstag) des zweitfolgenden Monats nach Entstehen der Steuerschuld zu entrichten.“
* **§ 5 Z 1 und 2 StiftEG:** „Dieses Bundesgesetz ist anzuwenden: 1. bei Zuwendungen von Todes wegen,
  wenn der Todestag nach dem 31. Juli 2008 liegt und 2. bei Zuwendungen unter Lebenden, wenn die
  Steuerschuld nach dem 31. Juli 2008 entsteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** StiftR 2009 Rz 312, 317 und 327 (BMF-Findok, Fassung 1 ab 16. 11. 2009, GZ BMF-010200/0011-VI/6/2009; Abschnitte 11.2, 11.5 und 11.6, Kapitelfassung jeweils ab 16. 11. 2009; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/stiftr-2009/rz-312`, `bmf-findok/stiftr-2009/rz-317` und `bmf-findok/stiftr-2009/rz-327`; Quelle: Bundesministerium für Finanzen, Findok). Die Richtlinie ist die Fassung von 2009 und älter als zwei Gesetzesänderungen (BGBl. I Nr. 112/2011 und BGBl. I Nr. 25/2025); Rz 317 (zweiter Satz) und Rz 327 sind überholt:
* **StiftR 2009 Rz 312:** „Besteuert wird die unentgeltliche Zuwendung.“ Und: „Die Vermögensübertragung muss nur faktisch erfolgt sein, ein Bereicherungswille ist nicht erforderlich.“ Verhältnis zum modellierten Gesetz (§ 1 Abs 1 StiftEG, `NOR40195859`): **deckt** den Grundsatz, dass nur unentgeltliche Zuwendungen unterliegen (`entgeltlich_nicht_steuerbar`), und **ergänzt** den Begriff der Zuwendung („jegliche Vermögensübertragung“), den das Gesetz nicht definiert und den das Modell als Eingabe nimmt. Zur Rechtsprechung unten (VwGH 2012/17/0055, Rechtssatz X01: bei gemischter Schenkung genügt, dass der Zuwendende die Bereicherung „bejaht bzw. in Kauf nimmt“): Ob das mit der Aussage der Richtlinie zum Bereicherungswillen zusammenpasst, ist nicht geprüft (**offen**).
* **StiftR 2009 Rz 317:** „Bemessungsgrundlage für die Stiftungseingangssteuer ist die Summe des der Steuerpflicht unterliegenden zugewendeten Vermögens abzüglich der damit in wirtschaftlicher Beziehung stehenden, mit übertragenen Schulden und Lasten.“ Verhältnis zum modellierten Gesetz (§ 1 Abs 5 Satz 1 StiftEG, `NOR40195859`): **deckt** den Abzug von Schulden und Lasten (`schulden_mindern`). Der zweite Satz der Randzahl („Erfolgt die Bewertung von inländischem land- und forstwirtschaftlichem Vermögen, inländischem Grundvermögen und inländischen Betriebsgrundstücken gemäß § 19 Abs. 2 ErbStG 1955 mit dem dreifachen Einheitswert, ist auch der Abzug von Schulden und Lasten, die in wirtschaftlicher Beziehung dazu stehen, nur bis zur Höhe des dreifachen Einheitswertes zulässig.“) **weicht ab (überholt)**: § 1 Abs 5 verwies bis 31. Dezember 2011 für die Bewertung auf § 19 ErbStG 1955 und begrenzte in den Fällen des § 19 Abs 2 ErbStG 1955 den Abzug von Schulden und Lasten auf das Dreifache des Einheitswertes oder den nachgewiesenen niedrigeren gemeinen Wert (RIS-Fassung vom 31. 12. 2011, mit `--datum 2011-12-31` abgefragt). Seit 1. Jänner 2012 (BGBl. I Nr. 112/2011, § 5 Z 4 StiftEG) gilt: „Die Bewertung richtet sich nach den Vorschriften des Ersten Teiles des Bewertungsgesetzes (Allgemeine Bewertungsvorschriften).“ Zuwendungen von Grundstücken sind seither steuerfrei (§ 1 Abs 6 Z 5). Das Modul folgt dem heutigen Wortlaut.
* **StiftR 2009 Rz 327:** „Der Steuersatz beträgt grundsätzlich 2,5 Prozent der Zuwendungen.“ Und: „Abweichend davon beträgt die Steuer 25 Prozent bei Zuwendungen, wenn die Stiftung oder vergleichbare Vermögensmasse nicht mit einer Privatstiftung nach dem Privatstiftungsgesetz vergleichbar ist“ (weiter nennt die Randzahl die nicht rechtzeitige Offenlegung der Dokumente und fehlende Amts- und Vollstreckungshilfe). Verhältnis zum modellierten Gesetz (§ 2 Abs 1 StiftEG, `NOR40269910`): **weicht ab (überholt)**. Seit 1. Jänner 2026 gilt für Steuerschulden nach dem 31. Dezember 2025 „Die Steuer beträgt 3,5 vH der Zuwendungen“ (§ 2 Abs 1 in der Fassung BGBl. I Nr. 25/2025, § 5 Z 10 StiftEG), davor 2,5 vH (RIS-Fassung vom 31. 12. 2025); die Richtlinie wurde nicht angepasst. Der erhöhte Satz von 25 vH stimmt überein, das Gesetz nennt aber fünf Fälle (lit a bis e: zusätzlich die fehlende Mitteilung an die Begünstigten und die fehlende Eintragung im Firmenbuch), die Randzahl nur drei (`satz_regel`, `satz_erhoeht`).

## Rechtsprechung

`ris.py judikatur "StiftEG §1" --gericht Vwgh`: zwei Rechtssätze zu VwGH 2012/17/0055 vom 30. 1. 2013
(ECLI:AT:VWGH:2013:2012170055.X01 und `.X02`).
* **X01 (wörtlich):** „Gemäß § 1 Abs. 1 StiftEG unterliegen unentgeltliche Zuwendungen an
  Privatstiftungen der Stiftungseingangssteuer.“ Zur gemischten Schenkung genügt, dass der Zuwendende
  eine Bereicherung des Empfängers „bejaht bzw. in Kauf nimmt“.
* **X02 (wörtlich):** „Da nur unentgeltliche Zuwendungen der Stiftungseingangsteuer unterliegen,
  unterliegt auch bei Vorliegen der gemischten Schenkung einer Liegenschaft lediglich der
  unentgeltliche Teil der Stiftungseingangssteuer.“ Das Erkenntnis betraf die damalige Fassung
  (mit dem seither aufgehobenen § 2 Abs 2 und dem Satz von 2,5 vH); die heutige Fassung hat 3,5 vH und
  nimmt Grundstücke aus (§ 1 Abs 6 Z 5). Das Modell nimmt daher nur den ersten Satz als Rechtsprechung
  mit: Bei teilentgeltlicher Zuwendung ist nur der unentgeltliche Teil zu versteuern (`teilentgeltlich`);
  wie dieser Teil zu ermitteln ist, ist Eingabe.

## Befunde

* **Satz seit 2026 (`satz_regel`, `satz_erhoeht`):** 3,5 vH, bei einem Mangel nach § 2 Abs 1 lit a bis e
  25 vH. Ein Mangel erhöht den Satz auf mehr als das Siebenfache (`erhoeht_siebenfach`: 25 : 3,5 ist 50 : 7).
  Der Satz hängt am Zeitpunkt, in dem die Steuerschuld entsteht: § 2 Abs 1 in der Fassung des
  BGBl. I Nr. 25/2025 gilt ab 1. 1. 2026 für Steuerschulden nach dem 31. 12. 2025 (§ 5 Z 10). Die
  Fassung davor (RIS-Fassung vom 31. 12. 2025) nennt 2,5 vH; das Modell rechnet sie nicht.
* **Grundstücke nie (`grundstueck_keine_stiftungseingangssteuer`):** Zuwendungen von Grundstücken sind
  steuerfrei (§ 1 Abs 6 Z 5); dafür fällt Grunderwerbsteuer mit dem Stiftungseingangssteueräquivalent an
  (`PSG/Grunderwerb`). Die Zuwendung eines Grundstücks und von Bargeld an dieselbe Stiftung läuft also
  über zwei Gesetze (`zuwendung_haus_und_geld`).
* **Entgeltlich nicht steuerbar (`entgeltlich_nicht_steuerbar`):** Nur unentgeltliche Zuwendungen.
* **Keine Steuer, wenn niemand im Inland (`ohne_inlandsbezug_keine_steuer`):** § 1 Abs 2 verlangt einen
  Inlandsbezug beim Zuwendenden oder bei der Stiftung.
* **Schulden mindern (`schulden_mindern`):** Die Bemessung ist das Vermögen nach Abzug von Schulden und
  Lasten (§ 1 Abs 5), nie negativ.
* **Gemeinnützig befreit (`gemeinnuetzig_befreit`):** Zuwendungen an gemeinnützige Körperschaften
  sind steuerfrei (§ 1 Abs 6 Z 1).

**Annahmen:** Die Befreiungen nach Abs 6 sind Parameter (Wahrheitswerte), ebenso die Mängel nach § 2
Abs 1 lit a bis e. Die Bewertung nach dem Ersten Teil des BewG (Abs 5 Satz 3) ist Eingabe.

## Nicht modelliert

* Die Bewertung des Vermögens, die Entstehung der Steuerschuld bei Zuwendungen vor Entstehen der
  Stiftung (Abs 4), die Steuerschuldner und Haftung im Einzelnen (Abs 3 Satz 2 und 3), die
  Befreiungen von Abs 6 Z 1 und 3 im Einzelnen (Voraussetzungen), die Steuererklärung (§ 3 Abs 2), die
  Zuständigkeit (§ 4), die Fassung vor 2026 (2,5 vH) und der Wechsel der Fassungen (`StiftEG § 5`): beides steht in
  `StiftEG/Fassungen`, für Todesfälle vor dem 1. 8. 2008 gilt das ErbStG 1955 (`ErbStG/Altrecht`).
* Die Grunderwerbsteuer bei Grundstückszuwendungen an Stiftungen: in `PSG/Grunderwerb` und
  `GrEStG/Steuer` modelliert, hier nur als Verweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3, 5 StiftEG (3,5 vH, 25 vH bei Mangel; Grundstücke frei), VwGH 2012/17/0055 | `grundstueck_keine_stiftungseingangssteuer`, `erhoeht_siebenfach`, `schulden_mindern`, `steuer_hoechstens_ein_viertel`

namespace AustrianLawLean.StiftEG.Eingangssteuer

/-- Was einer Privatstiftung zugewendet wird, soweit es für die Stiftungseingangssteuer zählt
    (Beträge in Cent). -/
structure Zuwendung where
  /-- § 1 Abs 1: Die Zuwendung ist unentgeltlich (bei teilentgeltlicher Zuwendung zählt nur der
      unentgeltliche Teil, siehe `teilentgeltlich`). -/
  unentgeltlich : Bool := true
  /-- Wert des zugewendeten Vermögens (nach den Vorschriften des Ersten Teils des BewG; Eingabe). -/
  vermoegenCent : Nat
  /-- § 1 Abs 5: Schulden und Lasten in wirtschaftlicher Beziehung zum zugewendeten Vermögen. -/
  schuldenCent : Nat := 0
  /-- § 1 Abs 2 Z 1: Der Zuwendende hat Wohnsitz, gewöhnlichen Aufenthalt, Sitz oder Ort der
      Geschäftsleitung im Inland. -/
  zuwendenderImInland : Bool := true
  /-- § 1 Abs 2 Z 2: Die Stiftung hat Sitz oder Ort der Geschäftsleitung im Inland (hier: im Sinn der
      Z 2 im Inland). -/
  stiftungImInland : Bool := true
  /-- § 1 Abs 6 Z 1: Zuwendung an eine gemeinnützige, mildtätige oder kirchliche Körperschaft. -/
  anGemeinnuetzige : Bool := false
  /-- § 1 Abs 6 Z 2: Zuwendung einer öffentlich-rechtlichen Körperschaft. -/
  vonKoerperschaftOeR : Bool := false
  /-- § 1 Abs 6 Z 3: Zuwendung von Todes wegen von Kapitalvermögen mit besonderem Steuersatz (nicht
      Kapitalgesellschaftsanteile). -/
  kapitalvermoegenVonTodesWegen : Bool := false
  /-- § 1 Abs 6 Z 4: Zuwendung an eine betriebliche Privatstiftung (§ 4d Z 1 EStG). -/
  anBetrieblichePrivatstiftung : Bool := false
  /-- § 1 Abs 6 Z 5: Es werden Grundstücke im Sinn des § 2 GrEStG zugewendet. -/
  grundstuecke : Bool := false
  /-- § 2 Abs 1 lit a bis e: ein Mangel, der den erhöhten Satz auslöst (Parameter, siehe
      `erhoehterSatz`). -/
  mangel : Bool := false
  deriving DecidableEq, Repr

/-- Warum keine Steuer anfällt. -/
inductive Entfall where
  /-- § 1 Abs 1: nicht unentgeltlich. -/
  | nichtUnentgeltlich
  /-- § 1 Abs 2: weder Zuwendender noch Stiftung im Inland. -/
  | keinInlandsbezug
  /-- § 1 Abs 6: steuerfrei (Z 1 bis 5). -/
  | steuerfrei (ziffer : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Ergebnis where
  /-- Keine Stiftungseingangssteuer. -/
  | entfaellt (grund : Entfall)
  /-- Steuer in Cent. -/
  | steuer (cent : Nat)
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Satz in Promille: 35 (3,5 vH), bei einem Mangel nach lit a bis e 250 (25 vH). -/
def satzPromille (mangel : Bool) : Nat := if mangel then 250 else 35

/-- Der erhöhte Satz: wahr, wenn der Satz 25 vH beträgt. -/
def erhoehterSatz (z : Zuwendung) : Bool := z.mangel

/-- § 1 Abs 5: Bemessungsgrundlage in Cent (Vermögen nach Abzug von Schulden und Lasten, nicht
    negativ). -/
def bemessung (z : Zuwendung) : Nat := z.vermoegenCent - z.schuldenCent

/-- Steuerfreistellungen des § 1 Abs 6, nach Ziffer: die erste zutreffende. -/
def freistellung (z : Zuwendung) : Option Nat :=
  if z.anGemeinnuetzige then some 1
  else if z.vonKoerperschaftOeR then some 2
  else if z.kapitalvermoegenVonTodesWegen then some 3
  else if z.anBetrieblichePrivatstiftung then some 4
  else if z.grundstuecke then some 5
  else none

/-- §§ 1 und 2: Stiftungseingangssteuer. Prüfreihenfolge: unentgeltlich (Abs 1), Inlandsbezug (Abs 2),
    Befreiungen (Abs 6), dann Satz mal Bemessung (§ 2 Abs 1; abgerundet auf ganze Cent, das Gesetz
    regelt die Rundung nicht). -/
def beurteile (z : Zuwendung) : Ergebnis :=
  if !z.unentgeltlich then .entfaellt .nichtUnentgeltlich
  else if !(z.zuwendenderImInland || z.stiftungImInland) then .entfaellt .keinInlandsbezug
  else match freistellung z with
    | some n => .entfaellt (.steuerfrei n)
    | none => .steuer (bemessung z * satzPromille z.mangel / 1000)

/-- Der zu zahlende Betrag (0, wenn die Steuer entfällt). -/
def betrag (z : Zuwendung) : Nat :=
  match beurteile z with
  | .steuer c => c
  | .entfaellt _ => 0

/-- § 3 Abs 1: Fälligkeitsmonat als Zahl (Jahr mal 12 plus Monat minus 1) beim Entstehen der Steuerschuld
    im Monat `m` (Monatszahl): der zweitfolgende Monat. Fälligkeitstag ist dort der 15. -/
def faelligkeitsMonat (m : Nat) : Nat := m + 2

/-- Teilentgeltliche Zuwendung (VwGH 2012/17/0055, erster Satz von X02): Besteuert wird nur der
    unentgeltliche Teil; der Aufrufer übergibt ihn als Vermögen. Hilfsdefinition: Der
    unentgeltliche Teil in Cent aus Wert und Gegenleistung (Analogie, nicht im Rechtssatz: Wert minus
    Gegenleistung, nie negativ). -/
def teilentgeltlich (wert gegenleistung : Nat) : Nat := wert - gegenleistung

/-- Befund (§ 2 Abs 1 Satz 1): Der Regelsatz ist 3,5 vH, 35 Promille. -/
theorem satz_regel : satzPromille false = 35 := rfl

/-- Befund (§ 2 Abs 1 Satz 2): Bei einem Mangel nach lit a bis e sind es 25 vH, 250 Promille. -/
theorem satz_erhoeht : satzPromille true = 250 := rfl

/-- Befund: Der erhöhte Satz ist mehr als das Siebenfache des Regelsatzes (250 ist mehr als 7 mal 35,
    also 245). -/
theorem erhoeht_siebenfach : 7 * satzPromille false < satzPromille true := by decide

/-- Befund (§ 1 Abs 6 Z 5): Grundstücke lösen nie Stiftungseingangssteuer aus, wenn die Zuwendung
    unentgeltlich ist und weder Z 1 bis 4 greifen noch der Inlandsbezug fehlt; sie bleibt steuerfrei. -/
theorem grundstueck_keine_stiftungseingangssteuer (z : Zuwendung) (h : z.grundstuecke = true) :
    betrag z = 0 := by
  unfold betrag beurteile freistellung
  cases z.unentgeltlich <;> cases z.zuwendenderImInland <;> cases z.stiftungImInland <;>
    cases z.anGemeinnuetzige <;> cases z.vonKoerperschaftOeR <;>
    cases z.kapitalvermoegenVonTodesWegen <;> cases z.anBetrieblichePrivatstiftung <;>
    simp [h]

/-- Befund (§ 1 Abs 1): Eine entgeltliche Zuwendung ist nicht steuerbar, gleichgültig wie hoch. -/
theorem entgeltlich_nicht_steuerbar (z : Zuwendung) (h : z.unentgeltlich = false) :
    beurteile z = .entfaellt .nichtUnentgeltlich := by
  simp [beurteile, h]

/-- Befund (§ 1 Abs 2): Ohne Inlandsbezug (weder Zuwendender noch Stiftung) keine Steuer. -/
theorem ohne_inlandsbezug_keine_steuer (z : Zuwendung) (h : z.unentgeltlich = true)
    (h1 : z.zuwendenderImInland = false) (h2 : z.stiftungImInland = false) :
    beurteile z = .entfaellt .keinInlandsbezug := by
  simp [beurteile, h, h1, h2]

/-- Befund (§ 1 Abs 5): Mehr Schulden und Lasten ergeben nie mehr Steuer. -/
theorem schulden_mindern (v s s' : Nat) (h : s ≤ s') (m : Bool) :
    bemessung { vermoegenCent := v, schuldenCent := s', mangel := m } * satzPromille m / 1000 ≤
    bemessung { vermoegenCent := v, schuldenCent := s, mangel := m } * satzPromille m / 1000 := by
  simp only [bemessung]
  have : v - s' ≤ v - s := by omega
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ this)

/-- Befund (§ 1 Abs 6 Z 1): Zuwendungen an gemeinnützige Körperschaften sind steuerfrei, auch wenn
    ein Mangel vorläge. -/
theorem gemeinnuetzig_befreit (v : Nat) (m : Bool) :
    beurteile { vermoegenCent := v, anGemeinnuetzige := true, mangel := m } = .entfaellt (.steuerfrei 1) := by
  simp [beurteile, freistellung]

/-- Befund: Die Steuer ist nie höher als ein Viertel der Bemessungsgrundlage (der höchste Satz ist
    25 vH). -/
theorem steuer_hoechstens_ein_viertel (z : Zuwendung) : betrag z ≤ bemessung z / 4 := by
  unfold betrag beurteile
  cases z.unentgeltlich <;> cases (z.zuwendenderImInland || z.stiftungImInland) <;>
    cases hf : freistellung z <;> simp [satzPromille] <;> split <;> omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Familie widmet ihrer Familienstiftung 500 000 Euro in Geld: Regelsatz, 17 500 Euro. Mit einem
    Mangel (etwa Stiftungsurkunde nicht offengelegt) 125 000 Euro. Schulden von 100 000 Euro mindern die
    Steuer auf 14 000 Euro. Die Zuwendung eines Grundstücks, an eine gemeinnützige Stiftung, eine
    entgeltliche und eine ohne Inlandsbezug lösen nichts aus. -/
theorem stiftung_beispiele :
    let z : Zuwendung := { vermoegenCent := 50000000 }
    beurteile z = .steuer 1750000 ∧
    beurteile { z with mangel := true } = .steuer 12500000 ∧
    beurteile { z with schuldenCent := 10000000 } = .steuer 1400000 ∧
    beurteile { z with grundstuecke := true } = .entfaellt (.steuerfrei 5) ∧
    beurteile { z with anGemeinnuetzige := true } = .entfaellt (.steuerfrei 1) ∧
    beurteile { z with anBetrieblichePrivatstiftung := true } = .entfaellt (.steuerfrei 4) ∧
    beurteile { z with unentgeltlich := false } = .entfaellt .nichtUnentgeltlich ∧
    beurteile { z with zuwendenderImInland := false, stiftungImInland := false }
      = .entfaellt .keinInlandsbezug ∧
    faelligkeitsMonat 11 = 13 ∧ teilentgeltlich 80000000 32000000 = 48000000 := by
  decide

/-- Eine Zuwendung von Haus (Grundstückswert 800 000 Euro) und 100 000 Euro Bargeld: Das Bargeld
    kostet 3 500 Euro Stiftungseingangssteuer, das Haus keine (Z 5), dafür Grunderwerbsteuer mit
    Äquivalent (46 250 Euro, siehe `PSG/Grunderwerb`, `widmung_zinshaus`). -/
theorem zuwendung_haus_und_geld :
    betrag { vermoegenCent := 10000000 } = 350000 ∧
    betrag { vermoegenCent := 80000000, grundstuecke := true } = 0 ∧
    PSG.Grunderwerb.steuerStiftung
      { gegenleistung := 0, grundstueckswert := 80000000, verhaeltnis := .sonstige } false ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩
      = some 4625000 := by
  decide

end AustrianLawLean.StiftEG.Eingangssteuer
