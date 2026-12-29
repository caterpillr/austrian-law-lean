import AustrianLawLean.Umwelthaftung.Anwendung
import AustrianLawLean.BgldUHG.Anwendung
import AustrianLawLean.StmkUHG.Anwendung

/-!
# Fragen: Umwelthaftung in Burgenland und Steiermark

Beispielfragen an die Module von AP umwelthaftung-laender-uhg. Die Antworten gelten im Modell (siehe Dateikopf
der Module), mit Stand der Fassungen aus dem Dateikopf. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UmwelthaftungLaender

/-! ## Umwelthaftung in den Ländern -/

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Umwelthaftung

/-- **Frage:** Muss nach dem Burgenländischen Umwelthaftungsgesetz ein Schaden saniert werden, der im Jahr 2005
    durch eine Emission entstanden ist (Prüfung am 29. Dezember 2026)?
    **Antwort:** Nein, nach diesem Gesetz nicht: Es ist nach § 16 Abs 2 Z 1 Bgld. UHG nicht anzuwenden, weil die
    Emission vor dem Inkrafttreten am 12. Jänner 2010 stattfand. Andere Vorschriften (§ 2 Abs 3 Bgld. UHG) sind nicht geprüft. -/
theorem frage_bgld_altschaden :
    AustrianLawLean.BgldUHG.Anwendung.anwendung ⟨⟨2005, 6, 1⟩, none, .offen, ⟨2026, 12, 29⟩⟩ = .nichtVorInkraft := by
  decide

/-- **Frage:** Nach dem Steiermärkischen Umwelthaftungsgesetz: Eine Anlage wurde im Dezember 2009 unzweifelhaft
    stillgelegt, im März 2010 tritt eine Emission aus ihr aus. Ist das Gesetz anzuwenden?
    **Antwort:** Nein, § 17 Z 2 Stmk. UHG schließt aus, weil die Tätigkeit vor dem Inkrafttreten am 11. Februar 2010
    unzweifelhaft beendet war. -/
theorem frage_stmk_stilllegung :
    AustrianLawLean.StmkUHG.Anwendung.anwendung ⟨⟨2010, 3, 1⟩, some ⟨2009, 12, 31⟩, .ja, ⟨2026, 12, 29⟩⟩ =
      .nichtTaetigkeitVorInkraftBeendet := by
  decide

/-- **Frage:** Ist für die Stilllegung im Jahr 2009 nicht geklärt, ob sie unzweifelhaft war, und tritt die Emission
    im Jahr 2015 ein: Ist das Stmk. Umwelthaftungsgesetz anzuwenden?
    **Antwort:** Offen. Die Anwendbarkeit hängt an der Unzweifelhaftigkeit des Endes der Tätigkeit (§ 17 Z 2 Stmk. UHG),
    die das Modell nicht entscheidet. -/
theorem frage_stmk_offen :
    AustrianLawLean.StmkUHG.Anwendung.anwendung ⟨⟨2015, 6, 1⟩, some ⟨2009, 12, 31⟩, .offen, ⟨2026, 12, 29⟩⟩ = .offen := by
  decide

/-- **Frage:** Nach dem Steiermärkischen Umwelthaftungsgesetz (Fassung seit 1. Jänner 2014): Kann eine nicht erteilte
    Auskunft, die zugleich gerichtlich strafbar ist, als Verwaltungsübertretung bestraft werden?
    **Antwort:** Nein. § 15 Abs 4 ist zwar entfallen, aber nach § 22 Abs 1 VStG ist eine solche Tat keine Verwaltungsübertretung, weil das
    Stmk. UHG nichts anderes bestimmt (Lesart nach dem Wortlaut; Materialien nicht gelesen). -/
theorem frage_stmk_auskunft_gerichtlich :
    AustrianLawLean.StmkUHG.Anwendung.strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, ⟨2026, 12, 29⟩⟩ .auskunft .ja =
      .keineGerichtsvorbehalt := by
  decide

/-- **Frage:** Nach dem Steiermärkischen Umwelthaftungsgesetz (Fassung seit 1. Jänner 2014): Kann eine nicht erteilte
    Auskunft bis 15 000 Euro kosten, wenn die Tat nicht gerichtlich strafbar ist?
    **Antwort:** Ja, bis 15 000 Euro (§ 15 Abs 2 Stmk. UHG), wenn das Gesetz zeitlich anwendbar ist (Emission ab dem 11. Februar 2010,
    Tätigkeit nicht unzweifelhaft vorher beendet); der Vorbehalt betrifft nur gerichtlich strafbare Taten. -/
theorem frage_stmk_auskunft_strafe :
    AustrianLawLean.StmkUHG.Anwendung.strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, ⟨2026, 12, 29⟩⟩ .auskunft .nein =
      .bisZu 15000 := by
  decide

/-- **Frage:** Ist im Burgenländischen Umwelthaftungsgesetz eine Auskunft nach § 14 Abs 2 Bgld. UHG verweigert
    worden, die zugleich eine gerichtlich strafbare Handlung ist: Gibt es eine Verwaltungsstrafe nach diesem Gesetz?
    **Antwort:** Nein, § 14 Abs 4 Bgld. UHG nimmt sie weg, sobald die gerichtliche Strafbarkeit feststeht. -/
theorem frage_bgld_gerichtsvorbehalt :
    AustrianLawLean.BgldUHG.Anwendung.strafe ⟨⟨2015, 6, 1⟩, some ⟨2015, 1, 1⟩, .nein, ⟨2026, 12, 29⟩⟩ .auskunft .ja =
      .keineGerichtsvorbehalt := by
  decide

end AustrianLawLean.Fragen.UmwelthaftungLaender
