import AustrianLawLean.Grundlagen.Pflichtschablone
import AustrianLawLean.KSchG.Ruecktritt

/-!
# Die Rücktrittsfrist des § 3 KSchG als Ablauf der Pflichten-Schablone

Fassung: RIS, geltende Fassung vom 11. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (Gesetzesnummer `10002462`): § 3
(`NOR40204682`, seit 1. Jänner 2019). Dieses Modul **ändert `KSchG/Ruecktritt.lean` nicht**, es wendet es an: Das Ende der Rücktrittsfrist
kommt aus `Ruecktritt.fristendeAbDatum`; die Schablone (`Grundlagen/Pflichtschablone.lean`) gibt dem Ablauf Zustände, Ereignisse und ein Diagramm.

Zitate (gekürzt, wörtlich):
* **§ 3 Abs 1 KSchG (Satz 2):** „Dieser Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden.“
* **§ 3 Abs 1 KSchG (Satz 4):** „Ist die Ausfolgung einer solchen Urkunde unterblieben, so steht dem Verbraucher das Rücktrittsrecht für eine Frist
  von zwölf Monaten und 14 Tagen ab Vertragsabschluss beziehungsweise Warenlieferung zu; wenn der Unternehmer die Urkundenausfolgung innerhalb von
  zwölf Monaten ab dem Fristbeginn nachholt, so endet die verlängerte Rücktrittsfrist 14 Tage nach dem Zeitpunkt, zu dem der Verbraucher die
  Urkunde erhält.“
* **§ 3 Abs 4 KSchG:** „Die Erklärung des Rücktritts ist an keine bestimmte Form gebunden. Die Rücktrittsfrist ist gewahrt, wenn die
  Rücktrittserklärung innerhalb der Frist abgesendet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §3" --gericht Justiz --suchworte "Rücktrittsfrist"` (2 Treffer, beide gelesen: OGH RS0065460 und RS0065457, beide zu
`4Ob328/83`). Beide betreffen die damalige einwöchige Frist und die damalige Fassung des Abs 1; sie sind nicht in das Modell eingegangen. Die
Rechtsprechung zu § 3 insgesamt steht in `KSchG/Ruecktritt.lean`.

## Was modelliert ist

* **`ruecktrittsfrist`:** Die Frist des Abs 1 als `Pflicht`: Partei Verbraucher, Handlung Rücktrittserklärung absenden (Abs 4: gewahrt, wenn „innerhalb der Frist
  abgesendet“), Beginn ist der Anker (Vertragsabschluss, bei Waren die Besitzerlangung), **Ende ist `Ruecktritt.fristendeAbDatum`** (zwölf Monate und 14 Tage oder
  14 Tage nach der Urkunde, je nach Urkunde), als Datum. Eine Erklärung vor dem Fristbeginn genügt (`vorzeitig := ja`: „bis zum Zustandekommen des Vertrags oder
  danach binnen 14 Tagen“). Die Absendung ist das Ereignis `handlung`.
* **`ausgeuebt`:** Kleene-Und aus dem Bestehen des Rücktrittsrechts (`Ruecktritt.hatRuecktrittsrecht`) und dem Zustand der Frist. `ja` heißt: ein Rücktrittsrecht
  besteht und die Erklärung ist rechtzeitig abgesendet; `nein`: kein Recht oder die Frist ist versäumt (ohne Hinderungsgrund); `offen`: nicht entschieden.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Der Hinderungsgrund (`Pflicht.hinderung`) hat die Voreinstellung `offen`: Ein Rücktritt nach dem Fristende ist dann `offen`, nicht „verspätet“. Wer `.nein`
einsetzt, nimmt an, dass keine Hemmung oder Verlängerung der Frist vorliegt (die das Modell nicht rechnet); diese Annahme nennen die Beispiele. Ob ein
Rücktrittsrecht besteht, entscheiden die `Bool`-Felder des bestehenden Moduls (`Ruecktritt.Geschaeft`); hier wird es nur als `ofBool` übernommen.

