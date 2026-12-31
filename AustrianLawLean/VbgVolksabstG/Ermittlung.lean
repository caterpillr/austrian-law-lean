import AustrianLawLean.VbgVolksabstG.Abstimmung
import AustrianLawLean.VbgVolksabstG.Gemeinde

/-!
# Vorarlberger Landes-Volksabstimmungsgesetz: Broschüre, Wählerverzeichnis, Stimmkarte per Post (§§ 42, 43, 50, 54)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landes-Volksabstimmungsgesetz Vorarlberg (Gesetzesnummer 20000076), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 42 `LVB40001025`, § 43 `LVB40044174`, § 50 `LVB40044179`, § 54 `LVB40044182`.

Wortlaut (Auszug):

* § 42 Abs 3: „Der Bürgermeister hat die Abstimmungsbroschüre mindestens zwei Wochen vor dem Abstimmungstag jedem Stimmberechtigten zuzustellen. Die
  hiezu erforderlichen Ausfertigungen hat die Landesregierung den Gemeinden mindestens drei Wochen vor dem Abstimmungstag zuzusenden.“
* § 43 Abs 1: „… die öffentliche Einsicht in das Wählerverzeichnis am 21. Tage nach dem Stichtag in einem allgemein zugänglichen Amtsraum zu
  ermöglichen. Die Einsichtsfrist hat zehn Tage zu betragen, wobei an Samstagen, Sonntagen und Feiertagen keine Gelegenheit zur Einsicht geboten sein
  muss.“
* § 43 Abs 2: „… dem Bevollmächtigten die Daten des abgeschlossenen Wählerverzeichnisses der Gemeinde für den Zweck der Information der
  Stimmberechtigten auf Verlangen frühestens am 31. Tag, spätestens am 26. Tag vor dem Abstimmungstag auszufolgen sind.“
* § 50 Abs 4: „Die Stimmkarte ist so rechtzeitig an die zuständige Gemeindewahlbehörde zu übermitteln, dass sie spätestens bis Schließen des letzten
  Abstimmungslokals in der Gemeinde beim Gemeindeamt einlangt.“
* § 50 Abs 6 Satz 3: „Nach dem im Abs. 4 genannten Zeitpunkt einlangende Stimmkarten gelten als nicht übermittelt.“
* § 54 Abs 1a: „die Stimmkarte zugeklebt und unversehrt ist“, „die eidesstattliche Erklärung auf der Stimmkarte (§ 50 Abs. 3 zweiter Satz) vom
  Stimmberechtigten oder seiner Vertrauensperson unter Angabe ihres Namens abgegeben wurde“ und „die Stimmkarte dem Stimmberechtigten eindeutig
  zugeordnet werden kann.“ „Ergibt die Prüfung einen Mangel, ist die Stimmkarte auszuscheiden.“
* § 54 Abs 2: „Enthält eine Stimmkarte mehr als ein, kein, ein nichtamtliches oder ein – den behördlichen Hinweis „Kuvert nicht zukleben!“
  ausgenommen – beschriftetes Stimmkuvert, ist sie auszuscheiden.“

## Geltungsbeginn

§ 42 gilt in dieser Fassung seit 14. Mai 2014, §§ 43, 50 und 54 seit 1. Jänner 2025 (§ 99 Abs 1). Die Funktionen geben für frühere Stichtage
oder Abstimmungstage `none`. Nach § 99 Abs 2 verwiesen §§ 43 und 44 bis 1. Jänner 2025 auf das frühere Landtagswahlrecht.

## Lesarten (nicht im Wortlaut entschieden)

* **Frühjahr 2020 (COVID-19).** Ob die Sonderregeln zu Fristen vom Frühjahr 2020 auch die Rückwärtsfristen des § 42 Abs 3 berührt haben, ist nicht
  geprüft: Für Abstimmungstage vom 22. März bis 21. Mai 2020 wird aus `nein` ein `offen`.

* **Einsicht (§ 43 Abs 1).** Der 21. Tag nach dem Stichtag ist der erste der zehn Tage, der letzte ist der 30. Tag. Fällt der 30. Tag auf einen
  Samstag, Sonntag oder Feiertag, ist der folgende Werktag `offen`. An einem solchen Tag innerhalb der Frist ist das Ergebnis `offen`, weil keine
  Gelegenheit zur Einsicht geboten sein muss.
