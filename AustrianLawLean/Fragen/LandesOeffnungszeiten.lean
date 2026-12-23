import AustrianLawLean.VbgOeffnV.Offenhaltezeiten
import AustrianLawLean.NOeOeffnV.Offenhaltezeiten
import AustrianLawLean.StmkOeffnV.Offenhaltezeiten
import AustrianLawLean.SbgOeffnV.Offenhaltezeiten
import AustrianLawLean.OeZG.Offenhaltezeiten

/-!
# Fragen: Landes-Öffnungszeitenverordnungen (Vorarlberg, Niederösterreich, Steiermark, Salzburg)

Beispielfragen an die vier Module `VbgOeffnV`, `NOeOeffnV`, `StmkOeffnV` und `SbgOeffnV`. Die Antworten gelten im Modell
(siehe Dateikopf der Module, insbesondere die Lesarten zu „ergänzen oder ersetzen“). `offen` heißt: die Verordnung
entscheidet es nicht, das Bundesrecht (Öffnungszeitengesetz 2003) oder eine Tatsache, die nicht eingegeben ist,
entscheidet es. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesOeffnungszeiten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Vorarlberg -/

open AustrianLawLean.VbgOeffnV in
/-- **Frage:** Ich führe eine Bäckerei in Vorarlberg. Darf ich am Montag, dem 21. Dezember 2026, um 5.45 Uhr öffnen?
    **Antwort:** Ja. Bäckereibetriebe dürfen nach § 2 Abs 2 Vbg ab 5.30 Uhr offen halten; der Montag ist kein Feiertag.
    Annahme: Montag kein Feiertag, keine Besonderheit des Tages. -/
theorem frage_vbg_baeckerei_545 :
    offenhalten { beispielLaden with art := .baeckerei, feiertag := false, gemeindeListe := false, sommerzeit := false,       inBetrieb := false, wocheSchonGenutzt := false } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 45)
      = Wertung.ja := by
  decide

open AustrianLawLean.VbgOeffnV in
/-- **Frage:** Ich habe in dieser Kalenderwoche noch nicht länger offen gehalten. Darf mein Geschäft in Vorarlberg am
    Montag, dem 21. Dezember 2026, um 20.15 Uhr noch offen sein? **Antwort:** Ja, einmal in der Kalenderwoche bis 21.00 Uhr
    (§ 2 Abs 4 Vbg). Hat die Woche die Ausnahme schon verbraucht, ist die Antwort `offen`, nicht nein: dann entscheidet
    das Bundesrecht. -/
theorem frage_vbg_woche_frei_2015 :
    offenhalten { beispielLaden with art := .allgemein, feiertag := false, gemeindeListe := false, sommerzeit := false,       inBetrieb := false, wocheSchonGenutzt := false } ⟨2026, 12, 21⟩ (Uhrzeit.um 20 15)
      = Wertung.ja ∧
    offenhalten { beispielLaden with art := .allgemein, feiertag := false, gemeindeListe := false, sommerzeit := false,       inBetrieb := false, wocheSchonGenutzt := true } ⟨2026, 12, 21⟩ (Uhrzeit.um 20 15) = Wertung.offen := by
  decide

/-! ## Niederösterreich -/

open AustrianLawLean.NOeOeffnV in
/-- **Frage:** Mein Supermarkt in Niederösterreich ist am Dienstag, dem 8. Dezember 2026 (Mariä Empfängnis), von 8 bis
    20 Uhr offen. Darf er das? **Antwort:** Ja, nach § 3 Abs 2 Z 7 NÖ dürfen am 8. Dezember alle Gemeinden von 8.00
    bis 20.00 Uhr offen halten; das gilt auch ohne Eintrag in der Anlage 1. Annahme: der 8. Dezember ist Feiertag. -/
theorem frage_noe_8_dezember :
    offenhalten { beispielLaden with ort := .allgemein, feiertag := true, anlage1 := false, inBetriebszeit := false, festRahmen := false, flughafenWienSchwechat := false } ⟨2026, 12, 8⟩ (Uhrzeit.um 8 0) = Wertung.ja ∧
    offenhalten { beispielLaden with ort := .allgemein, feiertag := true, anlage1 := false, inBetriebszeit := false, festRahmen := false, flughafenWienSchwechat := false } ⟨2026, 12, 8⟩ (Uhrzeit.um 20 0) = Wertung.ja := by
  decide

open AustrianLawLean.NOeOeffnV in
/-- **Frage:** Darf ein Geschäft in Niederösterreich am Montag, dem 21. Dezember 2026, um 5.30 Uhr öffnen?
    **Antwort:** Ja, § 2 Abs 1 NÖ erlaubt Verkaufsstellen ab 5.00 Uhr an Montagen bis Freitagen. Die Verordnung sagt nicht,
    bis wann; das Modell nimmt die Zeit bis 5.59 Uhr als Erweiterung, danach gilt das Bundesrecht (`offen`). -/
