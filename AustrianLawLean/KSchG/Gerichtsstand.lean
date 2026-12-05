import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.JN.Zustaendigkeit

/-!
# Gerichtsstand bei Verbrauchergeschäften (§ 14 KSchG, mit §§ 88, 104 JN)

Fassung: RIS, geltende Fassung vom 4. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz
(Gesetzesnummer `10002462`): § 14 (`NOR12039869`, seit 1. Jänner 1998). Künftige Fassungen (Abfrage mit
`--datum 2028-01-01`): keine. Die Jurisdiktionsnorm (§§ 88, 104) steht in `JN/Zustaendigkeit.lean`.

Zitate:
* **§ 14 Abs 1 KSchG:** „Hat der Verbraucher im Inland seinen Wohnsitz oder seinen gewöhnlichen Aufenthalt
  oder ist er im Inland beschäftigt, so kann für eine Klage gegen ihn nach den §§ 88, 89, 93 Abs. 2 und
  104 Abs. 1 JN nur die Zuständigkeit des Gerichtes begründet werden, in dessen Sprengel der Wohnsitz, der
  gewöhnliche Aufenthalt oder der Ort der Beschäftigung liegt; dies gilt nicht für Rechtsstreitigkeiten,
  die bereits entstanden sind.“
* **§ 14 Abs 3 KSchG:** „Eine Vereinbarung, mit der für eine Klage des Verbrauchers gegen den Unternehmer ein
  nach dem Gesetz gegebener Gerichtsstand ausgeschlossen wird, ist dem Verbraucher gegenüber
  rechtsunwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KSchG §14" --gericht Justiz` (22 Treffer, 10 gesichtet, Rechtssätze mit Text
gelesen).
* **OGH RS0039759** (`ECLI:AT:OGH0002:1983:RS0039759`): „§ 14 KSchG schafft keine positive
  Zuständigkeitsordnung für Verbrauchergeschäfte, er enthält nur Prorogationsverbote. Der Verbraucher kann
  daher mit den im Gesetz genannten Ausnahmen bei jedem Gericht geklagt werden, das nach den Vorschriften
  der JN zuständig ist.“ Das Modell entspricht dem: es nimmt nur die vereinbarten Gerichtsstände weg
  (`erfuellungsort`, `vereinbart`) und lässt die übrigen der JN unberührt.
* **OGH RS0046739** (`ECLI:AT:OGH0002:1990:RS0046739`): Der Gerichtsstand des § 93 Abs 1 JN wird, obwohl in
  § 14 Abs 1 KSchG nicht genannt, mittelbar durch dessen Beschränkungen getroffen, weil er nicht gegeben
  ist, soweit Prorogationsverbote bestehen. Das Modell hat § 93 JN nicht.
* **OGH RS0121953** (`ECLI:AT:OGH0002:2007:RS0121953`): Die Vereinbarung eines Gerichtsstandes in den AGB
  „sofern nicht gesetzliche Regelungen entgegenstehen“ verstößt gegen das Transparenzgebot (§ 6 Abs 3
  KSchG, siehe `Klauseln.lean`).

## Befunde

* **Vereinbarter Gerichtsstand am Sitz des Unternehmers gegen den Verbraucher: wirkungslos
  (`nur_heimatorte`, `wien_klausel_gegen_graz`):** Hat der Verbraucher Wohnsitz, Aufenthalt oder
  Beschäftigungsort im Inland, kann ein Erfüllungsort (§ 88 JN) oder ein vereinbartes Gericht (§ 104 JN)
  nur dann Zuständigkeit begründen, wenn es im Sprengel eines dieser Orte liegt. Dasselbe Gericht ist nach
  der JN allein möglich (`ohne_kschg_waere_wien_moeglich`).
* **Der allgemeine Gerichtsstand bleibt (`heimatgericht_bleibt`).**
* **Für einen schon entstandenen Streit gilt die Beschränkung nicht (`entstandener_streit_nicht_beschraenkt`):**
  Nach der Entstehung der Rechtsstreitigkeit kann die Zuständigkeit auch anderswo vereinbart werden.
* **Abs 3: Die Verbraucherklage ist nicht beschränkbar (`verbraucherklage_nicht_ausschliessbar`).**
* Die Beschränkung gilt nur für Klagen gegen den Verbraucher; Klagen des Verbrauchers gegen den Unternehmer
  bleiben davon unberührt.

## Nicht modelliert

* §§ 89 und 93 Abs 2 JN (im Modul `JN/Zustaendigkeit.lean` nicht vorhanden), die internationale
  Zuständigkeit (EuGVVO, Lugano), Abs 2 (Amtswegigkeit, Heilung nach § 104 Abs 3 JN) und Abs 4 (Völkerrecht).
