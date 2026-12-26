import AustrianLawLean.NOeOeffnV.Ergaenzung
import AustrianLawLean.SbgOeffnV.Ergaenzung
import AustrianLawLean.StmkOeffnV.Ergaenzung
import AustrianLawLean.VbgOeffnV.Ergaenzung

/-!
# Fragen: Wie viele Stunden in der Woche darf mein Geschäft offen sein? Wer darf am Sonntag arbeiten?

Beispielfragen zu den Ergänzungsmodulen der Öffnungszeitenverordnungen von Niederösterreich, Salzburg, Steiermark und
Vorarlberg. Die Fragen zur Wochenzeit prüfen nur die Höchstzahl an Stunden, nicht, ob jede Uhrzeit erlaubt ist.
Angenommen ist ein gewöhnliches Geschäft (kein Bahnhof, Flughafen, Theater oder Messestand). Gemeint ist die Woche vom 14. bis 19. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesOeffnungszeitenWoche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OeZG.Wochengrenze

/-! ## Niederösterreich -/

open AustrianLawLean.NOeOeffnV.Ergaenzung in
/-- **Frage:** Ich öffne mein Geschäft ohne Süßwaren (etwa ein Modegeschäft) in Niederösterreich Montag bis Freitag von 5 bis 19 Uhr und am Samstag von 6
    bis 10 Uhr. Bleibe ich in der erlaubten Wochenzeit? **Antwort:** Nein. Das sind 74 Stunden, erlaubt sind 72; die
    Stunde vor 6 Uhr zählt in Niederösterreich mit. -/
theorem frage_noe_ab_fuenf_uhr :
    wochengrenze .allgemein (musterwoche (5 * 60) (19 * 60) (6 * 60) (10 * 60)) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.NOeOeffnV.Ergaenzung in
/-- **Frage:** Ich verkaufe in Niederösterreich Süßwaren und öffne Montag bis Freitag von 6 bis 18 Uhr und am Samstag
    von 6 bis 20 Uhr, zusammen 74 Stunden. Geht das? **Antwort:** Ja. Für Süßwaren gelten 75 Stunden. -/
theorem frage_noe_suesswaren_74 :
    wochengrenze .suesswaren (musterwoche (6 * 60) (18 * 60) (6 * 60) (20 * 60)) = Wertung.ja := by
  decide +kernel

/-! ## Salzburg -/

open AustrianLawLean.SbgOeffnV.Ergaenzung in
/-- **Frage:** Darf ich in Salzburg Montag bis Freitag von 6 bis 21 Uhr und am Samstag von 6 bis 18 Uhr offen halten,
    also die ganze Tageszeit ausnützen? **Antwort:** Nein. Das wären 87 Stunden, erlaubt sind 72 in der Woche. -/
theorem frage_sbg_ganze_zeit :
    wochengrenze .allgemein (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.SbgOeffnV.Ergaenzung in
/-- **Frage:** Ich führe in Salzburg ein Sportgeschäft in einem in der Verordnung genannten Wintersportort (etwa Kaprun). Darf ich am Sonntag, dem 20. Dezember
    2026, um 12 Uhr erwachsene Angestellte arbeiten lassen, wenn das Arbeitsruhegesetz eingehalten ist? **Antwort:** Ja. -/
theorem frage_sbg_sonntag_personal :
    beschaeftigungSonntag { SbgOeffnV.beispielLaden with ort := .wintersportSport, winterListe := true }
      ⟨2026, 12, 20⟩ (Uhrzeit.um 12 0) .ja = Wertung.ja := by
  decide +kernel

/-! ## Steiermark -/

open AustrianLawLean.StmkOeffnV.Ergaenzung in
/-- **Frage:** Ich führe in der Steiermark eine Bäckerei und will Montag bis Freitag von 5.30 bis 21 Uhr und am Samstag
    von 5.30 bis 18 Uhr offen halten. Geht das? **Antwort:** Nein. Das sind 90 Stunden, erlaubt sind 87,5. -/
theorem frage_stmk_baeckerei_90 :
    wochengrenze .baeckerei (musterwoche (5 * 60 + 30) (21 * 60) (5 * 60 + 30) (18 * 60)) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.StmkOeffnV.Ergaenzung in
/-- **Frage:** Ich verkaufe Naturblumen in der Steiermark, aber nicht beim Krankenhaus. Darf ich Montag bis Freitag
    von 6 bis 21 Uhr und am Samstag von 6 bis 18 Uhr offen halten? **Antwort:** Offen. Ob für Naturblumen überall 87,5
    Stunden gelten oder nur beim Krankenhaus, sagt die Verordnung nicht eindeutig. -/
theorem frage_stmk_blumen_offen :
    wochengrenze .naturblumen (musterwoche (6 * 60) (21 * 60) (6 * 60) (18 * 60)) = Wertung.offen := by
  decide +kernel

open AustrianLawLean.StmkOeffnV.Ergaenzung in
/-- **Frage:** Mein Geschäft in der Steiermark darf am Sonntag bis 18 Uhr offen sein. Dürfen Angestellte danach noch
    eine Stunde lang abschließen? **Antwort:** Ja, für Abschlussarbeiten bis 19 Uhr, wenn die Zahl der Beschäftigten
    nötig ist und sie nicht jugendlich sind. -/
theorem frage_stmk_abschluss :
    nachPara10Gedeckt ⟨2026, 12, 20⟩ { beispielEinsatz with arbeit := .abschluss, zeit := 19 * 60 } = Wertung.ja := by
  decide +kernel

/-! ## Vorarlberg -/

open AustrianLawLean.VbgOeffnV.Ergaenzung in
/-- **Frage:** Mein Geschäft in Vorarlberg liegt nicht in einem als Kerngebiet gewidmeten Gebiet. Gilt die Grenze von 72 Stunden dann nicht?
    **Antwort:** Nein, sie gilt trotzdem. Außerhalb des Kerngebiets folgt sie aus dem Öffnungszeitengesetz des Bundes. -/
theorem frage_vbg_ausserhalb :
    grundlage false .allgemein = .nurGesetz
      ∧ wochengrenze .allgemein (musterwoche (6 * 60) (18 * 60 + 1) (6 * 60) (18 * 60)) = Wertung.nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesOeffnungszeitenWoche
