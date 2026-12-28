import AustrianLawLean.KFG.Geltung
import AustrianLawLean.KFG.Tuning
import AustrianLawLean.KFG.Blaulicht
import AustrianLawLean.KFG.HistorischeFahrzeuge
import AustrianLawLean.KFG.Zusatzlichter
import AustrianLawLean.KFG.TachoUndKilometerstand
import AustrianLawLean.KFG.Bremsen
import AustrianLawLean.KFG.Ausruestung
import AustrianLawLean.KFG.Autoimport
import AustrianLawLean.KFG.Einzelgenehmigung
import AustrianLawLean.KFG.Typenschein
import AustrianLawLean.KFG.Fahrzeugteile

/-!
# Fragen: Auto umbauen, importieren und richtig ausrüsten

Alltagsfragen dazu, was in Österreich als Kraftfahrzeug gilt, welche Umbauten und Lichter erlaubt sind, wie ein Auto aus dem Ausland Papiere bekommt und was für Oldtimer gilt (§§ 1 bis 35 KFG). Die Antworten gelten im Modell (siehe Dateikopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AutoUmbauUndImport

open AustrianLawLean.KFG
open AustrianLawLean.Grundlagen (Datum)

open Geltung in
/-- **Frage:** Mein E-Bike hat 500 Watt. Ist es in Österreich noch ein Fahrrad?
    **Antwort:** Nein, auf der Straße ist es ein Kraftfahrzeug (§ 1 Abs 2a KFG). Ein Fahrrad bleibt es nur bis 250 Watt und 25 km/h. Beides muss eingehalten sein. Für ein Kraftfahrzeug brauchen Sie in der Regel Zulassung, Versicherung und Führerschein. -/
theorem frage_ebike_500_watt :
    istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.ebike 500 25 false) = .ja ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.ebike 250 25 false) = .nein ∧ istKraftfahrzeug ⟨2026, 12, 28⟩ .ja (.ebike 250 26 false) = .ja := by decide

open Tuning in
/-- **Frage:** Darf ich mein Auto in Österreich chippen lassen?
    **Antwort:** Nur mit Prüfbericht für Ihr Auto. Die Abgaswerte müssen eingehalten sein, und es darf nicht mehr Treibhausgase ausstoßen (§ 33 KFG). Kann das Tuning die Sicherheit oder die Abgase beeinflussen, müssen Sie es dem Landeshauptmann anzeigen. Fehlt eine der Bedingungen, darf die Werkstatt es nicht einmal anbieten. -/
theorem frage_chiptuning :
    folge (.chipTuning true true true) .ja false .nein = .anzeigeUndGenehmigung ∧ folge (.chipTuning false true true) .ja false .nein = .verboten ∧ folge (.chipTuning true false true) .ja false .nein = .verboten ∧ folge (.chipTuning true true false) .ja false .nein = .verboten ∧ anbietenVerboten (.chipTuning false true true) = true := by decide

open Tuning in
/-- **Frage:** Ich habe ein umgebautes Auto gekauft und der Umbau wurde in Österreich nie gemeldet. Muss ich ihn anzeigen?
    **Antwort:** Die Anzeigepflicht trifft den, auf den das Auto beim Umbau zugelassen war, nicht Sie als späteren Käufer (§ 33 KFG). War das Auto damals nicht zugelassen, trifft sie den Besitzer. Ob Sie mit dem nicht genehmigten Umbau fahren dürfen, ist eine andere Frage. Klären Sie das vorher mit der Prüfstelle des Landes. -/
theorem frage_umbau_vom_vorbesitzer :
    mussAnzeigen true .spaetererKaeufer = false ∧ mussAnzeigen true .besitzerBeimUmbau = true ∧ mussAnzeigen false .besitzerOhneZulassung = true := by decide

open Blaulicht in
/-- **Frage:** Ich bin bei der Freiwilligen Feuerwehr. Darf ich in Österreich an meinem Privatauto ein Blaulicht anbringen?
    **Antwort:** Ohne Bewilligung nicht (§ 20 KFG). Von selbst erlaubt ist es an Fahrzeugen der Feuerwehr. Für das eigene Auto kann der Landeshauptmann eine Bewilligung erteilen, wenn die Fahrten der Feuerwehr dienen, öffentliches Interesse besteht und nichts dagegen spricht. -/
