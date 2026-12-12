import AustrianLawLean.EuWO.Wahlrecht
import AustrianLawLean.EuWO.Wahlvorschlag
import AustrianLawLean.EuWO.Mandatsverteilung

/-!
# Fall: Die Europawahl 2029 (fiktiver Fall)

## Sachverhalt

Die Bundesregierung schreibt die Wahl der Mitglieder des Europäischen Parlaments aus; Stichtag ist Dienstag,
20. März 2029, Wahltag Sonntag, 10. Juni 2029. In Österreich sind 20 Mitglieder zu wählen (Annahme des Falls).
Alle Personen und Listen sind erfunden.

* **Wahlrecht:** Person A ist Staatsangehörige eines anderen Mitgliedstaats, hat ihren Hauptwohnsitz in Wien und
  erfüllt die Voraussetzungen des § 5 EuWEG; sie ist am 2. April 1990 geboren. Person B, Österreicher mit
  Hauptwohnsitz in Graz, wird am 11. Juni 2029 sechzehn, Person C am 10. Juni 2029.
* **Wahlvorschläge:** Liste 1 legt ihren Wahlvorschlag am Freitag, 27. April 2029 (44. Tag vor dem Wahltag) um 16:45
  Uhr mit 2 600 Unterstützungserklärungen vor und erlegt den Kostenbeitrag. Liste 2 legt am selben Tag um 10 Uhr einen
  Vorschlag mit 2 599 Unterstützungserklärungen und den Unterschriften von zwei Abgeordneten zum Nationalrat vor,
  ebenfalls mit Kostenbeitrag. Liste 3 kommt mit 3 000 Erklärungen und Kostenbeitrag erst am Samstag, 28. April 2029.
* **Ergebnis:** Sieben Listen erhalten (in Hundert Stimmen) 2 536, 2 452, 2 322, 1 108, 1 014, 295 und 270. Auf der
  Parteiliste der vierten (110 800 Stimmen) haben die Bewerber auf den Plätzen 1 bis 5 der Reihe nach 3 000, 6 000,
  400, 5 540 und 200 Vorzugsstimmen.
* **Anfechtung:** Die Bundeswahlbehörde verlautbart das Ergebnis am Mittwoch, 27. Juni 2029. Der Vertreter der Liste 2
  ficht die Wahl an; seine Anfechtung langt am Mittwoch, 4. Juli 2029 beim VfGH ein. Der Vertreter der sechsten Liste
  schickt seine Anfechtung am 4. Juli ab, sie langt am Donnerstag, 5. Juli ein.

## Was der Fall zeigt

* **Wahlrecht (`person_a_waehlt`, `personen_b_c`):** Person A darf wählen und ist wählbar, obwohl sie bei einer
  Nationalratswahl nicht wahlberechtigt wäre; als Bewerberin müsste sie zudem bis zum 44. Tag vor der Wahl, 17 Uhr,
  die förmliche Erklärung nach § 31 Abs 3 EuWO abgeben (nicht modelliert). Person C darf am 10. Juni wählen, Person B,
  einen Tag jünger, nicht.
* **Wahlvorschläge (`liste_1`, `liste_2`, `liste_3`):** Liste 1 ist rechtzeitig und ausreichend unterstützt. Liste 2
  ist zurückzuweisen: Die zwei Abgeordneten und die 2 599 Erklärungen werden nicht zusammengezählt, und eine Nachfrist
  kennt § 34 Abs 3 nicht. Liste 3 hat die Frist versäumt.
* **Mandate (`mandate_2029`):** 6, 5, 5, 2 und 2 Mandate; die beiden Listen unter 4 % erhalten keines.
* **Vorzugsstimmen (`vorzugsstimmen_liste_4`):** 5 % von 110 800 sind 5 540. Die Bewerber auf den Plätzen 2 und 4
  erreichen die Schwelle und erhalten die zwei Mandate der Liste, die Listenerste nicht. Mit 5 539 Vorzugsstimmen
  ginge das zweite Mandat an die Listenerste.
* **Anfechtung (`anfechtungen`):** Die Anfechtung der Liste 2 ist rechtzeitig, aber der Vertreter ist nicht
  legitimiert, weil der Vorschlag zu Recht nicht veröffentlicht wurde (VfGH WI4/2024). Die Anfechtung der sechsten
  Liste ist verspätet: Die Woche endete am 4. Juli, und der Postlauf zählt mit (§ 84 Abs 2; zum Fristende VfGH
  WI-8/04; dass das Einlangen zählt, ist eine Lesart, siehe `EuWO.Wahlvorschlag.anfechtungRechtzeitig`).

## Verwendete Normen

Art 23a B-VG; §§ 2, 10, 29, 30, 31, 34, 77, 80, 84 EuWO; §§ 2, 5 EuWEG; § 21 NRWO zum Vergleich. Siehe die Köpfe von
`EuWO.Wahlrecht`, `EuWO.Wahlvorschlag` und `EuWO.Mandatsverteilung`.

## Nicht modelliert

* Ob die Personen tatsächlich in der Europa-Wählerevidenz eingetragen sind, Wählerverzeichnis und Wahlkarten.
* Die Zahl der zu wählenden Mitglieder (20) ist eine Annahme des Falls; sie steht nicht in der EuWO.
* Der Inhalt der Anfechtungen und die Entscheidung des VfGH in der Sache.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Europawahl

