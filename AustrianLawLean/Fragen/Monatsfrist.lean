import AustrianLawLean.BAO.Beschwerde

/-!
# Fragen: Monatsfrist und Jahresfrist

Beispielfragen zur Rechnung mit Monats- und Jahresfristen (§ 32 Abs 2 AVG, § 108 Abs 2 BAO) und zu den
allgemeinen Sätzen über diese Rechnung in `Grundlagen/Datum.lean` und `BAO/Beschwerde.lean`. „Rechnerisch“
heißt: vor der Verschiebung, wenn das Ende auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder
24. Dezember fällt (§ 33 Abs 2 AVG, § 108 Abs 3 BAO); nach der Verschiebung kann eine Frist länger sein
(`frage_verschoben_laenger`). Die Antworten gelten im Modell (siehe Dateikopf der Module), für Daten ab dem Jahr 2000.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Monatsfrist

/-! ## Monatsfrist und Jahresfrist -/

open Grundlagen.Datum in
/-- **Frage:** Mir wird ein Bescheid am Dienstag, 31. Jänner 2023, zugestellt, die Frist beträgt einen Monat.
    Endet sie rechnerisch schon am Dienstag, 28. Februar 2023, also nach 28 Tagen?
    **Antwort:** Ja. Die Frist endet an dem Tag des letzten Monats, der durch seine Zahl dem Tag des Beginns
    entspricht; einen 31. Februar gibt es nicht, und dann endet sie „mit Ablauf des letzten Tages dieses
    Monats“ (§ 32 Abs 2 AVG, inhaltlich gleich § 108 Abs 2 BAO). Rechnerisch ist eine Monatsfrist nie kürzer als
    28 und nie länger als 31 Tage (`monatsfrist_laenge`). -/
theorem frage_31_jaenner :
    plusMonate ⟨2023, 1, 31⟩ 1 = ⟨2023, 2, 28⟩ ∧
    toTag (plusMonate ⟨2023, 1, 31⟩ 1) = toTag ⟨2023, 1, 31⟩ + 28 := by
  decide

open Grundlagen.Datum in
/-- **Frage:** Kann eine Frist von einem Monat rechnerisch je kürzer als vier Wochen oder länger als 31 Tage
    sein, gleich an welchem Tag (ab dem Jahr 2000) sie beginnt?
    **Antwort:** Nein. Für jedes gültige Datum ab 2000 liegt das rechnerische Ende mindestens 28 und höchstens
    31 Tage nach dem Beginn; beide Grenzen kommen vor (`monatsfrist_grenzen`: 31. Jänner 2023 und 16. Jänner
    2026). Das gilt für das rechnerische Ende; nach der Verschiebung über freie Tage kann es länger dauern
    (`frage_verschoben_laenger`). -/
