import AustrianLawLean.Grundlagen.Fristende

/-!
# Materielle Frist mit Kalenderdaten, auch vor dem Jahr 2000

Ob ein Tag noch in einer materiellen Frist liegt, wenn das rechnerische Ende als Datum feststeht. Ein Ende an einem Samstag,
Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen (`Fristende.Regel.zivilrecht`: § 903 Satz 3
ABGB, `NOR12018627`, mit Art 5 EuFrÜb, `NOR12010626`). Ob eine Frist materiell ist und ob sie eine Handlung verlangt,
entscheidet das Modul, das den Baustein verwendet.

**Vor dem Jahr 2000** sind die freien Tage nicht belegt (andere Feiertagsregeln, Samstag erst später frei); `Datum.toTag`
rechnet zwar ab 1600, die Verschiebung dieser Zeit ist aber nicht modelliert. Eine
Verschiebung reicht höchstens vier Tage: Die längsten Folgen freier Tage sind Karfreitag bis Ostermontag, der 25. Dezember an
einem Donnerstag mit dem 26. Dezember und dem Wochenende, und Christi Himmelfahrt am 30. April mit dem 1. Mai und dem
Wochenende. Eine Rechnung über alle Tage der Jahre 2000 bis 2399 (Kalender des ARG) hat als größten Wert vier Tage
ergeben; der Satz `verschiebung_hoechstens_vier_tage` prüft das Jahr 2026. Die ersten vier Tage nach einem Ende
vor 2000 sind darum `offen`, danach ist die Frist abgelaufen (`nein`).

**Hemmung und Unterbrechung (`inFristMitHemmung`):** OGH 8 Ob 129/08s (27. 1. 2009, `JJT_20090127_OGH0002_0080OB00129_08S0000_000`, zu § 1097 ABGB):
Nach »nunmehr einhelliger Auffassung finden die für Verjährungsfristen geltenden Regelungen über die Hemmung und Unterbrechung im Hinblick
auf den zumeist gleichen Gesetzeszweck grundsätzlich auch auf alle Präklusivfristen zumindest analog Anwendung«; ebenso
RS0034507 für einzelne Ausschlussfristen. Ist eine Hemmung oder Unterbrechung behauptet, ist eine sonst abgelaufene Frist `offen`.

**Rechtsprechung zur Verschiebung einer gesetzlichen Klagefrist:** OGH 6 Ob 575/94 (19. 5. 1994, `JJT_19940519_OGH0002_0060OB00575_9400000_000`)
zu § 569 ZPO mit § 1114 ABGB, einer »materiellrechtlichen 14-Tage-Frist«: Das Ende fiel auf Sonntag, den 28. Juni 1992, die Räumungsklage langte
am Montag ein und war rechtzeitig, weil § 903 Satz 3 ABGB »mangels abweichender sondergesetzlicher Vorschrift auch auf gesetzliche Fristen
anzuwenden ist«. Entschieden ist damit nur der Sonntag; zu Samstag, Feiertag, Karfreitag und Art 5 EuFrÜb sagt die Entscheidung nichts
(dazu `Grundlagen.Fristende`).

**Frühjahr 2020 (Vorbehalt):** Die Hemmung der Klage- und Antragsfristen nach § 2 1. COVID-19-JuBG (22. März bis 30. April 2020) rechnet dieser Baustein nicht ein.
Module, die allgemeine Verjährungs- oder Ausschlussfristen darüber führen, rechnen sie damit nicht.

**Annahme:** Auch vor 2000 gab es keine längere Folge freier Tage als nach dem heutigen Feiertagskalender.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Materielle Frist mit Kalenderdaten (§ 903 ABGB, Art 5 EuFrÜb); vor 2000 ist die Verschiebung höchstens vier Tage lang offen | `verschiebung_hoechstens_vier_tage`, `nach_verschiebung_abgelaufen`, `vor_2000_hoechstens_vier_tage_offen`, `mit_hemmung_nie_abgelaufen`