theorem frage_blaulicht_feuerwehr :
    blaulichtErlaubt .andere false = .nein ∧ blaulichtErlaubt .feuerwehr false = .ja ∧ bewilligen .feuerwehr .ja .nein = .ja ∧ bewilligen .feuerwehr .nein .nein = .nein ∧ bewilligen .feuerwehr .ja .ja = .nein := by decide

open Zusatzlichter in
/-- **Frage:** Ist eine Unterbodenbeleuchtung am Auto in Österreich erlaubt?
    **Antwort:** Nicht ohne Bewilligung (§ 20 KFG). Die Behörde darf sie nur bei dringendem Bedarf erteilen. Dass es gut aussieht, genügt nicht. Ohne Bewilligung erlaubt sind zum Beispiel Nebelscheinwerfer, am Auto höchstens zwei. -/
theorem frage_unterbodenlicht :
    ohneBewilligung .andere = false ∧ bewilligen .nein .nein .nein = .nein ∧ bewilligen .ja .nein .nein = .ja ∧ ohneBewilligung .nebelSuchArbeitslicht = true ∧ nebelscheinwerferRichtig true 2 700 700 = true ∧ nebelscheinwerferRichtig true 3 700 700 = false := by decide

open HistorischeFahrzeuge in
/-- **Frage:** Wie oft darf ich in Österreich mit meinem Oldtimer fahren?
    **Antwort:** Mit einem als historisch genehmigten Auto an höchstens 120 Tagen im Jahr, mit einem Motorrad an 60 (§ 34 KFG). Sie müssen ein Fahrtenbuch führen und es drei Jahre ab dem letzten Eintrag aufheben. -/
theorem frage_oldtimer_tage :
    verwendungErlaubt .kraftwagen 120 = true ∧ verwendungErlaubt .kraftwagen 121 = false ∧ verwendungErlaubt .kraftrad 60 = true ∧ verwendungErlaubt .kraftrad 61 = false ∧ fahrtenbuchRichtig false false false = false ∧ aufbewahrenBis ⟨2026, 10, 4⟩ = ⟨2029, 10, 4⟩ := by decide +kernel

open Autoimport in
/-- **Frage:** Ich kaufe ein gebrauchtes Auto in Deutschland. Wer trägt es in Österreich in die Genehmigungsdatenbank ein und was kostet das?
    **Antwort:** Der österreichische Vertreter der Marke, für höchstens 180 Euro samt Umsatzsteuer (§ 28b KFG). Gibt es keinen oder lässt er Sie warten, beantragen Sie die Eintragung beim Landeshauptmann. Sie brauchen die Übereinstimmungsbescheinigung (COC). Hat die Behörde in Deutschland sie eingezogen, genügt die deutsche Zulassungsbescheinigung. Die Steuern sind darin nicht enthalten. -/
theorem frage_auto_aus_deutschland :
    traegtEin ⟨true, true, true, false⟩ = .vertreter ∧ traegtEin ⟨true, false, true, true⟩ = .landeshauptmann ∧ traegtEin ⟨false, false, true, true⟩ = .landeshauptmann ∧ entgeltErlaubt 18000 = true ∧ entgeltErlaubt 18001 = false ∧ papierReicht true false false false = true ∧ papierReicht false true true true = true := by decide

open Autoimport in
/-- **Frage:** Mein Auto aus Italien hat dort eine gültige technische Prüfung. Brauche ich in Österreich vor der Eintragung trotzdem ein Pickerl?
    **Antwort:** Nein. Eine positive Untersuchung nach EU-Recht ersetzt das Gutachten, solange nach österreichischen Fristen keine weitere Prüfung fällig geworden ist (§ 28b Abs 5 KFG). Ohne sie trägt der Landeshauptmann ein Auto, dessen Prüfung schon fällig war, nicht ein. -/
theorem frage_import_pickerl :
    gutachtenVorEintragung .landeshauptmann true ⟨2026, 12, 28⟩ = true ∧ gutachtenNachgewiesen false true false = true ∧ gutachtenNachgewiesen false true true = false ∧ gutachtenNachgewiesen false false false = false := by decide