## Befunde

* **Die Schablone rechnet wie das Tageszahlenmodell (`rechtzeitig_iff_tageszahl`):** Eine Handlung am Tag `t` ist rechtzeitig genau dann, wenn die Tageszahl von `t`
  nicht größer ist als `Ruecktritt.fristendeAbDatum` (für gültige Daten ab 2000). Damit stimmt die Schablone mit der bestehenden Rechnung überein; sie fügt
  Zustand, Monotonie und Diagramm hinzu.
* **Grenzen beidseitig für jede Urkundenlage (`grenzen_beidseitig`):** Am letzten Tag der rechnerischen Frist (ohne Verschiebung an freien Tagen), ob mit oder ohne Urkunde, ist die Absendung rechtzeitig; am Tag danach
  ist die rechnerische Frist abgelaufen (fällt das Ende auf einen freien Tag, kann der Tag danach noch rechtzeitig sein, siehe
  `KSchG.RuecktrittFristende.rechtzeitig`). Für jedes gültige Datum ab 2000 als Anker. Das Fristende liegt nie vor dem 14. Tag nach dem Anker (`frist_mindestens_14_tage`).
* **Ohne Recht keine Ausübung (`kein_recht_nie_ausgeuebt`, `ausgeuebt_ja_iff`):** Besteht nach den Ausnahmen des Abs 3 kein Rücktrittsrecht, ist `ausgeuebt` `nein`, auch wenn die Erklärung
  rechtzeitig abgesendet wurde.
* **Beispiel:** Ein Vertrag am 10. März 2027 ohne Urkunde: Letzter Tag der Frist ist der 24. März 2028 (`beispiel_ohne_urkunde`); mit Urkunde am 10. März 2027 der 24. März 2027
  (`beispiel_mit_urkunde`); nach Nachholung der Urkunde am 1. September 2027 der 15. September 2027.

## Nicht modelliert

* Alles, was `KSchG/Ruecktritt.lean` nicht modelliert (siehe dort): Fristenhemmung, die Verschiebung eines Endes an freien Tagen (die Schablone hier rechnet das rechnerische Ende; dafür `KSchG.RuecktrittFristende`), Hemmung, Inhalt der Urkunde, Rückabwicklung (§ 4 KSchG), § 3a.
* Die Form der Erklärung (nach Abs 4 an keine Form gebunden) und der Zugang: Das Modell nimmt den Tag der Absendung als Ereignis.
* Die Lesart der Reihenfolge „zwölf Monate und 14 Tage“ (siehe `Ruecktritt.LesartReihenfolge`): Das Modell folgt `fristendeAbDatum` (zuerst die Monate).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 und 4 KSchG: die Rücktrittsfrist als Pflicht der Schablone, Fristende aus `KSchG/Ruecktritt.lean`; Ausübung als Wertung; Diagramm | `rechtzeitig_iff_tageszahl`, `grenzen_beidseitig`, `frist_mindestens_14_tage`, `kein_recht_nie_ausgeuebt`, `ausgeuebt_ja_iff`

namespace AustrianLawLean.KSchG.RuecktrittAblauf

open Grundlagen Grundlagen.Wertung Grundlagen.Pflichtschablone

/-- Die Partei: der Verbraucher, der zurücktreten will (§ 3 Abs 1). -/
inductive Partei where
  /-- Der Verbraucher. -/
  | verbraucher
  deriving DecidableEq, Repr

instance : ToString Partei where
  toString
    | .verbraucher => "Verbraucher"

/-- Die Handlung: die Rücktrittserklärung absenden (§ 3 Abs 4). -/
inductive Handlung where
  /-- Die Rücktrittserklärung wird abgesendet. -/
  | ruecktrittAbsenden
  deriving DecidableEq, Repr

