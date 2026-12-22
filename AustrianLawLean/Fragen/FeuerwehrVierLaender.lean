import AustrianLawLean.WrFwG.Dienstpflicht
import AustrianLawLean.BgldFwG.Dienstpflicht
import AustrianLawLean.SbgFwG.Dienstpflicht
import AustrianLawLean.TirFwG.Dienstpflicht

/-!
# Fragen: Feuerwehrgesetze Wien, Burgenland, Salzburg und Tirol (Altersgrenzen)

Beispielfragen an die Module der Familie „Feuerwehrgesetze der Länder ohne Modell“ (Wien, Burgenland, Salzburg, Tirol).
Die Antworten gelten im Modell: Sie sagen nur, was das Alter betrifft, und stützen sich auf die Lesarten im Dateikopf
der jeweiligen Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeuerwehrVierLaender

open AustrianLawLean.WrFwG.Dienstpflicht
open AustrianLawLean.BgldFwG.Dienstpflicht
open AustrianLawLean.SbgFwG.Dienstpflicht
open AustrianLawLean.TirFwG.Dienstpflicht

/-- **Frage:** Ich bin 17 Jahre alt und wohne in Wien. Erfülle ich die Altersvoraussetzung für die Aufnahme in eine Freiwillige Feuerwehr?
    **Antwort:** Ja, was das Alter betrifft. Nach § 5 Abs 4 W-FWG beträgt das Mindestalter 17 Jahre. Der Wohnsitz und die übrigen Voraussetzungen
    (Eignung, Leumund, Zustimmung der gesetzlichen Vertretung bei Minderjährigen) prüft das Modell nicht. -/
theorem frage_wien_mit_17 : wienAufnahmeAlter 17 = true := by decide

/-- **Frage:** Ich bin in Wien 51 Jahre alt. Kann ich nach dem Alter noch in eine Freiwillige Feuerwehr aufgenommen werden?
    **Antwort:** Nein, nicht nach dem Alter. Das Höchstalter nach § 5 Abs 4 W-FWG ist 50 Jahre; das Modell liest die Grenze einschließend
    (Lesart im Dateikopf). -/
theorem frage_wien_mit_51 : wienAufnahmeAlter 51 = false := by decide

/-- **Frage:** Ich bin 15 Jahre alt und möchte im Burgenland als aktives Mitglied in die Feuerwehr eintreten. Geht das nach dem Alter?
    **Antwort:** Nein, nicht als aktives Mitglied. Nach § 41 Abs 3 Z 3 Bgld. FwG 2019 muss das 16. Lebensjahr vollendet sein. Mit 15 Jahren
    kann ich aber in die Feuerwehrjugend aufgenommen werden (§ 41 Abs 4), sofern ich gesundheitlich geeignet bin und die gesetzliche Vertretung
    zustimmt (§ 41 Abs 2 und 4; nicht modelliert). -/
theorem frage_bgld_mit_15 : bglAktivAlter 15 = false ∧ bglJugendAlter 15 = true := by decide

/-- **Frage:** Ich bin im Burgenland am 15. März 1956 geboren. Werde ich im Mai 2026 nach dem Alter Reserve sein?
    **Antwort:** Ja. Nach § 41 Abs 5 Bgld. FwG 2019 tritt die Person mit Ablauf des Monats, der auf den Monat der Vollendung des 70. Lebensjahres
    folgt, in den Reservestand über. Im April 2026 bin ich dagegen noch aktiv. Das Modell liest die Frist monatsgenau (Lesart im Dateikopf). -/
theorem frage_bgld_reserve_mai_2026 :
    bglReserveStand 1956 3 2026 4 = false ∧ bglReserveStand 1956 3 2026 5 = true := by decide

/-- **Frage:** Ich bin in Salzburg 10 Jahre alt. Kann ich in die Feuerwehrjugend aufgenommen werden?
    **Antwort:** Ja, was das Alter betrifft. Nach § 5 Abs 3 Salzburger FwG 2018 beginnt die Mitgliedschaft in der Feuerwehrjugend frühestens mit
    dem vollendeten 10. Lebensjahr. -/
theorem frage_sbg_mit_10 : sbgJugendAlter 10 = true := by decide

/-- **Frage:** Ich bin in Salzburg 70 Jahre alt und aktives Mitglied der Feuerwehr. Muss ich in die nicht aktive Mitgliedschaft überstellt werden?
    **Antwort:** Ja, nach § 5 Abs 6 lit a Salzburger FwG 2018 ist ein aktives Mitglied mit der Vollendung des 70. Lebensjahres in die nicht aktive
    Mitgliedschaft zu überstellen. Eine Überstellung aus anderen Gründen (§ 5 Abs 6 lit b und c) prüft das Modell nicht. -/
theorem frage_sbg_ueberstellung_70 : sbgUeberstellungFaellig 70 = true := by decide

/-- **Frage:** Ich bin in Tirol 61 Jahre alt. Kann ich zu einem Mitglied einer Pflichtfeuerwehr bestellt werden?
    **Antwort:** Nein, nach dem Alter nicht. § 5 Abs 3 lit a Landes-Feuerwehrgesetz 2001 schließt Personen aus, die das 60. Lebensjahr überschritten haben;
    das Modell liest die Grenze so, dass ich mit 61 ausgeschlossen bin (die Lesart für das Alter 60 steht im Dateikopf). Die übrigen Ausschlüsse prüft das Modell nicht. -/
theorem frage_tir_pflicht_61 : tirPflichtAlter 61 = false := by decide

/-- **Frage:** Ich bin in Tirol 1960 geboren. Ist mein aktiver Dienst im Jahr 2026 noch nicht beendet?
    **Antwort:** Nein. Nach § 17 Abs 1 Landes-Feuerwehrgesetz 2001 endet der aktive Dienst jedenfalls mit dem Ablauf des Jahres,
    in dem ich das 65. Lebensjahr vollende, also 2025. Im Jahr 2026 ist er altersbedingt beendet (Lesart: Kalenderjahre, im Dateikopf). -/
theorem frage_tir_aktiv_2026 : tirAktivImJahr 1960 2026 = false := by decide

end AustrianLawLean.Fragen.FeuerwehrVierLaender
