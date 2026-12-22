import AustrianLawLean.SbgGWO.Wahlrecht
import AustrianLawLean.SbgGWO.Wahlvorschlag
import AustrianLawLean.BgldGWO.Wahlrecht
import AustrianLawLean.BgldGWO.Wahlvorschlag
import AustrianLawLean.StmkGWO.Wahlrecht
import AustrianLawLean.StmkGWO.Wahlvorschlag

/-!
# Fragen: Gemeinderatswahl in Salzburg, Burgenland und Steiermark

Beispielfragen an die Module `SbgGWO`, `BgldGWO` und `StmkGWO` (Wahlrecht, Wählbarkeit, Wahlvorschläge). Die Antworten
gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten, für die Fassung vom 18. Dezember 2026 und für
Wahltage ab deren Inkrafttreten. Tirol ist nicht enthalten. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindewahl

/-! ## Wahlrecht: Wahlalter am Tag nach dem Wahltag -/

open AustrianLawLean.SbgGWO.Wahlrecht in
/-- **Frage:** In Salzburg (außer der Landeshauptstadt) wird unsere Tochter am 15. März 2027 16 Jahre alt, die Wahl ist am
    14. März 2027. Erfüllt sie das Wahlalter?
    **Antwort:** Ja, nach der Lesart, dass das Lebensjahr mit Ablauf des Vortags des Geburtstags vollendet ist: § 19 Abs 1 Z 1 lässt
    das „bis zum Ende des Tages der Wahl“ genügen. Nach der Gegenlesart (Vollendung erst am Geburtstag) wäre es nein. -/
theorem salzburg_tochter_am_tag_nach_wahl :
    wahlalter ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ = true := by
  decide

open AustrianLawLean.BgldGWO.Wahlrecht AustrianLawLean.GemeindeWahl in
/-- **Frage:** Im Burgenland wird unser österreichischer Sohn mit Hauptwohnsitz in der Gemeinde am 15. März 2027 16 Jahre alt,
    die Gemeinderatswahl ist am 14. März 2027. Er ist gemeldet, sein Aufenthalt ist kein bloßer Erholungs-, Urlaubs- oder
    vorübergehender Aufenthalt, und kein Gericht hat ihn ausgeschlossen. Ist er wahlberechtigt?
    **Antwort:** Offen. § 16 Abs 1 verlangt, dass das 16. Lebensjahr „am Wahltag“ vollendet ist; ob das mit Ablauf des Wahltags
    oder erst am Geburtstag der Fall ist, sagt der Text nicht. -/
theorem burgenland_sohn_am_tag_nach_wahl :
    wahlberechtigt ⟨⟨2011, 3, 15⟩, .oesterreich, false, false, ⟨true, true, .nein, 0, false, .nein, true⟩, false, false, none⟩
      ⟨2027, 3, 14⟩ = .offen := by
  decide

/-- **Satz (Die Länder am Tag nach dem Wahltag):** Salzburg bejaht das Wahlalter, die Steiermark und das Burgenland lassen es offen.
    Das beruht auf dem Zusatz „bis zum Ende des Tages der Wahl“ in Salzburg und auf den genannten Lesarten. -/
theorem wahlalter_vergleich :
    AustrianLawLean.SbgGWO.Wahlrecht.wahlalter ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ = true ∧
    AustrianLawLean.StmkGWO.Wahlrecht.wahlalter ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧
    AustrianLawLean.GemeindeWahl.vollendetAmWahltag ⟨2011, 3, 15⟩ ⟨2027, 3, 14⟩ 16 = .offen := by
  decide

/-! ## Wählbarkeit nach einer Verurteilung -/

open AustrianLawLean.SbgGWO.Wahlrecht AustrianLawLean.GemeindeWahl in
/-- **Frage:** Ein 30-jähriger Österreicher mit Hauptwohnsitz in einer Salzburger Gemeinde (nicht die Stadt Salzburg) wurde
    rechtskräftig wegen einer vorsätzlichen, von Amts wegen verfolgten Tat zu sechs Monaten und einem Tag unbedingt verurteilt;
    der Ausschluss ist noch nicht abgelaufen und keine Rechtsfolge entfallen. Ist er wählbar?
    **Antwort:** Nein, die Strafe übersteigt sechs Monate (§ 36 Abs 1 Z 1). -/
theorem salzburg_sechs_monate_und_ein_tag :
    waehlbar ⟨⟨1996, 5, 3⟩, .oesterreich, true, false, false, some (musterVerurteilung 6 1 .keine false)⟩ ⟨2027, 3, 14⟩ = .nein := by
  decide

/-! ## Unterschriften und Frist: Salzburg -/

open AustrianLawLean.SbgGWO.Wahlvorschlag in
/-- **Frage:** In einer Salzburger Gemeinde mit 1 001 Einwohnern soll eine Wählergruppe ohne Mitglied der Gemeindevertretung
    einen Wahlvorschlag mit zehn Unterschriften von Wahlberechtigten einbringen, die alle nach der Wahlausschreibung geleistet
    wurden. Genügt das?
    Die 1 001 sind die Zahl der letzten Volkszählung vor dem Stichtag.
    **Antwort:** Nein, nach der Lesart der Aufrundung (Annahme 3 in `SbgGWO.Wahlvorschlag`): 1 % von 1 001 Einwohnern sind 10,01,
    und „wenigstens“ verlangt elf Unterschriften (§ 37 Abs 2 lit b). -/
theorem salzburg_zehn_unterschriften_reichen_nicht :
    unterzeichnet false 10 1001 = false := by
  decide

open AustrianLawLean.SbgGWO.Wahlvorschlag in
/-- **Frage:** Die Wählergruppe in Salzburg will den Wahlvorschlag für die Wahl am 14. März 2027 am 18. Januar 2027 einbringen.
    Ist das rechtzeitig?
    Stichtag ist der 1. Jänner 2027.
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
/-- **Frage:** Im Burgenland ist die Gemeinderatswahl am 23. Mai 2027. Ist ein Wahlvorschlag, der am Montag, 29. März 2027,
    eingebracht wird, rechtzeitig?
    **Antwort:** Offen. Der 58. Tag vor der Wahl ist der Karfreitag, 26. März. Sicher rechtzeitig ist nur, wer bis dahin um 13 Uhr
    vorlegt. Gilt die Verschiebung des § 106 Abs 1 auch für diese vom Wahltag zurückgerechnete Frist, endet sie erst am Dienstag,
    30. März (13 Uhr), sonst schon am Karfreitag; das entscheidet der Text nicht (Annahme 3 in `BgldGWO.Wahlvorschlag`). -/
theorem burgenland_einbringung_nach_karfreitag :
    einbringung ⟨2027, 5, 23⟩ ⟨2027, 3, 29⟩ = .verschiebungOffen := by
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
    Alle zehn waren am Stichtag als wahlberechtigt in der Wählerevidenz der Gemeinde eingetragen.
    **Antwort:** Ja, für 1 001 bis 3 000 Einwohner sind mindestens zehn Personen nötig (§ 42 Abs 2), und zehn sind genug. -/
theorem steiermark_zehn_unterstuetzende_reichen :
    unterstuetztGenug 1001 10 = true := by
  decide

end AustrianLawLean.Fragen.Gemeindewahl
