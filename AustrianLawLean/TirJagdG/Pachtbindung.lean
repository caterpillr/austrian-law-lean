import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Jagdgesetz 2004: Auskunft, Mitpächter, Unterverpachtung und Wildabschussvertrag (§§ 18 Abs 2, 19, 20a)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Tiroler Jagdgesetz 2004 (Gesetzesnummer 10000088): § 18
(`LTI40047300`, ab 1. April 2022), § 19 (`LTI40028239`, ab 1. Juli 2004), § 20a (`LTI40037552`, ab 1. Oktober 2015). Frühere
Fassung von § 18: `LTI40037549` (bis 31. März 2022: ohne Abs 2 über die Auskunft zum Abschussplan).

Zitate:
* **§ 18 Abs 2:** „Der Pächter hat dem Verpächter auf Verlangen Auskunft über den Abschussplan und dessen Erfüllung sowie über
  Abschussgenehmigungen nach § 38a Abs. 4 und die auf dieser Grundlage getätigten Abschüsse zu erteilen. Erhält der Verpächter
  binnen drei Wochen keine Auskunft vom Pächter oder ist dies nicht möglich, so hat die Bezirksverwaltungsbehörde auf Antrag des
  Verpächters die entsprechenden Auskünfte zu erteilen.“
* **§ 19 Abs 1:** „Mehrere Mitpächter haften für die Bezahlung des Pachtzinses und für den Ersatz des Wild- und Jagdschadens zur
  ungeteilten Hand.“
* **§ 19 Abs 2:** „Eine Unterverpachtung der Jagd ist unzulässig.“
* **§ 20a Abs 1 Satz 2 (Auszug):** „Nicht zulässig ist die gänzliche Überlassung des Jagdausübungsrechtes ohne jede Möglichkeit
  einer Einflussnahme durch den Jagdausübungsberechtigten sowie die Übertragung“
* **§ 20a Abs 2 Satz 2:** „Diesfalls hat der Jagdausübungsberechtigte den Vertrag binnen einer Woche in schriftlicher Form
  vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 18 Abs 2 gilt ab 1. April 2022, § 19 ab 1. Juli 2004, § 20a ab 1. Oktober 2015. Die Übergangsbestimmungen (§ 69)
enthalten dazu keine Regel. Vor dem jeweiligen Beginn: `none`.

## Frühjahr 2020

Die Vorlage nach Aufforderung (§ 20a Abs 2) und die Vierwochenfrist der Behörde sind Fristen in einem Verwaltungsverfahren:
§ 1 Abs 1 und § 2 Abs 1 Z 2 COVID-19-VwBG (`NOR40222502`, `NOR40222503`) können sie verlängert haben. Ein sonst verspäteter
oder abgelaufener Tag bis dahin ist `offen`. Die Auskunft nach § 18 Abs 2 gibt es erst seit 2022.

## Rechtsprechung

Abfrage der Rechtssätze (`ris.py judikatur "JagdG Tir §19"`, `"TJG 2004 §18"`, `"TJG 2004 §20a"`: je 0 Treffer), 28. Dezember
2026. Keine zitiert.

## Befunde

* **Wildabschussverträge dürfen die Verantwortung nicht übertragen:** Jagdleitung, Jagdschutz, Haftung für Wild- und
  Jagdschäden, Meldepflichten, Wildfütterung und Schutzmaßnahmen bleiben beim Jagdausübungsberechtigten
  (`uebertragung_nie_zulaessig`).

## Nicht modelliert

* § 18 Abs 1, 3 und 4 (in `TirJagdG.Pacht`); ob eine Auskunft „nicht möglich“ ist (Eingabe).
* § 20a Abs 1 Satz 1 im Einzelnen (Verpflichtung zur Verpachtung nach § 11: Eingabe), Abs 2 Satz 1 (Aufforderung bei
  Verdacht), Satz 3, Satz 4 (Versagung als Ermessen; ob versagt wurde, ist Eingabe) und die Verhältnismäßigkeit der Versagung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 Abs 2, 19, 20a Tiroler Jagdgesetz 2004 | `uebertragung_nie_zulaessig`

