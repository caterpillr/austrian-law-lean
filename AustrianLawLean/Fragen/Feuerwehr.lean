import AustrianLawLean.WrFwG.Mitglieder
import AustrianLawLean.WrFwG.Betrieb
import AustrianLawLean.TirLFG.Mitglieder
import AustrianLawLean.TirLFG.Kosten
import AustrianLawLean.SbgFwG.Mitglieder
import AustrianLawLean.SbgFwG.Kosten
import AustrianLawLean.BgldFwG.Mitglieder
import AustrianLawLean.BgldFwG.Kosten

/-!
# Fragen: Freiwillige Feuerwehr in Wien, Tirol, Salzburg und dem Burgenland

Beispielfragen an die Module `WrFwG`, `TirLFG`, `SbgFwG` und `BgldFwG`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Feuerwehr

/-! ## Mitglied werden und Mitglied bleiben -/

open WrFwG.Mitglieder in
/-- **Frage:** Ich bin in Wien am 1. Juli 2009 geboren und möchte am 13. Dezember 2026, mit 17 Jahren, zur Freiwilligen Feuerwehr. Ich wohne im Gebiet, bin nicht vorbestraft und gesund. Brauche ich die Zustimmung meiner Eltern?
    **Antwort:** Ja, nach § 5 Abs 4 W-FWG dürfen Minderjährige nur mit Zustimmung der gesetzlichen Vertretung aufgenommen werden; mit 17 sind Sie minderjährig. Mit Zustimmung (und bejahter Eignung und gutem Leumund, die das Modell als
    Wertungen offenlässt) ist die Aufnahme zulässig, ohne Zustimmung nicht. -/
theorem frage_wien_zustimmung :
    aufnahme ⟨⟨2009, 7, 1⟩, true, false, true, .ja, .ja⟩ ⟨2026, 12, 13⟩ = .ja ∧
    aufnahme ⟨⟨2009, 7, 1⟩, true, false, false, .ja, .ja⟩ ⟨2026, 12, 13⟩ = .nein := by
  decide

open WrFwG.Mitglieder in
/-- **Frage:** Ich bin am 10. März 1976 geboren. Kann ich mich am 10. März 2026, meinem 50. Geburtstag, noch bei einer Wiener Freiwilligen Feuerwehr melden?
    **Antwort:** Offen nach dem Wortlaut; nach der im Modell gewählten Lesart ja („Höchstalter von 50 Jahren“ heißt: das 51. Lebensjahr ist noch nicht vollendet); zu alt wären Sie dann erst ab dem 10. März 2027, Ihrem 51. Geburtstag. Der Wortlaut des § 5 Abs 4 W-FWG nennt den Tag nicht,
    nach der engeren Lesart wären Sie am 50. Geburtstag schon zu alt. -/
theorem frage_wien_hoechstalter :
    aufnahmealterErfuellt ⟨1976, 3, 10⟩ ⟨2026, 3, 10⟩ = true ∧ aufnahmealterErfuellt ⟨1976, 3, 10⟩ ⟨2027, 3, 10⟩ = false := by
  decide

open TirLFG.Mitglieder in
/-- **Frage:** Ich bin in Tirol am 1. Juni 1962 geboren und bei der Freiwilligen Feuerwehr aktiv. Darf ich am 31. Dezember 2027 noch aktiven Dienst leisten, und am 1. Jänner 2028?
    **Antwort:** Ja am 31. Dezember 2027 (sofern Ihr Dienst nicht vorher aus anderem Grund geendet hat), nein am 1. Jänner 2028: Der aktive Dienst endet spätestens mit dem Ablauf des Jahres, in dem Sie das 65. Lebensjahr vollenden (§ 17 Abs 1 LFG 2001); danach gehören Sie der Reserve an, sofern Sie nicht auf eigenes Ansuchen außer Dienst gestellt werden. -/
theorem frage_tirol_aktivdienst :
    imAktivdienst ⟨1962, 6, 1⟩ ⟨2027, 12, 31⟩ = .ja ∧ imAktivdienst ⟨1962, 6, 1⟩ ⟨2028, 1, 1⟩ = .nein := by
  decide

open TirLFG.Mitglieder in
/-- **Frage:** In unserer Tiroler Gemeinde finden sich nur 15 Beitrittswillige für eine neue Freiwillige Feuerwehr. Genügt das?
    **Antwort:** Offen: Nach § 2 Abs 2 LFG 2001 sind 20 Mitglieder die Regel (eine Löschgruppe mit doppelter Besetzung, nach der Lesart des Modells), mit nur einer Löschgruppe (ab 10 Mitgliedern) geht es nur, wenn die Ausrüstung die Aufgaben sicherstellt;
    ob das so ist, entscheidet das Modell nicht. -/
