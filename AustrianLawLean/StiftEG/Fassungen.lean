import AustrianLawLean.ErbStG.Rest
import AustrianLawLean.StiftEG.Eingangssteuer

/-!
# Stiftungseingangssteuer vor 2026: 2,5 vH, Grundstückszuschlag bis 2011 (StiftEG §§ 1, 2, 5 in den Fassungen seit 1. August 2008)

Das Stiftungseingangssteuergesetz (BGBl. I Nr. 85/2008, Gesetzesnummer 20005867) trat für Zuwendungen nach
dem 31. Juli 2008 an die Stelle von § 8 Abs 3 ErbStG und der Erbschafts- und Schenkungssteuer für
Zuwendungen an Privatstiftungen. Fassungen von § 2 laut RIS (`ris.py ... --datum`):
* ab 1. 8. 2008: `NOR40099504` (Abs 1: 2,5 vH, 25 vH; Abs 2: Grundstückszuschlag);
* am 1. 6. 2010 und 31. 12. 2011: `NOR40105886` (Abs 1 und Abs 2 wie oben, Abs 1 lit a mit KStG § 5 Z 6; die
  Ergänzung trat zwischen 1. 6. 2009 und 1. 6. 2010 ein);
* am 1. 6. 2012: `NOR40133328` (Abs 2 aufgehoben durch BGBl. I Nr. 112/2011);
* am 1. 6. 2014: `NOR40148819` (wie 2012);
* am 31. 12. 2025: `NOR40217982` (2,5 vH, Abs 2 aufgehoben); seit 1. 1. 2026 `NOR40269910` (3,5 vH, siehe
  `StiftEG/Eingangssteuer`).
§ 1 am 1. 8. 2008: `NOR40099503`; heute `NOR40195859`. § 5 am 1. 8. 2008: `NOR40099507`; heute `NOR40269911`.
Zwischensteuer ist nicht StiftEG, sondern § 13 Abs 3 KStG 1988 und hier nicht modelliert.

Zitate (alle wörtlich):
* **§ 2 Abs 1 Satz 1 und 2 StiftEG (1. 8. 2008 bis 31. 12. 2025):** „Die Steuer beträgt 2,5 vH der
  Zuwendungen. Davon abweichend beträgt die Steuer 25 vH bei Zuwendungen, wenn a) die Stiftung oder
  vergleichbare Vermögensmasse nicht mit einer Privatstiftung nach dem Privatstiftungsgesetz vergleichbar
  ist“ (Fassung `NOR40099504`; die weiteren Fälle lit b und c betreffen Offenlegung und Amtshilfe).
* **§ 2 Abs 2 StiftEG (bis 31. 12. 2011, `NOR40099504`):** „Die sich nach Abs. 1 ergebende Steuer erhöht sich
  bei Zuwendungen inländischer Grundstücke im Sinne des § 2 Grunderwerbsteuergesetz 1987 um 3,5 vH des
  Wertes der durch die Zuwendung erworbenen Grundstücke.“
* **§ 1 Abs 6 Z 5 StiftEG (heute, `NOR40195859`):** „5. Zuwendungen von Grundstücken im Sinne des § 2 des
  Grunderwerbsteuergesetzes 1987.“
* **§ 1 Abs 4 StiftEG (1. 8. 2008, `NOR40099503`):** „Die Steuerschuld entsteht im Zeitpunkt der Zuwendung.“
* **§ 5 Z 1 und 2 StiftEG (1. 8. 2008, `NOR40099507`):** „Dieses Bundesgesetz ist anzuwenden: 1. bei Zuwendungen
  von Todes wegen, wenn der Todestag nach dem 31. Juli 2008 liegt und 2. bei Zuwendungen unter Lebenden, wenn
  die Steuerschuld nach dem 31. Juli 2008 entsteht.“
* **§ 5 Z 4 StiftEG (heute, `NOR40269911`):** „§ 1 Abs. 5 und Abs. 6 Z 5 in der Fassung des BGBl. I Nr. 112/2011
  tritt mit 1. Jänner 2012 in Kraft und ist auf Zuwendungen anzuwenden, für die die Steuerschuld nach dem 31.
  Dezember 2011 entsteht oder entstehen würde. § 2 Abs. 2 und § 3 Abs. 4 und 5 treten mit Ablauf des 31.
  Dezember 2011 außer Kraft.“