open TachoUndKilometerstand in
/-- **Frage:** Der Tacho meines Autos wird getauscht. Darf der Kilometerstand in Österreich danach bei null beginnen?
    **Antwort:** Nein, nicht bei einem elektronischen Zähler (§ 24 Abs 11 KFG). Der bisherige Stand muss eingestellt werden. Den Kilometerstand zurückzudrehen oder sonst zu verfälschen ist immer verboten. -/
theorem frage_kilometerstand :
    eingriffErlaubt (.reparaturOderTausch true 184000 0) = .nein ∧ eingriffErlaubt (.reparaturOderTausch true 184000 184000) = .ja ∧ eingriffErlaubt .verfaelschen = .nein := by decide

open Bremsen Ausruestung in
/-- **Frage:** Braucht mein kleiner Pkw-Anhänger in Österreich ein Sicherungsseil?
    **Antwort:** Ja, wenn er beim Abreißen nicht von selbst bremst (§ 13 Abs 5 KFG). So ein Anhänger darf höchstens 1.500 kg Gesamtgewicht haben und nur eine Achse oder zwei eng beieinander. Ist er schwerer, muss er beim Abreißen selbst bremsen (§ 6 Abs 12 KFG). -/
theorem frage_sicherungsseil :
    sicherungsverbindungNoetig false false false = true ∧ sicherungsverbindungNoetig true false false = false ∧ abreissbremseNoetig ⟨1500, false, false⟩ .eine true = false ∧ abreissbremseNoetig ⟨1501, false, false⟩ .eine true = true ∧ abreissbremseNoetig ⟨1500, false, false⟩ .eine false = true ∧ abreissbremseNoetig ⟨1500, false, false⟩ (.zwei 101) true = true := by decide

open Einzelgenehmigung in
/-- **Frage:** Mein Wohnmobil hat 4.000 kg Höchstgewicht. Kann ich es in Österreich auf 3.500 kg ablasten lassen?
    **Antwort:** Ja, auf Antrag (§ 28 Abs 3a KFG). Die Behörde setzt das Gesamtgewicht bis hinunter auf 80 Prozent des Höchstgewichts fest. Das reicht bis zu einem Höchstgewicht von 4.375 kg. Danach dürfen Sie das Fahrzeug auch nur mehr bis 3.500 kg beladen. -/
theorem frage_ablasten :
    gewichtAufAntrag .uebliches 4000 18000 3500 = .ja ∧ gewichtAufAntrag .uebliches 4375 18000 3500 = .ja ∧ gewichtAufAntrag .uebliches 4376 18000 3500 = .nein := by decide

open Typenschein in
/-- **Frage:** Ich verkaufe mein stark umgebautes Auto in Österreich. Gebe ich dem Käufer den alten Typenschein mit?
    **Antwort:** Nein, wenn wesentliche technische Merkmale verändert wurden (§ 30 Abs 1a KFG). Dann liefern Sie ihn vor dem Verkauf bei der Behörde ab, die zuletzt den Zulassungsschein ausgestellt hat. Sonst bekommt ihn der Käufer. -/
theorem frage_typenschein_nach_umbau : beimVerkauf true = .abliefern ∧ beimVerkauf false = .weitergeben := by decide

open Fahrzeugteile in
/-- **Frage:** Darf ich in Österreich einen Motorradhelm ohne Prüfzeichen tragen oder im Internet verkaufen?
    **Antwort:** Beides nicht (§ 5 KFG). Der Helm braucht ein vollständiges und lesbares Genehmigungszeichen. Ein Inserat für viele Leute zählt schon als Verkauf. Ein Zeichen, das Österreich nach internationalen Verträgen anerkennt, genügt. -/
theorem frage_helm_ohne_pruefzeichen :
    erlaubt .sturzhelm .verwenden .keine true false .keine = false ∧ erlaubt .sturzhelm .verkaufen .keine true false .keine = false ∧ giltAlsFeilbieten .groessererKreis = .ja ∧ erlaubt .sturzhelm .verwenden .vereinbarung true true .keine = true ∧ erlaubt .sturzhelm .verwenden .vereinbarung true false .keine = false := by decide

end AustrianLawLean.Fragen.AutoUmbauUndImport
