import AustrianLawLean.Landesverfassung.Wien
import AustrianLawLean.Landesverfassung.Wahlrecht
import AustrianLawLean.Landesverfassung.Aufloesung
import AustrianLawLean.Landesverfassung.Volksrechte
import AustrianLawLean.Landesverfassung.Untersuchung

/-!
# Fragen: Landesverfassungen

Beispielfragen an die Module von AP 160 (Landesverfassung: Organe, Wahlrecht, Auflösung, Volksrechte, Untersuchungsausschüsse in den neun Ländern). Die Antworten gelten im Modell (siehe Dateikopf der Module); gelesen ist nur der Text der Landesverfassungen, nicht die Landtagswahlordnungen, Volksrechtegesetze und Geschäftsordnungen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesverfassungen

/-! ## Wahlalter -/

open Landesverfassung.Wahlrecht in
/-- **Frage:** Meine Tochter wird am Sonntag, dem 25. April 2027, sechzehn, und an diesem Tag ist die Landtagswahl in Oberösterreich. Darf sie wählen, und darf sie kandidieren?
    **Antwort:** Ja, wählen darf sie, kandidieren nicht: Art 16 Abs 2 Oö. L-VG verlangt, dass sie „spätestens am Tag der Wahl das 16. Lebensjahr vollenden“; das Modell lässt das Lebensjahr mit dem Beginn des Geburtstags vollendet sein (eine Lesart nach § 903 ABGB, ausgewiesen), am Tag davor wäre sie noch nicht wahlberechtigt. Wählbar sind nach Art 16 Abs 3 erst Landesbürger, die spätestens am Tag der Wahl das 18. Lebensjahr vollenden. Für Wien, Niederösterreich und Kärnten steht das Wahlalter nicht im Verfassungstext der Landesverfassung, dort entscheidet die Wahlordnung (nicht gelesen). -/
theorem frage_wahlalter_ooe :
    aktivesWahlrecht .oberoesterreich ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩ = .ja ∧
    aktivesWahlrecht .oberoesterreich ⟨2011, 4, 25⟩ ⟨2027, 4, 24⟩ = .nein ∧
    passivesWahlrecht .oberoesterreich ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩ = .nein ∧
    aktivesWahlrecht .wien ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩ = .nichtImVerfassungstext := by
  decide

/-! ## Volksbegehren -/

open Landesverfassung.Volksrechte in
/-- **Frage:** Bei der letzten Wahl zum Wiener Landtag waren (erfunden) 1 220 000 Personen wahlberechtigt. Reichen 58 000 Unterschriften für ein Volksbegehren?
    **Antwort:** Nein, § 131b Abs 1 WStV verlangt 5 v. H. der bei der letzten Wahl zum Landtag wahlberechtigt gewesenen Personen, das sind 61 000; das Modell rechnet ohne Rundung (`5 * 1 220 000 ≤ 100 * Unterschriften`). In Oberösterreich genügen dagegen 2 % (Art 59 Abs 3 Oö. L-VG), bei 1 150 000 Wahlberechtigten also 23 000. Ob die Unterschriften gültig sind und das Volksbegehren zulässig ist, prüft das Modell nicht. -/
theorem frage_volksbegehren_wien :
    volksbegehrenUrteil .wien { wahlberechtigte := 1220000, unterstuetzer := 58000 } = .nichtErreicht ∧
    volksbegehrenUrteil .wien { wahlberechtigte := 1220000, unterstuetzer := 61000 } = .erreichtDurch (.prozent 5) ∧
    volksbegehrenUrteil .oberoesterreich { wahlberechtigte := 1150000, unterstuetzer := 23000 } = .erreichtDurch (.prozent 2) := by
  decide

/-! ## Untersuchungsausschuss -/

open Landesverfassung.Untersuchung in
/-- **Frage:** Der Landtag von Niederösterreich hat 56 Mitglieder. Können 18 Abgeordnete einen Untersuchungsausschuss gegen den Willen der Mehrheit einsetzen lassen?
    **Antwort:** Nein, Art 33 Abs 1 NÖ LV 1979 verlangt den Antrag „eines Drittels der Mitglieder des Landtages“; ein Drittel von 56 sind 18⅔, also müssen es 19 Abgeordnete sein (das Modell rechnet `Mitglieder ≤ 3 * Antragsteller`, ohne Rundung). In Salzburg, Kärnten und im Burgenland (Art 46 Abs 1a Bgld. L-VG) genügt ein Viertel (neun von 36 Mitgliedern), in Wien 25 von 100; in Tirol verlangt Art 23 Abs 8 für den Beschluss des Landtages die Zustimmung von mindestens zehn Abgeordneten (das Modell liest das nicht als Minderheitsrecht; ob es eines ist, ist offen). -/
