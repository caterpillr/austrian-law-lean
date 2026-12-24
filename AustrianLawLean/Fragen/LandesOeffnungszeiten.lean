import AustrianLawLean.VbgOeffnV.Offenhaltezeiten
import AustrianLawLean.NOeOeffnV.Offenhaltezeiten
import AustrianLawLean.StmkOeffnV.Offenhaltezeiten
import AustrianLawLean.SbgOeffnV.Offenhaltezeiten

/-!
# Fragen: Darf mein Geschäft offen sein? (Vorarlberg, Niederösterreich, Steiermark, Salzburg)

Beispielfragen an die Module zu den vier Landesverordnungen. Die Antworten sagen, ob die Uhrzeit nach der
Landesverordnung oder nach dem Öffnungszeitengesetz 2003 des Bundes zulässig ist; die Wochenhöchstzahl an Stunden
ist nicht geprüft. Angenommen ist jeweils ein gewöhnliches Geschäft, das unter das Öffnungszeitengesetz fällt (kein
Automat, kein Gasthaus, keine Tankstelle, kein Markt, kein Bahnhof). Im Zweifel fragen Sie bei der Gemeinde oder bei
der Bezirksverwaltungsbehörde nach. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesOeffnungszeiten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Vorarlberg -/

open AustrianLawLean.VbgOeffnV in
/-- **Frage:** Ich führe eine Bäckerei in Vorarlberg. Darf ich am Montag, dem 21. Dezember 2026, um 5.45 Uhr öffnen?
    **Antwort:** Ja. Bäckereien dürfen ab 5.30 Uhr offen halten. -/
theorem frage_vbg_baeckerei_545 :
    darfOffenSein { beispielLaden with art := .baeckerei } .baeckerei .offen ⟨2026, 12, 21⟩ (Uhrzeit.um 5 45)
      = Wertung.ja := by
  decide +kernel

open AustrianLawLean.VbgOeffnV in
/-- **Frage:** Ich habe diese Woche noch nicht länger offen gehalten. Darf mein Geschäft in Vorarlberg am Montag, dem
    21. Dezember 2026, um 20.15 Uhr noch offen sein? **Antwort:** Ja, einmal in der Woche ist bis 21 Uhr erlaubt. -/
theorem frage_vbg_woche_frei_2015 :
    darfOffenSein { beispielLaden with wocheSchonGenutzt := false } .allgemein .offen ⟨2026, 12, 21⟩
      (Uhrzeit.um 20 15) = Wertung.ja := by
  decide +kernel

open AustrianLawLean.VbgOeffnV in
/-- **Frage:** Ich habe diese Woche schon einmal länger offen gehalten. Darf ich in Vorarlberg am Montag, dem
    21. Dezember 2026, noch einmal bis 20.15 Uhr offen halten? **Antwort:** Offen. Die alte Landesverordnung erlaubt
    nur bis 19.30 Uhr, das Bundesgesetz seit 2008 bis 21 Uhr; ob die engere Grenze noch gilt, ist nicht entschieden.
    Gilt sie, ist um 19.30 Uhr Schluss, sonst um 21 Uhr. Die Bezirksverwaltungsbehörde kann sagen, wie sie das
    handhabt. -/
theorem frage_vbg_alte_grenze :
    darfOffenSein beispielLaden .allgemein .offen ⟨2026, 12, 21⟩ (Uhrzeit.um 20 15) = Wertung.offen ∧
    darfOffenSein beispielLaden .allgemein .ja ⟨2026, 12, 21⟩ (Uhrzeit.um 20 15) = Wertung.nein ∧
    darfOffenSein beispielLaden .allgemein .nein ⟨2026, 12, 21⟩ (Uhrzeit.um 20 15) = Wertung.ja := by
  decide +kernel

open AustrianLawLean.VbgOeffnV in
/-- **Frage:** Darf mein Geschäft in Vorarlberg am Montag, dem 21. Dezember 2026, um 22 Uhr offen sein?
    **Antwort:** Nein. Nach beiden Lesarten ist spätestens um 21 Uhr Schluss. -/
theorem frage_vbg_2200 :
    darfOffenSein beispielLaden .allgemein .offen ⟨2026, 12, 21⟩ (Uhrzeit.um 22 0) = Wertung.nein := by
  decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NOeOeffnV in
/-- **Frage:** Mein Supermarkt in Niederösterreich ist am Dienstag, dem 8. Dezember 2026 (Mariä Empfängnis), von 8 bis
    20 Uhr offen. Darf er das? **Antwort:** Ja. Am 8. Dezember dürfen alle Geschäfte von 8 bis 20 Uhr offen sein. -/
theorem frage_noe_8_dezember :
    darfOffenSein beispielLaden .allgemein ⟨2026, 12, 8⟩ (Uhrzeit.um 8 0) = Wertung.ja ∧
    darfOffenSein beispielLaden .allgemein ⟨2026, 12, 8⟩ (Uhrzeit.um 20 0) = Wertung.ja := by
  decide +kernel

open AustrianLawLean.NOeOeffnV in
/-- **Frage:** Darf ein Geschäft in Niederösterreich am Montag, dem 21. Dezember 2026, um 5.30 Uhr öffnen?
    **Antwort:** Ja. An Montagen bis Freitagen darf jedes Geschäft ab 5 Uhr öffnen. -/