* **Rückwärtsfristen (§§ 42, 43 Abs 2).** Wie bei den übrigen Rückwärtsfristen der Gemeindeebene: liegt das Fristende auf einem freien Tag, ist
  zwischen ihm und dem vorangehenden Werktag `offen`.
* **Einlangen der Stimmkarte (§ 50 Abs 4).** Bis zur Schließungszeit des letzten Abstimmungslokals, einschließlich dieser Minute. Der Tag zählt,
  an dem die Stimmkarte beim Gemeindeamt einlangt, nicht die Aufgabe bei der Post.
* **Verlängerte oder verschobene Abstimmung (§ 53 Abs 1).** Jede Wahlbehörde kann die Abstimmungshandlung verlängern oder auf den nächsten Tag
  verschieben. `abstimmung` und `schluss` bei `stimmkarteEingelangtRechtzeitig` sind deshalb der Tag und die Zeit, an denen das letzte
  Abstimmungslokal der Gemeinde tatsächlich schließt. § 53 selbst ist nicht modelliert.
* **Verspätete Karte.** Nach § 50 Abs 6 Satz 3 gilt sie als nicht übermittelt; `stimmkarteEinbezogen` scheidet sie aus.

## Befunde

* **Ausscheiden:** Jeder einzelne Mangel genügt, eine Stimmkarte auszuscheiden (`stimmkarte_mangel_genuegt`).

## Nicht modelliert

* @nicht-modelliert 20000076/p42/abs1: Inhalt der Abstimmungsbroschüre.
* @nicht-modelliert 20000076/p42/abs2: Gelegenheit der Antragsteller zur Begründung und Gestaltung der Broschüre; der Text nennt nur eine angemessene Frist ohne Zahl.
* @nicht-modelliert 20000076/p43/abs1/satz3: Telefonische Auskunft während der Einsichtsfrist.
* @nicht-modelliert 20000076/p43/abs1/satz4: Festsetzung der Einsichtsstunden, an einem Tag auch außerhalb der Arbeitszeit.
* @nicht-modelliert 20000076/p43/abs1/satz5: Überprüfung der Eintragung im Internet, soweit technisch möglich.
* @nicht-modelliert 20000076/p50/abs1: Stimmabgabe mit Stimmkarte im Abstimmungsgebiet oder brieflich (Wahlmöglichkeit).
* @nicht-modelliert 20000076/p50/abs2: Ablauf der persönlichen Stimmabgabe mit Stimmkarte im Abstimmungslokal.
* @nicht-modelliert 20000076/p50/abs3: Ausfüllen, Verschließen und eidesstattliche Erklärung; ob die Erklärung vorliegt, ist in `pruefungAussen` eine Eingabe.
* @nicht-modelliert 20000076/p50/abs5: Vertrauensperson für Menschen mit Behinderungen; als Erklärende zählt sie in `Stimmkarte.erklaerungAbgegeben`.
* @nicht-modelliert 20000076/p50/abs6/satz1: Vermerk und Verwahrung durch den Leiter der Gemeindewahlbehörde.
* @nicht-modelliert 20000076/p50/abs6/satz2: Verwahrung bis zur Übergabe.
* @nicht-modelliert 20000076/p50/abs7: Zuständigkeit für die bis Freitag 12 Uhr eingelangten Karten (Behördenablauf).
* @nicht-modelliert 20000076/p50/abs8: Zuständigkeit für die später eingelangten Karten (Behördenablauf).
* @nicht-modelliert 20000076/p54/abs1: Beginn der Ermittlung nach Schluss der Abstimmung.
* @nicht-modelliert 20000076/p54/abs2/satz1: Öffnen der nicht ausgeschiedenen Stimmkarten.
* @nicht-modelliert 20000076/p54/abs2/satz2: Entnahme der Stimmkuverts.
* @nicht-modelliert 20000076/p54/abs2/satz4: Zählen und Einlegen der Kuverts.
* @nicht-modelliert 20000076/p54/abs2a: Verweis auf die Ermittlung durch die nach § 50 Abs. 8 zuständige Sprengelwahlbehörde.
* @nicht-modelliert 20000076/p54/abs3: Auszählung der Summen.
* @nicht-modelliert 20000076/p54/abs4: Vermerk, wenn die Zahlen nicht übereinstimmen.
* @nicht-modelliert 20000076/p54/abs5: Zusammenrechnung mehrerer Sprengel.
* @nicht-modelliert 20000076/p54/abs6: Niederschrift.
* @nicht-modelliert 20000076/p54/abs7: Weiterleitung der Niederschrift und der Unterlagen.
* @nicht-modelliert 20000076/p54/abs8: Vorläufige Ergebnisse auf Anordnung der Landeswahlbehörde.
* @nicht-modelliert 20000076/p54/abs9: Getrennte Ermittlung bei mehreren Abstimmungen am selben Tag.

