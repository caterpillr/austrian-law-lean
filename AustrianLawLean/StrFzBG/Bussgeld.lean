import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StrFzBG.Mindestanteile

/-!
# Straßenfahrzeug-Beschaffungsgesetz: Geldbuße, Strafe und Verhängungsfrist (§§ 8, 9 StrFzBG)

Titel: Straßenfahrzeug-Beschaffungsgesetz (Bund, Gesetzesnummer 20011618), Gesamtfassung in Kraft am 31. 12. 2026.

Fassung: § 8 (`NOR40275242`), § 9 (`NOR40236641`).

Die frühere Fassung des § 8 (`NOR40236640`, 28. 7. 2021 bis 27. 2. 2026) ist verglichen: Z 1 und beide Höchstbeträge sind
gleich, Z 2 erfasste die Berichtspflicht nach § 7 „Abs. 1 bis 3“ der damaligen Zählung.

Zitate (RIS, CC BY 4.0):
* **§ 9 Abs 1:** „Die Bezirksverwaltungsbehörde hat über einen Auftraggeber, der zumindest einen der in § 5 genannten
  Mindestanteile in einem Bezugszeitraum nicht erreicht, eine wirksame, angemessene und abschreckende Geldbuße zu verhängen.“
* **§ 9 Abs 2:** „Abweichend zu Abs. 1 ist über einen Auftraggeber wegen eines nicht erreichten Mindestanteiles dann keine
  Geldbuße zu verhängen, wenn er Partei einer Erfassungsgemeinschaft ist, die eine Vereinbarung über diesen Mindestanteil
  getroffen hat, und die Parteien der Erfassungsgemeinschaft diesen Mindestanteil erreichen.“
* **§ 9 Abs 4 (Höchstgrenze):** „Für jedes vom Auftraggeber im Bezugszeitraum beschaffte bzw. eingesetzte nicht saubere
  Straßenfahrzeug, an dessen Stelle ein sauberes Straßenfahrzeug beschafft bzw. eingesetzt werden hätte müssen, um den
  jeweiligen in § 5 genannten Mindestanteil zu erreichen, ist folgender Wert für die Berechnung der Höchstgrenze der
  Geldbuße heranzuziehen: 1. 25.000 Euro für ein leichtes Straßenfahrzeug; 2. 125.000 Euro für ein schweres Straßenfahrzeug
  der Klasse N 2 oder N 3 ; 3. 125.000 Euro für ein schweres Straßenfahrzeug der Klasse M 3; 4. 225.000 Euro für ein
  emissionsfreies schweres Straßenfahrzeug der Klasse M 3.“
* **§ 9 Abs 4 Satz 2 (technischer Ausschluss):** „Hat der Auftraggeber den betreffenden Mindestanteil deshalb nicht
  erreicht, weil die Beschaffung bzw. der Einsatz von sauberen bzw. emissionsfreien Straßenfahrzeugen aufgrund der technischen
  Eigenschaften der am Markt verfügbaren sauberen bzw. emissionsfreien Straßenfahrzeuge die Erfüllung seiner Aufgaben
  ausgeschlossen hätte, ist insoweit keine Geldbuße zu verhängen.“
* **§ 9 Abs 5:** „Eine Geldbuße darf nur binnen drei Jahren nach Ende des Bezugszeitraumes verhängt werden.“
* **§ 8 Z 1 und Z 2:** „… begeht eine Verwaltungsübertretung und ist im Falle der Z 1 mit einer Geldstrafe bis zu 30 000
  Euro und im Falle der Z 2 mit einer Geldstrafe bis zu 10 000 Euro zu bestrafen.“

Zählweise (Annahme): Die Frist des § 9 Abs 5 beginnt am Tag nach dem Ende des Bezugszeitraumes; ihr rechnerisches Ende
ist der Jahrestag (`plusJahre 3`, bei Ende 31. 12. 2025 also 31. 12. 2028). Fällt dieser Tag auf einen Samstag, Sonntag
oder Feiertag, ist das Ende nicht geregelt: Das Modell rechnet beide Enden, den Tag selbst und den nächsten Werktag nach
§ 33 Abs 2 AVG (`fristendeAvg33`). Welches Verfahrensrecht für die Verhängung gilt und ob § 33 Abs 2 AVG darauf anwendbar ist, ist nicht geregelt (Lesart: § 24 VStG verweist auf das AVG).
Dazwischen ist das Ergebnis `offen`.