instance : ToString Handlung where
  toString
    | .ruecktrittAbsenden => "Rücktritt absenden"

/-- Die Rücktrittsfrist des § 3 Abs 1 KSchG als Pflicht der Schablone: Beginn am Anker `a` (Vertragsabschluss oder Besitzerlangung), Ende
    `Ruecktritt.fristendeAbDatum a urkunde` (Abs 1 Satz 4; `urkunde`: der Tag der Ausfolgung der Urkunde mit der Belehrung, `none`: nicht ausgefolgt). Eine
    Erklärung vor dem Beginn genügt (`vorzeitig := ja`, Abs 1 Satz 2). Der Hinderungsgrund bleibt `offen`. -/
def ruecktrittsfrist (a : Datum) (urkunde : Option Datum) : Pflicht Partei Handlung :=
  { partei := .verbraucher, handlung := .ruecktrittAbsenden, beginn := a,
    ende := Datum.ofTag (Ruecktritt.fristendeAbDatum a urkunde),
    folgeErfuellt := "Rücktrittsfrist gewahrt (Abs 4)", folgeVerletzt := "Frist des Abs 1 abgelaufen",
    vorzeitig := .ja }

/-- Ist der Rücktritt nach § 3 ausgeübt? Kleene-Und aus dem Bestehen des Rücktrittsrechts (`Ruecktritt.hatRuecktrittsrecht`) und dem Zustand der Frist:
    `ja` nur, wenn ein Recht besteht und die Absendung rechtzeitig war. -/
def ausgeuebt (g : Ruecktritt.Geschaeft) (a : Datum) (urkunde : Option Datum) (evs : List (Ereignis Handlung)) (s : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (Ruecktritt.hatRuecktrittsrecht g)) ((ruecktrittsfrist a urkunde).zustand evs s)

/-- Das Fristende der Schablone ist das Ende des bestehenden Moduls: die Tageszahl von `ende` ist `Ruecktritt.fristendeAbDatum`. -/
theorem ende_toTag (a : Datum) (u : Option Datum) :
    Datum.toTag (ruecktrittsfrist a u).ende = Ruecktritt.fristendeAbDatum a u :=
  Datum.toTag_ofTag _

/-- **Satz (nie vor 14 Tagen):** Für jedes gültige Datum ab 2000 als Anker liegt das Fristende (Tageszahl) mindestens 14 Tage nach dem Anker, mit und
    ohne Urkunde. -/
theorem frist_mindestens_14_tage (a : Datum) (ha : a.gueltig = true) (h2000 : 2000 ≤ a.jahr) (u : Option Datum) :
    Datum.toTag a + 14 ≤ Ruecktritt.fristendeAbDatum a u := by
  have hj : Datum.toTag a + 365 ≤ Datum.toTag (Datum.plusMonate a 12) := by
    have := (Datum.jahresfrist_laenge a ha h2000).1
    simpa [Datum.plusJahre] using this
  cases u with
  | none =>
    show Datum.toTag a + 14 ≤ Datum.toTag (Datum.plusMonate a 12) + 14
    omega
  | some v =>
    show Datum.toTag a + 14 ≤ (if Datum.toTag v ≤ Datum.toTag (Datum.plusMonate a 12)
      then max (Datum.toTag v) (Datum.toTag a) + 14 else Datum.toTag (Datum.plusMonate a 12) + 14)
    split <;> omega

/-- **Satz (Anschluss an die Tageszahlen):** Für gültige Daten ab 2000 ist eine Absendung am Tag `t` rechtzeitig (`ja`) genau dann, wenn die Tageszahl von `t`
    nicht größer ist als `Ruecktritt.fristendeAbDatum`: die Schablone rechnet wie das Modul `KSchG.Ruecktritt`. Vor dem Beginn ist sie rechtzeitig (`vorzeitig := ja`), nach dem
    Fristende nicht. -/