* **§ 5 Z 10 StiftEG (heute):** „§ 2 Abs. 1 in der Fassung des genannten Bundesgesetzes tritt mit 1. Jänner 2026
  in Kraft und ist ab diesem Zeitpunkt auf Zuwendungen anzuwenden, für die die Steuerschuld nach dem 31.
  Dezember 2025 entsteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den Fassungen vor 2026 wurde keine Entscheidung gefunden, die den Satz oder den Grundstückszuschlag
auslegt (`ris.py judikatur "StiftEG §2" --gericht Vwgh`). VwGH 2012/17/0055 vom 30. 1. 2013 (Rechtssätze
X01 und X02, siehe `StiftEG/Eingangssteuer`) betraf den alten Satz von 2,5 vH: Bei gemischter Schenkung einer
Liegenschaft an eine Privatstiftung unterliegt „lediglich der unentgeltliche Teil“ der Stiftungseingangssteuer.
Das Modell rechnet den unentgeltlichen Teil nicht aus (Eingabe).

## Befunde

* **Der erhöhte Satz war zehnmal so hoch wie der Regelsatz (`erhoeht_zehnfach`):** 25 vH gegen 2,5 vH bis Ende
  2025; heute ist er nur noch gut siebenmal so hoch (3,5 vH).
* **Grundstücke bis 2011 steuerpflichtig, danach nicht (`grundstueck_bis_2011`, `grundstueck_ab_2012`):** Wer
  im Jahr 2010 ein Grundstück mit einem maßgebenden Wert von 800 000 Euro in eine Stiftung einbrachte, zahlte
  2,5 vH und dazu 3,5 vH Zuschlag, zusammen 6 vH (48 000 Euro). Maßgebend war nach § 1 Abs 5 StiftEG der Wert
  nach § 19 ErbStG 1955 (bei inländischen Grundstücken der dreifache Einheitswert, § 19 Abs 2), der Betrag ist
  also eine Eingabe, kein Verkehrswert. Wer es 2013 tat, zahlte keine Stiftungseingangssteuer, aber
  Grunderwerbsteuer: nach § 7 GrEStG 1987 in der Fassung vom 1. 5. 2013 (`NOR40133322`) 3,5 vH, bei nahen
  Angehörigen des Übergebers 2 vH, und nach Abs 2 beim Erwerb durch eine Stiftung dazu 2,5 vH der
  Bemessungsgrundlage („Stiftungseingangssteueräquivalent“), wenn die Gegenleistung geringer als der halbe
  gemeine Wert ist. `PSG/Grunderwerb` modelliert das heutige GrEStG (Stufentarif), nicht diese
  Fassung.
* **Der Satz springt am 1. 1. 2026 (`satz_springt_2026`):** Eine Steuerschuld am 31. 12. 2025 kostet 2,5 vH, am
  1. 1. 2026 3,5 vH. Maßgebend ist der Zeitpunkt der Zuwendung (§ 1 Abs 4, § 5 Z 10).
* **Stichtag 31. 7. 2008 (`vor_august_2008_kein_stiftEG`):** Davor gilt das StiftEG nicht, sondern das
  ErbStG 1955 (`ErbStG/Altrecht`). Bei Zuwendungen von Todes wegen entscheidet der Todestag (§ 5 Z 1), hier
  vereinfacht der Tag der Zuwendung.
* **Neuer Satz gleich dem Modell von 2026 (`satz_2026_wie_modell`):** Die Fassung ab 2026 stimmt mit
  `StiftEG/Eingangssteuer` überein.

**Annahmen:** Der Zeitpunkt der Zuwendung ist Eingabe. Der Mangel nach § 2 Abs 1 lit a bis c ist ein Wahrheitswert.
Rundung: abgerundet auf Cent wie in `StiftEG/Eingangssteuer` (das Gesetz regelt sie nicht). Der Wert der
Grundstücke ist Eingabe (kein Abzug von Schulden).

## Nicht modelliert