theorem frage_untersuchung_noe :
    urteilMitTabelle .niederoesterreich { unterstuetzer := 18 } = .nichtErreicht ∧
    urteilMitTabelle .niederoesterreich { unterstuetzer := 19 } = .erreichtDurch (.bruchteil 1 3) ∧
    urteilMitTabelle .salzburg { unterstuetzer := 9 } = .erreichtDurch (.bruchteil 1 4) ∧
    urteilMitTabelle .burgenland { unterstuetzer := 9 } = .erreichtDurch (.bruchteil 1 4) ∧
    urteilMitTabelle .tirol { unterstuetzer := 12 } = .nichtErreicht := by
  decide

/-! ## Auflösung des Landtages -/

open Landesverfassung.Aufloesung in
/-- **Frage:** Im Tiroler Landtag (36 Mitglieder) ist am Dienstag, dem 2. März 2027, ein Antrag auf Auflösung eingelangt. Kann der Landtag die Auflösung schon am Montag, dem 8. März 2027, mit 24 Stimmen gegen 12 beschließen?
    **Antwort:** Nein, nicht schon am 8. März: Art 28 Abs 1 der Tiroler Landesordnung lässt den Beschluss „frühestens am siebenten Tag nach dem Einlangen“ zu, das Modell liest das als 9. März 2027 (Einlangen plus sieben Tage, eine Lesart). Die Mehrheit wäre aber da: 24 gegen 12 sind genau zwei Drittel der abgegebenen Stimmen. Löst sich der Landtag am 9. März 2027 auf, ist die Wahl binnen drei Wochen, spätestens am 30. März 2027, auszuschreiben; für den Wahltag nennt Tirol keine Frist. -/
theorem frage_aufloesung_tirol :
    wartefristUrteil .tirol ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ = .verfehlt ∧
    wartefristUrteil .tirol ⟨2027, 3, 2⟩ ⟨2027, 3, 9⟩ = .gewahrt ∧
    aufloesungsquorum .tirol ⟨36, 36, 24, 12⟩ = .erfuellt ∧
    ausschreibungUrteil .tirol .selbstaufloesung ⟨2027, 3, 9⟩ ⟨2027, 3, 30⟩ = .gewahrt ∧
    ausschreibungUrteil .tirol .selbstaufloesung ⟨2027, 3, 9⟩ ⟨2027, 3, 31⟩ = .verfehlt := by
  decide +kernel

/-! ## Wien -/

open Landesverfassung.Wien in
/-- **Frage:** Ist der Bürgermeister von Wien zugleich Landeshauptmann, und ist der Gemeinderat zugleich Landtag?
    **Antwort:** Ja, nach Art 108 B-VG und § 114 Abs 1 WStV ist der Bürgermeister auch Landeshauptmann, der Stadtsenat auch Landesregierung und der Magistratsdirektor auch Landesamtsdirektor; nach § 113 Abs 1 ist der Gemeinderat auch Landtag. Das Modell ordnet diese fünf Organe eins zu eins zu: Jedes hat genau eine Landesfunktion, und umgekehrt (die übrigen Organe der Gemeinde sind nicht modelliert). Dass die Wahlperiode des Gemeinderates (fünf Jahre, § 13 Abs 1) zugleich die Gesetzgebungsperiode des Landtages ist, steht in § 113 Abs 2. -/
theorem frage_wien_doppelrolle :
    alsLandesorgan .buergermeister = .landeshauptmann ∧ alsLandesorgan .gemeinderat = .landtag ∧
    alsLandesorgan .stadtsenat = .landesregierung ∧ alsGemeindeorgan .landesamtsdirektor = .magistratsdirektor ∧
    wahlperiodeJahre = 5 := by
  decide

end AustrianLawLean.Fragen.Landesverfassungen
