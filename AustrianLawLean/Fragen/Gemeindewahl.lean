import AustrianLawLean.SbgGWO.Wahlrecht
import AustrianLawLean.SbgGWO.Wahlvorschlag
import AustrianLawLean.BgldGWO.Wahlrecht
import AustrianLawLean.BgldGWO.Wahlvorschlag
import AustrianLawLean.StmkGWO.Wahlrecht
import AustrianLawLean.StmkGWO.Wahlvorschlag

/-!
# Fragen: Gemeinderatswahl in Salzburg, Burgenland und Steiermark

Beispielfragen an die Module `SbgGWO`, `BgldGWO` und `StmkGWO` (Wahlrecht, Wählbarkeit, Wahlvorschläge). Die Antworten
gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten. Tirol ist nicht enthalten. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindewahl

/-! ## Wahlrecht: Wahlalter am Tag nach dem Wahltag -/

open AustrianLawLean.SbgGWO.Wahlrecht in
/-- **Frage:** Im Land Salzburg (außer der Landeshauptstadt) wird unsere Tochter am 16. Dezember 2026 16 Jahre alt, die Wahl ist am
    15. Dezember 2026. Darf sie an der Gemeinderatswahl teilnehmen?
    **Antwort:** Ja, nach der Lesart des § 19 Abs 1 Z 1 („bis zum Ende des Tages der Wahl“, VwGH 95/08/0240): das 16. Lebensjahr
    ist am 15. Dezember mit Ablauf des Tages vollendet. Nach der Gegenlesart (VwGH 84/03/0354, Vollendung am Geburtstag) wäre
    es nein; im RIS ist das nicht geprüft (siehe `SbgGWO.Wahlrecht`, Annahme 1). -/
theorem salzburg_tochter_am_tag_nach_wahl :
    wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true := by
  decide

open AustrianLawLean.BgldGWO.Wahlrecht in
/-- **Frage:** Im Burgenland wird unser Sohn am 16. Dezember 2026 16 Jahre alt, die Gemeinderatswahl ist am 15. Dezember 2026.
    Ist er wahlberechtigt?
    **Antwort:** Nein, § 16 Abs 1 verlangt, dass das 16. Lebensjahr „am Wahltag“ vollendet ist; das ist am Tag vor dem
    Geburtstag noch nicht der Fall. -/
theorem burgenland_sohn_am_tag_nach_wahl :
    wahlberechtigt ⟨⟨2010, 12, 16⟩, .oesterreich, false, ⟨true, false, 0, false, true⟩, false, .keine⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Der Unterschied zwischen den Ländern am Tag nach dem Wahltag):** Salzburg und die Steiermark lassen die Person zu, das
    Burgenland nicht. Das ist der Unterschied der Lesarten (§ 19 Abs 1 Z 1 Sbg, § 22 Abs 1 Stmk, § 16 Abs 1 Bgld); wer die
    Gegenlesart zu Salzburg und der Steiermark folgt, hat den Unterschied nicht mehr. -/
theorem wahlalter_vergleich :
    AustrianLawLean.SbgGWO.Wahlrecht.wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧
    AustrianLawLean.StmkGWO.Wahlrecht.wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧
    AustrianLawLean.BgldGWO.Wahlrecht.wahlalter ⟨2010, 12, 16⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-- **Satz (Wählbarkeit mit 18 am Wahltag):** Wer am 16. Dezember 2008 geboren ist, ist am 15. Dezember 2026 in der Steiermark
    wählbar (18 spätestens am Wahltag vollendet), in Salzburg und im Burgenland (18 am Wahltag vollendet) nicht. -/
theorem wahlbar_alter_vergleich :
    AustrianLawLean.StmkGWO.Wahlrecht.wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = true ∧
    AustrianLawLean.SbgGWO.Wahlrecht.wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = false ∧
    AustrianLawLean.BgldGWO.Wahlrecht.wahlbarAlter ⟨2008, 12, 16⟩ ⟨2026, 12, 15⟩ = false := by
  decide

/-! ## Unterschriften und Frist: Salzburg -/