theorem rechtzeitig_iff_tageszahl (a : Datum) (u : Option Datum) (t : Datum) (ht : t.gueltig = true) (ht2000 : 2000 ≤ t.jahr) :
    (ruecktrittsfrist a u).rechtzeitig t = .ja ↔ Datum.toTag t ≤ Ruecktritt.fristendeAbDatum a u := by
  have hs := Datum.ofTag_spec (Ruecktritt.fristendeAbDatum a u)
  have hle := Pflicht.le_iff_toTag t (ruecktrittsfrist a u).ende ht hs.1 ht2000 hs.2.1
  rw [ende_toTag] at hle
  unfold Pflicht.rechtzeitig
  by_cases h1 : Datum.lt (ruecktrittsfrist a u).ende t = true
  · have h2 : Datum.le t (ruecktrittsfrist a u).ende = false := Datum.le_eq_false_of_lt _ _ h1
    have h3 : ¬ Datum.toTag t ≤ Ruecktritt.fristendeAbDatum a u := fun h => by
      have := hle.2 h
      simp_all
    simp [h1, h3]
  · have h1' : Datum.lt (ruecktrittsfrist a u).ende t = false := by simpa using h1
    have h2 : Datum.le t (ruecktrittsfrist a u).ende = true := by
      cases hl : Datum.le t (ruecktrittsfrist a u).ende
      · have := lt_of_le_eq_false hl
        simp_all
      · rfl
    have h3 := hle.1 h2
    simp only [h1', Bool.false_eq_true, ↓reduceIte]
    have hv : (ruecktrittsfrist a u).vorzeitig = .ja := rfl
    by_cases h4 : Datum.lt t (ruecktrittsfrist a u).beginn = true
    · simp [h4, hv, h3]
    · simp [h4, h3]

/-- **Grenzen beidseitig (für jeden Anker und jede Urkundenlage):** Eine Absendung am letzten Tag der Frist ist rechtzeitig (Zustand erfüllt). Am Tag danach ist sie es nicht; ohne
    Hinderungsgrund ist die Frist dann versäumt (Zustand verletzt). Für jedes gültige Datum ab 2000 als Anker. -/
theorem grenzen_beidseitig (a : Datum) (ha : a.gueltig = true) (h2000 : 2000 ≤ a.jahr) (u : Option Datum) :
    (ruecktrittsfrist a u).zustand [⟨(ruecktrittsfrist a u).ende, .handlung .ruecktrittAbsenden⟩] (ruecktrittsfrist a u).ende = .ja ∧
    ({ ruecktrittsfrist a u with hinderung := .nein } : Pflicht Partei Handlung).zustand
      [⟨Datum.folgetag (ruecktrittsfrist a u).ende, .handlung .ruecktrittAbsenden⟩] (Datum.folgetag (ruecktrittsfrist a u).ende) = .nein := by
  have hs := Datum.ofTag_spec (Ruecktritt.fristendeAbDatum a u)
  have hmin := frist_mindestens_14_tage a ha h2000 u
  have hle : Datum.le (ruecktrittsfrist a u).beginn (ruecktrittsfrist a u).ende = true :=
    (Pflicht.le_iff_toTag a _ ha hs.1 h2000 hs.2.1).2 (by rw [hs.2.2]; omega)
  exact ⟨Pflicht.letzter_tag_erfuellt _ hle, Pflicht.naechster_tag_verletzt _ rfl⟩

/-- **Satz (Wer kein Recht hat, übt keines aus):** Besteht kein Rücktrittsrecht, ist `ausgeuebt` `nein`, gleich was geschieht. -/
theorem kein_recht_nie_ausgeuebt (g : Ruecktritt.Geschaeft) (h : Ruecktritt.hatRuecktrittsrecht g = false) (a : Datum) (u : Option Datum)
    (evs : List (Ereignis Handlung)) (s : Datum) : ausgeuebt g a u evs s = .nein := by
  simp [ausgeuebt, h, Wertung.ofBool, Wertung.und]

/-- **Satz (Ausübung):** `ausgeuebt` ist `ja` genau dann, wenn ein Rücktrittsrecht besteht und die Frist rechtzeitig gewahrt ist (Zustand erfüllt). -/
theorem ausgeuebt_ja_iff (g : Ruecktritt.Geschaeft) (a : Datum) (u : Option Datum) (evs : List (Ereignis Handlung)) (s : Datum) :
    ausgeuebt g a u evs s = .ja ↔
      Ruecktritt.hatRuecktrittsrecht g = true ∧ (ruecktrittsfrist a u).zustand evs s = .ja := by
  unfold ausgeuebt
  rw [Pflicht.und_eq_ja, Pflicht.ofBool_eq_ja]

/-! ### Beispiele an Daten -/

/-- Ein Vertrag am Küchentisch (`Ruecktritt.haustuer`, Haustürgeschäft über 800 Euro) am 10. März 2027; es wird keine Urkunde ausgefolgt. -/
def vertrag : Datum := ⟨2027, 3, 10⟩

/-- **Ohne Urkunde:** Die Frist endet am 24. März 2028 (zwölf Monate und 14 Tage). -/
theorem beispiel_ohne_urkunde : (ruecktrittsfrist vertrag none).ende = ⟨2028, 3, 24⟩ := by decide +kernel

/-- **Mit Urkunde am Vertragstag:** Die Frist endet am 24. März 2027 (14 Tage). **Urkunde nachgeholt** am 1. September 2027: Die Frist endet am
    15. September 2027. **Urkunde nach zwölf Monaten** (1. April 2028): die lange Frist, 24. März 2028. -/
theorem beispiel_mit_urkunde :
    (ruecktrittsfrist vertrag (some vertrag)).ende = ⟨2027, 3, 24⟩ ∧
    (ruecktrittsfrist vertrag (some ⟨2027, 9, 1⟩)).ende = ⟨2027, 9, 15⟩ ∧
    (ruecktrittsfrist vertrag (some ⟨2028, 4, 1⟩)).ende = ⟨2028, 3, 24⟩ := by decide +kernel

/-- **Grenze beidseitig an Daten (ohne Urkunde):** Am 24. März 2028 abgesendet: ausgeübt (`ja`). Am 25. März 2028 abgesendet: bei entschiedenem
    Hinderungsgrund (`nein`, Annahme: keine Hemmung) verspätet; mit der Voreinstellung `offen` bleibt das Ergebnis `offen`. Am 24. März noch
    nichts abgesendet: offen. -/
theorem beispiel_grenzen :
    ausgeuebt Ruecktritt.haustuer vertrag none [⟨⟨2028, 3, 24⟩, .handlung .ruecktrittAbsenden⟩] ⟨2028, 3, 24⟩ = .ja ∧
    Wertung.und (Wertung.ofBool (Ruecktritt.hatRuecktrittsrecht Ruecktritt.haustuer))
      (({ ruecktrittsfrist vertrag none with hinderung := .nein } : Pflicht Partei Handlung).zustand
        [⟨⟨2028, 3, 25⟩, .handlung .ruecktrittAbsenden⟩] ⟨2028, 3, 25⟩) = .nein ∧
    ausgeuebt Ruecktritt.haustuer vertrag none [⟨⟨2028, 3, 25⟩, .handlung .ruecktrittAbsenden⟩] ⟨2028, 3, 25⟩ = .offen ∧
    ausgeuebt Ruecktritt.haustuer vertrag none [] ⟨2028, 3, 24⟩ = .offen := by decide +kernel

/-- **Vor dem Fristbeginn und ohne Recht:** Eine Erklärung am 1. März 2027 (vor dem Vertrag) ist nach Abs 1 Satz 2 rechtzeitig. Im Geschäftsraum
    (`Ruecktritt.Ort.geschaeftsraeume`) besteht kein Recht: `nein`, auch bei rechtzeitiger Absendung. -/
theorem beispiel_vorzeitig_und_kein_recht :
    ausgeuebt Ruecktritt.haustuer vertrag none [⟨⟨2027, 3, 1⟩, .handlung .ruecktrittAbsenden⟩] ⟨2027, 3, 1⟩ = .ja ∧
    ausgeuebt { Ruecktritt.haustuer with ort := .geschaeftsraeume } vertrag none
      [⟨⟨2027, 3, 12⟩, .handlung .ruecktrittAbsenden⟩] ⟨2027, 3, 12⟩ = .nein := by decide +kernel

/-! ### Das Diagramm der Rücktrittsfrist -/

/-- Die Links der Knoten (`Grundlagen/DiagrammLinks.lean`): der Anfang und die Endzustände führen zu den Deklarationen dieses Moduls, alle zusätzlich zu § 3 KSchG im RIS
    (`NOR40204682`). Die Knoten und Kanten bleiben unverändert (`verlinkt_knoten_id`). -/
def verlinkt (d : Diagramm.Diagramm) : Diagramm.Diagramm :=
  { d with knoten := d.knoten.map fun k =>
      { k with
        url := Grundlagen.DiagrammLinks.docs `AustrianLawLean.KSchG.RuecktrittAblauf
          (if k.id == "erfuellt" then ``ausgeuebt else ``ruecktrittsfrist)
        ris := Grundlagen.DiagrammLinks.risUrl "NOR40204682" } }

/-- **Satz:** Die Links ändern keine Kennung und keine Kante: Die Knoten haben dieselben Kennungen und die Kanten sind dieselben. -/
theorem verlinkt_knoten_id (d : Diagramm.Diagramm) :
    (verlinkt d).knoten.map (·.id) = d.knoten.map (·.id) ∧ (verlinkt d).kanten = d.kanten := by
  refine ⟨?_, rfl⟩
  simp [verlinkt, List.map_map, Function.comp_def]

/-- Das Diagramm der Rücktrittsfrist: Zustand zum Stichtag, Endzustände „rechtzeitig abgesendet“ und „Frist versäumt“. -/
def diagramm (a : Datum) (urkunde : Option Datum) (evs : List (Ereignis Handlung)) (s : Datum) : Diagramm.Diagramm :=
  verlinkt (Pflicht.diagramm (ruecktrittsfrist a urkunde) evs s "rechtzeitig abgesendet" "Frist versäumt")

/-- Das Diagramm ohne Urkunde, am Tag nach dem Fristende, wenn nichts abgesendet wurde, mit der Annahme `hinderung := nein` (keine Hemmung): der
    Knoten „verletzt“ ist markiert. -/
def diagrammBeispiel : Diagramm.Diagramm :=
  verlinkt (Pflicht.diagramm ({ ruecktrittsfrist vertrag none with hinderung := .nein } : Pflicht Partei Handlung) []
    ⟨2028, 3, 25⟩ "rechtzeitig abgesendet" "Frist versäumt")

/-- **Das Diagramm zeigt den Zustand an Daten:** Im Beispiel ist der Knoten `verletzt` markiert; mit der abgesendeten Erklärung vom 24. März 2028 ist es der Knoten
    `erfuellt`. -/
theorem beispiel_diagramm :
    (diagrammBeispiel.knoten.filter (·.aktuell)).map (·.id) = ["verletzt"] ∧
    ((diagramm vertrag none [⟨⟨2028, 3, 24⟩, .handlung .ruecktrittAbsenden⟩] ⟨2028, 3, 24⟩).knoten.filter (·.aktuell)).map (·.id) =
      ["erfuellt"] := by decide +kernel

end AustrianLawLean.KSchG.RuecktrittAblauf