Lesart: Die Höchstgrenze nach § 9 Abs 4 ist die Summe der Beträge je fehlendem Fahrzeug. Die Zahl der fehlenden
Fahrzeuge ist eine Eingabe, die die Behörde festlegt; das Modell rechnet nur die Grenze, nicht die Höhe. Es prüft nur, ob
die Eingabe zu den Zahlen passt (in jeder verfehlten Kategorie fehlt mindestens ein Fahrzeug, in keiner anderen eines) und
ob das Ende zum Bezugszeitraum passt; sonst ist das Ergebnis `unmoeglich`.

## Geltungsbeginn

Das Gesetz ist am 28. 7. 2021 in Kraft getreten. Die Beträge des § 8 und des § 9 Abs 4 sind seither gleich;
`Uebertretung.obergrenzeFuer` liefert für frühere Tage `none`. Das Gesetz gilt nur für Aufträge nach dem 2. 8. 2021
(§ 12 Abs 2 und 3, siehe `Mindestanteile.lean`). Die Verhängungsfrist des § 9 Abs 5 beginnt nach dem Ende des
Bezugszeitraums, der frühestens am 31. 12. 2025 endet; die COVID-19-Hemmung 2020 betrifft sie nicht.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (Justiz, Vwgh, Vfgh, Bvwg, Lvwg) nach dem Titel des Gesetzes mit § 9: 0 Treffer. Deshalb
zu § 9 keine Entscheidung zitiert; die Lesarten oben sind Lesarten des Modells.

## Spannungen

Keine.

## Befunde

* Die Höchstgrenze hängt an der Art des fehlenden Fahrzeugs: ein fehlendes emissionsfreies M3 wiegt neunmal so viel wie
  ein fehlendes leichtes Fahrzeug (`strfzbg_hoechstgrenze_beispiel`).
* Die Höchstgrenze wächst mit der Zahl der fehlenden Fahrzeuge (`hoechstgrenze_mono`).
* Die Frist des § 9 Abs 5 endet rechnerisch am Sonntag, 31. 12. 2028; gilt § 33 Abs 2 AVG, am Dienstag, 2. 1. 2029 (1. 1. ist
  Feiertag). Ein Bescheid am 1. 1. oder 2. 1. 2029 ist deshalb `offen`, nicht `nein` (`verhaengung_2029_neujahr`, `verhaengung_2028_offen`).
* Feststehend schlägt offen: eine verjährte Geldbuße ist `verjaehrt`, auch wenn die technische Frage offen ist
  (`lage_verjaehrt_vor_offen`).

## Nicht modelliert

* § 9 Abs 3 (Bemessung: Ausmaß der Unterschreitung, Vorteil, Vorgehen, Erschwerungs- und Milderungsgründe nach § 5
  VbVG): Ermessen der Behörde; das Modell rechnet nur die Obergrenze.
* § 9 Abs 6 (Zweckbindung der Einnahmen für den öffentlichen Straßenpersonenverkehr): keine Rechtsfolge für den
  Auftraggeber, die hier gerechnet würde.
* § 8 Z 1 und Z 2 ergeben nur die Obergrenzen; ob der Auftraggeber die Tatbestände erfüllt, ist eine Eingabe
  (Zurechnung nach § 6, Berichtspflicht nach § 7).
* § 9 Abs 2 verlangt eine Vereinbarung über den Anteil und das Erreichen durch die Parteien; das Modell nimmt beides als
  eine Tatsache an (`erfassungsgemeinschaftErreicht`), gilt also für alle nicht erreichten Anteile zusammen.

## Modellfassung

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StrFzBG

open AustrianLawLean.Grundlagen