theorem frage_tirol_mindeststaerke :
    mindeststaerkeErfuellt 15 .offen = .offen ∧ mindeststaerkeErfuellt 20 .nein = .ja ∧ mindeststaerkeErfuellt 9 .ja = .nein := by
  decide

open SbgFwG.Mitglieder in
/-- **Frage:** Ich bin am 20. Juni 2011 geboren (Salzburg). Kann ich am 20. Juni 2026 in den aktiven Dienst der Freiwilligen Feuerwehr, und wann endet das?
    **Antwort:** Ja, was das Alter betrifft: Ab Ihrem 15. Geburtstag erfüllen Sie die Altersvoraussetzung des § 7 Abs 1 lit a Salzburger Feuerwehrgesetz 2018 (am 19. Juni noch nicht); sie endet mit Beginn Ihres 70. Geburtstags, hier am 20. Juni 2081 (dann sind Sie nach § 5 Abs 6 in die nicht aktive Mitgliedschaft zu überstellen). Ob Sie körperlich und geistig
    geeignet und verlässlich sind, ist davon unabhängig. -/
theorem frage_salzburg_aktivalter :
    aktivalterErfuellt ⟨2011, 6, 20⟩ ⟨2026, 6, 19⟩ = .nein ∧ aktivalterErfuellt ⟨2011, 6, 20⟩ ⟨2026, 6, 20⟩ = .ja ∧
    aktivalterErfuellt ⟨2011, 6, 20⟩ ⟨2081, 6, 19⟩ = .ja ∧ aktivalterErfuellt ⟨2011, 6, 20⟩ ⟨2081, 6, 20⟩ = .nein := by
  decide

open SbgFwG.Mitglieder in
/-- **Frage:** In unserer Salzburger Feuerwehr sind 30 Mitglieder wahlberechtigt, aber nur 19 zur Wahl des Ortsfeuerwehrkommandanten gekommen. Kann gewählt werden?
    **Antwort:** Nein, nicht sofort: Es müssen mindestens zwei Drittel anwesend sein (20 von 30); nach einer halben Stunde Zuwarten wird aber ohne Rücksicht auf die Anzahl der Anwesenden gewählt (§ 9 Abs 1 Salzburger Feuerwehrgesetz 2018). -/
theorem frage_salzburg_wahl :
    wahlMoeglich 30 19 false = false ∧ wahlMoeglich 30 19 true = true ∧ wahlMoeglich 30 20 false = true := by
  decide

open TirLFG.Mitglieder in
/-- **Frage:** Ich bin in Tirol am 1. Jänner 1962 geboren und bei der Freiwilligen Feuerwehr aktiv. Endet mein aktiver Dienst mit 31. Dezember 2026 oder mit 31. Dezember 2027?
    **Antwort:** Offen: Das hängt daran, ob Sie das 65. Lebensjahr mit Ablauf des 31. Dezember 2026 (VwGH 95/08/0240) oder erst an Ihrem Geburtstag 2027 vollenden (VwGH 84/03/0354); § 17 Abs 1 LFG 2001 knüpft an das Jahr der Vollendung an. Bis 31. Dezember 2026 sind Sie jedenfalls aktiv, ab 1. Jänner 2028 jedenfalls nicht mehr. -/
theorem frage_tirol_erster_jaenner :
    imAktivdienst ⟨1962, 1, 1⟩ ⟨2026, 12, 31⟩ = .ja ∧ imAktivdienst ⟨1962, 1, 1⟩ ⟨2027, 6, 1⟩ = .offen ∧ imAktivdienst ⟨1962, 1, 1⟩ ⟨2028, 1, 1⟩ = .nein := by
  decide +kernel

open BgldFwG.Mitglieder in
/-- **Frage:** Ich wurde in Burgenland zu 12 Monaten Freiheitsstrafe (bedingt, vorsätzliche Tat) verurteilt und möchte aktives Mitglied werden. Darf ich?
    **Antwort:** Ja, dieses Urteil allein steht dem nicht entgegen: Es schließt Sie nach § 41 Abs 3 Z 5 lit a Bgld. FwG 2019 nicht aus (die Strafe ist nicht „mehr als einjährig“ und nicht mehr als sechs Monate unbedingt); bei 12 Monaten und einem Tag wäre es anders. Andere Voraussetzungen
    (Mindestalter 16, bei Minderjährigen die Zustimmung, Tauglichkeit, Wohnsitz, keine weitere Mitgliedschaft, die verlangte Strafregisterbescheinigung vorgelegt) bleiben; angenommen ist außerdem, dass es kein Delikt der §§ 169 oder 201 bis 217 StGB war. -/
