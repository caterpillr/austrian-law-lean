import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.StPO.HaftHoechstdauer

/-!
# Untersuchungshaft (§§ 173, 175, 178 StPO) als Diagramm

Dieses Modul **ändert kein Modul der StPO**. Es zeichnet zwei Bilder (DOT, `Grundlagen/Diagramm.lean`) für die Seite ‚Strafprozess (StPO)‘: die Voraussetzungen der Untersuchungshaft als Entscheidungsbaum aus
`Haft.pruefeUhaft` und die Haftfristen samt Höchstdauer aus `Haft.haftfrist`, `Haft.wirksamkeit` und `HaftHoechstdauer.hoechstdauerMonate`. Der Rechtstext steht in den verlinkten Modulen.

## Befunde

* **Der Weg stimmt mit der Prüffunktion überein (`uhaftWeg_endet_im_ergebnis`, `uhaftWeg_folgt_kanten`, `uhaftWeg_antworten`):** Für jede Lage endet der Weg im Endknoten von `pruefeUhaft`.
* **Die Fristen im Bild sind die der Funktionen (`haftfrist_kanten`, `hoechstdauerWeg_endet_im_ergebnis`, `hoechstdauerWeg_antworten`).**
* **Jeder Knoten ist ein Link (`uhaft_verlinkt`, `haftfristen_verlinkt`), jeder Endknoten ist erreichbar (`uhaft_endknoten_erreichbar`).**

## Nicht modelliert

* Die Festnahme (§ 170, in `Haft.festnahme`), das Verfahren der Haftverhandlung und der Beschwerde, die Kaution, der Hausarrest und die neuerliche Haft nach § 178 Abs 3 im Bild; die Voraussetzungen des § 178 Abs 2
  für die Haft über sechs Monate stehen in `HaftHoechstdauer`, das Bild nennt nur den Vorbehalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Untersuchungshaft (§§ 173, 175, 178 StPO) als Diagramme (Voraussetzungen aus `Haft.pruefeUhaft`, Haftfristen und Höchstdauer), Links auf Code und RIS | `uhaftWeg_endet_im_ergebnis`, `uhaftWeg_antworten`, `haftfrist_kanten`, `hoechstdauerWeg_endet_im_ergebnis`

namespace AustrianLawLean.StPO.DiagrammHaft

open Grundlagen.Diagramm Grundlagen.DiagrammLinks
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Haft
open AustrianLawLean.StPO.HaftHoechstdauer (nurVerdunkelung hoechstdauerMonate)
open AustrianLawLean.StPO.Diversion (hoechstmassUeber)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart)

private def kn (id beschriftung : String) (art : Knotenart) (modul decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } modul decl nor

