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

/-- **Frage:** Ihre Partei in Niederösterreich reicht den Wahlvorschlag für dieselbe Wahl (Wahltag 21. März 2027) schon am 19. Jänner 2027 ein. Ist das rechtzeitig?
    **Antwort:** Ja. Ein Einlangen vor dem letzten Tag ist rechtzeitig (§ 28 Abs 1 NÖ Landarbeiterkammer-Wahlordnung). -/
theorem frage_noe_lak_wahlvorschlag_tag_davor :
    NOeLAKWO.Wahl.wahlvorschlagRechtzeitig ⟨2027, 3, 21⟩ ⟨2027, 1, 19⟩ false = some .ja := by decide

/-- **Frage:** In Niederösterreich hat Ihre Partei 30 Stimmen, eine zweite Liste ebenfalls 30, eine dritte 60; es gibt zwei Mandate. Bekommt Ihre Partei eines der beiden Mandate?
    **Antwort:** Das ist offen. Bei einem Gleichstand entscheidet das Los des Vorsitzenden der Landeswahlbehörde (§ 60 Abs 2 NÖ
Landarbeiterkammer-Wahlordnung). Das Modell gibt deshalb keine Zuteilung aus. -/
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
    **Antwort:** Ja, wenn sie am Tag der Wahlausschreibung Kammermitglied war und keinen Ausschließungsgrund hat. Am Wahltag hat sie das
16. Lebensjahr vollendet (§ 2 Abs 2 lit a und Abs 4 Oö Landwirtschaftskammerwahlordnung 1973). -/
theorem frage_ooe_lwk_wahlalter_am_geburtstag :
    OoeLWKWO.Wahl.wahlberechtigt ⟨2010, 6, 14⟩ ⟨2026, 6, 14⟩ true false = .ja := by decide

/-- **Frage:** Ihr Antrag auf Berichtigung des Wählerverzeichnisses in Oberösterreich geht am 15. März 2027 ein, der Stichtag war der
1. Februar 2027. Ist er noch rechtzeitig?
    **Antwort:** Nein. Die Auflagefrist von 14 Tagen beginnt am 28. Tag nach dem Stichtag und endet am 14. März 2027; am 15. März
ist sie vorbei; dabei zählt der erste Tag der Auflage mit (§ 17 Abs 1 und § 18 Abs 1 Oö Landwirtschaftskammerwahlordnung 1973). -/
theorem frage_ooe_lwk_berichtigung_15_maerz :
    OoeLWKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some false := by decide

/-- **Frage:** In Oberösterreich macht die Hauptwahlbehörde das Wahlergebnis am 15. März 2027 bekannt. Als Zustellungsbevollmächtigte einer Wählergruppe können Sie am 18. März 2027 noch den Einspruch gegen die Ermittlung einbringen?
    **Antwort:** Ja. Die Frist beträgt drei Tage nach der Kundmachung (§ 40 Abs 2 Oö Landwirtschaftskammerwahlordnung 1973); ob der Tag
der Kundmachung mitzählt, sagt die Verordnung nicht. Das Modell zählt ihn nicht mit; das ist eine Lesart. -/
theorem frage_ooe_lwk_anfechtung_18_maerz :
    OoeLWKWO.Wahl.anfechtungDreiTage ⟨2027, 3, 15⟩ ⟨2027, 3, 18⟩ = some true := by decide

end AustrianLawLean.Fragen.WahlkammernRest
