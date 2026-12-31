import AustrianLawLean.NOeLAKWO.Wahl
import AustrianLawLean.OoeLWKWO.Wahl
import AustrianLawLean.LWKammer.Wahlzahl

/-!
# Fragen: Wahlen zu den Landarbeiterkammern (Niederösterreich) und zur Landwirtschaftskammer (Oberösterreich)

Beispielfragen an die Module `NOeLAKWO.Wahl`, `OoeLWKWO.Wahl` und `LWKammer.Wahlzahl`. Die Antworten gelten im Modell (siehe
Dateikopf der Module), für die Fassungen dort. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WahlkammernRest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Niederösterreich: Landarbeiterkammer -/

/-- **Frage:** Sie sind Wahlwerberin in Niederösterreich. Ihre Partei will für die Wahl zur NÖ Landarbeiterkammer am 21. März 2027 einen
Wahlvorschlag einreichen, am 20. Jänner 2027 um 14 Uhr. Ist das noch rechtzeitig?
    **Antwort:** Nein. Der Wahlvorschlag muss spätestens 60 Tage vor dem Wahltag bis 13 Uhr vorliegen; der letzte Tag ist der 20. Jänner
2027 um 13 Uhr (§ 28 Abs 1 NÖ Landarbeiterkammer-Wahlordnung). -/
theorem frage_noe_lak_wahlvorschlag_nach_13_uhr :
    NOeLAKWO.Wahl.wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 1, 20⟩ false = some .nein := by decide

/-- **Frage:** In Niederösterreich hat Ihre Partei 30 Stimmen, eine zweite Liste ebenfalls 30, eine dritte 60; es gibt zwei Mandate. Bekommt Ihre Partei eines der beiden Mandate?
    **Antwort:** Das ist offen. Bei einem Gleichstand entscheidet das Los des Vorsitzenden der Landeswahlbehörde (§ 60 Abs 2 NÖ
Landarbeiterkammer-Wahlordnung). -/
theorem frage_noe_lak_gleichstand_offen : LWKammer.Wahlzahl.mandate 2 [60, 30, 30] = none := by decide

/-- **Frage:** In Niederösterreich reicht Ihr Antrag auf Berichtigung des Wählerverzeichnisses am 15. März 2027 noch, wenn die Auflage
am 1. März 2027 begonnen hat (Stichtag 1. Februar 2027)?
    **Antwort:** Ja. Die Frist läuft 14 Tage ab dem Beginn der Einsichtsfrist; ihr Ende ist der 15. März 2027. Ein Antrag am
16. März 2027 findet keine Berücksichtigung (§ 19 Abs 1 und 2 NÖ Landarbeiterkammer-Wahlordnung, § 66 mit § 33 Abs 2 AVG). -/
theorem frage_noe_lak_berichtigung_15_maerz :
    NOeLAKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .ja := by decide

/-! ## Oberösterreich: Landwirtschaftskammer -/

/-- **Frage:** Sie wohnen in Oberösterreich, sind Mitglied der Landwirtschaftskammer und am Tag der Wahlausschreibung Kammermitglied. Sie
wurden am 15. Juni 2010 geboren. Sind Sie am Wahltag 14. Juni 2026 wahlberechtigt?
    **Antwort:** Das ist offen. Der Geburtstag fällt auf den 15. Juni; ob das 16. Lebensjahr erst mit dem Geburtstag
erreicht ist oder schon mit Ablauf des Vortags als an diesem Tag vollendet gilt, ist nicht geklärt (§ 2 Abs 2 lit a Oö Landwirtschaftskammerwahlordnung 1973). -/
theorem frage_ooe_lwk_wahlalter_vor_geburtstag :
    OoeLWKWO.Wahl.wahlberechtigt ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ true false = .offen := by decide

/-- **Frage:** Sie wurden am 14. Juni 2010 geboren, Wahltag in Oberösterreich ist Sonntag, der 14. Juni 2026: Sind Sie zur
Landwirtschaftskammer wahlberechtigt?
    **Antwort:** Ja, wenn Sie am Tag der Wahlausschreibung Kammermitglied waren und kein Ausschließungsgrund vorliegt. Am Wahltag haben Sie das
16. Lebensjahr vollendet (§ 2 Abs 2 lit a und Abs 4 Oö Landwirtschaftskammerwahlordnung 1973). -/
theorem frage_ooe_lwk_wahlalter_am_geburtstag :
    OoeLWKWO.Wahl.wahlberechtigt ⟨2010, 6, 14⟩ ⟨2026, 6, 14⟩ true false = .ja := by decide

/-- **Frage:** Ihr Antrag auf Berichtigung des Wählerverzeichnisses in Oberösterreich geht am 15. März 2027 ein, der Stichtag war der
1. Februar 2027. Ist er noch rechtzeitig?
    **Antwort:** Nein. Die Auflagefrist von 14 Tagen beginnt am 28. Tag nach dem Stichtag und endet am 14. März 2027; am 15. März
ist sie vorbei; dabei zählt der erste Tag der Auflage mit (§ 17 Abs 1 und § 18 Abs 1 Oö Landwirtschaftskammerwahlordnung 1973). -/
theorem frage_ooe_lwk_berichtigung_15_maerz :
    OoeLWKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .nein := by decide

/-- **Frage:** Sie bekommen in Oberösterreich am 15. März 2027 den Bescheid der Sprengelwahlbehörde über Ihren Berichtigungsantrag
zugestellt. Können Sie am 18. März 2027 noch Beschwerde erheben?
    **Antwort:** Ja, wenn sie begründet ist und bis dahin bei der Gemeinde einlangt. Die Frist beträgt drei Tage nach der Zustellung
(§ 18 Abs 6 Oö Landwirtschaftskammerwahlordnung 1973); am 19. März ist sie vorbei. -/
theorem frage_ooe_lwk_beschwerde_drei_tage :
    OoeLWKWO.Wahl.beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ true = some .ja ∧
    OoeLWKWO.Wahl.beschwerdeZulaessig ⟨2027, 3, 15⟩ ⟨2027, 3, 19⟩ true = some .nein := by decide

/-- **Frage:** In Oberösterreich macht die Hauptwahlbehörde das Wahlergebnis am 15. März 2027 bekannt. Sie sind zustellungsbevollmächtigt für eine Wählergruppe. Können Sie am 18. März 2027 noch Einspruch gegen die Ermittlung erheben?
    **Antwort:** Ja, wenn der Tag der Kundmachung nicht mitzählt. Die Frist beträgt drei Tage nach der Kundmachung (§ 40 Abs 2 Oö
Landwirtschaftskammerwahlordnung 1973); ob dieser Tag mitzählt, sagt die Verordnung nicht ausdrücklich. Sicher ist der 17. März 2027. -/
theorem frage_ooe_lwk_anfechtung_18_maerz :
    OoeLWKWO.Wahl.anfechtungDreiTage ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ = some .ja := by decide

end AustrianLawLean.Fragen.WahlkammernRest
