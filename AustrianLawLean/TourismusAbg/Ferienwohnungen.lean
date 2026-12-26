import AustrianLawLean.TourismusAbg.Naechtigungsabgabe
import AustrianLawLean.TourismusAbg.Tourismusbeitrag

/-!
# Pauschale Abgaben für die eigene Ferienwohnung nach den Gesetzen über Nächtigungsabgaben und Tourismus (Landesrecht)

Fassung: RIS, Landesrecht in der geltenden Fassung am 26. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py ... --land ... --datum 2026-12-26`).
Gemeint sind die jährlichen Pauschalen, die jemand für die eigene Ferienwohnung oder den Freizeitwohnsitz zahlt, **neben** den Zweitwohnsitz- und Leerstandsabgaben
des Modells `AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`.

| Land | Regel | RIS-Dokumente |
|---|---|---|
| Oberösterreich | Freizeitwohnungspauschale des Landes samt Zuschlag der Gemeinde, Oö. Tourismusgesetz 2018 §§ 54, 55, 57 | `LOO40024550`, `LOO40024551`, `LOO40018517` |
| Salzburg | besondere Nächtigungsabgabe, Salzburger Nächtigungsabgabengesetz §§ 1, 3, 11, 12 | `LSB40028518`, `LSB40025913`, `LSB40029701`, `LSB40028529` |
| Tirol | Freizeitwohnsitzpauschale, Aufenthaltsabgabegesetz 2003 §§ 2, 6 | `LTI40051514`, `LTI40051516` |
| Kärnten | Pauschale für Ferienwohnungen, K-AAG §§ 2 und 4 | `LKT40021097`, `LKT40021099` |
| Burgenland | Tourismusbeitrag für Ferienwohnungen, Burgenländisches Tourismusgesetz 2021 §§ 2, 22 | `LBG40028995`, `LBG40029031` |
| Vorarlberg | Pauschalierung der Gästetaxe, Tourismusgesetz §§ 15 und 18 | `LVB40043988`, `LVB40043989` |
| Steiermark | Pauschbetrag nur für dauernd abgestellte mobile Unterkunft, StNAG §§ 2 und 4 | `LST40033172`, `LST40029456` |

In Niederösterreich und Wien ist im gelesenen Abgabengesetz auf die Nächtigung (NÖ Tourismusgesetz 2023 §§ 13 bis 20; Wiener Tourismusförderungsgesetz §§ 11 bis 15) keine Pauschale für die
eigene Ferienwohnung gefunden worden; das ist **nicht gefunden**, nicht ‚gibt es nicht‘.

Zitate (Wortlaut RIS):
* **Oberösterreich, § 54 Abs 2 (`LOO40024550`):** „Freizeitwohnungen sind Wohnungen im Sinn des § 2 Z 4 des Bundesgesetzes über das Gebäude- und Wohnungsregister (GWR-Gesetz), die 1. in das Gebäude- und
  Wohnungsregister eingetragen sind und 2. länger als 26 Wochen im jeweiligen Tourismusjahr keinen Hauptwohnsitz darstellen und 3. nicht überwiegend zu folgenden Zwecken benötigt werden“, und „4. von der Inhaberin bzw. vom Inhaber mit
  der Absicht zur Freizeitnutzung genutzt werden“. Abs 3b: „Nicht als Freizeitwohnungen gelten überdies Wohnungen, bei welchen die Inhaberin bzw. der Inhaber auch den Hauptwohnsitz in derselben Gemeinde hat.“
* **Oberösterreich, § 55 Abs 1 und § 57 Abs 1 (`LOO40024551`, `LOO40018517`):** „für Wohnungen bis zu 50 m 2 Nutzfläche sowie für Dauercamper das 36fache, 2. für Wohnungen über 50 m 2 Nutzfläche das 54fache der für Nächtigungen in einer
  Gästeunterkunft zu entrichtenden Ortstaxe.“ Der Gemeindezuschlag beträgt höchstens 150 % (bis 50 m² und Dauercamper) oder 200 % (über 50 m²) der Pauschale.
* **Salzburg, § 11 Abs 1 (`LSB40029701`):** „Die Höhe des Pauschalbetrages darf nicht höher festgesetzt werden“ als das 200- bis 380-Fache der allgemeinen Nächtigungsabgabe samt Mobilitätsbeitrag, nach Nutzfläche; „50 % des danach in
  Betracht kommenden Höchstbetrages dürfen nicht unterschritten werden.“ Den Betrag setzt die Bürgermeisterin oder der Bürgermeister durch Verordnung fest (Abs 2).
* **Tirol, § 6 Abs 6 (`LTI40051516`):** „Die Nächtigungszahl beträgt bei einer Wohnnutzfläche bis zu 30 m² 120, bis zu 100 m² 240 und darüber 360.“ Das Pauschale „vermindert sich jeweils um die Hälfte jenes Betrages, der von den anderen Personen
  im vorangegangenen Jahr als Abgabe entrichtet worden ist, höchstens jedoch auf ein Viertel.“
* **Kärnten, § 4 Abs 2 und 6 K-AAG (`LKT40021099`):** „bis 30 m 2 270 Euro; von mehr als 30 m² bis 60 m² 540 Euro; von mehr als 60 m² bis 90 m² 810 Euro; und bei mehr als 90 m² 1080 Euro.“ Die für andere Personen abgeführten
  Abgaben werden abgezogen, „höchstens bis zum Gesamtausmaß der pauschalierten Abgabe“.
* **Burgenland, § 2 Abs 1 Z 7 (`LBG40028995`):** Ferienwohnung ist nur eine Wohnung, die „in einer als Baugebiet für Erholungs- oder Tourismuseinrichtungen“ (oder früher „Fremdenverkehrseinrichtungen“) „gewidmeten Fläche“ liegt.
* **Vorarlberg, § 18 Abs 1 und § 15 Abs 1 lit f (`LVB40043989`, `LVB40043988`):** „ist die Gästetaxe, wenn dies im Interesse der Einfachheit oder Zweckmäßigkeit gelegen ist, auf Antrag oder von Amts wegen mit einem Pauschalbetrag festzusetzen.“ Befreit sind
  „Personen, die in einer Zweitwohnung nächtigen, für die für das betroffene Kalenderjahr eine Zweitwohnungsabgabe nach dem Zweitwohnungsabgabegesetz zu entrichten sein wird“.
* **Steiermark, § 4 Abs 2a StNAG (`LST40029456`):** „Für eine dauernd, zumindest für den Zeitraum von mehr als zwei Monaten, abgestellte mobile Unterkunft ist die Nächtigungsabgabe als jährlicher Pauschbetrag in Höhe von 120 Euro zu entrichten.“
  Abgabepflichtig ist die Nächtigung nur, wenn jemand „gegen Entgelt Unterkunft nimmt“ (§ 2 Abs 1).

## Rechtsprechung

* VwGH 25. 6. 2025, Ro 2022/13/0012 (Oö. § 54 Abs 2 Z 3): Zeiten, in denen die Wohnung einen Hauptwohnsitz darstellt, sind bei der Beurteilung der Zwecke auszuschließen; nach den Materialien ist grundsätzlich das Kalenderjahr der Zeitraum (zu einer Fassung vor der Umstellung auf das Tourismusjahr). Nicht modelliert.
* LVwG Oberösterreich 12. 10. 2023, LVwG-451403/7/KPe: Bescheid aufgehoben, weil die Wohnung im Jahr 2022 nicht zum Aufenthalt in der Freizeit genutzt worden war (mit Verweis auf VfGH 23. 6. 2022, E 710/2021: verfassungskonforme Auslegung). Der heutige § 54 Abs 2 Z 4 nennt die Absicht zur Freizeitnutzung ausdrücklich (Feld `freizeitnutzung`).
* VwGH 22. 9. 2021, Ra 2021/13/0111 (Tirol): Die Freizeitwohnsitzpauschale erfasst auch die Nächtigungen des Verfügungsberechtigten selbst, wenn er als Gast im Tourismus nächtigt.
* Suche (26. 12. 2026) mit den Suchworten ‚Freizeitwohnungspauschale‘, ‚Freizeitwohnsitzpauschale‘ und ‚Ferienwohnungspauschale‘ bei VwGH, VfGH und LVwG. Weitere Entscheidungen (vor allem LVwG Tirol) wurden nicht ausgewertet: keine Praxisfälle.

## Nicht modelliert

Fälligkeit, Meldung, Aliquotierung beim Eigentümerwechsel und bei einem Hauptwohnsitz während des Jahres, die Vervielfachung bei Saisonsätzen (Salzburg § 11 Abs 3), Dauercamper außerhalb Oberösterreichs.
-/

-- Modultabelle: Pauschalen für Ferienwohnungen und Freizeitwohnsitze nach den Nächtigungsabgabe- und Tourismusgesetzen: Oö §§ 54, 55, 57, Sbg § 11, Tirol § 6 Abs 6, K-AAG § 4, Bgld § 22, Vbg § 18, StNAG § 4 | `ooe_pauschale_ab_november`, `tirol_pauschale_nie_unter_viertel`, `sbg_mindestens_halb`

namespace AustrianLawLean.TourismusAbg.Ferienwohnungen

open AustrianLawLean.Grundlagen
open Naechtigungsabgabe (Land Monat)

/-! ## Oberösterreich -/

/-- Die Angaben, von denen abhängt, ob eine Wohnung in Oberösterreich eine abgabepflichtige Freizeitwohnung ist (§ 54 Abs 2 bis 3b). -/
structure OoeWohnung where
  /-- Im Gebäude- und Wohnungsregister eingetragen. -/
  imGwr : Bool
  /-- Wochen im Tourismusjahr, in denen die Wohnung keinen Hauptwohnsitz darstellt. -/
  wochenOhneHauptwohnsitz : Nat
  /-- Überwiegend als Gästeunterkunft, für Schule, Studium, Lehre, Wehr- oder Zivildienst, Beruf oder für Dienstnehmer benötigt (§ 54 Abs 2 Z 3). -/
  andererZweck : Bool
  /-- Von der Inhaberin oder dem Inhaber mit der Absicht zur Freizeitnutzung genutzt (§ 54 Abs 2 Z 4). -/
  freizeitnutzung : Bool
  /-- Die Inhaberin oder der Inhaber hat den Hauptwohnsitz in derselben Gemeinde (§ 54 Abs 3b). -/
  hauptwohnsitzInDerGemeinde : Bool
  /-- Ausnahme für das Grundstück mit dauerndem Hauptwohnsitz und nahen Angehörigen (§ 54 Abs 3). -/
  grundstueckAusgenommen : Bool
  /-- Nicht vermietet und im Eigentum einer gemeinnützigen Bauvereinigung oder eines Wohnbauunternehmens (§ 54 Abs 3a). -/
  unvermietetBautraeger : Bool
  deriving DecidableEq, Repr

/-- § 54: ist die Wohnung eine abgabepflichtige Freizeitwohnung? Länger als 26 Wochen ohne Hauptwohnsitz und zur Freizeit genutzt, ohne eine der Ausnahmen. -/
def ooeAbgabepflichtig (w : OoeWohnung) : Bool :=
  w.imGwr && decide (26 < w.wochenOhneHauptwohnsitz) && !w.andererZweck && w.freizeitnutzung &&
    !w.hauptwohnsitzInDerGemeinde && !w.grundstueckAusgenommen && !w.unvermietetBautraeger

/-- § 55 Abs 1: das Vielfache der Ortstaxe: 36 bis 50 m² Nutzfläche, darüber 54. -/
def ooeFaktor (qm : Nat) : Nat := if qm ≤ 50 then 36 else 54

/-- § 55 Abs 1: die Pauschale des Landes je Jahr in Cent aus Nutzfläche und zu entrichtender Ortstaxe in Cent. -/
def ooePauschale (qm ortstaxe : Nat) : Nat := ooeFaktor qm * ortstaxe

/-- § 57 Abs 1: der höchste Zuschlag der Gemeinde in Prozent der Pauschale. -/
def ooeZuschlagProzent (qm : Nat) : Nat := if qm ≤ 50 then 150 else 200

/-- § 57 Abs 1: der höchste Zuschlag der Gemeinde in Cent. -/
def ooeHoechstzuschlag (qm ortstaxe : Nat) : Nat := ooePauschale qm ortstaxe * ooeZuschlagProzent qm / 100

/-- Die im Gesetz genannte oder kundgemachte Ortstaxe in Cent ohne Verordnung eines Tourismusverbandes (`Naechtigungsabgabe.satz`): 2,40 Euro, ab November 2026 2,60 Euro. -/
def ooeOrtstaxe (m : Monat) : Nat :=
  match Naechtigungsabgabe.satz .oberoesterreich m .beherbergung with
  | some s => s.geltend.getD s.gesetz
  | none => 0

/-- Mit der Ortstaxe von 2,60 Euro: 93,60 Euro bis 50 m², 140,40 Euro darüber; der Zuschlag der Gemeinde höchstens 140,40 und 280,80 Euro. -/
theorem ooe_pauschale_ab_november :
    ooeOrtstaxe 202612 = 260 ∧ ooePauschale 50 (ooeOrtstaxe 202612) = 9360 ∧ ooePauschale 51 (ooeOrtstaxe 202612) = 14040 ∧
      ooeHoechstzuschlag 50 (ooeOrtstaxe 202612) = 14040 ∧ ooeHoechstzuschlag 51 (ooeOrtstaxe 202612) = 28080 := by decide

/-- Vor November 2026 rechnet die Pauschale mit 2,40 Euro. -/
theorem ooe_pauschale_vor_november : ooeOrtstaxe 202610 = 240 ∧ ooePauschale 50 (ooeOrtstaxe 202610) = 8640 := by decide

/-- Wer den Hauptwohnsitz in derselben Gemeinde hat oder die Wohnung nicht zur Freizeit nutzt, zahlt nach diesem Gesetz keine Pauschale. -/
theorem ooe_ausnahmen (w : OoeWohnung) (h : w.hauptwohnsitzInDerGemeinde = true ∨ w.freizeitnutzung = false) : ooeAbgabepflichtig w = false := by
  unfold ooeAbgabepflichtig
  rcases h with h | h <;> simp [h]

/-- Genau 26 Wochen ohne Hauptwohnsitz reichen nicht: es müssen mehr sein. -/
theorem ooe_26_wochen :
    ooeAbgabepflichtig ⟨true, 26, false, true, false, false, false⟩ = false ∧ ooeAbgabepflichtig ⟨true, 27, false, true, false, false, false⟩ = true := by decide

/-! ## Salzburg -/

/-- § 11 Abs 1 Z 1 bis 5: das höchste Vielfache nach der Nutzfläche der Ferienwohnung. -/
def sbgFaktor (qm : Nat) : Nat :=
  if qm ≤ 40 then 200 else if qm ≤ 70 then 260 else if qm ≤ 100 then 300 else if qm ≤ 130 then 360 else 380

/-- § 11 Abs 1 Z 6: das höchste Vielfache bei einem dauernd abgestellten Wohnwagen. -/
def sbgWohnwagenFaktor : Nat := 130

/-- § 11 Abs 1: `(Mindestbetrag, Höchstbetrag)` je Jahr in Cent aus Nutzfläche, allgemeiner Nächtigungsabgabe und Mobilitätsbeitrag der Gemeinde in Cent. -/
def sbgRahmen (qm abgabe mobilitaet : Nat) : Nat × Nat :=
  let h := sbgFaktor qm * (abgabe + mobilitaet)
  (h / 2, h)

/-- Der Mindestbetrag ist die Hälfte des Höchstbetrags (abgerundet). -/
theorem sbg_mindestens_halb (qm a m : Nat) : 2 * (sbgRahmen qm a m).1 ≤ (sbgRahmen qm a m).2 := by
  unfold sbgRahmen
  dsimp only
  omega

/-- § 11 Abs 1 Z 6: `(Mindestbetrag, Höchstbetrag)` je Jahr in Cent für einen dauernd abgestellten Wohnwagen. -/
def sbgWohnwagenRahmen (abgabe mobilitaet : Nat) : Nat × Nat :=
  let h := sbgWohnwagenFaktor * (abgabe + mobilitaet)
  (h / 2, h)

/-- Beispiel: 3,50 Euro Abgabe und 50 Cent Mobilitätsbeitrag: bis 40 m² 400 bis 800 Euro, über 130 m² 760 bis 1520 Euro, der Wohnwagen 260 bis 520 Euro. -/
theorem sbg_beispiel :
    sbgRahmen 40 350 50 = (40000, 80000) ∧ sbgRahmen 131 350 50 = (76000, 152000) ∧ sbgWohnwagenRahmen 350 50 = (26000, 52000) := by decide

/-- Die Flächenstufen, beide Seiten jeder Grenze. -/
theorem sbg_faktor_stufen :
    sbgFaktor 40 = 200 ∧ sbgFaktor 41 = 260 ∧ sbgFaktor 70 = 260 ∧ sbgFaktor 71 = 300 ∧ sbgFaktor 100 = 300 ∧ sbgFaktor 101 = 360 ∧
      sbgFaktor 130 = 360 ∧ sbgFaktor 131 = 380 := by decide

/-! ## Tirol -/

/-- § 6 Abs 6: die Nächtigungszahl nach der Wohnnutzfläche. -/
def tirolNaechte (qm : Nat) : Nat := if qm ≤ 30 then 120 else if qm ≤ 100 then 240 else 360

/-- § 6 Abs 6: die Freizeitwohnsitzpauschale in Cent: Abgabe am 1. Mai mal Nächtigungszahl, vermindert um die Hälfte dessen, was andere Personen im Vorjahr als Abgabe entrichtet haben, höchstens auf ein Viertel. -/
def tirolPauschale (qm abgabe andere : Nat) : Nat :=
  let voll := abgabe * tirolNaechte qm
  max (voll - andere / 2) (voll / 4)

/-- Die Pauschale sinkt nie unter ein Viertel des vollen Betrags. -/
theorem tirol_pauschale_nie_unter_viertel (qm a andere : Nat) : a * tirolNaechte qm / 4 ≤ tirolPauschale qm a andere := by
  unfold tirolPauschale
  exact Nat.le_max_right _ _

/-- Mit der Abgabe von 2,60 Euro: 312, 624 und 936 Euro je Jahr. -/
theorem tirol_pauschale_mit_gesetz :
    tirolPauschale 30 260 0 = 31200 ∧ tirolPauschale 31 260 0 = 62400 ∧ tirolPauschale 100 260 0 = 62400 ∧ tirolPauschale 101 260 0 = 93600 := by decide

/-- Haben andere Personen viel entrichtet, bleibt ein Viertel; vorher sinkt die Pauschale um die Hälfte davon. -/
theorem tirol_pauschale_abzug :
    tirolPauschale 30 260 10000 = 26200 ∧ tirolPauschale 30 260 100000 = 7800 := by decide

/-! ## Kärnten -/

/-- § 4 Abs 2 und 6 K-AAG: die Pauschale nach der Nutzfläche (`Naechtigungsabgabe.kaerntenPauschale`), abzüglich der schon abgeführten Abgaben in Cent. -/
def ktnRest (qm abgefuehrt : Nat) : Nat := Naechtigungsabgabe.kaerntenPauschale qm - abgefuehrt

/-- Was mehr als die Pauschale abgeführt wurde, führt nicht zu einem Guthaben nach diesem Modell. -/
theorem ktn_rest_null :
    ktnRest 30 30000 = 0 ∧ ktnRest 30 27000 = 0 ∧ ktnRest 61 1000 = 80000 := by decide

/-! ## Burgenland -/

/-- § 2 Abs 1 Z 7 und § 22 Abs 3: der Tourismusbeitrag in Cent je Jahr, `none`, wenn die Fläche nicht als Baugebiet für Erholungs- oder Tourismuseinrichtungen gewidmet ist. -/
def bgldPauschale (ortsklasse bebauteFlaeche : Nat) (gewidmet : Bool) : Option Nat :=
  if gewidmet then some (Tourismusbeitrag.bgldFerienwohnung ortsklasse bebauteFlaeche) else none

/-- Ohne die Widmung gibt es nach diesem Gesetz keine Ferienwohnung; mit ihr gelten die Beträge von 150 und 350 Euro. -/
theorem bgld_widmung :
    bgldPauschale 1 80 false = none ∧ bgldPauschale 1 100 true = some 15000 ∧ bgldPauschale 2 101 true = some 35000 ∧
      bgldPauschale 3 100 true = some 11250 := by decide

/-! ## Vorarlberg und die Zusammenfassung -/

/-- § 15 Abs 1 lit f: wer in einer Zweitwohnung nächtigt, für die eine Zweitwohnungsabgabe zu entrichten sein wird, ist von der Gästetaxe befreit; sonst kann sie pauschal festgesetzt werden (§ 18). -/
def vbgGaestetaxeMoeglich (zweitwohnungsabgabeFaellig : Bool) : Bool := !zweitwohnungsabgabeFaellig

/-- Fällt eine Zweitwohnungsabgabe an, gibt es keine Gästetaxe, sonst schon. -/
theorem vbg_gaestetaxe : vbgGaestetaxeMoeglich true = false ∧ vbgGaestetaxeMoeglich false = true := by decide

/-- Die Art der Pauschale eines Landes für die eigene Ferienwohnung. -/
inductive Art where
  /-- Vielfaches der Nächtigungsabgabe (Oberösterreich, Salzburg, Tirol). -/
  | vielfaches
  /-- Fester Betrag nach der Fläche (Kärnten). -/
  | festbetrag
  /-- Fester Betrag, nur auf besonders gewidmeten Flächen (Burgenland). -/
  | gewidmet
  /-- Pauschalierung der Gästetaxe, nicht neben der Zweitwohnungsabgabe (Vorarlberg). -/
  | gaestetaxe
  /-- Nur für dauernd abgestellte mobile Unterkünfte (Steiermark). -/
  | nurMobil
  /-- Im gelesenen Abgabengesetz auf die Nächtigung nicht gefunden (Niederösterreich, Wien). -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Die Art nach den gelesenen Gesetzen. -/
def art : Land → Art
  | .burgenland => .gewidmet
  | .kaernten => .festbetrag
  | .niederoesterreich => .nichtGefunden
  | .oberoesterreich => .vielfaches
  | .salzburg => .vielfaches
  | .steiermark => .nurMobil
  | .tirol => .vielfaches
  | .vorarlberg => .gaestetaxe
  | .wien => .nichtGefunden

/-- Alle neun Länder mit ihrer Art. -/
theorem art_alle :
    [(.burgenland : Land), .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol, .vorarlberg, .wien].map art =
      [.gewidmet, .festbetrag, .nichtGefunden, .vielfaches, .vielfaches, .nurMobil, .vielfaches, .gaestetaxe, .nichtGefunden] := by decide

/-- Drei Länder berechnen die Pauschale als Vielfaches der Nächtigungsabgabe, in zwei wurde keine gefunden. -/
theorem art_vielfaches (l : Land) : art l = .vielfaches ↔ l = .oberoesterreich ∨ l = .salzburg ∨ l = .tirol := by
  cases l <;> decide

/-- Die zwei Länder ohne Fund. -/
theorem art_nichtGefunden (l : Land) : art l = .nichtGefunden ↔ l = .niederoesterreich ∨ l = .wien := by
  cases l <;> decide

end AustrianLawLean.TourismusAbg.Ferienwohnungen