namespace AustrianLawLean.TirJagdG.Pachtbindung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-! ## Auskunft (§ 18 Abs 2) -/

/-- Liegt `tag` in der Frist von drei Wochen ab dem Verlangen? Zivilrechtliche Frist (Art 5 EuFrÜb, **Lesart**). -/
def inDreiWochen (verlangt tag : Datum) : Wertung :=
  (Fristfunktion.zivilrecht.ende argKalender (verlangt.plusTage 21).toTag).rechtzeitig tag.toTag

/-- @key 10000088/p18/abs2
    @nicht-modelliert 10000088/p18/abs1: Gegenstand des Pachtvertrages (Teilverpachtung, Vorbehalt von Wildarten).
    @nicht-modelliert 10000088/p18/abs3: in `TirJagdG.Pacht` (Pachtdauer, Tod eines Pächters).
    @nicht-modelliert 10000088/p18/abs4: in `TirJagdG.Pacht` (Anzeige und Bestätigung).
    @nicht-modelliert 10000088/p18/abs5: Einfluss von Gebietsfeststellungen auf laufende Pachtverträge.
    Darf der Verpächter am Tag `heute` die Auskunft von der Bezirksverwaltungsbehörde verlangen (auf
    Antrag)? Wenn er binnen drei Wochen keine Auskunft vom Pächter erhalten hat (`antwort`: Tag der Antwort) oder dies nicht
    möglich ist. Während der Frist `nein`, nach Ablauf `ja`; **Lesart**: eine verspätete Auskunft beseitigt den Anspruch
    nicht. Eine Antwort nach `heute` zählt noch nicht. `none` vor dem 1. April 2022 und bei einer Antwort vor dem
    Verlangen. -/
def auskunftBeiBehoerde (verlangt : Datum) (antwort : Option Datum) (nichtMoeglich : Bool) (heute : Datum) : Option Wertung :=
  if Datum.lt verlangt ⟨2022, 4, 1⟩ || Datum.lt heute verlangt || antwort.any (fun a => Datum.lt a verlangt) then none
  else some <|
    if nichtMoeglich then .ja
    else match antwort.filter (fun a => Datum.le a heute) with
      | some a => (inDreiWochen verlangt a).nicht
      | none => (inDreiWochen verlangt heute).nicht

/-! ## Mitpächter und Unterverpachtung (§ 19) -/

/-- Forderung, für die Mitpächter haften. -/
inductive Schuld where
  /-- Pachtzins. -/
  | pachtzins
  /-- Ersatz des Wild- und Jagdschadens. -/
  | wildJagdschaden
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- @key 10000088/p19/abs1 Haften mehrere Mitpächter für diese Schuld zur ungeteilten Hand? Für anderes sagt Abs 1 nichts
    (`offen`). `none` vor dem 1. Juli 2004. -/
def solidarhaftung (am : Datum) (s : Schuld) : Option Wertung :=
  if Datum.lt am ⟨2004, 7, 1⟩ then none
  else some <| match s with
    | .anderes => .offen
    | _ => .ja

/-- @key 10000088/p19/abs2 § 19 Abs 2: Eine Unterverpachtung ist unzulässig. `none` vor dem 1. Juli 2004. -/
def unterverpachtungZulaessig (am : Datum) : Option Bool :=
  if Datum.lt am ⟨2004, 7, 1⟩ then none else some false

/-! ## Wildabschussvertrag (§ 20a) -/

/-- Was ein Abschussnehmer übernehmen soll. -/
inductive Uebertragung where
  /-- lit a: Jagdleitung. -/
  | jagdleitung
  /-- lit b: Jagdschutz. -/
  | jagdschutz
  /-- lit c: Haftung für Wild- und Jagdschäden. -/
  | haftung
  /-- lit d: Meldepflichten. -/
  | meldepflichten
  /-- lit e: Aufgaben bei der Wildfütterung. -/
  | wildfuetterung
  /-- lit f: Verbiss-, Fege- oder Schälschutzmaßnahmen. -/
  | schutzmassnahmen
  /-- Der Abschuss selbst. -/
  | abschuss
  deriving DecidableEq, Repr