private def kh (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) : Knoten :=
  kn id beschriftung art `AustrianLawLean.StPO.Haft decl "NOR40281254"

private def k (von nach beschriftung : String) : Kante := { von := von, nach := nach, beschriftung := beschriftung }

/-- Der Endknoten zu einem Ergebnis von `pruefeUhaft`. -/
def ergebnisKnoten : UhaftErgebnis → String
  | .zulaessig => "zulaessig"
  | .unzulaessig .keinAntrag => "keinAntrag"
  | .unzulaessig .keinDringenderTatverdacht => "keinVerdacht"
  | .unzulaessig .nichtVernommen => "nichtVernommen"
  | .unzulaessig .keinHaftgrund => "keinGrund"
  | .unzulaessig .unverhaeltnismaessig => "unverhaeltnis"
  | .unzulaessig .gelindereMittel => "gelinder"
  | .unzulaessig .andereHaft => "andereHaft"
  | .voraussetzungenOffen => "voraussetzungenOffen"
  | .verhaeltnismaessigkeitOffen => "verhaeltnisOffen"

/-- Der Entscheidungsbaum zu § 173: neun Fragen, zehn Endknoten. -/
def uhaftDiagramm : Diagramm where
  titel := "Untersuchungshaft: Voraussetzungen (§ 173 StPO)"
  richtung := .obenUnten
  knoten :=
    [ kh "beschuldigter" "Verhängung oder Fortsetzung\nder Untersuchungshaft" .anfang ``Haft.pruefeUhaft,
      kh "qantrag" "Steht fest, dass kein\nAntrag der Staatsanwaltschaft\nvorliegt?" .zwischen ``Haft.pruefeUhaft,
      kh "qverdacht" "Steht fest, dass kein\ndringender Tatverdacht besteht?" .zwischen ``Haft.pruefeUhaft,
      kh "qvernehmung" "Steht fest, dass nicht vernommen\nwurde (obwohl möglich)?" .zwischen ``Haft.vernehmungW,
      kh "qgrund" "Haftgrund?\n(Flucht, Verdunkelung,\nTatbegehung; Abs 2, 3)" .zwischen ``Haft.haftgrund,
      kh "qverhaeltnis" "Steht fest, dass die Haft\naußer Verhältnis ist?" .zwischen ``Haft.pruefeUhaft,
      kh "qgelinder" "Genügen gelindere Mittel?\n(Abs 1, 5)" .zwischen ``Haft.pruefeUhaft,
      kh "qandere" "Genügt Straf- oder\nandere Haft? (Abs 4)" .zwischen ``Haft.pruefeUhaft,
      kh "qoffen" "Antrag, Verdacht oder\nVernehmung offen?" .zwischen ``Haft.vernehmungW,
      kh "qverhoffen" "Verhältnismäßigkeit offen?" .zwischen ``Haft.pruefeUhaft,
      kh "keinAntrag" "unzulässig:\nkein Antrag" .verletzt ``Haft.Hindernis.keinAntrag,
      kh "keinVerdacht" "unzulässig:\nkein dringender Tatverdacht" .verletzt ``Haft.Hindernis.keinDringenderTatverdacht,
      kh "nichtVernommen" "unzulässig:\nnicht vernommen" .verletzt ``Haft.Hindernis.nichtVernommen,
      kh "keinGrund" "unzulässig:\nkein Haftgrund" .verletzt ``Haft.Hindernis.keinHaftgrund,
      kh "unverhaeltnis" "unzulässig:\nunverhältnismäßig" .verletzt ``Haft.Hindernis.unverhaeltnismaessig,
      kh "gelinder" "unzulässig:\ngelindere Mittel genügen" .verletzt ``Haft.Hindernis.gelindereMittel,
      kh "andereHaft" "unzulässig:\nandere Haft genügt" .verletzt ``Haft.Hindernis.andereHaft,
      kh "voraussetzungenOffen" "offen:\nVoraussetzungen nicht geklärt" .offen ``Haft.UhaftErgebnis.voraussetzungenOffen,
      kh "verhaeltnisOffen" "offen:\nVerhältnismäßigkeit" .offen ``Haft.UhaftErgebnis.verhaeltnismaessigkeitOffen,
      kh "zulaessig" "zulässig\n(nach den angegebenen\nTatsachen)" .erfuellt ``Haft.UhaftErgebnis.zulaessig ]
  kanten :=
    [ k "beschuldigter" "qantrag" "",
      k "qantrag" "keinAntrag" "ja", k "qantrag" "qverdacht" "nein",
      k "qverdacht" "keinVerdacht" "ja", k "qverdacht" "qvernehmung" "nein",
      k "qvernehmung" "nichtVernommen" "ja", k "qvernehmung" "qgrund" "nein",
      k "qgrund" "qverhaeltnis" "ja", k "qgrund" "keinGrund" "nein",
      k "qverhaeltnis" "unverhaeltnis" "ja", k "qverhaeltnis" "qgelinder" "nein",
      k "qgelinder" "gelinder" "ja", k "qgelinder" "qandere" "nein",
      k "qandere" "andereHaft" "ja", k "qandere" "qoffen" "nein",
      k "qoffen" "voraussetzungenOffen" "ja", k "qoffen" "qverhoffen" "nein",
      k "qverhoffen" "verhaeltnisOffen" "ja", k "qverhoffen" "zulaessig" "nein" ]

/-- Die acht Fragen der Prüfung, in der Reihenfolge des Baums: die erste bejahte beendet den Weg (bei `qgrund` steht die Verneinung der Bedingung: kein Haftgrund). -/
def fragen (l : Haftlage) : List Bool :=
  [decide (l.antrag = .nein), decide (l.dringenderTatverdacht = .nein), decide (vernehmungW l = .nein), !haftgrund l, decide (l.verhaeltnismaessig = .nein),
    l.gelindereMittelGenuegen, l.andereHaftGenuegt, decide (l.antrag = .offen) || decide (l.dringenderTatverdacht = .offen) || decide (vernehmungW l = .offen)]

/-- Der Weg für die acht Antworten; danach die Verhältnismäßigkeit. -/
def wegAusFragen : List Bool → Bool → List String
  | [a, b, c, d, e, f, g, h], v =>
    "beschuldigter" :: "qantrag" ::
      if a then ["keinAntrag"] else "qverdacht" ::
      if b then ["keinVerdacht"] else "qvernehmung" ::
      if c then ["nichtVernommen"] else "qgrund" ::
      if d then ["keinGrund"] else "qverhaeltnis" ::
      if e then ["unverhaeltnis"] else "qgelinder" ::
      if f then ["gelinder"] else "qandere" ::
      if g then ["andereHaft"] else "qoffen" ::
      if h then ["voraussetzungenOffen"] else "qverhoffen" ::
      if v then ["verhaeltnisOffen"] else ["zulaessig"]
  | _, _ => []

/-- Der Weg durch `uhaftDiagramm` für eine Haftlage. -/
def uhaftWeg (l : Haftlage) : List String := wegAusFragen (fragen l) (decide (l.verhaeltnismaessig = .offen))

/-- **Satz (der Weg endet im Ergebnis):** Das letzte Element des Weges ist der Endknoten von `pruefeUhaft`. -/
theorem uhaftWeg_endet_im_ergebnis (l : Haftlage) : (uhaftWeg l).getLast? = some (ergebnisKnoten (pruefeUhaft l)) := by
  unfold uhaftWeg wegAusFragen fragen pruefeUhaft
  cases ha : l.antrag <;> cases hv : l.dringenderTatverdacht <;> cases hn : vernehmungW l <;> cases hg : haftgrund l <;>
    cases hh : l.verhaeltnismaessig <;> cases hm : l.gelindereMittelGenuegen <;> cases ho : l.andereHaftGenuegt <;>
    simp [ergebnisKnoten]

/-- **Satz (der Weg ist ein Weg im Diagramm).** -/
theorem uhaftWeg_folgt_kanten (l : Haftlage) : folgtKanten uhaftDiagramm (uhaftWeg l) = true := by
  have alle : ∀ a b c d e f g h v : Bool, folgtKanten uhaftDiagramm (wegAusFragen [a, b, c, d, e, f, g, h] v) = true := by
    decide +kernel
  exact alle _ _ _ _ _ _ _ _ _

/-- Die Antworten auf die Fragen: die erste bejahte beendet den Baum; bei `qgrund` ist ‚ja‘ der Haftgrund selbst. -/
def antwortenAus : List Bool → Bool → List String
  | [a, b, c, d, e, f, g, h], v =>
    if a then ["ja"] else "nein" ::
    if b then ["ja"] else "nein" ::
    if c then ["ja"] else "nein" ::
    if d then ["nein"] else "ja" ::
    if e then ["ja"] else "nein" ::
    if f then ["ja"] else "nein" ::
    if g then ["ja"] else "nein" ::
    if h then ["ja"] else "nein" ::
    if v then ["ja"] else ["nein"]
  | _, _ => []

/-- **Satz (‚ja‘ und ‚nein‘ stehen an der richtigen Kante).** -/
theorem uhaftWeg_antworten (l : Haftlage) :
    antwortenAufWeg uhaftDiagramm (uhaftWeg l) = antwortenAus (fragen l) (decide (l.verhaeltnismaessig = .offen)) := by
  have alle : ∀ a b c d e f g h v : Bool,
      antwortenAufWeg uhaftDiagramm (wegAusFragen [a, b, c, d, e, f, g, h] v) = antwortenAus [a, b, c, d, e, f, g, h] v := by
    decide +kernel
  exact alle _ _ _ _ _ _ _ _ _

/-- Eine Lage, bei der alles erfüllt ist. -/
def muster : Haftlage :=
  { drohung := .freiheitsstrafeMonate 0 120, antrag := .ja, dringenderTatverdacht := .ja, vernommen := .ja, verdunkelungsgefahr := true,
    verhaeltnismaessig := .ja }

/-- Zehn Lagen, je eine für jeden Endknoten. -/
def belege : List Haftlage :=
  [ muster, { muster with antrag := .nein }, { muster with dringenderTatverdacht := .nein }, { muster with vernommen := .nein },
    { muster with verdunkelungsgefahr := false }, { muster with verhaeltnismaessig := .nein }, { muster with gelindereMittelGenuegen := true },
    { muster with andereHaftGenuegt := true }, { muster with antrag := .offen }, { muster with verhaeltnismaessig := .offen } ]

/-- **Jeder Endknoten ist erreichbar:** Die Lagen aus `belege` enden in den zehn Endknoten. -/
theorem uhaft_endknoten_erreichbar :
    belege.map (fun l => (uhaftWeg l).getLast?) =
      [some "zulaessig", some "keinAntrag", some "keinVerdacht", some "nichtVernommen", some "keinGrund", some "unverhaeltnis", some "gelinder",
        some "andereHaft", some "voraussetzungenOffen", some "verhaeltnisOffen"] := by
  decide +kernel

/-- Der Text einer Haftfrist im Wortlaut des § 175 Abs 2. -/
def dauerText : Dauer → String
  | .tage n => s!"{n} Tage"
  | .monate 1 => "einen Monat"
  | .monate 2 => "zwei Monate"
  | .monate n => s!"{n} Monate"

/-- Der Beginn der Haftfrist nach `n` Fortsetzungen (§ 175 Abs 2 Z 1 bis 3). -/
def fristBeginn : Nat → String
  | 0 => "ab Verhängung"
  | 1 => "ab erstmaliger Fortsetzung"
  | _ => "ab weiterer Fortsetzung"

/-- Die Beschriftung der Kante zur Fortsetzung Nummer `n`: die Haftfrist nach `haftfrist n` mit ihrem Beginn. -/
def fristKante (n : Nat) : String := "längstens " ++ dauerText (haftfrist n) ++ "\n" ++ fristBeginn n

/-- Die Haftfristen und die Höchstdauer: oben die Kette der Haftfristen, unten der Baum der Höchstdauer. -/
def haftfristenDiagramm : Diagramm where
  titel := "Untersuchungshaft: Haftfristen (§ 175) und Höchstdauer (§ 178 StPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "verhaengung" "Untersuchungshaft\nverhängt" .anfang `AustrianLawLean.StPO.Haft ``Haft.haftfrist "NOR40189439",
      kn "erste" "erste Fortsetzung\n(Haftverhandlung)" .zwischen `AustrianLawLean.StPO.Haft ``Haft.haftfrist "NOR40189439",
      kn "weitere" "weitere Fortsetzung" .zwischen `AustrianLawLean.StPO.Haft ``Haft.haftfrist "NOR40189439",
      kn "anklage" "Anklage eingebracht:\nHaftbeschluss nicht mehr durch\ndie Haftfrist begrenzt (§ 175 Abs 5)" .ende `AustrianLawLean.StPO.Haft ``Haft.wirksamkeit "NOR40189439",
      kn "enthaftung" "Enthaftung\n(§ 175 Abs 1)" .ende `AustrianLawLean.StPO.Haft ``Haft.haftfrist "NOR40189439",
      kn "hoechst" "Höchstdauer bis zum Beginn\nder Hauptverhandlung (§ 178 Abs 1)" .anfang `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "qgrundh" "Haftgrund?" .zwischen `AustrianLawLean.StPO.Haft ``Haft.haftgrund "NOR40281254",
      kn "qverdunkelung" "nur Verdunkelungsgefahr?" .zwischen `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.nurVerdunkelung "NOR40164026",
      kn "qverbrechen" "Verbrechen?" .zwischen `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "qfuenf" "mit mehr als 5 Jahren bedroht?" .zwischen `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "keine" "keine Untersuchungshaft\n(kein Haftgrund)" .ende `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "h2" "höchstens zwei Monate" .ende `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "h6" "höchstens sechs Monate" .ende `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "h12" "höchstens ein Jahr\n(über sechs Monate nur\nnach § 178 Abs 2)" .ende `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026",
      kn "h24" "höchstens zwei Jahre\n(über sechs Monate nur\nnach § 178 Abs 2)" .ende `AustrianLawLean.StPO.HaftHoechstdauer ``HaftHoechstdauer.hoechstdauerMonate "NOR40164026" ]
  kanten :=
    [ { von := "verhaengung", nach := "erste", beschriftung := fristKante 0, frist := true },
      { von := "erste", nach := "weitere", beschriftung := fristKante 1, frist := true },
      { von := "weitere", nach := "weitere", beschriftung := fristKante 2, frist := true },
      k "verhaengung" "anklage" "Anklage", k "erste" "anklage" "Anklage", k "weitere" "anklage" "Anklage",
      k "verhaengung" "enthaftung" "sonst", k "erste" "enthaftung" "sonst", k "weitere" "enthaftung" "sonst",
      k "hoechst" "qgrundh" "",
      k "qgrundh" "keine" "nein", k "qgrundh" "qverdunkelung" "ja",
      k "qverdunkelung" "h2" "ja", k "qverdunkelung" "qverbrechen" "nein",
      k "qverbrechen" "h6" "nein", k "qverbrechen" "qfuenf" "ja",
      k "qfuenf" "h24" "ja", k "qfuenf" "h12" "nein" ]