-- Modultabelle: §§ 8, 9 Straßenfahrzeug-Beschaffungsgesetz | `strfzbg_hoechstgrenze_beispiel`, `verhaengung_2028_offen`, `lage_verjaehrt_vor_offen`

/-- Die fehlenden Fahrzeuge je Kategorie, an deren Stelle ein sauberes Fahrzeug hätte beschafft werden müssen (§ 9 Abs 4).
Eingabe der Behörde; die Kategorie ist die des fehlenden sauberen Fahrzeugs. Ein fehlendes emissionsfreies M3-Fahrzeug
zählt nur in `m3Emissionsfrei`, nicht in `m3` (Zählregel der Eingabe; Lesart). -/
structure Fehlend where
  /-- Leichte Straßenfahrzeuge. -/
  leicht : Nat
  /-- Schwere Straßenfahrzeuge der Klasse N2 oder N3. -/
  schwerN : Nat
  /-- Schwere Straßenfahrzeuge der Klasse M3. -/
  m3 : Nat
  /-- Emissionsfreie schwere Straßenfahrzeuge der Klasse M3. -/
  m3Emissionsfrei : Nat
  deriving DecidableEq, Repr

/-- Die Höchstgrenze der Geldbuße in Cent: je fehlendem Fahrzeug 25 000, 125 000, 125 000 und 225 000 Euro (§ 9 Abs 4
Z 1 bis 4).
@key 20011618/p9/abs4 -/
def Fehlend.hoechstgrenze (f : Fehlend) : Nat :=
  f.leicht * 2500000 + f.schwerN * 12500000 + f.m3 * 12500000 + f.m3Emissionsfrei * 22500000

/-- Beispiel: ein fehlendes leichtes und ein fehlendes emissionsfreies M3-Fahrzeug ergeben 25 000 Euro und 225 000
Euro, zusammen 250 000 Euro. -/
theorem strfzbg_hoechstgrenze_beispiel :
    Fehlend.hoechstgrenze { leicht := 1, schwerN := 0, m3 := 0, m3Emissionsfrei := 1 } = 25000000 := by
  decide

/-- Mehr fehlende Fahrzeuge senken die Höchstgrenze nie. -/
theorem hoechstgrenze_mono (f g : Fehlend) (h1 : f.leicht ≤ g.leicht) (h2 : f.schwerN ≤ g.schwerN)
    (h3 : f.m3 ≤ g.m3) (h4 : f.m3Emissionsfrei ≤ g.m3Emissionsfrei) :
    f.hoechstgrenze ≤ g.hoechstgrenze := by
  unfold Fehlend.hoechstgrenze
  omega

/-- Die Übertretungen des § 8 mit ihrer Obergrenze in Cent: Z 1 (Zurechnung eines M3, N2 oder N3 ohne den
vorgeschriebenen Kraftstoff) bis 30 000 Euro, Z 2 (Verletzung der Berichtspflicht nach § 7 Abs 1 oder 2) bis 10 000
Euro.
@key 20011618/p8/z1
@key 20011618/p8/z2
@key 20011618/p8/t1
@key 20011618/p8/s1 -/
inductive Uebertretung where
  | zurechnung
  | berichtspflicht
  deriving DecidableEq, Repr

/-- Die Obergrenze der Geldstrafe in Cent (§ 8, „bis zu“). -/
def Uebertretung.obergrenze : Uebertretung → Nat
  | .zurechnung => 3000000
  | .berichtspflicht => 1000000

/-- Tag des Inkrafttretens (§ 12 Abs 1); die Höchstbeträge des § 8 sind seither unverändert. -/
def stichtagObergrenze : Datum := ⟨2021, 7, 28⟩

/-- Die Obergrenze für eine Tat am Tag `d`; `none` vor dem Inkrafttreten. -/
def Uebertretung.obergrenzeFuer (u : Uebertretung) (d : Datum) : Option Nat :=
  if Datum.lt d stichtagObergrenze then none else some u.obergrenze

theorem obergrenze_grenze :
    Uebertretung.obergrenzeFuer .zurechnung ⟨2021, 7, 27⟩ = none ∧
    Uebertretung.obergrenzeFuer .zurechnung ⟨2021, 7, 28⟩ = some 3000000 ∧
    Uebertretung.obergrenzeFuer .berichtspflicht ⟨2025, 12, 31⟩ = some 1000000 := by decide

