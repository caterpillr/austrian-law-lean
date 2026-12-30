import AustrianLawLean.OoeLuftEG.Bewilligung
import AustrianLawLean.OoeLuftEG.Verfahren
import AustrianLawLean.OoeLuftEG.Abnahme
import AustrianLawLean.OoeLuftEG.Maengel
import AustrianLawLean.OoeLuftEG.Inspektion
import AustrianLawLean.OoeLuftEG.Strafen

/-!
# Fragen: Heizen und Lagern in Oberösterreich (Oö. Luftreinhalte- und Energietechnikgesetz 2002)

Beispielfragen an die Module zu §§ 19 bis 22, 28, 29a, 42 und 47. Die Antworten gelten unter den Annahmen der Module.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeLuftreinhaltung

/-- **Frage:** Sie wollen in Oberösterreich eine Gasheizung mit einem Flüssiggaslager für genau 35 kg errichten. Brauchen Sie dafür eine Bewilligung nach § 19?
    **Antwort:** Nein. Diese Bewilligung ist erst bei mehr als 35 kg nötig (§ 19 Abs 1 Oö. LuftEG 2002). -/
theorem frage_tank_35kg :
    AustrianLawLean.OoeLuftEG.Bewilligung.bewilligung19 ⟨2026, 12, 30⟩ (.verfluessigt 35000) false = some false := by
  decide

/-- **Frage:** Sie wollen in Oberösterreich einen Holzkessel mit 60 kW einbauen. Müssen Sie das vorher anzeigen?
    **Antwort:** Ja. Feuerungsanlagen für feste Brennstoffe sind ab 50 kW vor der Ausführung anzuzeigen (§ 21 Abs 1 Oö. LuftEG 2002). -/
theorem frage_holzkessel_60kw :
    AustrianLawLean.OoeLuftEG.Bewilligung.anzeigepflichtig ⟨2026, 12, 30⟩ (.festOderFluessig 60000 0) = some true := by
  decide

/-- **Frage:** Sie haben in Oberösterreich einen Holzkessel mit 60 kW ohne großen Öltank vollständig angezeigt, und die Behörde hat innerhalb von acht Wochen keinen Untersagungsbescheid abgeschickt. Dürfen Sie mit dem Einbau beginnen?
    **Antwort:** Ja. Wird innerhalb der Frist nicht untersagt, darf begonnen werden; bei einer Anlage mit 50 bis 400 kW beträgt die Frist acht Wochen (§ 21 Abs 3 und 5 Oö. LuftEG 2002). -/
theorem frage_schweigen :
    AustrianLawLean.OoeLuftEG.Verfahren.darfBeginnen ⟨2026, 6, 1⟩ ⟨2026, 8, 3⟩ .achtWochen none none .ja = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben in Oberösterreich eine Bewilligung nach § 19 für eine Gasfeuerung und noch nicht zu bauen begonnen. Die Bewilligung wurde am 15. März 2024 rechtskräftig. Ist sie am 16. März 2027 erloschen, wenn Sie keine Verlängerung beantragt haben?
    **Antwort:** Ja. Mit der Errichtung muss binnen drei Jahren nach der Rechtskraft begonnen werden (§ 20 Abs 1 Z 1 Oö. LuftEG 2002). -/
theorem frage_ooeluftreinhaltung_erloschen :
    AustrianLawLean.OoeLuftEG.Verfahren.beginnErloschen ⟨2024, 3, 15⟩ 0 none ⟨2027, 3, 16⟩ none = some .erloschen := by
  decide +kernel

/-- **Frage:** Ihre Holzheizung mit 30 kW in Oberösterreich war zwei Jahre stillgelegt. Müssen Sie sie vor dem Wiedereinschalten überprüfen lassen?
    **Antwort:** Nein. Nach § 22 ist das für feste Brennstoffe unter 50 kW erst nach mehr als drei Jahren Stillstand nötig (§ 22 Abs 1 Oö. LuftEG 2002; die wiederkehrende Überprüfung nach § 25 kann trotzdem fällig sein). -/
