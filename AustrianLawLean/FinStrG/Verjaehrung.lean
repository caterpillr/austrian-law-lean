import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Verjaehrung

/-!
# Verjährung der Strafbarkeit (§ 31 FinStrG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. FinStrG § 31 (`NOR40264216`). Eine künftige
Fassung ist im RIS nicht kundgemacht (`ris.py … § 31 --datum 2028-06-01` liefert dieselbe Dokumentnummer).

Zitate:
* **§ 31 Abs 1 FinStrG:** „Die Strafbarkeit eines Finanzvergehens erlischt durch Verjährung. Die
  Verjährungsfrist beginnt, sobald die mit Strafe bedrohte Tätigkeit abgeschlossen ist oder das mit Strafe
  bedrohte Verhalten aufhört. Gehört zum Tatbestand ein Erfolg, so beginnt die Verjährungsfrist erst mit dessen
  Eintritt zu laufen. Sie beginnt aber nie früher zu laufen als die Verjährungsfrist für die Festsetzung der
  Abgabe, gegen die sich die Straftat richtet.“
* **§ 31 Abs 2 FinStrG:** „Die Verjährungsfrist beträgt für den Abgabenbetrug (§ 39) mit einem 500 000 Euro
  übersteigenden strafbestimmenden Wertbetrag und für den grenzüberschreitenden Umsatzsteuerbetrug (§ 40) zehn
  Jahre, für Finanzordnungswidrigkeiten nach §§ 49 bis 49e und § 51b drei Jahre, für andere
  Finanzordnungswidrigkeiten ein Jahr und für die übrigen Finanzvergehen fünf Jahre.“
* **§ 31 Abs 3 FinStrG:** „Begeht der Täter während der Verjährungsfrist ein vorsätzliches Finanzvergehen, auf
  das § 25 oder § 191 StPO nicht anzuwenden ist, so tritt die Verjährung nicht ein, bevor auch für diese Tat die
  Verjährungsfrist abgelaufen ist.“
* **§ 31 Abs 4 FinStrG:** „In die Verjährungsfrist werden nicht eingerechnet: a) die Zeit, während der nach einer
  gesetzlichen Vorschrift die Verfolgung nicht eingeleitet oder fortgesetzt werden kann; b) die Zeit, während
  der wegen der Tat gegen den Täter ein Strafverfahren bei der Staatsanwaltschaft, bei Gericht, bei einer
  Finanzstrafbehörde oder beim Bundesfinanzgericht geführt wird; c) die Zeit von der Einbringung einer
  Beschwerde an den Verfassungsgerichtshof oder einer Revision an den Verwaltungsgerichtshof bezüglich des
  Finanzstrafverfahrens oder der mit diesem im Zusammenhang stehenden Abgaben- oder Monopolverfahren bis zur
  deren Erledigung; d) die Probezeit nach § 203 Abs. 1 StPO sowie die Fristen zur Zahlung eines Geldbetrages
  samt allfälliger Schadensgutmachung und zur Erbringung gemeinnütziger Leistungen samt allfälligem
  Tatfolgenausgleich (§§ 200 Abs. 2 und 3, 201 Abs. 1 und 3 StPO).“
