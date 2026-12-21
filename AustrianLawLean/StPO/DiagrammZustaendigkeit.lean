import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.StPO.SachlicheZustaendigkeit

/-!
# Welches Gericht? (§§ 30, 31 StPO) als Diagramm

Dieses Modul **ändert kein Modul der StPO**. Es zeichnet die stufenweise Prüfung von `SachlicheZustaendigkeit.zustaendigkeit` (Geschworenengericht, Schöffengericht, Einzelrichter des Landesgerichts,
Bezirksgericht) als Entscheidungsbaum (DOT, `Grundlagen/Diagramm.lean`) für die Seite ‚Strafprozess (StPO)‘. Der Rechtstext steht im verlinkten Modul.

## Befunde

* **Der Weg stimmt mit der Prüffunktion überein (`zustaendigkeitWeg_besteht`, `zustaendigkeitWeg_offen`, `zustaendigkeitWeg_folgt_kanten`, `zustaendigkeitWeg_antworten`):** Endet der Weg bei einem Gericht,
  ist `zustaendigkeit` für dieses Gericht `besteht`, und umgekehrt; endet er bei ‚offen‘, ist es für keines `besteht`; endet er bei ‚nicht geregelt‘, ist die Tat ohne gerichtliche Strafdrohung.
* **Jeder Knoten ist ein Link (`zustaendigkeit_verlinkt`), jeder Endknoten ist erreichbar (`zustaendigkeit_endknoten_erreichbar`).**

## Nicht modelliert

* Die Besetzung (§ 32), die besonderen Gerichtsabteilungen (§ 32a), die örtliche Zuständigkeit (§§ 36 ff) und das Ermittlungsverfahren. Die einzelnen Katalogtaten stehen im Modul `SachlicheZustaendigkeit`,
  nicht im Bild.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Sachliche Zuständigkeit (§§ 30, 31 StPO) als Entscheidungsbaum aus `SachlicheZustaendigkeit.zustaendigkeit`, Links auf Code und RIS | `zustaendigkeitWeg_besteht`, `zustaendigkeitWeg_offen`, `zustaendigkeitWeg_antworten`, `zustaendigkeit_endknoten_erreichbar`

namespace AustrianLawLean.StPO.DiagrammZustaendigkeit

open Grundlagen.Diagramm Grundlagen.DiagrammLinks
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.SachlicheZustaendigkeit
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