Die Befreiungen von § 1 Abs 6 in den älteren Fassungen (Z 1 und Z 3 lauteten anders, siehe `NOR40099503`),
Schulden und Lasten (§ 1 Abs 5), Steuerschuldner und Haftung, Fälligkeit und Selbstberechnung (§ 3, in der
Fassung bis 2011 mit Abs 4 und 5), Änderungen von § 2 Abs 1 lit a bis e in den Jahren 2014, 2020 und 2026
(nur der Satz ist abgebildet), Zwischensteuer (KStG § 13 Abs 3), Nachversteuerung. Zuwendungen vor
Entstehen der Stiftung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StiftEG.Fassungen

open Grundlagen

/-- Die drei Zeitabschnitte von § 2 StiftEG nach Satz und Grundstückszuschlag: Steuerschuld vom 1. 8. 2008
    bis 31. 12. 2011, vom 1. 1. 2012 bis 31. 12. 2025 und ab 1. 1. 2026 (§ 5 Z 1, 2, 4, 10). -/
inductive Fassung where
  /-- 1. 8. 2008 bis 31. 12. 2011: 2,5 vH und Grundstückszuschlag (Abs 2). -/
  | bis2011
  /-- 1. 1. 2012 bis 31. 12. 2025: 2,5 vH, Grundstücke nach § 1 Abs 6 Z 5 frei. -/
  | von2012
  /-- Ab 1. 1. 2026: 3,5 vH. -/
  | ab2026
  deriving DecidableEq, Repr

/-- § 5 Z 1 und 2, Z 4, Z 10: die Fassung nach dem Zeitpunkt der Zuwendung (`none` bis 31. 7. 2008). -/
def fassung (zuwendung : Datum) : Option Fassung :=
  if Datum.lt ErbStG.Rest.letzterTag zuwendung = false then none
  else if Datum.le zuwendung ⟨2011, 12, 31⟩ then some .bis2011
  else if Datum.le zuwendung ⟨2025, 12, 31⟩ then some .von2012
  else some .ab2026

/-- § 2 Abs 1: Satz in Promille: bis 2025 25 (2,5 vH), ab 2026 35 (3,5 vH); bei einem Mangel (lit a bis c)
    in allen Fassungen 250 (25 vH). -/
def satzPromille : Fassung → Bool → Nat
  | _, true => 250
  | .ab2026, false => 35
  | _, false => 25

/-- § 2 Abs 2 (bis 31. 12. 2011): Zuschlag auf inländische Grundstücke: 35 Promille (3,5 vH) des Werts;
    sonst keiner. -/
def zuschlagPromille : Fassung → Nat
  | .bis2011 => 35
  | _ => 0

/-- § 1 Abs 6 Z 5 (ab 1. 1. 2012): Zuwendungen von Grundstücken sind steuerfrei. -/
def grundstueckFrei : Fassung → Bool
  | .bis2011 => false
  | _ => true

/-- Steuer in Cent für eine unentgeltliche Zuwendung mit Inlandsbezug: Satz mal übriges Vermögen, dazu
    (nur bis 2011) Satz mal Grundstückswert und der Zuschlag auf den Grundstückswert; ab 2012 Grundstücke
    nicht. Abgerundet je Posten. -/
def steuerCent (f : Fassung) (sonstigesCent grundstueckCent : Nat) (mangel : Bool) : Nat :=
  sonstigesCent * satzPromille f mangel / 1000 +
    (if grundstueckFrei f then 0
     else grundstueckCent * satzPromille f mangel / 1000 + grundstueckCent * zuschlagPromille f / 1000)

/-- Steuer für einen Zuwendungstag: `none` bis 31. 7. 2008 (kein StiftEG). -/
def steuerAm (zuwendung : Datum) (sonstigesCent grundstueckCent : Nat) (mangel : Bool) : Option Nat :=
  (fassung zuwendung).map fun f => steuerCent f sonstigesCent grundstueckCent mangel

/-! ## Sätze -/

/-- Befund (§ 2 Abs 1): Der erhöhte Satz war bis 2025 zehnmal so hoch wie der Regelsatz. -/
theorem erhoeht_zehnfach :
    satzPromille .bis2011 true = 10 * satzPromille .bis2011 false ∧
    satzPromille .von2012 true = 10 * satzPromille .von2012 false := by
  decide