open AustrianLawLean.Grundlagen
open EuWO.Wahlrecht EuWO.Wahlvorschlag EuWO.Mandatsverteilung NRWO.Mandatsverteilung

/-- Tage vor dem Wahltag 10. Juni 2029 (Tageszahlen nach `AVG.Fristen.tagNr`). -/
def tageVor (m t : Nat) : Nat := AVG.Fristen.tagNr 2029 6 10 - AVG.Fristen.tagNr 2029 m t

/-- Ausgewiesen (Kalender): Der 27. April 2029 ist der 44. Tag vor dem Wahltag, der 28. April der 43.; der
    Stichtag 20. März 2029 liegt 82 Tage davor und ist damit zulässig (§ 2 Abs 2; Ausschreibung hier am selben
    Tag angenommen). -/
theorem termine :
    tageVor 4 27 = 44 ∧ tageVor 4 28 = 43 ∧ tageVor 3 20 = 82 ∧
    stichtagZulaessig (AVG.Fristen.tagNr 2029 3 20) (AVG.Fristen.tagNr 2029 3 20)
      (AVG.Fristen.tagNr 2029 6 10) = true := by
  decide

/-- Person A wählt und ist wählbar (§ 29 EuWO; die förmliche Erklärung als Bewerberin nach § 31 Abs 3 ist nicht
    geprüft); bei einer Nationalratswahl wäre sie nicht wahlberechtigt. -/
theorem person_a_waehlt :
    wahlberechtigt unionsbuergerin stichtag2029 wahltag2029 = true ∧
    waehlbar unionsbuergerin stichtag2029 wahltag2029 = true ∧
    NRWO.Wahlrecht.wahlberechtigt ⟨false, 39, false⟩ = false :=
  unionsbuerger_europawahl_nicht_nationalrat

/-- Person C (16. Geburtstag am Wahltag) wählt, Person B (einen Tag später) nicht. -/
theorem personen_b_c :
    wahlberechtigt (inlaenderin ⟨2013, 6, 10⟩) stichtag2029 wahltag2029 = true ∧
    wahlberechtigt (inlaenderin ⟨2013, 6, 11⟩) stichtag2029 wahltag2029 = false :=
  wahlalter_grenze

/-- Liste 1: am 44. Tag um 16:45 mit 2 600 Erklärungen und Kostenbeitrag. -/
theorem liste_1 :
    pruefen { musterVorschlag with tageVorWahltag := tageVor 4 27, minute := 16 * 60 + 45 } =
      .entspricht := by
  decide

/-- Liste 2: zwei Abgeordnete und 2 599 Erklärungen genügen nicht; zurückzuweisen. -/
theorem liste_2 :
    pruefen { musterVorschlag with
      tageVorWahltag := tageVor 4 27, minute := 10 * 60, unterstuetzung := ⟨2, 0, 2599⟩ } =
      .zurueckweisenUnterstuetzung := by
  decide

/-- Liste 3: am 43. Tag vor dem Wahltag; die Frist ist versäumt. -/
theorem liste_3 :
    pruefen { musterVorschlag with
      tageVorWahltag := tageVor 4 28, minute := 9 * 60, unterstuetzung := ⟨0, 0, 3000⟩ } =
      .fristVersaeumt := by
  decide

/-- Die 20 Mandate: 6, 5, 5, 2, 2, 0, 0 (`EuWO.Mandatsverteilung.beispiel_sieben`); fünf Listen überwinden die
    Sperrklausel, das ehrliche Ergebnis `mandate` ist also nicht `none`. -/
theorem mandate_2029 : dhondtListe 7 20 (teilnehmend 7 siebenParteien) = [6, 5, 5, 2, 2, 0, 0] ∧
    (mandate 7 20 siebenParteien).isSome = true :=
  ⟨beispiel_sieben.1, by decide⟩

/-- Vorzugsstimmen der vierten Liste (110 800 Stimmen, zwei Mandate): gewählt sind die Bewerber auf den Plätzen 2
    und 4 (Indizes 1 und 3); mit 5 539 statt 5 540 Vorzugsstimmen auf Platz 4 die Plätze 1 und 2. -/
theorem vorzugsstimmen_liste_4 :
    gewaehlte 110800 2 [3000, 6000, 400, 5540, 200] = [1, 3] ∧
    gewaehlte 110800 2 [3000, 6000, 400, 5539, 200] = [0, 1] := by
  decide

/-- Anfechtungen: Liste 2 rechtzeitig, aber nicht legitimiert; die sechste Liste verspätet, obwohl ihr Vertreter
    als Vertreter eines veröffentlichten Vorschlags voll legitimiert wäre (`legitimation true` gilt für jeden
    Vorschlag, hier am Muster gezeigt). -/
theorem anfechtungen :
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 4) = true ∧
    legitimation false { musterVorschlag with unterstuetzung := ⟨2, 0, 2599⟩ } = .keine ∧
    legitimation true musterVorschlag = .voll ∧
    anfechtungRechtzeitig (AVG.Fristen.tagNr 2029 6 27) (AVG.Fristen.tagNr 2029 7 5) = false := by
  decide

end AustrianLawLean.Faelle.Europawahl