namespace AustrianLawLean.Grundlagen.MaterielleFrist

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Der letzte Tag, bis zu dem eine Verschiebung des rechnerischen Endes `ende` reichen kann: vier Tage danach (Begründung im
    Kopf). Über `Datum.folgetag`, darum auch vor 2000 richtig. -/
def spaetestens (ende : Datum) : Datum := ende.folgetag.folgetag.folgetag.folgetag

/-- Liegt der Tag `tag` noch in der materiellen Frist mit dem rechnerischen Ende `ende`? Bis zum rechnerischen Ende `ja`. Danach
    entscheidet die Verschiebung (`Regel.zivilrecht`). Endet die Frist rechnerisch vor 2000, sind die vier Tage danach `offen`
    (`spaetestens`), jeder spätere Tag ist `nein`. -/
def inFrist (k : Fristkalender) (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if ende.jahr < 2000 then (if Datum.le tag (spaetestens ende) then .offen else .nein)
  else (Regel.zivilrecht.ende k ende.toTag).rechtzeitig tag.toTag

/-- Ein Ergebnis `nein`, das unter einem Vorbehalt steht (`vorbehalt`, etwa eine behauptete Hemmung), wird `offen`; `ja` und `offen`
    bleiben. -/
def neinWirdOffen (w : Wertung) (vorbehalt : Bool) : Wertung :=
  match w with
  | .nein => if vorbehalt then .offen else .nein
  | w => w

/-- Wie `inFrist`, mit einer behaupteten Hemmung oder Unterbrechung (`hemmungBehauptet`; § 1497 ABGB gilt analog auch für
    Präklusivfristen, siehe Kopf): Was sonst abgelaufen wäre (`nein`), ist dann `offen`. Ob sie vorliegt und wie lange sie
    wirkt, rechnet das Modell nicht. -/
def inFristMitHemmung (k : Fristkalender) (ende tag : Datum) (hemmungBehauptet : Bool) : Wertung :=
  neinWirdOffen (inFrist k ende tag) hemmungBehauptet

/-- Liegt `tag` in der Frist, wenn **nicht geklärt** ist, ob das Ende an einem freien Tag rückt? Bis zum rechnerischen Ende
    `ja`, bis zum spätesten Ende der Verschiebung `offen`, danach `nein`. -/
def inFristVerschiebungOffen (k : Fristkalender) (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else match inFrist k ende tag with
    | .nein => .nein
    | _ => .offen

/-- Bis zum rechnerischen Ende ist jede Handlung in der Frist, für jeden Kalender und jedes Jahr. -/
theorem bis_zum_ende_in_frist (k : Fristkalender) (ende tag : Datum) (h : Datum.le tag ende = true) :
    inFrist k ende tag = .ja := by simp [inFrist, h]

/-- Ab 2000: Nach dem spätesten Ende der Verschiebung ist die Frist abgelaufen, für jeden Kalender. -/
theorem nach_verschiebung_abgelaufen (k : Fristkalender) (ende tag : Datum) (h2000 : 2000 ≤ ende.jahr)
    (hr : Datum.lt ende tag = true) (hs : (Regel.zivilrecht.ende k ende.toTag).spaet < tag.toTag) :
    inFrist k ende tag = .nein := by
  have hn := rechtzeitig_nein_wenn_spaet_lt _ _ (ende_frueh_le_spaet Regel.zivilrecht k ende.toTag) hs
  simp [inFrist, Datum.le_eq_false_of_lt _ _ hr, Nat.not_lt.mpr h2000, hn]

/-- Vor 2000: Mehr als vier Tage nach dem rechnerischen Ende ist die Frist abgelaufen; die Tage davor sind offen. -/
theorem vor_2000_hoechstens_vier_tage_offen (k : Fristkalender) (ende tag : Datum) (h2000 : ende.jahr < 2000)
    (hr : Datum.lt ende tag = true) :
    inFrist k ende tag = if Datum.le tag (spaetestens ende) then .offen else .nein := by
  simp [inFrist, Datum.le_eq_false_of_lt _ _ hr, h2000]

/-- Ohne behauptete Hemmung rechnet `inFristMitHemmung` wie `inFrist`. -/
theorem ohne_hemmung (k : Fristkalender) (ende tag : Datum) : inFristMitHemmung k ende tag false = inFrist k ende tag := by
  cases h : inFrist k ende tag <;> simp [inFristMitHemmung, neinWirdOffen, h]

/-- Ist eine Hemmung oder Unterbrechung behauptet, ist die Frist im Modell nie abgelaufen. -/
theorem mit_hemmung_nie_abgelaufen (k : Fristkalender) (ende tag : Datum) : inFristMitHemmung k ende tag true ≠ .nein := by
  cases h : inFrist k ende tag <;> simp [inFristMitHemmung, neinWirdOffen, h]

/-- Bis zum rechnerischen Ende ist jede Handlung in der Frist, auch wenn eine Hemmung behauptet ist. -/
theorem bis_zum_ende_mit_hemmung (k : Fristkalender) (ende tag : Datum) (b : Bool) (h : Datum.le tag ende = true) :
    inFristMitHemmung k ende tag b = .ja := by simp [inFristMitHemmung, neinWirdOffen, bis_zum_ende_in_frist k ende tag h]

/-- Beispiele: Ende am Sonntag, 9. Mai 2027. Am Montag `ja`, am Dienstag `nein`, mit behaupteter Hemmung `offen`; ist die
    Verschiebung nicht geklärt, am Sonntag `ja`, am Montag `offen`, am Dienstag `nein`. -/
theorem hemmung_und_offene_verschiebung :
    inFristMitHemmung (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 10⟩ false = .ja ∧
    inFristMitHemmung (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 10⟩ true = .ja ∧
    inFristMitHemmung (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 11⟩ false = .nein ∧
    inFristMitHemmung (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 11⟩ true = .offen ∧
    inFristVerschiebungOffen (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 9⟩ = .ja ∧
    inFristVerschiebungOffen (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 10⟩ = .offen ∧
    inFristVerschiebungOffen (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2027, 5, 11⟩ = .nein := by
  decide +kernel

/-- Im Jahr 2026 verschiebt sich kein Ende um mehr als vier Tage; vom Karfreitag, 3. April, sind es genau vier. -/
theorem verschiebung_hoechstens_vier_tage :
    (∀ i < 365, (Regel.zivilrecht.ende (argKalender .offen) ((⟨2026, 1, 1⟩ : Datum).toTag + i)).spaet ≤
      (⟨2026, 1, 1⟩ : Datum).toTag + i + 4) ∧
    (Regel.zivilrecht.ende (argKalender .offen) (⟨2026, 4, 3⟩ : Datum).toTag).spaet = (⟨2026, 4, 3⟩ : Datum).toTag + 4 := by
  decide +kernel

/-- Beispiele: Ende am 31. Dezember 1999: am 1. und 4. Jänner 2000 `offen`, am 5. `nein`. Ende am Samstag, 1. Jänner 2000: wird
    gerechnet, am Montag, 3. Jänner, `ja`, am 4. `nein`. -/
theorem inFrist_grenze_2000 :
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨1999, 12, 31⟩ = .ja ∧
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨2000, 1, 4⟩ = .offen ∧
    inFrist (argKalender .offen) ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = .nein ∧
    inFrist (argKalender .offen) ⟨2000, 1, 1⟩ ⟨2000, 1, 3⟩ = .ja ∧
    inFrist (argKalender .offen) ⟨2000, 1, 1⟩ ⟨2000, 1, 4⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Grundlagen.MaterielleFrist