/-- @key 10000088/p20a/abs1
    @nicht-modelliert 10000088/p20a/abs2/satz1: Aufforderung zur Vorlage bei Verdacht (Wertung der Behörde); die Versagung wegen
    Unverhältnismäßigkeit (Schlussteil) ist Ermessen.
    @nicht-modelliert 10000088/p20a/abs2/satz3: Bestätigung der Vorlage durch die Behörde, Verfahrensschritt.
    @nicht-modelliert 10000088/p20a/abs2/satz4: Versagung als Ermessen („kann“); ob versagt wurde, ist Eingabe in `alsBestaetigt`.
    @nicht-modelliert 10000088/p20a/abs2/lita: Versagungsgrund; als Wertung `gesetzwidrig` in `uebertragungZulaessig` eingegeben.
    @nicht-modelliert 10000088/p20a/abs2/litb: Versagungsgrund; als Wertung `unterverpachtung` in `uebertragungZulaessig` eingegeben.
    Darf der Wildabschussvertrag diese Aufgabe auf den Abschussnehmer übertragen? Die sechs der lit a bis f nie. Der Abschuss
    selbst nur, soweit die Überlassung nicht gänzlich ohne Einflussmöglichkeit ist, § 11 nicht entgegensteht und der Vertrag
    insgesamt keine Unterverpachtung ist (§ 19 Abs 2: `unterverpachtung`). Widerspricht er sonst jagdrechtlichen Vorschriften
    oder ist das unklar (`gesetzwidrig` nicht `nein`), bleibt es `offen`: Die Behörde kann dann aussetzen. `none` vor dem
    1. Oktober 2015. -/
def uebertragungZulaessig (am : Datum) (u : Uebertragung) (ohneEinfluss para11steht : Bool)
    (unterverpachtung gesetzwidrig : Wertung) : Option Wertung :=
  if Datum.lt am ⟨2015, 10, 1⟩ then none
  else some <| match u with
    | .abschuss => ((Wertung.ofBool (!ohneEinfluss && !para11steht)).und unterverpachtung.nicht).und
        (match gesetzwidrig with | .nein => .ja | _ => .offen)
    | _ => .nein

/-- @key 10000088/p20a/abs2/satz2 Ist der angeforderte Vertrag rechtzeitig vorgelegt? Binnen einer Woche nach der Aufforderung;
    Verfahrensfrist nach § 33 Abs 2 AVG. Lief sie im Frühjahr 2020, ist ein sonst verspäteter Tag bis zum verlängerten Ende
    `offen` (§ 1 Abs 1 COVID-19-VwBG). `none` vor dem 1. Oktober 2015. -/
def vorlageRechtzeitig (aufgefordert vorgelegt : Datum) : Option Wertung :=
  if Datum.lt aufgefordert ⟨2015, 10, 1⟩ || Datum.lt vorgelegt aufgefordert then none
  else
    let ende := aufgefordert.plusTage 7
    some (Grundlagen.GrundverkehrFrist.offenBis (Wertung.ofBool (Datum.le vorgelegt (fristendeAvg33 ende)))
      (Grundlagen.GrundverkehrFrist.beruehrt2020 aufgefordert ende)
      (Grundlagen.GrundverkehrFrist.endeAvgOderArt5
        (Grundlagen.GrundverkehrFrist.spaeter (Grundlagen.GrundverkehrFrist.verlaengertAntrag aufgefordert ende) (Datum.plusTage ⟨2020, 5, 1⟩ 7)))
      vorgelegt)

/-- @key 10000088/p20a/abs2/satz2 Gilt die Vorlage des Wildabschussvertrags als bestätigt? Keine Versagung bis zum Ablauf von vier
    Wochen nach Einlangen des vollständigen Vertrags; danach ist die Aussetzung nicht mehr zulässig. Bei freiem letzten Tag
    offen zwischen rechnerischem und verschobenem Ende. Lief die Frist im Frühjahr 2020, ist bis zum verlängerten Ende offen,
    ob sie abgelaufen war und ob eine Versagung noch rechtzeitig kam (§ 1 Abs 1, § 2 Abs 1 Z 2 COVID-19-VwBG). `none` vor dem
    1. Oktober 2015. -/
def alsBestaetigt (einlangen am : Datum) (versagtAm : Option Datum) : Option Wertung :=
  if Datum.lt einlangen ⟨2015, 10, 1⟩ then none
  else
    let ende := einlangen.plusTage 28
    let inFrist : Datum → Wertung := fun t =>
      Grundlagen.GrundverkehrFrist.offenBis (rechtzeitigMitOderOhneVerschiebung ende t) (Grundlagen.GrundverkehrFrist.beruehrt2020 einlangen ende)
        (Grundlagen.GrundverkehrFrist.endeMitOderOhne
          (Grundlagen.GrundverkehrFrist.spaeter (Grundlagen.GrundverkehrFrist.verlaengertEntscheidung einlangen ende) (Datum.plusTage ⟨2020, 5, 1⟩ 28))) t
    let versagt : Wertung := match versagtAm with
      | none => .nein
      | some v => inFrist v
    let abgelaufen : Wertung := (inFrist am).nicht
    some (abgelaufen.und versagt.nicht)

/-! ## Sätze -/

/-- Keine der Aufgaben der lit a bis f kann ein Wildabschussvertrag übertragen, auch nicht mit Einflussvorbehalt. -/
theorem uebertragung_nie_zulaessig (am : Datum) (u : Uebertragung) (h : u ≠ .abschuss) (e p : Bool) (v g : Wertung) :
    uebertragungZulaessig am u e p v g ≠ some .ja := by
  cases u <;> simp_all [uebertragungZulaessig]

/-- Die Frist zur Bestätigung läuft nur ohne Versagung: eine rechtzeitige Versagung hindert die Bestätigung. -/
theorem versagung_hindert (einlangen am v : Datum) (h : Datum.lt einlangen ⟨2015, 10, 1⟩ = false)
    (hv : rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 28) v = .ja) :
    alsBestaetigt einlangen am (some v) = some .nein := by
  have hn : ∀ a : Wertung, a.und Wertung.ja.nicht = .nein := by intro a; cases a <;> rfl
  unfold alsBestaetigt
  simp only [h, hv, Bool.false_eq_true, ↓reduceIte, Grundlagen.GrundverkehrFrist.offenBis]
  exact congrArg some (hn _)

/-! ## Beispiele -/

/-- Verlangen am Montag, 1. Juni 2026: die drei Wochen enden am Montag, 22. Juni. -/
example :
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ none false ⟨2026, 6, 22⟩ = some .nein ∧
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ none false ⟨2026, 6, 23⟩ = some .ja ∧
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ (some ⟨2026, 6, 22⟩) false ⟨2026, 7, 1⟩ = some .nein ∧
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ (some ⟨2026, 6, 23⟩) false ⟨2026, 7, 1⟩ = some .ja ∧
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ (some ⟨2026, 6, 2⟩) true ⟨2026, 6, 3⟩ = some .ja ∧
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ (some ⟨2026, 6, 23⟩) false ⟨2026, 6, 2⟩ = some .nein ∧
    auskunftBeiBehoerde ⟨2026, 6, 1⟩ (some ⟨2026, 5, 31⟩) false ⟨2026, 7, 1⟩ = none ∧
    auskunftBeiBehoerde ⟨2022, 3, 31⟩ none false ⟨2022, 6, 1⟩ = none := by decide +kernel

example : solidarhaftung ⟨2026, 1, 1⟩ .pachtzins = some .ja ∧ solidarhaftung ⟨2026, 1, 1⟩ .wildJagdschaden = some .ja ∧
    solidarhaftung ⟨2026, 1, 1⟩ .anderes = some .offen ∧ solidarhaftung ⟨2004, 6, 30⟩ .pachtzins = none ∧
    unterverpachtungZulaessig ⟨2026, 1, 1⟩ = some false ∧ unterverpachtungZulaessig ⟨2004, 6, 30⟩ = none := by decide