Aus § 43 Abs 2 ist nur die Ausfolgung an den Bevollmächtigten modelliert, nicht der Verweis auf das Berichtigungsverfahren.

-/

-- Modultabelle: §§ 42, 43, 50, 54 Vbg LVolksabstG: Abstimmungsbroschüre, Wählerverzeichnis, Stimmkarte per Brief und Ausscheidungsgründe | `stimmkarte_mangel_genuegt`, `vbgvolksabstg_einsicht_grenze`

namespace AustrianLawLean.VbgVolksabstG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Regel argKalender rechtzeitigMitOderOhneVerschiebung)

/-- Abstimmungstag, dessen Rückwärtsfristen ins Frühjahr 2020 reichen: aus `nein` wird `offen` (Lesart im Kopf). -/
def vorbehaltCovid (abstimmung : Datum) (w : Wertung) : Wertung :=
  Wertung.oder w (if Datum.le ⟨2020, 3, 22⟩ abstimmung && Datum.le abstimmung ⟨2020, 5, 21⟩ then .offen else .nein)

/-- § 42 Abs 3 Satz 1: Zustellung der Broschüre an die Stimmberechtigten mindestens zwei Wochen vor dem Abstimmungstag.
    @key 20000076/p42/abs3 -/
def broschuereLandRechtzeitig (abstimmung zustellung : Datum) : Option Wertung :=
  if zustellung.jahr < 2000 then none
  else mitFassung ⟨2014, 5, 14⟩ abstimmung (vorbehaltCovid abstimmung (broschuereRechtzeitig abstimmung zustellung))

/-- § 42 Abs 3 Satz 2: Zusendung der Ausfertigungen an die Gemeinden mindestens drei Wochen vor dem Abstimmungstag.
    @key 20000076/p42/abs3 -/
def broschuereAnGemeindenRechtzeitig (abstimmung zusendung : Datum) : Option Wertung :=
  if zusendung.jahr < 2000 then none
  else mitFassung ⟨2014, 5, 14⟩ abstimmung
    (vorbehaltCovid abstimmung ((Fristfunktion.rueckwaerts.ende argKalender (abstimmung.toTag - 21)).rechtzeitig zusendung.toTag))

/-- § 43 Abs 1 Satz 1 und 2: Einsicht in das Wählerverzeichnis vom 21. Tag nach dem Stichtag an für zehn Tage. An Samstagen, Sonntagen und
    Feiertagen `offen`, weil keine Gelegenheit geboten sein muss.
    @key 20000076/p43/abs1/satz1-2 -/
def einsichtMoeglich (stichtag tag : Datum) : Option Wertung :=
  if tag.jahr < 2000 then none
  else mitFassung ⟨2025, 1, 1⟩ stichtag
    (Wertung.und (Wertung.ofBool (Datum.le (Datum.plusTage stichtag 21) tag))
      (Wertung.und (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage stichtag 30) tag)
        (if Regel.art5.frei argKalender false tag.toTag then .offen else .ja)))

/-- § 43 Abs 2: Ausfolgung der Daten an den Bevollmächtigten frühestens am 31. und spätestens am 26. Tag vor dem Abstimmungstag.
    @key 20000076/p43/abs2 -/
def datenAusfolgungRechtzeitig (abstimmung tag : Datum) : Option Wertung :=
  if tag.jahr < 2000 then none
  else mitFassung ⟨2025, 1, 1⟩ abstimmung
    (Wertung.und (Wertung.ofBool (decide (abstimmung.toTag - 31 ≤ tag.toTag)))
      ((Fristfunktion.rueckwaerts.ende argKalender (abstimmung.toTag - 26)).rechtzeitig tag.toTag))

/-- § 50 Abs 4: Einlangen beim Gemeindeamt bis zum Schließen des letzten Abstimmungslokals der Gemeinde (`abstimmung`: der Tag, an dem es
    schließt, nach § 53 allenfalls ein späterer; `schluss` und `zeit` in Minuten seit Mitternacht).
    @key 20000076/p50/abs4
    @key 20000076/p50/abs6/satz3 -/