theorem frage_noe_frueh_530 :
    darfOffenSein beispielLaden .allgemein ⟨2026, 12, 21⟩ (Uhrzeit.um 5 30) = Wertung.ja := by
  decide +kernel

open AustrianLawLean.NOeOeffnV in
/-- **Frage:** Darf mein Geschäft in Niederösterreich am Sonntag, dem 20. Dezember 2026, um 10 Uhr offen sein, wenn die
    Gemeinde nicht in der Liste der Verordnung steht? **Antwort:** Nein. Ob Ihre Gemeinde in der Liste steht, sagt
    die Gemeinde; dann wäre von 8 bis 20 Uhr erlaubt. -/
theorem frage_noe_sonntag :
    darfOffenSein beispielLaden .allgemein ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) = Wertung.nein ∧
    darfOffenSein { beispielLaden with anlage1 := true } .allgemein ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0)
      = Wertung.ja := by
  decide +kernel

/-! ## Steiermark -/

open AustrianLawLean.StmkOeffnV in
/-- **Frage:** Mein Campingshop in der Steiermark ist am Samstag, dem 20. Juni 2026, bis 20.30 Uhr offen. Darf er das?
    **Antwort:** Ja, vom 1. Juni bis 30. September bis 21 Uhr, wenn er am Campingplatz liegt und die dort erlaubten
    Waren verkauft (Lebensmittel, Erfrischungen, Bade-, Sport- und Reisebedarf). -/
theorem frage_stmk_camping_samstag :
    darfOffenSein { beispielLaden with ort := .campingBadeplatz } .allgemein ⟨2026, 6, 20⟩ (Uhrzeit.um 20 30)
      = Wertung.ja := by
  decide +kernel

open AustrianLawLean.StmkOeffnV in
/-- **Frage:** Dürfen in der Steiermark am Sonntag, dem 1. November 2026, um 17.30 Uhr Kerzen oder Grablichter verkauft
    werden? **Antwort:** Ja, am 1. November von 8 bis 18 Uhr, höchstens acht Stunden. -/
theorem frage_stmk_kerzen_1_november :
    darfOffenSein { beispielLaden with ort := .kerzen, dauerMinuten := 480 } .allgemein ⟨2026, 11, 1⟩
      (Uhrzeit.um 17 30) = Wertung.ja := by
  decide +kernel

open AustrianLawLean.StmkOeffnV in
/-- **Frage:** Darf der Klosterladen der Abtei Seckau am Sonntag, dem 12. April 2026, um 14 Uhr Bücher und
    Ansichtskarten verkaufen? **Antwort:** Ja. Nach Ostern gilt auch nachmittags von 13 bis 16 Uhr; bis Ostermontag
    (6. April 2026) nur vormittags. -/
theorem frage_stmk_seckau_april :
    darfOffenSein { beispielLaden with ort := .stiftSeckau } .allgemein ⟨2026, 4, 12⟩ (Uhrzeit.um 14 0)
      = Wertung.ja := by
  decide +kernel

/-! ## Salzburg -/

open AustrianLawLean.SbgOeffnV in
/-- **Frage:** Ich betreibe in einem Wintersportort der Salzburger Liste einen Skiverleih. Darf ich am Sonntag, dem
    20. Dezember 2026, um 10 Uhr öffnen? **Antwort:** Ja, Sportartikel samt Verleih dürfen an Sonn- und Feiertagen der
    Wintersaison von 8 bis 18 Uhr angeboten werden. -/
theorem frage_sbg_skiverleih :
    darfOffenSein { beispielLaden with ort := .wintersportSport, winterListe := true } .allgemein ⟨2026, 12, 20⟩
      (Uhrzeit.um 10 0) = Wertung.ja := by
  decide +kernel

open AustrianLawLean.SbgOeffnV in
/-- **Frage:** Mein Geschäft in Salzburg ist am 24. Dezember 2026 (Donnerstag) um 16 Uhr noch offen. Ist das erlaubt?
    **Antwort:** Nein, an diesem Tag ist um 14 Uhr Schluss. Ausnahmen gibt es etwa für Süßwaren, Naturblumen und
    Christbäume. -/
theorem frage_sbg_heiligabend_1600 :
    darfOffenSein beispielLaden .allgemein ⟨2026, 12, 24⟩ (Uhrzeit.um 16 0) = Wertung.nein := by
  decide +kernel

open AustrianLawLean.SbgOeffnV in
/-- **Frage:** Darf mein Geschäft in Salzburg am Sonntag, dem 20. Dezember 2026, um 10 Uhr offen sein?
    **Antwort:** Nein, außer es gehört zu den Ausnahmen (etwa Wintersportort, Innenstadtgeschäft, Bahnhof). Ob Ihr
    Standort dazugehört, sagt die Gemeinde oder die Bezirksverwaltungsbehörde. -/
theorem frage_sbg_sonntag :
    darfOffenSein beispielLaden .allgemein ⟨2026, 12, 20⟩ (Uhrzeit.um 10 0) = Wertung.nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesOeffnungszeiten
