import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bebauungsgrundlagengesetz: Lage der Bauten im Bauplatz (§ 25 Abs 3, 5 und 7a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fassung am 30. Dezember 2026 (Gesetzesnummer 10000162). § 25 (`LSB40029655`) gilt in dieser
Fassung ab dem 1. August 2025 (frühere Fassungen 2004, 2009 und 2021 sind nicht gelesen). Vor dem
1. August 2025 antwortet das Modell `offen`.

Zitate (wörtlich):
* **§ 25 Abs 3 Satz 1:** „Im übrigen müssen die Bauten im Bauplatz so gelegen sein, daß ihre Fronten von den Grenzen des Bauplatzes
  jeweils einen Mindestabstand im Ausmaß von Dreiviertel ihrer Höhe bis zum obersten Gesimse oder zur obersten Dachtraufe, jedenfalls
  aber von 4 m, haben.“
* **§ 25 Abs 3 Satz 2:** „Grenzt der Bauplatz an Flächen an, die ihrer Bodenbeschaffenheit nach nicht bebaubar sind (Gewässer,
  Böschungen u. dgl.), vermindert sich dieser Abstand um die Hälfte der Breite dieser Flächen, nicht jedoch unter 4 m.“
* **§ 25 Abs 5 Satz 1:** „Unterirdische Bauten und unterirdische Teile von Bauten müssen von der Grenze des Bauplatzes einen Abstand
  von mindestens 2 m haben.“
* **§ 25 Abs 7a Z 3:** „Die Seitenlänge der Nebenanlage (einschließlich Dachvorsprünge) darf an der dem Nachbargrundstück zugewandten
  Seite 4 m, von Garagen sowie überdachten Kraftfahrzeug- oder Fahrrad-Abstellplätzen aber 10 m, nicht überschreiten.“
* **§ 25 Abs 7a Z 4:** „Die Traufenhöhe darf höchstens 2,8 m, die Firsthöhe höchstens 4 m betragen.“

Rechtsprechung (über den Wortlaut hinaus):
* VwGH Ro 2023/06/0014 (ECLI:AT:VWGH:2024:RO2023060014.J01, 5. Februar 2024): »die Länge der Nebenanlage gegenüber dem jeweils
  angrenzenden Nachbargrundstück ist damit gegenüber jedem Nachbargrundstück getrennt« zu beurteilen. Das Modell prüft darum je
  Nachbarseite einen eigenen Fall.
* VwGH Ra 2025/06/0197 (ECLI:AT:VWGH:2025:RA2025060197.L02, Stammrechtssatz): »ob sich dieser Bau oder Teil des Baus nach der
  Bauführung als oberirdisch oder unterirdisch darstellt«. Das Modell setzt diese Feststellung voraus, wenn `unterirdisch` aufgerufen wird.

## Annahmen und Lesarten

1. **Höhe.** Gemessen wird bis zum obersten Gesimse oder zur obersten Dachtraufe an der jeweiligen Front vom gewachsenen Gelände
   (§ 25 Abs 3 Satz 3). Geringfügige Traufen (Krüppel- oder Schopfwalm) gelten nicht als oberste Dachtraufe; die Eingabe ist die
   maßgebliche Höhe.
2. **Keine Rundung.** Die Anforderung ‚Dreiviertel ihrer Höhe‘ (Satz 1) steht als Ungleichung `4 · Abstand ≥ 3 · Höhe − 2 · Breite`. Das Gesetz
   rundet nicht, und ein nicht ganzzahliger Wert in cm wird nicht gerundet.
3. **Breite nicht bebaubarer Flächen.** Eingegeben in cm; `0` heißt: keine solche Fläche. Die Ermäßigung gilt nur für Flächen, die an
   den Bauplatz grenzen.
4. **Bebauungsplan, andere Vorschriften und Verkehrsflächen.** Regelt der Bebauungsplan die Lage (Abs 2), schreibt eine andere
   Rechtsvorschrift einen größeren Abstand vor (Abs 2, Abs 7a Z 2), oder liegt die Front gegen eine Verkehrsfläche (Abs 3 Satz 1:
   Baufluchtlinie oder Baulinie), ist das Ergebnis `offen`. Das Feld `bebauungsplanRegelt` gilt für beides.
5. **Ausnahmen nach Abs 7 und Abs 8** (Denkmalschutz, Ortsbild, Bescheid der Baubehörde) sind eine Wertung (`ausnahme`). Eine
   Ausnahme nach Abs 8 wird nur übernommen, wenn der Bescheid vorliegt.
6. **Abs 7a** gilt nur für Nebenanlagen zu Wohnbauten. Bei anderen Bauten (Abs 7b, überdachte Fahrrad-Abstellplätze) und bei
   Zweifeln ist das Ergebnis `offen`.
7. **Abs 7a Z 4 (Firsthöhe nahe der Grenze):** die gedachte Linie zwischen der höchstzulässigen Traufe (2,8 m) an der Grenze und dem
   höchstzulässigen First (4 m) in 3,5 m Abstand. Ist der First näher als 3,5 m, darf er nicht über die Linie hinaus; die Linie ist
   linear, also `350 · Firsthöhe ≤ 98 000 + 120 · Firstabstand` (cm). Die Begrenzungen fallen bei Zustimmung des Nachbarn weg.
8. **Abs 4 (Mindestabstand zwischen Bauten)** ist nicht modelliert: Die Summe der nach Abs 3 vorgeschriebenen Abstände ist bei einer
   Fläche nach Satz 2 keine ganze Zahl in cm, und das Gesetz regelt dafür keine Rundung.

## Geltungsbeginn

§ 25 Abs 7 und 7a (und § 25 Abs 4) in der Fassung LGBl. Nr. 78/2025 gelten seit dem Beginn des Monats nach der Kundmachung, also
seit dem 1. August 2025 (§ 29 Abs 7 Satz 1). Nach § 29 Abs 7 Satz 2 bleibt für Bauverfahren, die am Tag des Inkrafttretens anhängig
waren, die bisher geltende Fassung anzuwenden. `stichtag` ist darum der Tag, an dem das Bauverfahren anhängig geworden ist, nicht der
Tag der Entscheidung; für Verfahren, die früher anhängig wurden, antwortet das Modell `offen`. Abs 3 und 5 nennt die Novelle 2025
nicht; ihre Fassung vor dem 1. August 2025 ist nicht gelesen (§ 29 Abs 2 und 5 betreffen andere Absätze), darum gilt auch für sie der
Stichtag 1. August 2025. Nicht als Eingabe modelliert: § 27 Abs 1 und 3 (Bestand und rechtskräftige Bewilligungen bei Inkrafttreten
des Gesetzes); für solche Fälle ist die Antwort nicht gesichert und `offen` zu lesen.

## Befunde

* Der Mindestabstand von 4 m gilt auch mit einer unbebaubaren Fläche, deren Breite die Anforderung senkt (`grenzabstandReicht`).
* Abs 7a Z 3 wird je Nachbarseite geprüft (VwGH Ro 2023/06/0014). Das Modell beurteilt eine Seite je Aufruf: Eine Garage mit
  9 m an der einen und 3 m an der anderen Nachbargrenze braucht zwei Aufrufe.

## Nicht modelliert

* § 25 Abs 1 und 2 (Besonnung und Belichtung; Vorrang des Bebauungsplans, Satz 1); Abs 4 (Abstand zwischen Bauten, siehe Annahme 8).
* Abs 5 Satz 2 und 3 (Bewilligung eines Anbaus und größerer Abstand bei der Oberflächengestaltung): nur als `nurMitBewilligung`.
* Abs 6 (Planungsgebiet), Abs 7 lit a bis d im Einzelnen (Ortsbild, Industrie, Gewerbe, Sonderbauten), Abs 7b; Abs 8 (Bescheid):
  nur als Eingabe `ausnahme`.
* § 25a (Vortreten von Bauteilen, 1,50 m Balkone, Vordächer; Schutzdächer und Rampen).
* § 26 bis § 31 (Baubehörde, Verfahren, Bauplatzerklärung).
-/

namespace AustrianLawLean.SbgBebauungsG.Abstaende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung von § 25 (1. August 2025). Davor antwortet das Modell `offen`. -/
def fassungBeginn : Datum := ⟨2025, 8, 1⟩

/-- Ergebnis der Abstandsfrage zur Grundgrenze oder zur Nachbargrenze. -/
inductive Ergebnis where
  /-- Der Abstand reicht nach § 25 Abs 3 oder Abs 5. -/
  | eingehalten
  /-- Der Abstand reicht nicht, und keine Ausnahme ist gegeben (bei feststehenden Tatsachen). -/
  | unterschritten
  /-- Eine Ausnahme nach Abs 7 oder ein Bescheid nach Abs 8 greift. -/
  | keinAbstandNoetig
  /-- Ein unterirdischer Bau kommt näher an die Grenze, nur mit Bewilligung (Abs 5 Satz 2). -/
  | nurMitBewilligung
  /-- Die Antwort ist offen (siehe die Annahmen im Dateikopf). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Baus zur Grundgrenze. Jedes Feld ist eine Eingabe ohne Voreinstellung. -/
structure Grenzfall where
  /-- Stichtag: Tag, an dem das Vorhaben beurteilt wird (bei Verfahren der Tag der Anhängigkeit, siehe „Geltungsbeginn“). -/
  stichtag : Datum
  /-- Der Bebauungsplan legt die Lage fest, oder eine andere Vorschrift schreibt einen größeren Abstand vor (Abs 2). -/
  bebauungsplanRegelt : Bool
  /-- Die Front liegt gegen eine Verkehrsfläche; dann gilt die Baufluchtlinie (Abs 3 Satz 1). -/
  gegenVerkehrsflaeche : Bool
  /-- Höhe bis zum obersten Gesimse oder zur obersten Dachtraufe in cm (Abs 3 Satz 3). -/
  hoeheCm : Nat
  /-- Abstand der Front zur Grundgrenze in cm. -/
  abstandCm : Nat
  /-- Breite nicht bebaubarer Flächen an der Grenze in cm; `0`, wenn keine (Abs 3 Satz 2). -/
  breiteUnbebaubarCm : Nat
  /-- Ausnahme nach Abs 7 oder Bescheid nach Abs 8. -/
  ausnahme : Wertung

/-- Die Ungleichung aus § 25 Abs 3: `4 · Abstand ≥ 3 · Höhe − 2 · Breite` und mindestens 4 m (400 cm). -/
def grenzabstandReicht (abstandCm hoeheCm breiteCm : Nat) : Bool :=
  decide (400 ≤ abstandCm) && decide (3 * hoeheCm ≤ 4 * abstandCm + 2 * breiteCm)

/-- Das Ergebnis für den Abstand zur Grundgrenze (Abs 3). Vor dem Beginn der Fassung, bei Bebauungsplan und bei einer Front
    gegen eine Verkehrsfläche ist die Antwort `offen`.

@key 10000162/p25/abs3/satz2
@key 10000162/p25/abs3/satz3
@nicht-modelliert 10000162/p25/abs1: Ziele der Lage der Bauten (Besonnung, Belichtung), ohne Maß
@nicht-modelliert 10000162/p25/abs2: Vorrang des Bebauungsplans und größerer Abstände anderer Vorschriften: dann ist die Antwort offen (Eingabe)
@nicht-modelliert 10000162/p25/abs3/satz1: an der Verkehrsfläche gilt die Baufluchtlinie oder Baulinie aus dem Plan; dafür ist die Antwort offen
@nicht-modelliert 10000162/p25/abs3/satz4: welche Traufe von bloß geringfügiger Länge ist, ist eine Wertung; die maßgebliche Höhe ist Eingabe
@nicht-modelliert 10000162/p25/abs4: Abstand zwischen zwei Bauten: braucht die Grenzabstände beider, die Gruppen nach § 58 ROG 2009 (nicht gelesen) und die Verwendungsart
@nicht-modelliert 10000162/p25/abs6: Grenze des Planungsgebietes bei Bebauungsplänen; die Lage aus dem Plan ist nicht Teil der Eingaben
@nicht-modelliert 10000162/p25/abs7: Ortsbild, Betriebs- und Sonderbauten nach der Widmung: ob eine Ausnahme vorliegt, ist Eingabe
@nicht-modelliert 10000162/p25/abs8: Ausnahme durch Bescheid nach Wertungen (unbillige Härte, Beeinträchtigung, Vorteil); ihr Vorliegen ist Eingabe -/
def grenzabstand (v : Grenzfall) : Ergebnis :=
  if v.stichtag.lt fassungBeginn then .offen
  else if v.bebauungsplanRegelt || v.gegenVerkehrsflaeche then .offen
  else if grenzabstandReicht v.abstandCm v.hoeheCm v.breiteUnbebaubarCm then .eingehalten
  else match v.ausnahme with
    | .ja => .keinAbstandNoetig
    | .nein => .unterschritten
    | .offen => .offen

/-- § 25 Abs 5 Satz 1: unterirdische Teile haben mindestens 2 m (200 cm) Abstand zur Grenze. Ein kleinerer Abstand ist nur mit
    Bewilligung möglich (Satz 2: wenn der Bau anderswo nicht errichtet werden kann); das Modell gibt dafür `nurMitBewilligung` und
    prüft die Voraussetzungen des Satzes 2 nicht. Der Bebauungsplan, eine andere Vorschrift (Satz 3, größerer Abstand) und die
    Ausnahmen nach Abs 7 (`ausnahme`) gehen vor. Ob der Bau oder Teil unterirdisch ist, wird vor dem Aufruf nach der Bauführung festgestellt (VwGH
    Ra 2025/06/0197).

@key 10000162/p25/abs5/satz1
@key 10000162/p25/abs5/satz2
@nicht-modelliert 10000162/p25/abs5/satz3: ein größerer Abstand kann vorgeschrieben werden: Ermessen der Behörde ohne Maß -/
def unterirdisch (stichtag : Datum) (anderesRegelt : Bool) (ausnahme : Wertung) (abstandCm : Nat) : Ergebnis :=
  if stichtag.lt fassungBeginn then .offen
  else if anderesRegelt then .offen
  else if decide (200 ≤ abstandCm) then .eingehalten
  else match ausnahme with
    | .ja => .keinAbstandNoetig
    | .nein => .nurMitBewilligung
    | .offen => .offen

/-- Eine Nebenanlage zu einem Wohnbau (Abs 7a: Garage, überdachter Abstellplatz, Fahrradabstellplatz, Abfallbehälter), die im
    seitlichen Mindestabstand oder vor der Baufluchtlinie stehen will. `zuWohnbau` ist eine Tatsache; alle Felder sind Eingaben. -/
structure Nebenanlage where
  /-- Stichtag: Tag, an dem das Vorhaben beurteilt wird (bei Verfahren der Tag der Anhängigkeit, siehe „Geltungsbeginn“). -/
  stichtag : Datum
  /-- Die Nebenanlage gehört zu einem Wohnbau und dient dem Bedarf der Bewohner (Abs 7a). -/
  zuWohnbau : Bool
  /-- Die Lage widerspricht einer Festlegung nach § 53 Abs 2 Z 12 oder 16 ROG 2009 (Z 1). -/
  widersprichtFestlegung : Bool
  /-- Abstand zwischen den äußersten Teilen des Baus und der Bauplatzgrenze in cm (Z 2). -/
  abstandZurGrenzeCm : Nat
  /-- Die Nachbarn stimmen einer Unterschreitung des Abstands von 2 m zu (Z 2); Eingabe ist die formgerechte Zustimmung
  (Schlussteil zu Abs 7a: Formular nach Verordnung, von den Zustimmenden unterfertigte Pläne). -/
  nachbarStimmtAbstandZu : Bool
  /-- Eine andere Rechtsvorschrift schreibt für diesen Abstand einen größeren Abstand vor (Z 2, zweiter Vorbehalt; nicht modelliert). -/
  anderesRegeltAbstand : Bool
  /-- Seitenlänge an der dem Nachbargrundstück zugewandten Seite einschließlich Dachvorsprünge in cm (Z 3). -/
  seitenlaengeCm : Nat
  /-- Garage oder überdachter Kraftfahrzeug- oder Fahrrad-Abstellplatz: 10 m statt 4 m (Z 3). -/
  garageOderUeberdacht : Bool
  /-- Traufenhöhe in cm (Z 4: höchstens 2,8 m). -/
  traufeCm : Nat
  /-- Firsthöhe in cm (Z 4: höchstens 4 m). -/
  firstCm : Nat
  /-- Abstand des Firstes zur Bauplatzgrenze in cm (Z 4: Linie unter 3,5 m). -/
  firstAbstandCm : Nat
  /-- Der Nachbar stimmt der Überschreitung der Höhen ausdrücklich zu (Z 4, letzter Satz). -/
  nachbarStimmtHoeheZu : Bool
  /-- Für dieselbe Seite des Bauplatzes wurde die Regel schon genutzt (Z 5, einschließlich Bauten im Mindestabstand). -/
  seiteBeansprucht : Bool

/-- Darf die Nebenanlage nach Abs 7a im seitlichen Mindestabstand oder vor der Baufluchtlinie stehen? `ja`: Abs 7a erlaubt es.
    `nein`: Abs 7a erlaubt es nicht (die Abstände nach Abs 3 gelten dann weiter). `offen`: nicht zu Wohnbauten, vor dem Beginn der
    Fassung, oder die Nebenanlage gehört zu einer anderen Regel (Abs 7b).

@key 10000162/p25/abs7a
@nicht-modelliert 10000162/p25/abs7b: sinngemäße Anwendung auf Fahrrad-Abstellplätze anderer Bauten; dafür ist die Antwort offen -/
def nebenanlageDarf (v : Nebenanlage) : Wertung :=
  if v.stichtag.lt fassungBeginn then .offen
  else if !v.zuWohnbau then .offen
  else
    let z1 := !v.widersprichtFestlegung
    let z2 := v.nachbarStimmtAbstandZu || decide (200 ≤ v.abstandZurGrenzeCm)
    let z3 := decide (v.seitenlaengeCm ≤ if v.garageOderUeberdacht then 1000 else 400)
    let z4 := v.nachbarStimmtHoeheZu
      || (decide (v.traufeCm ≤ 280) && decide (v.firstCm ≤ 400)
          && (decide (350 ≤ v.firstAbstandCm) || decide (350 * v.firstCm ≤ 98000 + 120 * v.firstAbstandCm)))
    let z5 := !v.seiteBeansprucht
    if v.anderesRegeltAbstand then .offen
    else if z1 && z2 && z3 && z4 && z5 then .ja else .nein

/-- Muster: ein 8 m hoher Bau mit 6 m Abstand zur Grenze, kein Bebauungsplan, keine Ausnahme. Nur für Beispiele. -/
def muster : Grenzfall :=
  { stichtag := ⟨2026, 6, 1⟩, bebauungsplanRegelt := false, gegenVerkehrsflaeche := false, hoeheCm := 800, abstandCm := 600,
    breiteUnbebaubarCm := 0, ausnahme := .nein }

/-- Muster für Nebenanlagen: 4 m lange Garage, 2 m Abstand, 2,8 m Traufe, 4 m First auf 3,5 m, keine Zustimmung. Nur für Beispiele. -/
def musterNebenanlage : Nebenanlage :=
  { stichtag := ⟨2026, 6, 1⟩, zuWohnbau := true, widersprichtFestlegung := false, abstandZurGrenzeCm := 200,
    nachbarStimmtAbstandZu := false, anderesRegeltAbstand := false, seitenlaengeCm := 400, garageOderUeberdacht := false,
    traufeCm := 280, firstCm := 400,
    firstAbstandCm := 350, nachbarStimmtHoeheZu := false, seiteBeansprucht := false }

/-! ## Sätze -/

/-- **Satz (Vier-Meter-Grenze):** Unter 4 m reicht der Abstand nie, auch nicht mit einer breiten unbebaubaren Fläche. -/
theorem grenzabstand_unter_vier_meter (a h b : Nat) (ha : a < 400) : grenzabstandReicht a h b = false := by
  have hn : ¬ 400 ≤ a := by omega
  simp [grenzabstandReicht, hn]

/-- **Satz (Breite ist monoton):** Reicht der Abstand bei einer Breite der unbebaubaren Fläche, so reicht er auch bei einer um 1 cm
    größeren. -/
theorem grenzabstand_breite_monoton (a h b : Nat) (hr : grenzabstandReicht a h b = true) :
    grenzabstandReicht a h (b + 1) = true := by
  simp only [grenzabstandReicht, Bool.and_eq_true, decide_eq_true_eq] at hr ⊢
  omega

/-- **Satz (Unterirdisch):** Ab 2 m ist der Abstand eingehalten, wenn nichts anderes regelt. -/
theorem unterirdisch_zwei_meter (stichtag : Datum) (h : stichtag.lt fassungBeginn = false) (a : Nat) (ha : 200 ≤ a) :
    unterirdisch stichtag false .nein a = .eingehalten := by
  simp [unterirdisch, h, ha]

/-- **Satz (Vor dem Stichtag):** Vor dem 1. August 2025 gibt das Modell `offen`. -/
theorem sbg_vor_fassung_offen (v : Grenzfall) (h : v.stichtag.lt fassungBeginn = true) : grenzabstand v = .offen := by
  simp [grenzabstand, h]

/-- **Nicht-Leerheit (Grundgrenze, Beispiele):** Ein 8 m hohes Gebäude braucht 6 m (4 · 600 ≥ 3 · 800), mit 5,99 m ist der Abstand
    nicht eingehalten. -/
example : grenzabstand muster = .eingehalten := by decide
example : grenzabstand { muster with abstandCm := 599 } = .unterschritten := by decide

/-- **Nicht-Leerheit (Breite):** Eine 4 m breite unbebaubare Fläche senkt die Anforderung eines 8 m hohen Baus von 6 m auf 4 m. -/
example : grenzabstand { muster with abstandCm := 400, breiteUnbebaubarCm := 400 } = .eingehalten := by decide
example : grenzabstand { muster with abstandCm := 400, breiteUnbebaubarCm := 399 } = .unterschritten := by decide

/-- **Nicht-Leerheit (Vier Meter):** Auch bei einem niedrigen Bau bleiben es mindestens 4 m. -/
example : grenzabstand { muster with hoeheCm := 0, abstandCm := 390 } = .unterschritten := by decide

/-- **Nicht-Leerheit (Ausnahme):** Eine Ausnahme nach Abs 8 mit Bescheid lässt den Bau zu. -/
example : grenzabstand { muster with abstandCm := 100, ausnahme := .ja } = .keinAbstandNoetig := by decide

/-- **Nicht-Leerheit (Bebauungsplan):** Regelt der Plan die Lage, bleibt die Antwort offen. -/
example : grenzabstand { muster with abstandCm := 100, bebauungsplanRegelt := true } = .offen := by decide

/-- **Nicht-Leerheit (Abs 5):** Ein unterirdischer Bau mit 2 m Abstand ist eingehalten, mit 1,99 m nur mit Bewilligung. -/
example : unterirdisch ⟨2026, 6, 1⟩ false .nein 200 = .eingehalten := by decide
example : unterirdisch ⟨2026, 6, 1⟩ false .nein 199 = .nurMitBewilligung := by decide
example : unterirdisch ⟨2026, 6, 1⟩ true .nein 199 = .offen := by decide

/-- **Nicht-Leerheit (Nebenanlage):** Eine Garage von 4 m Länge darf im seitlichen Abstand stehen; mit 4,01 m nicht. -/
example : nebenanlageDarf musterNebenanlage = .ja := by decide
example : nebenanlageDarf { musterNebenanlage with seitenlaengeCm := 401 } = .nein := by decide

/-- **Nicht-Leerheit (Garage 10 m):** Eine überdachte Garage darf 10 m lang sein, 10,01 m nicht. -/
example : nebenanlageDarf { musterNebenanlage with garageOderUeberdacht := true, seitenlaengeCm := 1000 } = .ja := by decide
example : nebenanlageDarf { musterNebenanlage with garageOderUeberdacht := true, seitenlaengeCm := 1001 } = .nein := by decide

/-- **Nicht-Leerheit (Firstlinie):** Bei 0 cm Firstabstand darf der First 2,80 m hoch sein, bei 2,81 m nicht. -/
example : nebenanlageDarf { musterNebenanlage with firstAbstandCm := 0, firstCm := 280 } = .ja := by decide
example : nebenanlageDarf { musterNebenanlage with firstAbstandCm := 0, firstCm := 281 } = .nein := by decide

/-- **Nicht-Leerheit (kein Wohnbau):** Ohne Wohnbau gibt Abs 7a keine Antwort. -/
example : nebenanlageDarf { musterNebenanlage with zuWohnbau := false } = .offen := by decide

end AustrianLawLean.SbgBebauungsG.Abstaende