private def kn (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (nor : String) : Knoten :=
  verweis { id := id, beschriftung := beschriftung, art := art } `AustrianLawLean.StPO.SachlicheZustaendigkeit decl nor

private def k (von nach beschriftung : String) : Kante := { von := von, nach := nach, beschriftung := beschriftung }

/-- Die Kennung des Knotens zu einem Spruchkörper. -/
def gerichtKnoten : Hauptverfahrensgericht → String
  | .bezirksgericht => "bezirk"
  | .landesgerichtEinzelrichter => "einzelrichter"
  | .schoeffengericht => "schoeffen"
  | .geschworenengericht => "geschworene"

/-- Der Entscheidungsbaum: vier Fragen und sechs Endknoten. -/
def zustaendigkeitDiagramm : Diagramm where
  titel := "Welches Gericht entscheidet im Hauptverfahren? (§§ 30, 31 StPO)"
  richtung := .obenUnten
  knoten :=
    [ kn "tat" "Anklagetat" .anfang ``SachlicheZustaendigkeit.zustaendigkeit "NOR40279849",
      kn "qstraf" "gerichtlich strafbar?" .zwischen ``SachlicheZustaendigkeit.zustaendigkeit "NOR40279849",
      kn "qgeschworene" "Geschworenengericht?\n(Strafdrohung oder Katalog,\n§ 31 Abs 2)" .zwischen ``SachlicheZustaendigkeit.geschworenenKriterium "NOR40279849",
      kn "qschoeffen" "Schöffengericht?\n(über 5 Jahre oder Katalog,\n§ 31 Abs 3)" .zwischen ``SachlicheZustaendigkeit.schoeffenKriterium "NOR40279849",
      kn "qeinzel" "Einzelrichter?\n(über 1 Jahr oder Ausnahme,\n§ 31 Abs 4, § 30 Abs 1)" .zwischen ``SachlicheZustaendigkeit.einzelrichterKriterium "NOR40256408",
      kn "geschworene" "Landesgericht als\nGeschworenengericht" .erfuellt ``SachlicheZustaendigkeit.geschworenenKriterium "NOR40279849",
      kn "schoeffen" "Landesgericht als\nSchöffengericht" .erfuellt ``SachlicheZustaendigkeit.schoeffenKriterium "NOR40279849",
      kn "einzelrichter" "Einzelrichter des\nLandesgerichts" .erfuellt ``SachlicheZustaendigkeit.einzelrichterKriterium "NOR40279849",
      kn "bezirk" "Bezirksgericht\n(§ 30 Abs 1)" .erfuellt ``SachlicheZustaendigkeit.zustaendigkeit "NOR40256408",
      kn "offen" "offen:\nhängt von den Wertungen ab" .offen ``SachlicheZustaendigkeit.zustaendigkeit "NOR40279849",
      kn "nichtGeregelt" "nicht geregelt:\nkeine gerichtliche Strafdrohung" .ende ``SachlicheZustaendigkeit.zustaendigkeit "NOR40279849" ]
  kanten :=
    [ k "tat" "qstraf" "",
      k "qstraf" "nichtGeregelt" "nein", k "qstraf" "qgeschworene" "ja",
      k "qgeschworene" "geschworene" "ja", k "qgeschworene" "qschoeffen" "nein", k "qgeschworene" "offen" "offen",
      k "qschoeffen" "schoeffen" "ja", k "qschoeffen" "qeinzel" "nein", k "qschoeffen" "offen" "offen",
      k "qeinzel" "einzelrichter" "ja", k "qeinzel" "bezirk" "nein", k "qeinzel" "offen" "offen" ]

/-- Die Wege für die drei Kriterien, nach der Prüfung der Strafdrohung. -/
def stufenWeg : Wertung → Wertung → Wertung → List String
  | .ja, _, _ => ["geschworene"]
  | .offen, _, _ => ["offen"]
  | .nein, .ja, _ => ["qschoeffen", "schoeffen"]
  | .nein, .offen, _ => ["qschoeffen", "offen"]
  | .nein, .nein, .ja => ["qschoeffen", "qeinzel", "einzelrichter"]
  | .nein, .nein, .offen => ["qschoeffen", "qeinzel", "offen"]
  | .nein, .nein, .nein => ["qschoeffen", "qeinzel", "bezirk"]

/-- Der Weg durch den Baum für eine Anklagetat. -/
def zustaendigkeitWeg (t : Anklagetat) : List String :=
  if t.drohung = .straflos then ["tat", "qstraf", "nichtGeregelt"]
  else "tat" :: "qstraf" :: "qgeschworene" :: stufenWeg (geschworenenKriterium t) (schoeffenKriterium t) (einzelrichterKriterium t)

private theorem zustaendigkeit_ohne (t : Anklagetat) (h : t.drohung ≠ .straflos) (s : Hauptverfahrensgericht) :
    zustaendigkeit s t =
      match s with
      | .geschworenengericht => Verfahrensstellen.vonWertungAusloesend (geschworenenKriterium t)
      | .schoeffengericht => Verfahrensstellen.vonWertungAusloesend (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (schoeffenKriterium t))
      | .landesgerichtEinzelrichter => Verfahrensstellen.vonWertungAusloesend
          (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (Wertung.und (Wertung.nicht (schoeffenKriterium t)) (einzelrichterKriterium t)))
      | .bezirksgericht => Verfahrensstellen.vonWertungAusloesend
          (Wertung.und (Wertung.nicht (geschworenenKriterium t)) (Wertung.und (Wertung.nicht (schoeffenKriterium t)) (Wertung.nicht (einzelrichterKriterium t)))) := by
  unfold zustaendigkeit
  cases hd : t.drohung <;> first | exact absurd hd h | (cases s <;> rfl)

/-- **Satz (der Weg endet bei einem Gericht genau dann, wenn es zuständig ist).** -/
theorem zustaendigkeitWeg_besteht (t : Anklagetat) (s : Hauptverfahrensgericht) :
    (zustaendigkeitWeg t).getLast? = some (gerichtKnoten s) ↔ zustaendigkeit s t = .besteht := by
  unfold zustaendigkeitWeg
  by_cases h : t.drohung = .straflos
  · have : zustaendigkeit s t = .nichtGeregelt := by unfold zustaendigkeit; simp [h]
    simp only [h, ite_true, this]
    cases s <;> decide
  · rw [zustaendigkeit_ohne t h]
    simp only [ite_eq_right h]
    cases geschworenenKriterium t <;> cases schoeffenKriterium t <;> cases einzelrichterKriterium t <;> cases s <;> decide

/-- **Satz (bei ‚offen‘ ist kein Gericht festgestellt).** -/
theorem zustaendigkeitWeg_offen (t : Anklagetat) (h : (zustaendigkeitWeg t).getLast? = some "offen") (s : Hauptverfahrensgericht) :
    zustaendigkeit s t ≠ .besteht := by
  rw [Ne, ← zustaendigkeitWeg_besteht, h]
  cases s <;> decide

/-- **Satz (der Weg ist ein Weg im Diagramm).** -/
theorem zustaendigkeitWeg_folgt_kanten (t : Anklagetat) : folgtKanten zustaendigkeitDiagramm (zustaendigkeitWeg t) = true := by
  unfold zustaendigkeitWeg
  split
  · decide +kernel
  · cases geschworenenKriterium t <;> cases schoeffenKriterium t <;> cases einzelrichterKriterium t <;> decide +kernel

/-- Die Antworten auf die Fragen: gerichtlich strafbar, dann je Kriterium die Wertung bis zur ersten, die nicht ‚nein‘ ist. -/
def zustaendigkeitAntworten (t : Anklagetat) : List String :=
  if t.drohung = .straflos then ["nein"]
  else
    "ja" :: match geschworenenKriterium t, schoeffenKriterium t, einzelrichterKriterium t with
      | .ja, _, _ => ["ja"]
      | .offen, _, _ => ["offen"]
      | .nein, .ja, _ => ["nein", "ja"]
      | .nein, .offen, _ => ["nein", "offen"]
      | .nein, .nein, .ja => ["nein", "nein", "ja"]
      | .nein, .nein, .offen => ["nein", "nein", "offen"]
      | .nein, .nein, .nein => ["nein", "nein", "nein"]

/-- **Satz (‚ja‘, ‚nein‘ und ‚offen‘ stehen an der richtigen Kante).** -/
theorem zustaendigkeitWeg_antworten (t : Anklagetat) :
    antwortenAufWeg zustaendigkeitDiagramm (zustaendigkeitWeg t) = zustaendigkeitAntworten t := by
  unfold zustaendigkeitWeg zustaendigkeitAntworten
  split
  · decide +kernel
  · cases geschworenenKriterium t <;> cases schoeffenKriterium t <;> cases einzelrichterKriterium t <;> decide +kernel

/-- **Jeder Endknoten ist erreichbar:** je eine Anklagetat für die vier Gerichte, für ‚offen‘ und ‚nicht geregelt‘. -/
theorem zustaendigkeit_endknoten_erreichbar :
    ([ muster .lebenslang, muster (.freiheitsstrafeMonate 0 120), muster (.freiheitsstrafeMonate 0 24), muster (.freiheitsstrafeMonate 0 6),
       muster .straflos, { muster (.freiheitsstrafeMonate 0 6) with tatbestand := ⟨302, 0, none, none, none⟩ },
       muster (.freiheitsstrafeMonate 72 144) ].map (fun t => (zustaendigkeitWeg t).getLast?)) =
    [some "geschworene", some "schoeffen", some "einzelrichter", some "bezirk", some "nichtGeregelt", some "schoeffen", some "geschworene"] := by
  decide +kernel

/-- **Jeder Endknoten ‚offen‘ ist erreichbar:** Mit offener Wertung zur Amtsstellung bei 8 Monaten Höchstmaß ist nicht entschieden, ob es über ein Jahr geht. -/
theorem zustaendigkeit_offen_erreichbar :
    (zustaendigkeitWeg { muster (.freiheitsstrafeMonate 0 9) with ausnuetzungAmtsstellung := .offen }).getLast? = some "offen" := by
  decide +kernel

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem zustaendigkeit_verlinkt : alleKnotenVerlinkt zustaendigkeitDiagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem zustaendigkeitDiagramm_wohlgeformt : zustaendigkeitDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.StPO.DiagrammZustaendigkeit