/-- Befund (§ 5 Z 10): Der Satz springt zwischen 31. 12. 2025 und 1. 1. 2026 von 2,5 auf 3,5 vH. -/
theorem satz_springt_2026 :
    fassung ⟨2025, 12, 31⟩ = some .von2012 ∧ fassung ⟨2026, 1, 1⟩ = some .ab2026 ∧
    satzPromille .von2012 false = 25 ∧ satzPromille .ab2026 false = 35 := by
  decide

/-- Befund (§ 5 Z 1 und 2): Bis zum 31. 7. 2008 gibt es keine Stiftungseingangssteuer; am 1. 8. 2008 beginnt
    die erste Fassung; die Fassung wechselt am 1. 1. 2012. -/
theorem vor_august_2008_kein_stiftEG :
    fassung ⟨2008, 7, 31⟩ = none ∧ fassung ⟨2008, 8, 1⟩ = some .bis2011 ∧
    fassung ⟨2011, 12, 31⟩ = some .bis2011 ∧ fassung ⟨2012, 1, 1⟩ = some .von2012 := by
  decide

/-- Befund (§ 2 Abs 2, § 1 Abs 6 Z 5): Ein Grundstück von 800 000 Euro kostete 2010 zusammen 6 vH,
    48 000 Euro; 2013 kostet es keine Stiftungseingangssteuer. -/
theorem grundstueck_bis_2011 :
    steuerAm ⟨2010, 5, 1⟩ 0 80000000 false = some 4800000 := by
  decide

/-- Befund (§ 1 Abs 6 Z 5): Ab 1. 1. 2012 löst das Grundstück keine Stiftungseingangssteuer aus, auch nicht
    mit Mangel (kein Satz auf Grundstücke). -/
theorem grundstueck_ab_2012 :
    steuerAm ⟨2013, 5, 1⟩ 0 80000000 false = some 0 ∧
    steuerAm ⟨2013, 5, 1⟩ 0 80000000 true = some 0 ∧
    steuerAm ⟨2026, 5, 1⟩ 0 80000000 true = some 0 := by
  decide

/-- Befund: Ab 2012 ist die Fassung von der Grundstücksfrage unabhängig: Die Steuer auf Grundstücke ist null,
    gleichgültig wie hoch ihr Wert. -/
theorem grundstueck_nie_ab_2012 (f : Fassung) (h : f ≠ .bis2011) (s g : Nat) (m : Bool) :
    steuerCent f s g m = steuerCent f s 0 m := by
  cases f <;> simp_all [steuerCent, grundstueckFrei]

/-- Befund (Anschluss): Die Fassung ab 2026 stimmt mit `StiftEG/Eingangssteuer` überein (Regelsatz und
    erhöhter Satz). -/
theorem satz_2026_wie_modell (m : Bool) :
    satzPromille .ab2026 m = Eingangssteuer.satzPromille m := by
  cases m <;> rfl

/-- Befund: Der Grundstückszuschlag erhöht die Steuer; ohne ihn ergäbe der Satz 2,5 vH 20 000 Euro, mit ihm
    sind es 48 000 Euro (800 000 Euro Grundstückswert). -/
theorem zuschlag_ist_der_groessere_teil :
    steuerCent .bis2011 0 80000000 false = 4800000 ∧
    80000000 * satzPromille .bis2011 false / 1000 = 2000000 := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Nicht-Leerheit: Eine Stiftung erhält 500 000 Euro Geld. 2009: 12 500 Euro (2,5 vH); mit Mangel
    125 000 Euro; 2026: 17 500 Euro (3,5 vH); am 31. 7. 2008 keine Stiftungseingangssteuer. -/
theorem geld_beispiele :
    steuerAm ⟨2009, 3, 1⟩ 50000000 0 false = some 1250000 ∧
    steuerAm ⟨2009, 3, 1⟩ 50000000 0 true = some 12500000 ∧
    steuerAm ⟨2026, 3, 1⟩ 50000000 0 false = some 1750000 ∧
    steuerAm ⟨2008, 7, 31⟩ 50000000 0 false = none := by
  decide

end AustrianLawLean.StiftEG.Fassungen