open AustrianLawLean.SbgGWO.Wahlvorschlag in
/-- **Frage:** In einer Salzburger Gemeinde mit 1 001 Einwohnern soll eine Wählergruppe ohne Mitglied der Gemeindevertretung
    einen Wahlvorschlag mit zehn Unterschriften von Wahlberechtigten einbringen, die alle nach der Wahlausschreibung geleistet
    wurden. Genügt das?
    **Antwort:** Nein, nach der Lesart der Aufrundung (Annahme 3 in `SbgGWO.Wahlvorschlag`): 1 % von 1 001 Einwohnern sind 10,01,
    und „wenigstens“ verlangt elf Unterschriften (§ 37 Abs 2 lit b). -/
theorem salzburg_zehn_unterschriften_reichen_nicht :
    unterzeichnet false 10 1001 = false := by
  decide

open AustrianLawLean.SbgGWO.Wahlvorschlag in
/-- **Frage:** Die Wählergruppe in Salzburg will den Wahlvorschlag für die Wahl am 14. März 2027 am 18. Januar 2027 einbringen.
    Ist das rechtzeitig?
    **Antwort:** Offen: es ist der 55. Tag vor dem Wahltag und damit der letzte Tag der Frist (§ 37 Abs 1); ob um 13 Uhr
    eingelangt, erfasst das Modell nicht. -/
theorem salzburg_einbringung_fristtag :
    einbringung ⟨2027, 1, 1⟩ ⟨2027, 3, 14⟩ ⟨2027, 1, 18⟩ = .amFristtagUhrzeitOffen := by
  decide +kernel

/-! ## Unterschriften und Frist: Burgenland -/

open AustrianLawLean.BgldGWO.Wahlvorschlag in
/-- **Frage:** Im Burgenland hat eine Gemeinde 2 001 Wahlberechtigte. Genügen für den Wahlvorschlag für die Gemeinderatswahl 15
    Unterschriften?
    **Antwort:** Nein, ab 2 001 Wahlberechtigten sind mindestens 20 Unterschriften nötig (§ 31 Abs 3). -/
theorem burgenland_fuenfzehn_reichen_nicht :
    unterschriftenGenug 2001 15 = false := by
  decide

open AustrianLawLean.BgldGWO.Wahlvorschlag in
/-- **Frage:** Im Burgenland ist die Wahl am 14. März 2027. Ist ein Wahlvorschlag, der am 15. Januar 2027 eingebracht wird,
    rechtzeitig?
    **Antwort:** Offen: der 15. Januar ist der 58. Tag vor dem Wahltag und damit der Fristtag, an dem die Uhrzeit (13 Uhr) nicht
    erfasst ist (§ 31 Abs 2). Eingebracht am 16. Januar wäre er verspätet. -/
theorem burgenland_einbringung_am_fristtag :
    einbringung ⟨2027, 3, 14⟩ ⟨2027, 1, 15⟩ = .amFristtagUhrzeitOffen := by
  decide +kernel

/-! ## Größe der Gemeindevertretung und Unterstützung: Steiermark -/

open AustrianLawLean.StmkGWO.Wahlrecht in
/-- **Frage:** Hat der Gemeinderat einer steirischen Gemeinde mit 1 001 Einwohnern 15 Mitglieder?
    **Antwort:** Ja, denn „über 1.000 Einwohnerinnen/Einwohnern“ heißt 15 (§ 3 Abs 2); 1 000 Einwohner haben noch neun Mitglieder. -/
theorem steiermark_gemeinderat_1001 :
    anzahlGemeinderaete 1001 = 15 ∧ anzahlGemeinderaete 1000 = 9 := by
  decide

open AustrianLawLean.StmkGWO.Wahlvorschlag in
/-- **Frage:** Eine steirische Gemeinde mit 1 001 Einwohnern: Reichen zehn Unterstützungserklärungen für einen Gemeindewahlvorschlag?
    **Antwort:** Ja, für 1 001 bis 3 000 Einwohner sind mindestens zehn Personen nötig (§ 42 Abs 2), und zehn sind genug. -/
theorem steiermark_zehn_unterstuetzende_reichen :
    unterstuetztGenug 1001 10 = true := by
  decide

end AustrianLawLean.Fragen.Gemeindewahl