/-- Je fehlendem schweren Lkw oder Bus 125 000 Euro (§ 9 Abs 4 Z 2 und 3). -/
theorem strfzbg_hoechstgrenze_schwer :
    Fehlend.hoechstgrenze ⟨0, 1, 0, 0⟩ = 12500000 ∧ Fehlend.hoechstgrenze ⟨0, 0, 1, 0⟩ = 12500000 := by decide

/-- Die Verhängungsfrist des § 9 Abs 5: `ja`, wenn die Entscheidung bis zum rechnerischen Ende fällt; `nein`, wenn sie
nach dem Ende auch unter der Verschiebung nach § 33 Abs 2 AVG liegt; sonst `offen`.
@key 20011618/p9/abs5 -/
def verhaengungsFrist (ende entscheidung : Datum) : Wertung.Wertung :=
  let rechnerisch := ende.plusJahre 3
  let verschoben := Fristende.fristendeAvg33 rechnerisch
  if Datum.le entscheidung rechnerisch then .ja
  else if Datum.lt verschoben entscheidung then .nein
  else .offen

theorem verhaengung_2028_ja : verhaengungsFrist ⟨2025, 12, 31⟩ ⟨2028, 12, 31⟩ = .ja := by decide

/-- Der Sonntag 31. 12. 2028 ist das rechnerische Ende; der Dienstag 2. 1. 2029 ist das Ende nach § 33 Abs 2 AVG (1. 1.
ist Feiertag). Dazwischen ist es offen. -/
theorem verhaengung_2028_offen : verhaengungsFrist ⟨2025, 12, 31⟩ ⟨2029, 1, 2⟩ = .offen := by decide

theorem verhaengung_2029_neujahr : verhaengungsFrist ⟨2025, 12, 31⟩ ⟨2029, 1, 1⟩ = .offen := by decide

theorem verhaengung_2028_nein : verhaengungsFrist ⟨2025, 12, 31⟩ ⟨2029, 1, 3⟩ = .nein := by decide

/-- Eingaben eines Verfahrens nach § 9: der Bezugszeitraum, die Zahlen, die fehlenden Fahrzeuge, die Vereinbarung der
Erfassungsgemeinschaft (Tatsache), der technische Ausschluss (Wertung), das Ende des Bezugszeitraumes und der Tag der
Entscheidung.
@nicht-modelliert 20011618/p9/abs3: Bemessung der Geldbuße nach Ausmaß, Vorteil, Vorgehen und Erschwerung oder Milderung (§ 5 VbVG): Ermessen, nicht gerechnet.
@nicht-modelliert 20011618/p9/abs6: Zweckbindung der Einnahmen für den öffentlichen Straßenpersonenverkehr: keine Rechtsfolge für den Auftraggeber. -/
structure Verfahren where
  zeitraum : Bezugszeitraum
  bestand : Bestand
  fehlend : Fehlend
  /-- § 9 Abs 2: für die nicht erreichten Anteile (hier als eine Eingabe für das ganze Verfahren) hat eine Erfassungsgemeinschaft
  eine Vereinbarung getroffen, und die Parteien erreichen sie. Die Vereinbarung muss vor Ende des Bezugszeitraums stehen (§ 5 Abs 2). -/
  erfassungsgemeinschaftErreicht : Bool
  /-- § 9 Abs 4 Satz 2: die technischen Eigenschaften am Markt schlossen die Erfüllung der Aufgaben aus. Die Auslegung
  dieses Begriffs ist offen; eine Voreinstellung gibt es nicht. Die Eingabe gilt nur, wenn sie für alle unterschrittenen
  Anteile zur Gänze zutrifft; „insoweit“ im Gesetz verlangt eine Aufteilung, die das Modell nicht vornimmt. -/
  technischFuerAlle : Wertung.Wertung
  ende : Datum
  entscheidung : Datum