def stimmkarteEingelangtRechtzeitig (abstimmung einlangen : Datum) (zeit schluss : Nat) : Option Wertung :=
  if 1440 ≤ zeit ∨ 1440 ≤ schluss then none
  else mitFassung ⟨2025, 1, 1⟩ abstimmung
    (Wertung.ofBool (Datum.lt einlangen abstimmung || (decide (einlangen = abstimmung) && decide (zeit ≤ schluss))))

/-- § 54 Abs 1a und 2: die Merkmale einer brieflich eingelangten Stimmkarte. -/
structure Stimmkarte where
  zugeklebtUnversehrt : Wertung
  erklaerungAbgegeben : Wertung
  zuordenbar : Wertung
  /-- Zahl der Stimmkuverts in der Stimmkarte. -/
  stimmkuverts : Nat
  amtlich : Wertung
  /-- Beschriftet, abgesehen vom behördlichen Hinweis „Kuvert nicht zukleben!“. -/
  beschriftet : Wertung

/-- § 54 Abs 1a: Prüfung vor dem Öffnen.
    @key 20000076/p54/abs1a -/
def pruefungAussen (k : Stimmkarte) : Wertung :=
  Wertung.und k.zugeklebtUnversehrt (Wertung.und k.erklaerungAbgegeben k.zuordenbar)

/-- § 54 Abs 2 Satz 3: genau ein amtliches, unbeschriftetes Stimmkuvert.
    @key 20000076/p54/abs2/satz3 -/
def pruefungKuvert (k : Stimmkarte) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (k.stimmkuverts = 1))) (Wertung.und k.amtlich k.beschriftet.nicht)

/-- §§ 50 Abs 4 und 54: Die Stimmkarte wird in die Ermittlung einbezogen (`ja`) oder ausgeschieden (`nein`). `rechtzeitig` ist das Ergebnis von
    `stimmkarteEingelangtRechtzeitig`. -/
def stimmkarteEinbezogen (abstimmung : Datum) (rechtzeitig : Wertung) (k : Stimmkarte) : Option Wertung :=
  mitFassung ⟨2025, 1, 1⟩ abstimmung (Wertung.und rechtzeitig (Wertung.und (pruefungAussen k) (pruefungKuvert k)))

/-- Eine einwandfreie Stimmkarte. -/
def musterStimmkarte : Stimmkarte := ⟨.ja, .ja, .ja, 1, .ja, .nein⟩

/-- Jeder Mangel führt zum Ausscheiden, auch wenn die übrigen Merkmale offen sind: nicht zugeklebt oder versehrt, ohne Erklärung, nicht
    zuordenbar, nicht genau ein Kuvert, nicht amtlich, beschriftet, verspätet. -/