* Der Wohnsitzbegriff und der Ort der Beschäftigung im Einzelnen; das Modell nimmt die Sprengel als Zahlen.
* Ordination und Delegierung (RS0118569) und der Einwand erst in der Klagebeantwortung (RS0039759).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KSchG.Gerichtsstand

open JN.Zustaendigkeit

/-- Der Verbraucher in Bezug auf das Inland (§ 14 Abs 1). -/
structure Verbraucherlage where
  /-- Sprengel der inländischen Beschäftigungsorte (Wohnsitz und Aufenthalt stehen in der
      `Gerichtsstandslage`). -/
  beschaeftigungsorte : List Nat := []
  /-- § 14 Abs 1 letzter Halbsatz: Die Rechtsstreitigkeit ist bereits entstanden. -/
  streitSchonEntstanden : Bool := false
  deriving DecidableEq, Repr

/-- Sprengel des Wohnsitzes, des gewöhnlichen Aufenthalts und des Beschäftigungsorts im Inland. -/
def orte (l : Gerichtsstandslage) (v : Verbraucherlage) : List Nat :=
  l.wohnsitze ++ l.aufenthalte ++ v.beschaeftigungsorte

/-- § 14 Abs 1: Die Beschränkung gilt, wenn der Verbraucher im Inland Wohnsitz, Aufenthalt oder
    Beschäftigung hat und der Streit noch nicht entstanden ist. -/
def beschraenkt (l : Gerichtsstandslage) (v : Verbraucherlage) : Bool :=
  !(orte l v).isEmpty && !v.streitSchonEntstanden

/-- § 14 Abs 1: Gerichtsstandslage, wie sie für eine Klage gegen den Verbraucher gilt: Erfüllungsort (§ 88
    JN) und vereinbartes Gericht (§ 104 Abs 1 JN) zählen nur, wenn sie im Sprengel eines Heimatorts
    liegen. -/
def lageGegenVerbraucher (l : Gerichtsstandslage) (v : Verbraucherlage) : Gerichtsstandslage :=
  if beschraenkt l v then
    { l with erfuellungsort := l.erfuellungsort.filter (fun g => g ∈ orte l v),
             vereinbart := l.vereinbart.filter (fun g => g ∈ orte l v) }
  else l

/-- Sprengel, bei denen eine Klage gegen den Verbraucher angebracht werden kann: die möglichen Gerichte nach
    der JN (`moeglicheGerichte`) auf der Lage nach § 14 Abs 1. -/
def moeglicheGerichteGegenVerbraucher (l : Gerichtsstandslage) (v : Verbraucherlage)
    (dinglich vertragsklage prorogationOk : Bool) : List Nat :=
  moeglicheGerichte (lageGegenVerbraucher l v) dinglich vertragsklage prorogationOk

/-- § 14 Abs 3: Eine Vereinbarung, die für eine Klage des Verbrauchers gegen den Unternehmer einen
    gesetzlichen Gerichtsstand ausschließt, ist dem Verbraucher gegenüber rechtsunwirksam. `true` heißt
    unwirksam; `false` (Kläger ist kein Verbraucher) heißt nur: Abs 3 greift nicht, nicht „wirksam“
    (für Klagen gegen den Verbraucher gilt Abs 1). -/
def ausschlussUnwirksam (klaegerIstVerbraucher : Bool) : Bool := klaegerIstVerbraucher

/-! ## Sätze -/

/-- Hilfssatz: Was durch den Filter kommt, erfüllt die Bedingung. -/
theorem gefiltert_im_heimatort (o : Option Nat) (P : Nat → Bool) (c : Bool) (g : Nat)
    (hg : g ∈ (match Option.filter P o with | some x => if c = true then [x] else [] | none => [])) :
    P g = true := by
  cases o with
  | none => simp [Option.filter] at hg
  | some e =>
    by_cases hp : P e = true
    · simp [Option.filter, hp] at hg
      obtain ⟨_, rfl⟩ := hg
      exact hp
    · simp [Option.filter, hp] at hg

/-- Gegen einen Verbraucher mit inländischem Heimatort kann (außer bei Klagen um unbewegliche Sachen)
    nur an einem seiner Heimatorte geklagt werden, soweit die Zuständigkeit vom Erfüllungsort oder von
    einer Vereinbarung abhängt. Alle allgemeinen Gerichtsstände sind ohnehin Heimatorte. -/