* **§ 31 Abs 5 Satz 1 FinStrG:** „Bei Finanzvergehen, für deren Verfolgung die Finanzstrafbehörde zuständig ist,
  erlischt die Strafbarkeit jedenfalls, wenn seit dem Beginn der Verjährungsfrist zehn Jahre und gegebenenfalls
  die in Abs. 4 lit. c genannte Zeit verstrichen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "FinStrG §31" --gericht Vwgh` (39 Treffer, die ersten zehn gelesen). Für den OGH keine
eigene Abfrage zu § 31 (die Verjährungsfragen des Gerichts betreffen vor allem § 31 Abs 4 lit b und die
Hemmung, nicht modelliert).
* **VwGH 2000/14/0001** (ECLI:AT:VWGH:2005:2000140001.X02): „Für den durch das Ausbleiben des tatbildlichen
  Erfolges gekennzeichneten Versuch gilt - da es ja in seinem Wesen liegt, dass die Tat nicht mit einem Erfolg
  abschließt - uneingeschränkt die Regel, wonach die Verjährungsfrist beginnt, sobald die Straftat abgeschlossen
  ist oder das strafbare Verhalten aufhört“ (`Tat.erfolgEintritt = none` beim Versuch).
* **VwGH 2007/15/0165** (ECLI:AT:VWGH:2007:2007150165.X01): „Nach ständiger Rechtsprechung des
  Verwaltungsgerichtshofes wird ein Finanzstrafverfahren bereits mit der ersten Verfolgungshandlung anhängig im
  Sinne des § 31 Abs. 4 lit. b FinStrG“ (die Hemmung beginnt also mit der ersten Verfolgungshandlung; im Modell
  trägt der Aufrufer die Tage ein).
* **VwGH 2002/16/0149** (ECLI:AT:VWGH:2002:2002160149.X01): „Die Verjährung zählt zu den
  Strafaufhebungsgründen.“
* **VwGH Ra 2025/13/0112** (ECLI:AT:VWGH:2026:RA2025130112.L02): Die Annahme der verlängerten Verjährungsfrist
  des § 207 Abs 2 BAO nach abgabenrechtlichen Maßstäben besagt nicht, dass nach finanzstrafrechtlichen
  Maßstäben eine hinterzogene Abgabe vorliegt. Die Verjährung der Abgabe und die der Strafe laufen darum
  getrennt (`strafe_kann_vor_abgabe_verjaehren`).

## Befunde

* **Strafe verjährt eher als die Abgabe (`strafe_kann_vor_abgabe_verjaehren`):** Bei einer Abgabenhinterziehung
  mit Erfolg am 30. Juni 2019 (Entstehung 31. Dezember 2018) ist die Strafbarkeit am 5. Dezember 2026 längst
  verjährt (fünf Jahre), das Recht, die hinterzogene Abgabe festzusetzen, besteht aber noch bis Ende 2028
  (zehn Jahre, § 207 Abs 2 Satz 2 BAO; Modul `BAO/Verjaehrung.lean`).
* **Beginn nie vor der Festsetzungsverjährung (`beginn_nie_vor_festsetzungsverjaehrung`):** Die Strafverjährung
  beginnt nie vor dem Ablauf des Entstehungsjahres der Abgabe (§ 208 Abs 1 lit a BAO).
* **Hemmung verlängert nie weniger (`hemmung_monoton`);** zehn Jahre sind bei der Finanzstrafbehörde die Obergrenze
  (plus Zeit der Beschwerde an den VfGH und Revision an den VwGH, `abs5_nie_ueber_zehn_jahre`), beim Gericht gibt es
  keine solche Grenze (`gericht_keine_obergrenze`).
* **Folgetat (`folgetat_nie_kuerzer`):** Eine vorsätzliche weitere Tat während der Frist verlängert die
  Verjährung der ersten nie nach unten.
* **Fristlängen (`fristen_gestaffelt`):** ein Jahr, drei Jahre, fünf Jahre, zehn Jahre, aufsteigend.

**Annahmen:** Zeitpunkte sind Tageszahlen; „die Frist beginnt“ am Tag des Beginns, sie endet mit dem
gleichen Kalendertag nach den Jahren; verjährt ist, wer nach dem Ende gefragt wird (`ende < heute`). Die Dauer der
Hemmung (Abs 4) ist eine Eingabe in Tagen (alle Zeiträume zusammengerechnet; Überschneidungen zieht der Aufrufer
ab). Die Sperrwirkung des Abs 3 prüft das Modell nicht, sondern nimmt das Ende der Folgetat als Eingabe.

## Nicht modelliert

* Was die Hemmungsgründe im Einzelnen sind und wann sie beginnen und enden (Abs 4), Abs 5 Satz 2 (§ 49a),
  Abs 6 (Nebenbeteiligte, selbständiges Verfahren), die Verjährung der Vollstreckung (§ 32), Verjährung bei
  Selbstanzeige, die Bestimmung des Erfolgs im Einzelnen (siehe `FinStrG/Tatbestand.lean`: Zeitpunkt der
  Verkürzung nach § 33 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FinStrG.Verjaehrung

open AustrianLawLean.AVG.Fristen (Datum plusJahre tagNr)
open AustrianLawLean.BAO.Verjaehrung (beginnJahr Anspruch festsetzungsrecht Festsetzung)

/-- Die Art des Finanzvergehens für die Länge der Frist (§ 31 Abs 2). -/
inductive Tatart where
  /-- Abgabenbetrug (§ 39); `ueber500k`: strafbestimmender Wertbetrag über 500 000 Euro (zehn Jahre, sonst
      fünf Jahre als „übriges Finanzvergehen“). -/
  | abgabenbetrug (ueber500k : Bool)
  /-- Grenzüberschreitender Umsatzsteuerbetrug (§ 40): zehn Jahre. -/
  | ustBetrug
  /-- Finanzordnungswidrigkeiten nach §§ 49 bis 49e und § 51b: drei Jahre. -/
  | finanzordnungswidrigkeitDreiJahre
  /-- Andere Finanzordnungswidrigkeiten (etwa § 51 und § 51a): ein Jahr. -/
  | finanzordnungswidrigkeitEinJahr
  /-- Übrige Finanzvergehen (Abgabenhinterziehung, grob fahrlässige Verkürzung, Schmuggel): fünf Jahre. -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 31 Abs 2: Länge der Verjährungsfrist in Jahren. -/
def fristJahre : Tatart → Nat
  | .abgabenbetrug true => 10
  | .abgabenbetrug false => 5
  | .ustBetrug => 10
  | .finanzordnungswidrigkeitDreiJahre => 3
  | .finanzordnungswidrigkeitEinJahr => 1
  | .uebrige => 5

/-- Befund: Die Fristen sind gestaffelt: ein, drei, fünf, zehn Jahre. -/
theorem fristen_gestaffelt :
    fristJahre .finanzordnungswidrigkeitEinJahr < fristJahre .finanzordnungswidrigkeitDreiJahre ∧
    fristJahre .finanzordnungswidrigkeitDreiJahre < fristJahre .uebrige ∧
    fristJahre .uebrige = fristJahre (.abgabenbetrug false) ∧
    fristJahre .uebrige < fristJahre (.abgabenbetrug true) ∧
    fristJahre (.abgabenbetrug true) = fristJahre .ustBetrug := by
  decide

/-- Die Tat und ihr Umfeld. -/
structure Tat where
  /-- Art (Länge der Frist). -/
  art : Tatart := .uebrige
  /-- § 31 Abs 1 Satz 2: Tag, an dem die Tätigkeit abgeschlossen ist oder das Verhalten aufhört. -/
  tatEnde : Datum
  /-- § 31 Abs 1 Satz 3: Nat des Erfolgseintritts, wenn zum Tatbestand ein Erfolg gehört und er eingetreten ist
      (bei der Abgabenhinterziehung: Bewirken der Verkürzung, § 33 Abs 3). Beim Versuch `none`. -/
  erfolgEintritt : Option Datum := none
  /-- § 31 Abs 1 Satz 4: Jahr der Entstehung des Abgabenanspruchs der Abgabe, gegen die sich die Tat richtet
      (§ 4 BAO), falls es eine gibt. -/
  anspruchEntstehungsJahr : Option Nat := none
  /-- § 31 Abs 4: Summe der nicht eingerechneten Tage (lit a bis d). -/
  hemmungTage : Nat := 0
  /-- Davon die Zeit nach Abs 4 lit c (Beschwerde an den VfGH, Revision an den VwGH). -/
  davonLitC : Nat := 0
  /-- § 31 Abs 5: Die Finanzstrafbehörde ist für die Verfolgung zuständig (nicht das Gericht). -/
  behoerdeZustaendig : Bool := true
  /-- § 31 Abs 3: Ende der Verjährungsfrist einer vorsätzlichen Folgetat während der Frist, falls es eine
      gibt. -/
  folgetatEnde : Option Nat := none
  deriving Repr

/-- § 31 Abs 1: Tag, an dem die Verjährungsfrist beginnt: Abschluss der Tat, bei Erfolg dessen Eintritt, nie
    vor dem Ablauf des Jahres der Entstehung des Abgabenanspruchs (der Verjährungsbeginn der Festsetzung,
    § 208 Abs 1 lit a BAO, über `beginnJahr`). -/
def beginn (t : Tat) : Nat :=
  let b := (t.erfolgEintritt.getD t.tatEnde).toTag
  match t.anspruchEntstehungsJahr with
  | none => b
  | some j => max b (tagNr (beginnJahr j none) 12 31)

/-- § 31 Abs 2 bis 4: Letzter Tag der Frist ohne die Obergrenze des Abs 5: Beginn plus Jahre plus
    Hemmungstage. -/
def grundEnde (t : Tat) : Nat :=
  (plusJahre (AustrianLawLean.BAO.Fristen.Datum.ofTag (beginn t)) (fristJahre t.art)).toTag + t.hemmungTage

/-- § 31 Abs 5: Obergrenze bei der Finanzstrafbehörde: zehn Jahre ab Beginn plus Zeit nach Abs 4 lit c. -/
def absolutesEnde (t : Tat) : Nat :=
  (plusJahre (AustrianLawLean.BAO.Fristen.Datum.ofTag (beginn t)) 10).toTag + t.davonLitC

/-- § 31 Abs 3 bis 5: Letzter Tag, bis zu dem die Tat strafbar ist: Frist mit Hemmung, bei vorsätzlicher
    Folgetat nicht vor deren Ende, bei der Finanzstrafbehörde nie über die Obergrenze des Abs 5. -/
def ende (t : Tat) : Nat :=
  let g := match t.folgetatEnde with
    | none => grundEnde t
    | some f => max (grundEnde t) f
  if t.behoerdeZustaendig then min g (absolutesEnde t) else g

/-- § 31 Abs 1: Ist die Strafbarkeit am Tag `heute` verjährt? -/
def verjaehrt (t : Tat) (heute : Nat) : Bool := decide (ende t < heute)

/-- Befund (§ 31 Abs 1 Satz 4): Die Strafverjährung beginnt nie vor dem Ablauf des Entstehungsjahres der
    Abgabe (dem Beginn der Verjährung der Festsetzung nach § 208 Abs 1 lit a BAO). -/
theorem beginn_nie_vor_festsetzungsverjaehrung (t : Tat) (j : Nat) (h : t.anspruchEntstehungsJahr = some j) :
    tagNr j 12 31 ≤ beginn t := by
  simp only [beginn, h, beginnJahr]
  exact Nat.le_max_right _ _

/-- Befund: Der Beginn liegt nie vor dem Ende der Tat. -/
theorem beginn_nie_vor_tatende (t : Tat) (h : t.erfolgEintritt = none) :
    t.tatEnde.toTag ≤ beginn t := by
  unfold beginn
  split
  · simp [h]
  · simp only [h, Option.getD_none]
    exact Nat.le_max_left _ _

/-- Hilfssatz: Der Beginn hängt nicht von Hemmung und Folgetat ab. -/
theorem beginn_hemmung (t : Tat) (k : Nat) : beginn { t with hemmungTage := k } = beginn t := rfl

theorem beginn_folgetat (t : Tat) (f : Option Nat) : beginn { t with folgetatEnde := f } = beginn t := rfl

/-- Befund: Mehr Hemmung verkürzt die Strafbarkeit nie (ceteris paribus), auch nicht mit der Obergrenze
    des Abs 5 (die Zeit nach lit c wird mit der Gesamthemmung nicht kleiner gemacht). -/
theorem hemmung_monoton (t : Tat) (k : Nat) : ende t ≤ ende { t with hemmungTage := t.hemmungTage + k } := by
  simp only [ende, grundEnde, absolutesEnde, beginn_hemmung]
  repeat' split
  all_goals omega

/-- Befund (§ 31 Abs 5): Bei der Finanzstrafbehörde liegt das Ende nie über zehn Jahre plus Zeit nach lit c;
    das gilt auch mit Folgetat. -/
theorem abs5_nie_ueber_zehn_jahre (t : Tat) (h : t.behoerdeZustaendig = true) : ende t ≤ absolutesEnde t := by
  simp only [ende, h, ite_true]
  repeat' split
  all_goals omega

/-- Befund: Beim Gericht gibt es keine solche Obergrenze: Eine Hemmung von elf Jahren verschiebt das Ende
    über zehn Jahre hinaus (Beispiel: Tat 30. Juni 2010, Hemmung 4 000 Tage). -/
theorem gericht_keine_obergrenze :
    let t : Tat := { tatEnde := ⟨2010, 6, 30⟩, hemmungTage := 4000, behoerdeZustaendig := false }
    let b : Tat := { t with behoerdeZustaendig := true }
    ende t = grundEnde t ∧ absolutesEnde t < ende t ∧ ende b = absolutesEnde b := by
  decide

/-- Befund (§ 31 Abs 3): Eine vorsätzliche Folgetat macht das Ende nie früher als ohne sie. -/
theorem folgetat_nie_kuerzer (t : Tat) (f : Nat) :
    ende { t with folgetatEnde := none } ≤ ende { t with folgetatEnde := some f } := by
  simp only [ende, grundEnde, absolutesEnde, beginn_folgetat]
  repeat' split
  all_goals omega

/-- Befund: Strafe und Abgabe verjähren getrennt: Abgabenhinterziehung mit Erfolg am 30. Juni 2019,
    Entstehung am 31. Dezember 2018. Am 5. Dezember 2026 ist die Strafbarkeit verjährt (fünf Jahre ab
    30. Juni 2019, Ende 30. Juni 2024), das Recht auf Festsetzung der hinterzogenen Abgabe besteht aber noch
    (zehn Jahre); mit einem Jahr Hemmung ist die Strafbarkeit noch bis 30. Juni 2025 nicht verjährt, am
    5. Dezember 2026 aber auch verjährt. -/
theorem strafe_kann_vor_abgabe_verjaehren :
    let t : Tat := { tatEnde := ⟨2019, 6, 30⟩, erfolgEintritt := some ⟨2019, 6, 30⟩,
                     anspruchEntstehungsJahr := some 2018 }
    let a : Anspruch := { entstehung := ⟨2018, 12, 31⟩, hinterzogen := true }
    verjaehrt t (tagNr 2026 12 5) = true ∧
    festsetzungsrecht a (tagNr 2026 12 5) = Festsetzung.moeglich ∧
    verjaehrt { t with hemmungTage := 365 } (tagNr 2025 6 30) = false ∧
    verjaehrt { t with hemmungTage := 365 } (tagNr 2026 12 5) = true ∧
    verjaehrt { t with art := .abgabenbetrug true } (tagNr 2026 12 5) = false := by
  decide

/-- Nicht-Leerheit: Beispiele für jede Fristlänge und für den Beginn mit und ohne Erfolg. Eine Hinterziehung
    mit Tatende am 15. März 2021 und Erfolg am 1. Februar 2022 beginnt am 1. Februar 2022 (nicht am 15. März
    2021); eine versuchte (ohne Erfolg) am 15. März 2021; ein Entstehungsjahr 2023 verschiebt den Beginn auf
    den 31. Dezember 2023. -/
theorem beispiele_beginn :
    beginn { tatEnde := ⟨2021, 3, 15⟩, erfolgEintritt := some ⟨2022, 2, 1⟩ } = tagNr 2022 2 1 ∧
    beginn { tatEnde := ⟨2021, 3, 15⟩ } = tagNr 2021 3 15 ∧
    beginn { tatEnde := ⟨2021, 3, 15⟩, anspruchEntstehungsJahr := some 2023 } = tagNr 2023 12 31 := by
  decide

end AustrianLawLean.FinStrG.Verjaehrung