example : uebertragungZulaessig ⟨2026, 1, 1⟩ .abschuss false false .nein .nein = some .ja ∧
    uebertragungZulaessig ⟨2026, 1, 1⟩ .abschuss true false .nein .nein = some .nein ∧
    uebertragungZulaessig ⟨2026, 1, 1⟩ .abschuss false true .nein .nein = some .nein ∧
    uebertragungZulaessig ⟨2026, 1, 1⟩ .abschuss false false .ja .nein = some .nein ∧
    uebertragungZulaessig ⟨2026, 1, 1⟩ .abschuss false false .offen .nein = some .offen ∧
    uebertragungZulaessig ⟨2026, 1, 1⟩ .abschuss false false .nein .ja = some .offen ∧
    uebertragungZulaessig ⟨2026, 1, 1⟩ .haftung false false .nein .nein = some .nein ∧
    uebertragungZulaessig ⟨2015, 9, 30⟩ .abschuss false false .nein .nein = none := by decide

example : uebertragungZulaessig ⟨2026, 1, 1⟩ .jagdschutz false false .nein .nein ≠ some .ja :=
  uebertragung_nie_zulaessig _ _ (by decide) _ _ _ _

/-- Aufforderung Freitag, 5. Juni 2026: Ende Freitag, 12. Juni. -/
example : vorlageRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 12⟩ = some .ja ∧ vorlageRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 13⟩ = some .nein ∧
    vorlageRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 4⟩ = none := by decide +kernel

/-- Einlangen Montag, 1. Juni 2026: vier Wochen enden am Montag, 29. Juni (Peter und Paul ist kein Feiertag in Tirol). -/
example : alsBestaetigt ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ none = some .ja ∧ alsBestaetigt ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ none = some .nein ∧
    alsBestaetigt ⟨2026, 6, 1⟩ ⟨2026, 7, 30⟩ (some ⟨2026, 6, 29⟩) = some .nein ∧
    alsBestaetigt ⟨2026, 6, 1⟩ ⟨2026, 7, 30⟩ (some ⟨2026, 6, 30⟩) = some .ja ∧
    alsBestaetigt ⟨2015, 9, 30⟩ ⟨2026, 6, 30⟩ none = none := by decide +kernel

example : alsBestaetigt ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩ (some ⟨2026, 6, 10⟩) = some .nein :=
  versagung_hindert _ _ _ (by decide) (by decide +kernel)

/-- Aufforderung am 16. März 2020: Die Woche endete am 23. März; eine Vorlage am 6. April ist offen, am 11. Mai verspätet. -/
example : vorlageRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 6⟩ = some .offen ∧
    vorlageRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 11⟩ = some .nein := by decide +kernel

/-- Einlangen am 16. März 2020: Am 20. April ist offen, ob der Vertrag schon als bestätigt gilt, am 1. Juli gilt er so. -/
example : alsBestaetigt ⟨2020, 3, 16⟩ ⟨2020, 4, 20⟩ none = some .offen ∧
    alsBestaetigt ⟨2020, 3, 16⟩ ⟨2020, 7, 1⟩ none = some .ja := by decide +kernel

/-- Grenztage 2020 und der Geltungsbeginn am 1. Oktober 2015. -/
example : vorlageRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 8⟩ = some .offen ∧ vorlageRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 9⟩ = some .nein ∧
    alsBestaetigt ⟨2020, 3, 16⟩ ⟨2020, 6, 22⟩ none = some .offen ∧ alsBestaetigt ⟨2020, 3, 16⟩ ⟨2020, 6, 23⟩ none = some .ja ∧
    vorlageRechtzeitig ⟨2015, 10, 1⟩ ⟨2015, 10, 1⟩ = some .ja ∧ vorlageRechtzeitig ⟨2015, 9, 30⟩ ⟨2015, 10, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.TirJagdG.Pachtbindung