theorem stimmkarte_mangel_genuegt (r : Wertung) (k : Stimmkarte)
    (h : r = .nein ∨ k.zugeklebtUnversehrt = .nein ∨ k.erklaerungAbgegeben = .nein ∨ k.zuordenbar = .nein ∨ k.stimmkuverts ≠ 1 ∨
      k.amtlich = .nein ∨ k.beschriftet = .ja) :
    stimmkarteEinbezogen ⟨2027, 2, 7⟩ r k = some .nein := by
  obtain ⟨a, b, c, n, d, e⟩ := k
  have hm : mitFassung ⟨2025, 1, 1⟩ (⟨2027, 2, 7⟩ : Datum)
      (Wertung.und r (Wertung.und (pruefungAussen ⟨a, b, c, n, d, e⟩) (pruefungKuvert ⟨a, b, c, n, d, e⟩))) =
      some (Wertung.und r (Wertung.und (pruefungAussen ⟨a, b, c, n, d, e⟩) (pruefungKuvert ⟨a, b, c, n, d, e⟩))) := by
    rfl
  unfold stimmkarteEinbezogen
  rw [hm]
  unfold pruefungAussen pruefungKuvert
  simp only at h ⊢
  by_cases hn : n = 1
  · subst hn
    rcases h with h | h | h | h | h | h | h
    all_goals (try exact absurd rfl h)
    all_goals subst h
    all_goals (repeat' (first | rfl | cases ‹Wertung›))
  · rw [decide_eq_false hn]
    clear h
    repeat' (first | rfl | cases ‹Wertung›)

/-- Beispiel: Die einwandfreie, rechtzeitige Karte wird einbezogen; mit zwei Kuverts nicht; mit offener Unversehrtheit ist es offen. -/
example : stimmkarteEinbezogen ⟨2027, 2, 7⟩ .ja musterStimmkarte = some .ja ∧
    stimmkarteEinbezogen ⟨2027, 2, 7⟩ .ja { musterStimmkarte with stimmkuverts := 2 } = some .nein ∧
    stimmkarteEinbezogen ⟨2027, 2, 7⟩ .ja { musterStimmkarte with stimmkuverts := 0 } = some .nein ∧
    stimmkarteEinbezogen ⟨2027, 2, 7⟩ .ja { musterStimmkarte with zugeklebtUnversehrt := .offen } = some .offen ∧
    stimmkarteEinbezogen ⟨2024, 12, 31⟩ .ja musterStimmkarte = none := by decide

/-- § 50 Abs 4: Schluss um 13.00 Uhr (780): Einlangen um 13.00 Uhr `ja`, um 13.01 Uhr `nein`, am Freitag davor `ja`, am Montag danach `nein`. -/
theorem stimmkarte_einlangen_grenze :
    stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 7⟩ 780 780 = some .ja ∧
      stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 7⟩ 781 780 = some .nein ∧
      stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 5⟩ 1000 780 = some .ja ∧
      stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 8⟩ 0 780 = some .nein ∧
      stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 7⟩ 1440 780 = none ∧
      stimmkarteEingelangtRechtzeitig ⟨2027, 2, 7⟩ ⟨2027, 2, 7⟩ 700 1440 = none := by decide +kernel

/-- Frühjahr 2020: die verspätete Zustellung ist `offen`, die rechtzeitige bleibt `ja`; vor 2000 keine Antwort. -/
theorem broschuere_covid_und_altdaten :
    broschuereLandRechtzeitig ⟨2020, 4, 26⟩ ⟨2020, 4, 24⟩ = some .offen ∧ broschuereLandRechtzeitig ⟨2020, 4, 26⟩ ⟨2020, 4, 1⟩ = some .ja ∧
      broschuereLandRechtzeitig ⟨2027, 5, 9⟩ ⟨1999, 4, 23⟩ = none := by decide +kernel

/-- § 43 Abs 1: Stichtag 1. März 2027: Einsicht ab 22. März (21. Tag) bis 31. März (30. Tag); am 21. März noch nicht, am 1. April nicht mehr. Am
    Samstag 27., Ostersonntag 28. und Ostermontag 29. März `offen`. -/
theorem vbgvolksabstg_einsicht_grenze :
    einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 21⟩ = some .nein ∧ einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
      einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 27⟩ = some .offen ∧ einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = some .offen ∧
      einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some .offen ∧
      einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some .ja ∧ einsichtMoeglich ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nein ∧
      einsichtMoeglich ⟨2024, 3, 1⟩ ⟨2024, 3, 22⟩ = none := by decide +kernel

/-- § 42 Abs 3 und § 43 Abs 2: Abstimmungstag Sonntag 9. Mai 2027: Broschüre an Stimmberechtigte bis 24. April `ja`, am 25. April `offen` (ein
    Sonntag), ab 26. April `nein`; an Gemeinden bis 17. April `ja`, am 18. April `offen`, ab 19. April `nein`; Ausfolgung der Daten vom 8. bis 13. April (26. Tag davor: Dienstag, 13. April). -/
theorem broschuere_und_ausfolgung_grenze :
    broschuereLandRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 24⟩ = some .ja ∧ broschuereLandRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 25⟩ = some .offen ∧
      broschuereLandRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 26⟩ = some .nein ∧
      broschuereAnGemeindenRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 17⟩ = some .ja ∧
      broschuereAnGemeindenRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 18⟩ = some .offen ∧
      broschuereAnGemeindenRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 19⟩ = some .nein ∧
      datenAusfolgungRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 7⟩ = some .nein ∧
      datenAusfolgungRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 8⟩ = some .ja ∧
      datenAusfolgungRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 13⟩ = some .ja ∧
      datenAusfolgungRechtzeitig ⟨2027, 5, 9⟩ ⟨2027, 4, 14⟩ = some .nein := by decide +kernel

end AustrianLawLean.VbgVolksabstG