/-- **Satz (die Fristkanten sind die Fristen der Funktion):** Die drei gestrichelten Kanten tragen die Fristen von `haftfrist` für 0, 1 und 2 Fortsetzungen, und jede weitere Fortsetzung hat die dritte. -/
theorem haftfrist_kanten :
    (haftfristenDiagramm.kanten.filter (·.frist)).map (·.beschriftung) = [fristKante 0, fristKante 1, fristKante 2] ∧
    fristKante 0 = "längstens 14 Tage\nab Verhängung" ∧ fristKante 1 = "längstens einen Monat\nab erstmaliger Fortsetzung" ∧ fristKante 2 = "längstens zwei Monate\nab weiterer Fortsetzung" ∧
    ∀ n, haftfrist (n + 2) = haftfrist 2 := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, fun n => rfl⟩

/-- Der Endknoten zur Höchstdauer. -/
def hoechstKnoten : Option Nat → String
  | none => "keine"
  | some 2 => "h2"
  | some 6 => "h6"
  | some 12 => "h12"
  | some _ => "h24"

/-- Der Weg durch den Baum der Höchstdauer. -/
def hoechstdauerWegAus : Bool → Bool → Bool → Bool → List String
  | false, _, _, _ => ["hoechst", "qgrundh", "keine"]
  | true, true, _, _ => ["hoechst", "qgrundh", "qverdunkelung", "h2"]
  | true, false, false, _ => ["hoechst", "qgrundh", "qverdunkelung", "qverbrechen", "h6"]
  | true, false, true, true => ["hoechst", "qgrundh", "qverdunkelung", "qverbrechen", "qfuenf", "h24"]
  | true, false, true, false => ["hoechst", "qgrundh", "qverdunkelung", "qverbrechen", "qfuenf", "h12"]

/-- Der Weg für eine Haftlage und die Vorsätzlichkeit der Tat. -/
def hoechstdauerWeg (l : Haftlage) (vorsaetzlich : Bool) : List String :=
  hoechstdauerWegAus (haftgrund l) (nurVerdunkelung l) (decide (deliktsart vorsaetzlich l.drohung = .verbrechen)) (hoechstmassUeber l.drohung 60)

/-- **Satz (der Weg endet im Ergebnis):** Der Endknoten ist der der Höchstdauer, die `hoechstdauerMonate` nennt. -/
theorem hoechstdauerWeg_endet_im_ergebnis (l : Haftlage) (v : Bool) :
    (hoechstdauerWeg l v).getLast? = some (hoechstKnoten (hoechstdauerMonate l v)) := by
  unfold hoechstdauerWeg hoechstdauerMonate
  cases hg : haftgrund l <;> cases hn : nurVerdunkelung l <;> cases hd : deliktsart v l.drohung <;> cases hf : hoechstmassUeber l.drohung 60 <;>
    simp [hoechstdauerWegAus, hoechstKnoten]

/-- **Satz (der Weg ist ein Weg im Diagramm).** -/
theorem hoechstdauerWeg_folgt_kanten (l : Haftlage) (v : Bool) : folgtKanten haftfristenDiagramm (hoechstdauerWeg l v) = true := by
  have alle : ∀ a b c d : Bool, folgtKanten haftfristenDiagramm (hoechstdauerWegAus a b c d) = true := by decide +kernel
  exact alle _ _ _ _