theorem nur_heimatorte (l : Gerichtsstandslage) (v : Verbraucherlage) (vertragsklage ok : Bool)
    (h : beschraenkt l v = true) :
    ∀ g ∈ moeglicheGerichteGegenVerbraucher l v false vertragsklage ok, g ∈ orte l v := by
  intro g hg
  simp only [moeglicheGerichteGegenVerbraucher, lageGegenVerbraucher, h, ite_true, moeglicheGerichte,
    allgemeineGerichtsstaende, Bool.false_eq_true, ite_false] at hg
  rcases List.mem_append.1 hg with h12 | h3
  · rcases List.mem_append.1 h12 with h1 | h2
    · simp only [orte, List.mem_append] at h1 ⊢
      exact Or.inl h1
    · simpa using gefiltert_im_heimatort _ _ _ _ h2
  · simpa using gefiltert_im_heimatort _ _ _ _ h3

/-- Die Gerichte an den Heimatorten bleiben immer möglich. -/
theorem heimatgericht_bleibt (l : Gerichtsstandslage) (v : Verbraucherlage) (vertragsklage ok : Bool)
    (g : Nat) (hg : g ∈ l.wohnsitze ++ l.aufenthalte) :
    g ∈ moeglicheGerichteGegenVerbraucher l v false vertragsklage ok := by
  have hw : (lageGegenVerbraucher l v).wohnsitze = l.wohnsitze := by
    unfold lageGegenVerbraucher; split <;> rfl
  have ha : (lageGegenVerbraucher l v).aufenthalte = l.aufenthalte := by
    unfold lageGegenVerbraucher; split <;> rfl
  simp only [moeglicheGerichteGegenVerbraucher, moeglicheGerichte, allgemeineGerichtsstaende, hw, ha,
    Bool.false_eq_true, ite_false]
  exact List.mem_append.2 (Or.inl (List.mem_append.2 (Or.inl hg)))

/-- Für einen schon entstandenen Streit gilt die Beschränkung nicht. -/
theorem entstandener_streit_nicht_beschraenkt (l : Gerichtsstandslage) (v : Verbraucherlage)
    (h : v.streitSchonEntstanden = true) : lageGegenVerbraucher l v = l := by
  simp [lageGegenVerbraucher, beschraenkt, h]

/-- Abs 3: Der Ausschluss eines gesetzlichen Gerichtsstands für die Klage eines Verbrauchers ist dem
    Verbraucher gegenüber immer unwirksam. -/
theorem verbraucherklage_nicht_ausschliessbar : ausschlussUnwirksam true = true := rfl

/-! ## Nicht-Leerheit: Beispiele -/

/-- Anna wohnt im Sprengel 8010 (Graz); das Küchenstudio sitzt im Sprengel 1010 (Wien). Der Vertrag
    sieht Wien als Erfüllungsort und als Gerichtsstand vor, urkundlich. -/
def annaGraz : Gerichtsstandslage :=
  { wohnsitze := [8010], erfuellungsort := some 1010, erfuellungsortUrkundlich := true,
    vereinbart := some 1010, vereinbartUrkundlich := true, vereinbartBestimmt := true }

/-- Nach der JN allein käme Wien in Frage. -/
theorem ohne_kschg_waere_wien_moeglich :
    1010 ∈ moeglicheGerichte annaGraz false true true := by decide

/-- Nach § 14 KSchG nur noch Graz. -/
theorem wien_klausel_gegen_graz :
    moeglicheGerichteGegenVerbraucher annaGraz {} false true true = [8010] := by decide

/-- Nach Entstehung des Streits kann Wien wieder vereinbart werden. -/
example : moeglicheGerichteGegenVerbraucher annaGraz { streitSchonEntstanden := true } false true true =
    [8010, 1010, 1010] := by decide

/-- Ohne inländischen Heimatort greift § 14 Abs 1 nicht. -/
example : moeglicheGerichteGegenVerbraucher { erfuellungsort := some 1010, erfuellungsortUrkundlich := true }
    {} false true false = [1010] := by decide

/-- Wer am Arbeitsplatz in Wien beschäftigt ist, kann dort auch in Wien geklagt werden. -/
example : moeglicheGerichteGegenVerbraucher annaGraz { beschaeftigungsorte := [1010] } false true true =
    [8010, 1010, 1010] := by decide

/-- Bei Klagen um unbewegliche Sachen gilt § 81 JN: das Gericht der Lage. -/
example : moeglicheGerichteGegenVerbraucher { annaGraz with liegenschaft := some 4020 } {} true true true =
    [4020] := by decide

example : ausschlussUnwirksam false = false := by decide
example : beschraenkt annaGraz {} = true := by decide
example : beschraenkt {} {} = false := by decide

end AustrianLawLean.KSchG.Gerichtsstand