theorem frage_monat_28_bis_31 (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    toTag d + 28 ≤ toTag (plusMonate d 1) ∧ toTag (plusMonate d 1) ≤ toTag d + 31 :=
  monatsfrist_laenge d hd h2000

open AVG.Fristen BAO.Beschwerde in
/-- **Frage:** Am selben Tag werden mir ein Steuerbescheid (Beschwerdefrist ein Monat, § 245 Abs 1 BAO) und der
    Bescheid einer anderen Verwaltungsbehörde (Beschwerdefrist vier Wochen, § 7 Abs 4 VwGVG) zugestellt. Kann
    die Frist gegen den Steuerbescheid früher enden als die gegen den anderen Bescheid?
    **Antwort:** Nein, an keinem Zustelltag: Ein Monat hat mindestens 28 Tage, und das Verschieben über Samstage,
    Sonntage, gesetzliche Feiertage, den Karfreitag und den 24. Dezember ändert die Reihenfolge nicht
    (`bao_frist_nie_kuerzer_als_vwgvg`). Eine Hemmung der BAO-Frist (Antrag auf Mitteilung der Begründung oder
    auf Fristverlängerung, § 245 Abs 2 und 3 BAO) verlängert sie nur (`hemmung_nie_verkuerzt`). Annahmen: die
    Frist nach dem VwGVG ohne Verlängerung, beide Fristen mit demselben Kalender der freien Tage. Bei Zustellung
    am 31. Jänner 2023 enden beide rechnerisch am selben Tag (`monat_vier_wochen_grenze`). -/
theorem frage_bao_nie_kuerzer (k : Kalender) (zustellung : Tag) (h : Option Hemmung) :
    VwGVG.Beschwerde.beschwerdefristEnde k .bescheid zustellung ≤ monatsfristEnde k zustellung h :=
  Nat.le_trans (bao_frist_nie_kuerzer_als_vwgvg k zustellung) (hemmung_nie_verkuerzt k zustellung h)

open AVG.Fristen BAO.Beschwerde in
/-- **Frage:** Mir wird ein Steuerbescheid am Mittwoch, 25. November 2026, zugestellt. Habe ich für die Beschwerde
    (ein Monat) mehr als 31 Tage Zeit?
    **Antwort:** Ja, hier 33 Tage. Rechnerisch endet die Frist am Freitag, 25. Dezember 2026; das ist ein
    gesetzlicher Feiertag, danach folgen Samstag und Sonntag, also ist Montag, 28. Dezember 2026 der letzte Tag
    (§ 108 Abs 3 BAO). Die Grenze von 31 Tagen (`Grundlagen.Datum.monatsfrist_laenge`) gilt nur für das
    rechnerische Ende. -/
theorem frage_verschoben_laenger :
    monatsfristEnde kalender2026 (tagNr 2026 11 25) = tagNr 2026 12 28 ∧
    tagNr 2026 12 28 = tagNr 2026 11 25 + 33 := by
  decide

open Grundlagen.Datum in
/-- **Frage:** Eine Frist von einem Jahr beginnt am Donnerstag, 29. Februar 2024. Endet sie rechnerisch am
    Freitag, 28. Februar 2025, nach nur 365 Tagen?
    **Antwort:** Ja. 2025 hat keinen 29. Februar, die Frist endet mit Ablauf des letzten Tages dieses Monats
    (§ 32 Abs 2 AVG). Rechnerisch ist eine Jahresfrist im Modell immer 365 oder 366 Tage lang
    (`jahresfrist_laenge`); vom 1. März 2023 zum 1. März 2024 sind es 366 (`jahresfrist_grenzen`). Fällt das Ende
    auf einen freien Tag, verschiebt es sich (§ 33 Abs 2 AVG). -/
theorem frage_29_februar :
    plusJahre ⟨2024, 2, 29⟩ 1 = ⟨2025, 2, 28⟩ ∧
    toTag (plusJahre ⟨2024, 2, 29⟩ 1) = toTag ⟨2024, 2, 29⟩ + 365 := by
  decide

/-! ## Fristen von mehreren Monaten -/

open Grundlagen.Datum in
/-- **Frage:** Kann eine Frist von zwei Monaten rechnerisch kürzer als 59 oder länger als 62 Tage sein, gleich an welchem
    Tag (ab dem Jahr 2000) sie beginnt?
    **Antwort:** Nein. Für jedes gültige Datum ab 2000 liegt das rechnerische Ende von zwei Monaten mindestens 59 und
    höchstens 62 Tage nach dem Beginn (`monate_laenge`); acht Wochen (56 Tage) sind also immer kürzer. Beide Grenzen
    kommen vor: vom 31. Jänner 2026 bis 31. März 2026 sind es 59 Tage (die Frist endet am Tag gleicher Zahl, § 32 Abs 2
    AVG, § 108 Abs 2 BAO, und umfasst den kurzen Februar), vom 1. Juli 2027 bis 1. September 2027 sind es 62 (Juli und
    August).
    Gemeint ist das rechnerische Ende, vor der Verschiebung über freie Tage. -/
theorem frage_zwei_monate (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (toTag d + 59 ≤ toTag (plusMonate d 2) ∧ toTag (plusMonate d 2) ≤ toTag d + 62) ∧
    toTag (plusMonate ⟨2026, 1, 31⟩ 2) = toTag ⟨2026, 1, 31⟩ + 59 ∧
    toTag (plusMonate ⟨2027, 7, 1⟩ 2) = toTag ⟨2027, 7, 1⟩ + 62 :=
  ⟨monate_laenge d 2 hd h2000, by decide, by decide⟩

open Grundlagen.Datum in
/-- **Frage:** Ist eine Frist von sechs Monaten rechnerisch immer mindestens 26 Wochen (182 Tage) lang?
    **Antwort:** Nein. Beginnt sie am 31. Jänner 2026, endet sie am 31. Juli 2026, nach 181 Tagen, einen Tag vor Ablauf
    von 26 Wochen. Allgemein ist eine Frist von sechs Monaten rechnerisch 181 bis 184 Tage lang (`monate_laenge`, für
    gültige Daten ab 2000); 184 Tage sind es etwa vom 1. März 2027 bis 1. September 2027. -/
theorem frage_sechs_monate (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (toTag d + 181 ≤ toTag (plusMonate d 6) ∧ toTag (plusMonate d 6) ≤ toTag d + 184) ∧
    plusMonate ⟨2026, 1, 31⟩ 6 = ⟨2026, 7, 31⟩ ∧ toTag (plusMonate ⟨2026, 1, 31⟩ 6) = toTag ⟨2026, 1, 31⟩ + 181 ∧
    toTag (plusMonate ⟨2027, 3, 1⟩ 6) = toTag ⟨2027, 3, 1⟩ + 184 :=
  ⟨monate_laenge d 6 hd h2000, by decide, by decide, by decide⟩

/-! ## Fristen von mehreren Jahren -/

open Grundlagen.Datum in
/-- **Frage:** Ist eine Frist von drei Jahren rechnerisch immer 1095 oder 1096 Tage lang, gleich an welchem Tag (ab dem Jahr
    2000) sie beginnt?
    **Antwort:** Ja. Drei aufeinanderfolgende Jahre umfassen höchstens einen 29. Februar, und das rechnerische Ende von drei
    Jahren (am Tag gleicher Zahl, sonst am letzten Tag des Monats, § 32 Abs 2 AVG, § 108 Abs 2 BAO) liegt für jedes gültige
    Datum ab 2000 mindestens 1095 und höchstens 1096 Tage nach dem Beginn (`monate_laenge_scharf`, `monate_scharf_jahre`).
    Beide Längen kommen vor: vom 1. Jänner 2029 bis 1. Jänner 2032 sind es 1095 Tage (kein 29. Februar dazwischen), vom
    1. März 2027 bis 1. März 2030 sind es 1096 (mit dem 29. Februar 2028). Gemeint ist das rechnerische Ende, vor der
    Verschiebung über freie Tage. -/
theorem frage_frist_drei_jahre (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (toTag d + 1095 ≤ toTag (plusJahre d 3) ∧ toTag (plusJahre d 3) ≤ toTag d + 1096) ∧
    toTag (plusJahre ⟨2029, 1, 1⟩ 3) = toTag ⟨2029, 1, 1⟩ + 1095 ∧
    toTag (plusJahre ⟨2027, 3, 1⟩ 3) = toTag ⟨2027, 3, 1⟩ + 1096 := by
  have h := monate_laenge_scharf d 36 hd h2000
  have hk : monateKuerzeste 36 = 1095 := by decide
  have hl : monateLaengste 36 = 1096 := by decide
  rw [hk, hl] at h
  exact ⟨h, by decide, by decide⟩

open Grundlagen.Datum in
/-- **Frage:** Kann eine Frist von zehn Jahren rechnerisch nur 3651 Tage lang sein, also zehn mal 365 Tage und nur ein
    29. Februar?
    **Antwort:** Ja, etwa bei einem Beginn am 31. Jänner 2097: Vom 31. Jänner 2097 bis 31. Jänner 2107 liegt
    nur der 29. Februar 2104 in der Frist, weil 2100 kein Schaltjahr ist (durch 100, aber nicht durch 400 teilbar). Kürzer als
    3651 und länger als 3653 Tage ist eine Frist von zehn Jahren für keinen Beginn ab 2000 (`monate_laenge_scharf`,
    `monate_scharf_jahre`); 3653 Tage sind es etwa vom 1. Jänner 2027 bis 1. Jänner 2037 (29. Februar 2028, 2032 und 2036).
    Für einen Beginn in den Jahren 2000 bis 2089 sind es dagegen immer mindestens 3652 Tage (`jahre_vor_2100`): So kurz ist
    nur eine Frist, die bis in das Jahr 2100 oder später reicht. Gemeint ist das rechnerische Ende, vor der Verschiebung über freie Tage; das Modell schreibt den gregorianischen Kalender
    fort. -/
theorem frage_frist_zehn_jahre (d : Grundlagen.Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    (toTag d + 3651 ≤ toTag (plusJahre d 10) ∧ toTag (plusJahre d 10) ≤ toTag d + 3653) ∧
    plusJahre ⟨2097, 1, 31⟩ 10 = ⟨2107, 1, 31⟩ ∧ toTag (plusJahre ⟨2097, 1, 31⟩ 10) = toTag ⟨2097, 1, 31⟩ + 3651 ∧
    toTag (plusJahre ⟨2027, 1, 1⟩ 10) = toTag ⟨2027, 1, 1⟩ + 3653 ∧
    (d.jahr ≤ 2089 → toTag d + 3652 ≤ toTag (plusJahre d 10)) := by
  have h := monate_laenge_scharf d 120 hd h2000
  have hk : monateKuerzeste 120 = 3651 := by decide
  have hl : monateLaengste 120 = 3653 := by decide
  rw [hk, hl] at h
  exact ⟨h, by decide, by decide, by decide, fun hj => jahre_vor_2100 d 10 hd h2000 (by omega)⟩

end AustrianLawLean.Fragen.Monatsfrist