theorem frage_bgld_vorstrafe :
    Verurteilung.schliesstAus ⟨true, ⟨12, 0⟩, ⟨0, 0⟩, false⟩ = false ∧ Verurteilung.schliesstAus ⟨true, ⟨12, 1⟩, ⟨0, 0⟩, false⟩ = true := by
  decide

open BgldFwG.Mitglieder in
/-- **Frage:** Kann in Burgenland 2027 noch am 1. März eine Ortsfeuerwehrkommandantin oder ein Ortsfeuerwehrkommandant in der regelmäßigen Wahl gewählt werden?
    **Antwort:** Nein, nach dem Wortlaut des § 68 Abs 2 Z 1 Bgld. FwG 2019 ist die Wahl „zwischen 1. Jänner und 28. Februar“ abzuhalten. 2027 ist nach § 89 Abs 4 (erstmals 2021, Periode sechs Jahre) das nächste Wahljahr. Außerordentliche Wahlen sind nicht modelliert. **Lesart:** Obwohl der 28. Februar 2027 ein Sonntag ist, rückt das Fensterende nicht auf den 1. März. -/
theorem frage_bgld_wahltermin :
    Ebene.imFenster .feuerwehr ⟨2027, 1, 1⟩ = .ja ∧ Ebene.imFenster .feuerwehr ⟨2027, 2, 28⟩ = .ja ∧
    Ebene.imFenster .feuerwehr ⟨2027, 3, 1⟩ = .nein := by
  decide

/-! ## Kosten und Strafen -/

open WrFwG.Betrieb in
/-- **Frage:** Ich will in Wien eine Betriebsfeuerwehr aufstellen. Ist die Anzeige am 2. März 2026 noch rechtzeitig, wenn die Absicht am 2. Februar 2026 gefasst wurde, und am 3. März 2026?
    **Antwort:** Offen nach dem Wortlaut, weil er den Beginn der Frist nicht nennt; zählt man ab der Absicht (Lesart des Modells), ja am 2. März 2026, nein am 3. März 2026: Die Anzeige ist binnen vier Wochen zu erstatten (§ 14 Abs 2 W-FWG; im Modell 28 Tage); die Verletzung ist strafbar (Strafrahmen bis 3 600 Euro nach § 16 Abs 1a). -/
theorem frage_wien_anzeige :
    anzeigeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 3⟩ = .nein ∧
    Uebertretung.betriebsfeuerwehr.hoechststrafeCent = 360000 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

open BgldFwG.Kosten in
/-- **Frage:** Die Feuerwehr im Burgenland hat bei einem Brand mein Haus gelöscht und dabei Schaummittel verbraucht. Muss ich etwas zahlen?
    **Antwort:** Ja, aber nur für die verbrauchten Sondereinsatzmittel (Schaummittel; „jedenfalls zu ersetzen“, § 64 Abs 1 Satz 2 Bgld. FwG 2019); den Einsatz selbst bei einem Brand nach § 64 Abs 1 Satz 1 Z 1 nicht. Anders, wenn Sie den Einsatz vorsätzlich oder grob fahrlässig verursacht oder ohne hinreichenden Grund veranlasst haben: Dann sind die Kosten des Einsatzes und die Schäden zu ersetzen (§ 64 Abs 3). -/
theorem frage_bgld_brand : Anlass.brand.kostenfolge = .nurSondereinsatzmittel := by decide

open SbgFwG.Kosten in
/-- **Frage:** Der Salzburger Feuerwehr entstanden durch einen von mir verschuldeten Einsatz Kosten (§ 37 Abs 3), die ich nach dem Tarif mit 100 Euro ersetzen soll. Darf die Gemeinde mehr verlangen?
    **Antwort:** Ja, aber nur, wenn die Gemeindevertretung für den höheren Tarif einen Beschluss gefasst hat (§ 37 Abs 5 Salzburger Feuerwehrgesetz 2018); ohne Beschluss nicht mehr als der Tarif. Ein höherer Betrag ist dabei als höherer Tarif gelesen (**Lesart**). -/
theorem frage_salzburg_tarif :
    tarifErsatz .ja true 10001 10000 false = .nein ∧ tarifErsatz .ja true 10001 10000 true = .ja ∧ tarifErsatz .ja true 10000 10000 false = .ja := by
  decide

end AustrianLawLean.Fragen.Feuerwehr