/-- Das Ergebnis der Prüfung nach § 9: `keinVerstoss`, `keineBusse` (§ 9 Abs 2 oder Abs 4 Satz 2), `busse` mit der
Höchstgrenze in Cent (§ 9 Abs 1 und 4), `verjaehrt` (§ 9 Abs 5), `offen` oder `unmoeglich`. -/
inductive Lage where
  | keinVerstoss
  | keineBusse
  | busse (hoechstens : Nat)
  | verjaehrt
  | offen
  | unmoeglich
  deriving DecidableEq, Repr

/-- Passt das eingegebene Ende zum Bezugszeitraum? Der erste endet am 31. 12. 2025, der zweite am 31. 12. 2030, die
weiteren alle fünf Jahre danach (§ 5 Abs 3 bis 5). -/
def Verfahren.endePasst (v : Verfahren) : Bool :=
  v.ende.monat == 12 && v.ende.tag == 31 &&
    match v.zeitraum with
    | .erster => v.ende.jahr == 2025
    | .zweiter => v.ende.jahr == 2030
    | .weitere => decide (2035 ≤ v.ende.jahr) && (v.ende.jahr - 2035) % 5 == 0

/-- Passt die Zahl der fehlenden Fahrzeuge zu den Zahlen? In jeder verfehlten Kategorie fehlt mindestens eines, in keiner
anderen eines. Fehlende Busse können als emissionsfreie oder als sonstige saubere zählen. -/
def Verfahren.fehlendPasst (v : Verfahren) : Bool :=
  let verfehlt := fun (k : Kategorie) (g s : Nat) => anteilErreicht (mindestPromille v.zeitraum k) g s == some false
  let b := v.bestand
  let emi := verfehlt .m3Emissionsfrei b.m3Gesamt b.m3Emissionsfrei
  (decide (0 < v.fehlend.leicht) == verfehlt .leicht b.leichtGesamt b.leichtSauber) &&
  (decide (0 < v.fehlend.schwerN) == verfehlt .schwerN b.schwerGesamt b.schwerSauber) &&
  (decide (0 < v.fehlend.m3Emissionsfrei) == emi) &&
  (decide (0 < v.fehlend.m3 + v.fehlend.m3Emissionsfrei) == (verfehlt .m3 b.m3Gesamt b.m3Sauber || emi)) &&
  (decide (0 < v.fehlend.m3) → verfehlt .m3 b.m3Gesamt b.m3Sauber)

/-- Die Lage eines Verfahrens. Keine Fahrzeuge heißt keine Pflicht (§ 5 Abs 1: wer beschafft oder einsetzt). Feststehendes
schlägt offen: eine verspätete Verhängung ist `verjaehrt`; eine Erfassungsgemeinschaft oder ein technischer Ausschluss, der
feststeht, beseitigt die Geldbuße. Sonst ist eine Entscheidung bis zum Ende des Bezugszeitraums `offen` (der Gesetzestext
regelt den Zeitpunkt nicht).
@key 20011618/p9/abs1
@key 20011618/p9/abs2
@key 20011618/p9/abs4/s1 -/
def Verfahren.lage (v : Verfahren) : Lage :=
  if !v.endePasst then .unmoeglich
  else match ergebnis v.zeitraum v.bestand with
  | .unmoeglich => .unmoeglich
  | .eingehalten => .keinVerstoss
  | .nichtBerechenbar => .keinVerstoss
  | .verfehlt =>
    let frist := verhaengungsFrist v.ende v.entscheidung
    if !v.fehlendPasst then .unmoeglich
    else if frist = .nein then .verjaehrt
    else if v.erfassungsgemeinschaftErreicht then .keineBusse
    else if v.technischFuerAlle = .ja then .keineBusse
    else if Datum.le v.entscheidung v.ende then .offen
    else if frist = .offen ∨ v.technischFuerAlle = .offen then .offen
    else .busse v.fehlend.hoechstgrenze