theorem frage_noe_frueh_530 :
    offenhalten { beispielLaden with ort := .allgemein, feiertag := false, anlage1 := false, inBetriebszeit := false, festRahmen := false, flughafenWienSchwechat := false } ⟨2026, 12, 21⟩ (Uhrzeit.um 5 30) = Wertung.ja := by
  decide

/-! ## Steiermark -/

open AustrianLawLean.StmkOeffnV in
/-- **Frage:** Mein Campingshop in der Steiermark ist am Samstag, dem 20. Juni 2026, bis 20.30 Uhr offen. Darf er das?
    **Antwort:** Ja, nach § 2 Stmk dürfen Verkaufsstellen auf Camping- und Badeplätzen vom 1. Juni bis 30. September am Samstag
    bis 21.00 Uhr offen halten. Annahmen: der Shop liegt im Gelände des Campingplatzes und verkauft
    die in § 2 genannten Waren. -/
theorem frage_stmk_camping_samstag :
    offenhalten { beispielLaden with ort := .campingBadeplatz, feiertag := false, gebietsListe := false, sommerzeit := false, veranstaltung := false, warenImKatalog := true } ⟨2026, 6, 20⟩ (Uhrzeit.um 20 30) = Wertung.ja := by
  decide

open AustrianLawLean.StmkOeffnV in
/-- **Frage:** Dürfen in der Steiermark am Sonntag, dem 1. November 2026, um 17.30 Uhr Kerzen oder Grablichter verkauft werden?
    **Antwort:** Ja, § 1 Abs 4 Stmk erlaubt den Handel mit Kerzen und Grablichtern am 1. November eines jeden Jahres von
    8 bis 18 Uhr, auch an diesem Sonntag. Annahme: der Verkauf dauert höchstens acht Stunden. Der 30. Oktober zählt dagegen
    nur, wenn er auf einen Sonntag fällt. -/
theorem frage_stmk_kerzen_1_november :
    offenhalten { beispielLaden with ort := .kerzen, dauerMinuten := 480 } ⟨2026, 11, 1⟩ (Uhrzeit.um 17 30)
      = Wertung.ja := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgOeffnV in
/-- **Frage:** Ich betreibe in Salzburg einen Skiverleih in einem Wintersportort der Liste des § 7 Abs 3. Darf ich am
    Sonntag, dem 20. Dezember 2026, um 10.00 Uhr öffnen? **Antwort:** Ja, nach § 7 Abs 1 Z 1 dürfen Verkaufsstellen für
    Sportartikel einschließlich des Verleihs an Sonn- und Feiertagen in der Wintersaison von 8.00 bis 18.00 Uhr offen
    halten. Annahme: der Ort steht in der Liste. -/
theorem frage_sbg_skiverleih :
    offenhalten { beispielLaden with ort := .wintersportSport, feiertag := false, winterListe := true, sommerListe := false, schutzzone := false, wocheGenutzt := false, veranstaltungRahmen := false, zeitlaufend := false, sommerzeit := false, dauerMinuten := 0 } ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) = Wertung.ja := by
  decide

open AustrianLawLean.SbgOeffnV in
/-- **Frage:** Mein Geschäft in Salzburg ist am 24. Dezember 2026 (Donnerstag) um 16.00 Uhr noch offen. Ist das erlaubt?
    **Antwort:** Nein. § 5 Abs 1 Z 1 Sbg erlaubt an diesem Werktag nur 6.00 bis 14.00 Uhr; danach schweigt die Verordnung (`offen`),
    und das Bundesrecht erlaubt ebenfalls nur 6 bis 14 Uhr (§ 6 Abs 1 ÖZG, `OeZG.Offenhaltezeiten`). Annahme: keine Süßwaren,
    Naturblumen oder Christbäume, keine Ausnahme des § 4 Sbg. -/
theorem frage_sbg_heiligabend_1600 :
    offenhalten { beispielLaden with ort := .allgemein, feiertag := false, winterListe := false, sommerListe := false, schutzzone := false, wocheGenutzt := false, veranstaltungRahmen := false, zeitlaufend := false, sommerzeit := false, dauerMinuten := 0 } ⟨2026, 12, 24⟩ (Uhrzeit.um 16 0) = Wertung.offen ∧
    AustrianLawLean.OeZG.Offenhaltezeiten.darfOffenHalten AustrianLawLean.OeZG.Offenhaltezeiten.keine
      AustrianLawLean.OeZG.Offenhaltezeiten.mode ⟨2026, 12, 24⟩ (16 * 60) (16 * 60) = some false := by
  decide +kernel

end AustrianLawLean.Fragen.LandesOeffnungszeiten