theorem frage_stillstand_holz :
    AustrianLawLean.OoeLuftEG.Abnahme.ueberpruefungNoetig ⟨2027, 6, 1⟩ ⟨true, false⟩ (.wiederinbetriebnahme ⟨2025, 6, 1⟩) = some .nein := by
  decide +kernel

/-- **Frage:** In Oberösterreich liegt für Ihre neue Holzheizung (ohne Erdgasanschluss) noch kein Abnahmebefund vor, aber eine vorläufige Bestätigung. Reicht das als Nachweis für die Inbetriebnahme?
    **Antwort:** Ja. Seit 1. Mai 2026 genügt als Nachweis auch eine vorläufige Bestätigung der Voraussetzungen (§ 22 Abs 5 Oö. LuftEG 2002). Ob die Anlage sonst betrieben werden darf (etwa wegen einer nötigen Bewilligung oder Anzeige), ist hier nicht geprüft. -/
theorem frage_vorlaeufig :
    AustrianLawLean.OoeLuftEG.Abnahme.betriebZulaessigNachNachweis ⟨2026, 12, 30⟩ false .vorlaeufigeBestaetigung = some .ja := by
  decide

/-- **Frage:** Bei der Überprüfung Ihres Heizkessels in Oberösterreich wird ein Mangel festgestellt, den ein Installateur durch eine Reparatur beheben kann. Darf der Prüfer Ihnen dafür zehn Wochen Zeit geben?
    **Antwort:** Nein. Die Frist darf acht Wochen nicht übersteigen (§ 28 Abs 1 und 1a Oö. LuftEG 2002). -/
theorem frage_zehn_wochen :
    AustrianLawLean.OoeLuftEG.Maengel.hoechstfrist ⟨2026, 12, 30⟩ ⟨false, 100000, false, 10, 0⟩ = some (.wochen 8) := by
  decide

/-- **Frage:** Ihre Heizung in Oberösterreich hat genau 100 kW und wird mit Gas betrieben. Ist klar, ob sie alle vier oder alle sechs Jahre zur Inspektion muss?
    **Antwort:** Das ist offen. Das Gesetz sagt „bis zu 100 kW“ alle sechs Jahre und „ab 100 kW“ alle vier Jahre (§ 29a Abs 1 Oö. LuftEG 2002). -/
theorem frage_hundert_kw :
    AustrianLawLean.OoeLuftEG.Inspektion.inspektion ⟨2026, 12, 30⟩ 100000 .gas false false = some .offen := by
  decide

/-- **Frage:** Sie heizen in Oberösterreich verbotenen Brennstoff. Kann die Behörde den Brennstoff für verfallen erklären?
    **Antwort:** Ja. Bei einer Übertretung nach § 47 Abs 2 Z 1, 2 oder 4 kann der Verfall ausgesprochen werden (§ 47 Abs 4 Oö. LuftEG 2002). -/
theorem frage_ooeluftreinhaltung_verfall :
    AustrianLawLean.OoeLuftEG.Strafen.verfallMoeglich ⟨2026, 12, 30⟩ .brennstoffVerbot47Z2 true = some true := by
  decide

/-- **Frage:** Sie lagern in Oberösterreich in einem Raum 80 l einer brennbaren Flüssigkeit der Gefahrenkategorie 2 und 400 l einer Flüssigkeit der Kategorie 4. Sie ist nicht mit einer Heizung verbunden und braucht keine Genehmigung nach Gewerbe- oder Abfallrecht; auch anderes Landesrecht stellt die Einhaltung der Lagervorschriften nicht schon sicher. Müssen Sie diese Lagerstätte anzeigen?
    **Antwort:** Ja. Mehr als 50 l der Kategorie 2 zusammen mit mehr als 300 l der Kategorie 4 sind anzeigepflichtig (§ 42 Abs 2 Oö. LuftEG 2002). -/
theorem frage_lagerung :
    AustrianLawLean.OoeLuftEG.Bewilligung.lagerAnzeige ⟨2026, 12, 30⟩ AustrianLawLean.OoeLuftEG.Bewilligung.musterKeineAusnahme ⟨0, 80, 0, 400⟩ = some .ja := by
  decide

end AustrianLawLean.Fragen.OoeLuftreinhaltung