/-- Grundlage der Beispiele: ein verfehlter erster Bezugszeitraum (384 statt 385 leichte saubere Fahrzeuge), ein
fehlendes leichtes Fahrzeug, keine Erfassungsgemeinschaft, kein technischer Ausschluss, Entscheidung im Jahr 2026. -/
def verfahrenBeispiel : Verfahren :=
  { zeitraum := .erster,
    bestand := { bestandBeispiel with leichtSauber := 384 },
    fehlend := { leicht := 1, schwerN := 0, m3 := 0, m3Emissionsfrei := 0 },
    erfassungsgemeinschaftErreicht := false,
    technischFuerAlle := .nein,
    ende := ⟨2025, 12, 31⟩,
    entscheidung := ⟨2026, 6, 1⟩ }

/-- Beispiel für `busse`: die Höchstgrenze von 25 000 Euro (2 500 000 Cent). -/
theorem lage_busse : verfahrenBeispiel.lage = .busse 2500000 := by decide

/-- Beispiel für `keinVerstoss`: alle Anteile eingehalten. -/
theorem lage_keinVerstoss :
    { verfahrenBeispiel with bestand := bestandBeispiel }.lage = .keinVerstoss := by
  decide

/-- Beispiel für `keineBusse` durch die Erfassungsgemeinschaft (§ 9 Abs 2). -/
theorem lage_keineBusse_gemeinschaft :
    { verfahrenBeispiel with erfassungsgemeinschaftErreicht := true }.lage = .keineBusse := by decide

/-- Beispiel für `keineBusse` durch den technischen Ausschluss (§ 9 Abs 4 Satz 2). -/
theorem lage_keineBusse_technik :
    { verfahrenBeispiel with technischFuerAlle := .ja }.lage = .keineBusse := by decide

/-- Beispiel für `verjaehrt`: Entscheidung am 3. 1. 2029, nach beiden Enden. -/
theorem lage_verjaehrt :
    { verfahrenBeispiel with entscheidung := ⟨2029, 1, 3⟩ }.lage = .verjaehrt := by decide

/-- Beispiel für `offen`: Entscheidung am 2. 1. 2029 liegt im Bereich, in dem die Frist davon abhängt, ob § 33 Abs 2 AVG
gilt. Die Geldbuße ist weder sicher verhängbar noch sicher verjährt. -/
theorem lage_offen :
    { verfahrenBeispiel with entscheidung := ⟨2029, 1, 2⟩ }.lage = .offen := by decide

/-- Feststehend schlägt offen: die Verjährung (`nein`) gilt auch dann, wenn der technische Ausschluss offen ist. -/
theorem lage_verjaehrt_vor_offen :
    { verfahrenBeispiel with entscheidung := ⟨2029, 1, 3⟩, technischFuerAlle := .offen }.lage = .verjaehrt := by
  decide

/-- Eine Entscheidung vor dem Ende des Bezugszeitraums ist offen, außer die Erfassungsgemeinschaft steht schon fest. -/
theorem lage_vor_ende :
    { verfahrenBeispiel with entscheidung := ⟨2025, 12, 31⟩ }.lage = .offen ∧
    { verfahrenBeispiel with entscheidung := ⟨2025, 12, 31⟩, erfassungsgemeinschaftErreicht := true }.lage
      = .keineBusse := by decide

/-- Eingaben, die nicht zusammenpassen: fehlende Busse, obwohl nur der Anteil der leichten Fahrzeuge verfehlt ist, oder ein
Ende, das nicht zum Bezugszeitraum gehört. -/
theorem lage_unpassend :
    { verfahrenBeispiel with fehlend := ⟨0, 0, 100, 0⟩ }.lage = .unmoeglich ∧
    { verfahrenBeispiel with fehlend := ⟨0, 0, 0, 0⟩ }.lage = .unmoeglich ∧
    { verfahrenBeispiel with ende := ⟨2030, 12, 31⟩ }.lage = .unmoeglich := by decide

/-- Beispiel für `unmoeglich`: mehr saubere als Fahrzeuge. -/
theorem lage_unmoeglich :
    { verfahrenBeispiel with bestand := { bestandBeispiel with leichtSauber := 1001 } }.lage
      = .unmoeglich := by
  decide

end AustrianLawLean.StrFzBG

/-! Keine Rechtsauskunft. Siehe README. -/
