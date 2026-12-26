import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fachhochschulgesetz: Hochschullehrgänge (§ 9 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer `10009895`), gelesen am 26. Dezember 2026: § 9 (`NOR40261606`, gilt seit 1. Juli 2024), § 27 (`NOR40278449`).
Am 31. Dezember 2020 (`NOR40129970`) hieß das Instrument Lehrgang zur Weiterbildung; er kannte weder außerordentliche Bachelor- und
Masterstudien noch deren Zulassungsregeln.

* **§ 9 Abs 2 FHG:** „Der Arbeitsaufwand für außerordentliche Bachelorstudien hat 180 ECTS-Anrechnungspunkte und für außerordentliche
  Masterstudien 120 ECTS-Anrechnungspunkte zu betragen. Der Arbeitsaufwand für ein außerordentliches Masterstudium kann in Ausnahmefällen
  weniger ECTS-Anrechnungspunkte betragen, wenn dieses in Umfang und Anforderungen mit mehreren fachlich in Frage kommenden ausländischen
  Masterstudien vergleichbar ist.“
* **§ 9 Abs 6 Z 2 FHG:** „zu einem Hochschullehrgang, in dem der akademische Grad „Bachelor Professional“ verliehen werden soll, ist eine
  einschlägige formale berufliche Qualifikation oder eine mehrjährige einschlägige Berufserfahrung.“
* **§ 9 Abs 7 FHG:** „Voraussetzung für die Zulassung zu einem Hochschullehrgang mit Masterabschluss ist ein abgeschlossener facheinschlägiger
  Fachhochschul-Bachelorstudiengang, der Abschluss eines anderen fachlich in Frage kommenden Studiums mindestens desselben hochschulischen
  Bildungsniveaus an einer anerkannten inländischen oder ausländischen postsekundären Bildungseinrichtung oder ein im Curriculum des
  Hochschullehrganges definiertes Studium mit mindestens 180 ECTS-Anrechnungspunkten und eine mehrjährige einschlägige Berufserfahrung.“
* **§ 9 Abs 7a FHG:** „Abweichend von Abs. 7 kann für Hochschullehrgänge, in denen der akademische Grad „Master of Business
  Administration“ gemäß Abs. 8 Z 3 oder „Executive Master of Business Administration“ gemäß Abs. 8 Z 4 verliehen wird, im Curriculum auch
  eine mehrjährige einschlägige Berufserfahrung als Zugangsvoraussetzung festgelegt werden, sofern Zugangsbedingungen, Umfang und
  Anforderungen mit Zugangsbedingungen, Umfang und Anforderungen mehrerer fachlich in Frage kommender ausländischer Masterstudien
  nachweislich vergleichbar sind.“
* **§ 9 Abs 9 FHG:** „Wenn Abs. 8 nicht zur Anwendung kommt, darf die Bezeichnung „Akademische …“ bzw. „Akademischer …“ mit einem die
  Inhalte des jeweiligen Hochschullehrganges charakterisierenden Zusatz festgelegt werden, die den Absolventinnen und Absolventen jener
  Hochschullehrgänge zu verleihen ist, die mindestens 60 ECTS-Anrechnungspunkte umfassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die modellierte Fassung gilt seit 1. Juli 2024. Davor `none`. Für Teilnehmende früherer Lehrgänge gilt nach § 27 Abs 19 und 20 FHG die
Vorfassung weiter (aufgenommen bis 30. September 2023 bzw. 30. September 2024): Die Funktionen sagen nur, was für eine Zulassung nach
der geltenden Fassung gilt.

## Lesart

* **Wozu die Berufserfahrung gehört (`zulassungMaster`):** Nach dem Satzbau kann „und eine mehrjährige einschlägige Berufserfahrung“ zu allen
  drei Studienabschlüssen gehören oder nur zum dritten (dem im Curriculum definierten Studium). Für die ersten beiden ohne Erfahrung ist das
  Ergebnis deshalb `offen`; beim dritten ist sie jedenfalls verlangt.
  **Materialien:** Die Erläuterungen zur Stammfassung dieses Satzes (ErläutRV 945 BlgNR XXVII. GP, 16, zu § 9 FHG, BGBl. I Nr. 177/2021)
  sprechen für das Erste: ‚Zulassungsvoraussetzung für ein außerordentliches Masterstudium ist grundsätzlich der Abschluss eines
  Bachelorstudiums … sowie eine mehrjährige einschlägige Berufserfahrung.‘ Die Erläuterungen zur Novelle 2024 (ErläutRV 2504 BlgNR
  XXVII. GP, 24) sagen zu dieser Frage nichts. Materialien sind nur ein Auslegungsbehelf; das Modell bleibt deshalb bei `offen`.
* **„mehrjährig“** ist unbestimmt und eine Eingabe (Wertung).

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "FHG §9"` bei VwGH und VfGH: 0 Treffer.

## Befunde

* **Der Master-Zugang ist nach dem Wortlaut bei der Berufserfahrung mehrdeutig (`bachelor_ohne_erfahrung_offen`);** die Materialien
  sprechen dafür, dass sie immer verlangt ist (siehe Lesart).
* **„Akademische(r)“ braucht 60 ECTS und darf nicht neben einem Grad nach Abs 8 stehen (`bezeichnung_grenze`).**

## Nicht modelliert

* Qualitätssicherung (Abs 1), gemeinsame Studienprogramme und Kooperationsverträge (Abs 3, 4 Satz 1, 3 und 4), der Beitrag (Abs 5,
  ‚unter Berücksichtigung‘ der Kosten ohne Zahl), Ergänzungsprüfungen, die Wortlaute der Grade (Abs 8, Katalog), die Urkunden (Abs 10).

* @nicht-modelliert p9/abs1: Berechtigung und Qualitätssicherung ohne Maß.
* @nicht-modelliert p9/abs3: Gemeinsame Studienprogramme, ‚können‘.
* @nicht-modelliert p9/abs5: Beitrag unter Berücksichtigung der Kosten, keine Zahl.
* @nicht-modelliert p9/abs8: Wortlaute der Grade; die Vergleichbarkeitsbedingung für MBA, EMBA und LL.M. (Z 3 bis 5) ist nicht modelliert.
* @nicht-modelliert p9/abs4: Zusammenarbeit mit außerhochschulischen Einrichtungen und Verträge, ohne eigene Rechnung.
* @nicht-modelliert p9/abs10: Übersetzung der Urkunden, Formvorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 FHG: Hochschullehrgänge (180 und 120 ECTS, Zulassung, Akademische Bezeichnung ab 60 ECTS) | `ects_grenze`, `bachelor_ohne_erfahrung_offen`, `bezeichnung_grenze`

namespace AustrianLawLean.FHG.Hochschullehrgang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 9 in der geltenden Fassung seit 1. Juli 2024. -/
def abJuli2024 : Datum := ⟨2024, 7, 1⟩

/-- Außerordentliches Studium. -/
inductive Art where
  | bachelor
  | master
  deriving DecidableEq, Repr

/-- § 9 Abs 2 FHG: Passt der Arbeitsaufwand in ECTS? Bachelor genau 180, Master genau 120, weniger nur in Ausnahmefällen (`ausnahmefall`) und bei
    Vergleichbarkeit mit ausländischen Studien (`vergleichbar`), beides Wertungen. `mbaNach7a`: Zulassung nach Abs 7a, für die die Ausnahme
    nicht gilt. `none` vor 1. Juli 2024.

    @key p9/abs2/satz2-3 -/
def ects (a : Art) (punkte : Nat) (ausnahmefall vergleichbar : Wertung) (mbaNach7a : Bool) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2024 then none
  else some <| match a with
    | .bachelor => if punkte == 180 then .ja else .nein
    | .master =>
      if punkte == 120 then .ja
      else if decide (120 < punkte) || mbaNach7a then .nein
      else ausnahmefall.und vergleichbar

/-- Die Zahlen beidseitig. -/
theorem ects_grenze :
    ects .bachelor 180 .nein .nein false ⟨2026, 1, 1⟩ = some .ja ∧ ects .bachelor 179 .ja .ja false ⟨2026, 1, 1⟩ = some .nein ∧
    ects .bachelor 181 .ja .ja false ⟨2026, 1, 1⟩ = some .nein ∧ ects .master 120 .nein .nein false ⟨2026, 1, 1⟩ = some .ja ∧
    ects .master 119 .ja .ja false ⟨2026, 1, 1⟩ = some .ja ∧ ects .master 119 .nein .ja false ⟨2026, 1, 1⟩ = some .nein ∧
    ects .master 119 .ja .ja true ⟨2026, 1, 1⟩ = some .nein ∧ ects .master 121 .ja .ja false ⟨2026, 1, 1⟩ = some .nein ∧
    ects .master 90 .ja .offen false ⟨2026, 1, 1⟩ = some .offen ∧ ects .bachelor 180 .ja .ja false ⟨2024, 6, 30⟩ = none := by decide

/-- § 9 Abs 6 Z 2 FHG: Zulassung zum Lehrgang mit „Bachelor Professional“: formale berufliche Qualifikation oder mehrjährige Erfahrung.
    Weitere Voraussetzungen und Ergänzungsprüfungen des Curriculums (Satz 2) sind nicht enthalten.

    @key p9/abs6/z2 -/
def zulassungBachelorProfessional (qualifikation erfahrung : Wertung) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2024 then none else some (qualifikation.oder erfahrung)

/-- § 9 Abs 6 Z 1 FHG: Zulassung zum Lehrgang mit Bachelorabschluss: Voraussetzungen des Curriculums und mehrjährige Berufserfahrung.

    @key p9/abs6/z1 -/
def zulassungBachelor (curriculum erfahrung : Wertung) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2024 then none else some (curriculum.und erfahrung)

example : zulassungBachelorProfessional .ja .nein ⟨2026, 1, 1⟩ = some .ja ∧ zulassungBachelorProfessional .nein .ja ⟨2026, 1, 1⟩ = some .ja ∧
    zulassungBachelorProfessional .nein .nein ⟨2026, 1, 1⟩ = some .nein ∧ zulassungBachelor .ja .nein ⟨2026, 1, 1⟩ = some .nein ∧
    zulassungBachelor .ja .ja ⟨2026, 1, 1⟩ = some .ja ∧ zulassungBachelor .ja .offen ⟨2026, 1, 1⟩ = some .offen := by decide

/-- Der Studienabschluss, mit dem jemand zum Master-Lehrgang kommt. -/
inductive Abschluss where
  | fhBachelorFacheinschlaegig
  | anderesStudium
  | curriculumStudium (punkte : Nat)
  | keiner
  deriving DecidableEq, Repr

/-- § 27 Abs 20 FHG: Zulassungen nach der früheren Fassung des § 9 Abs 7 letzter Satz waren bis längstens 30. September 2024 möglich. -/
def altZulassungBis : Datum := ⟨2024, 9, 30⟩

/-- § 9 Abs 7 FHG: Zulassung zum Lehrgang mit Masterabschluss (ohne die weiteren Voraussetzungen des Curriculums). Ob die Berufserfahrung
    auch die ersten beiden Wege verlangt, ist eine offene **Lesart**. Ohne Studienabschluss ist das Ergebnis `nein`, außer der Lehrgang
    verleiht MBA oder EMBA (`mba`: Abs 7a, `mbaNurErfahrung`) und die Berufserfahrung fehlt nicht schon, oder der Stichtag liegt noch in der
    Übergangszeit des § 27 Abs 20: dann `offen`. Fehlt außerhalb der Übergangszeit beides, Studium und Erfahrung, ist es `nein`.

    @key p9/abs7/satz1 @key p27/abs20 -/
def zulassungMaster (a : Abschluss) (mba : Bool) (erfahrung : Wertung) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2024 then none
  else some <| match a with
    | .keiner => if stichtag.le altZulassungBis || (mba && erfahrung != .nein) then .offen else .nein
    | .curriculumStudium p =>
      if decide (p < 180) then (if stichtag.le altZulassungBis || (mba && erfahrung != .nein) then .offen else .nein) else erfahrung
    | .fhBachelorFacheinschlaegig | .anderesStudium =>
      match erfahrung with
      | .ja => .ja
      | _ => .offen

/-- Ohne Erfahrung bleibt der Bachelor-Weg offen, der Curriculum-Weg ist ausgeschlossen. -/
theorem bachelor_ohne_erfahrung_offen :
    zulassungMaster .fhBachelorFacheinschlaegig false .nein ⟨2026, 1, 1⟩ = some .offen ∧
    zulassungMaster .anderesStudium false .nein ⟨2026, 1, 1⟩ = some .offen ∧
    zulassungMaster (.curriculumStudium 180) false .nein ⟨2026, 1, 1⟩ = some .nein ∧
    zulassungMaster (.curriculumStudium 180) false .ja ⟨2026, 1, 1⟩ = some .ja ∧
    zulassungMaster (.curriculumStudium 179) false .ja ⟨2026, 1, 1⟩ = some .nein ∧
    zulassungMaster .fhBachelorFacheinschlaegig false .ja ⟨2026, 1, 1⟩ = some .ja ∧
    zulassungMaster .keiner false .ja ⟨2026, 1, 1⟩ = some .nein ∧
    zulassungMaster .keiner true .ja ⟨2026, 1, 1⟩ = some .offen ∧
    zulassungMaster .keiner true .nein ⟨2026, 1, 1⟩ = some .nein ∧
    zulassungMaster (.curriculumStudium 179) true .nein ⟨2026, 1, 1⟩ = some .nein ∧
    zulassungMaster .keiner false .ja ⟨2024, 9, 30⟩ = some .offen ∧
    zulassungMaster .keiner false .ja ⟨2024, 10, 1⟩ = some .nein := by decide

/-- § 9 Abs 7a FHG: Reicht für einen MBA- oder EMBA-Lehrgang die Berufserfahrung allein, ohne Studium? Nur wenn das Curriculum das vorsieht und
    die Vergleichbarkeit nachgewiesen ist; sonst bleibt es bei Abs 7 (`nein`).

    @key p9/abs7a/satz1 -/
def mbaNurErfahrung (curriculumSiehtVor vergleichbar : Bool) (erfahrung : Wertung) (stichtag : Datum) : Option Wertung :=
  if stichtag.lt abJuli2024 then none
  else some <| if curriculumSiehtVor && vergleichbar then erfahrung else .nein

example : mbaNurErfahrung true true .ja ⟨2026, 1, 1⟩ = some .ja ∧ mbaNurErfahrung true true .nein ⟨2026, 1, 1⟩ = some .nein ∧
    mbaNurErfahrung false true .ja ⟨2026, 1, 1⟩ = some .nein ∧ mbaNurErfahrung true false .ja ⟨2026, 1, 1⟩ = some .nein := by decide

/-- § 9 Abs 9 FHG: Darf „Akademische …“ bzw. „Akademischer …“ verliehen werden? Nur ohne Grad nach Abs 8 und ab 60 ECTS.

    @key p9/abs9 -/
def akademischeBezeichnung (abs8Anwendbar : Bool) (punkte : Nat) (stichtag : Datum) : Option Bool :=
  if stichtag.lt abJuli2024 then none else some (!abs8Anwendbar && decide (60 ≤ punkte))

/-- Die Grenze bei 60 und der Vorrang des Grades. -/
theorem bezeichnung_grenze :
    akademischeBezeichnung false 60 ⟨2026, 1, 1⟩ = some true ∧ akademischeBezeichnung false 59 ⟨2026, 1, 1⟩ = some false ∧
    akademischeBezeichnung true 90 ⟨2026, 1, 1⟩ = some false ∧ akademischeBezeichnung false 90 ⟨2024, 6, 30⟩ = none := by decide

end AustrianLawLean.FHG.Hochschullehrgang