/-- **Satz (‚ja‘ und ‚nein‘ stehen an der richtigen Kante).** -/
theorem hoechstdauerWeg_antworten (l : Haftlage) (v : Bool) :
    antwortenAufWeg haftfristenDiagramm (hoechstdauerWeg l v) =
      (if haftgrund l then
        "ja" :: (if nurVerdunkelung l then ["ja"]
          else "nein" :: (if decide (deliktsart v l.drohung = .verbrechen) then
            "ja" :: (if hoechstmassUeber l.drohung 60 then ["ja"] else ["nein"])
          else ["nein"]))
      else ["nein"]) := by
  have alle : ∀ a b c d : Bool, antwortenAufWeg haftfristenDiagramm (hoechstdauerWegAus a b c d) =
      (if a then "ja" :: (if b then ["ja"] else "nein" :: (if c then "ja" :: (if d then ["ja"] else ["nein"]) else ["nein"])) else ["nein"]) := by
    decide +kernel
  exact alle _ _ _ _

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem uhaft_verlinkt : alleKnotenVerlinkt uhaftDiagramm = true := by decide +kernel

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem haftfristen_verlinkt : alleKnotenVerlinkt haftfristenDiagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem uhaftDiagramm_wohlgeformt : uhaftDiagramm.Wohlgeformt := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem haftfristenDiagramm_wohlgeformt : haftfristenDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.StPO.DiagrammHaft
