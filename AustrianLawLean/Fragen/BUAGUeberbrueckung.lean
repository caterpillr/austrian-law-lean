import AustrianLawLean.BUAG.Winterfeiertage
import AustrianLawLean.BUAG.UeberbrueckungsAbgeltung
import AustrianLawLean.BUAG.Zuschlaege
import AustrianLawLean.BUAG.Strafen
import AustrianLawLean.BUAG.Todesfall

/-!
# Fragen: Bauarbeiter: Winterfeiertage, Überbrückungsgeld, Zuschläge und Strafen

Beispielfragen an `BUAG/Winterfeiertage.lean`, `BUAG/Ueberbrueckungsgeld.lean`, `BUAG/UeberbrueckungsAbgeltung.lean`, `BUAG/Zuschlaege.lean`, `BUAG/Strafen.lean` und `BUAG/Todesfall.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BUAGUeberbrueckung

open AustrianLawLean.BUAG
open AustrianLawLean.AVG.Fristen (tagNr)

/-- **Frage:** Ich bin Maurer, werde am 10. Juni 2026 58 und habe 520 Beschäftigungswochen seit meinem 40. und 30 seit meinem 56. Geburtstag. Kann ich Überbrückungsgeld bekommen, wenn ich danach in Pension gehen kann?
    **Antwort:** Ja. Angenommen ist: Sie beantragen es nach dem 31. März 2021 und mindestens zwei Monate vor dem Beginn (§ 13n Abs 1 BUAG), stehen beim Beginn in keinem Arbeitsverhältnis, beziehen keine Invaliditätspension bis zum Pensionsalter und haben noch nie Überbrückungsgeld bezogen (§ 13l Abs 1 BUAG). -/
theorem frage_anspruch : Ueberbrueckungsgeld.anspruch Ueberbrueckungsgeld.beispielAntrag = some true := by decide

/-- **Frage:** Im Gesetz steht, das Überbrückungsgeld gibt es höchstens zwölf Monate. Stimmt das für eine Zuerkennung im Jahr 2026?
    **Antwort:** Nein. Eine Verordnung verlängert die Höchstdauer auf 18 Monate für alle, denen es ab dem 1. Jänner 2016 zuerkannt wird (§ 1 und § 2 BUAG-Überbrückungsgeldverordnung). -/
theorem frage_dauer_buag : Ueberbrueckungsgeld.hoechstMonate ⟨2026, 3, 2⟩ = some 18 := by decide

/-- **Frage:** Mein kollektivvertraglicher Stundenlohn ist 18 Euro. Sind das im Monat rund 3 051 Euro Überbrückungsgeld?
    **Antwort:** Ja. Es ist das 169,5-fache des Stundenlohns, ohne den Zuschlag von 20 Prozent (§ 13l Abs 2 BUAG). Angenommen ist Vollzeit. -/
theorem frage_betrag : Ueberbrueckungsgeld.monatsbetragCent 1800 = 305100 := by decide

/-- **Frage:** Ich habe neben dem Überbrückungsgeld ein kleines Nebeneinkommen genau in Höhe der Geringfügigkeitsgrenze. Ruht das Überbrückungsgeld dann?
    **Antwort:** Nein. Es ruht nur in Monaten, in denen das Einkommen die Grenze übersteigt (§ 13l Abs 7 Z 2 BUAG). Angenommen ist: Sie sind angemeldet und kein anderer Ruhensgrund liegt vor. -/
theorem frage_nebeneinkommen : Ueberbrueckungsgeld.ruht ⟨2026, 3, 2⟩ { Ueberbrueckungsgeld.beispielMonat with andereEinkuenfteCent := 55110 } = some false := by decide

/-- **Frage:** Ich nehme das Überbrückungsgeld nicht und arbeite weiter. Bekomme ich beim Pensionsantritt etwas dafür?
    **Antwort:** Ja. Sie bekommen die Hälfte dessen, was Sie sonst bekommen hätten, Ihr Arbeitgeber 30 Prozent. Bei 3 051 Euro im Monat und zwölf Monaten sind das 18 306 Euro für Sie und 10 983,60 Euro für den Arbeitgeber (§ 13m Abs 1 und 2 BUAG). Angenommen ist: Sie gehen am 1. Juli 2026 in Pension, sind Jahrgang 1964, erfüllen die Voraussetzungen des Überbrückungsgeldes und haben keine geförderte Vereinbarung über eine verkürzte Arbeitszeit (§ 19 BUAG); Ihr Arbeitgeber wurde in den letzten fünf Jahren nicht wiederholt nach § 33 ASVG bestraft. -/
theorem frage_abgeltung :
    UeberbrueckungsAbgeltung.abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitnehmer false = some 1830600 ∧
    UeberbrueckungsAbgeltung.abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitgeber false = some 1098360 := by decide

/-- **Frage:** Kann ich die Abgeltung noch ein Jahr nach meinem Pensionsantritt vom 1. Juli 2025 beantragen?
    **Antwort:** Ja. Die Frist sind zwölf Monate, sie endet am 1. Juli 2026. Am 2. Juli 2026 ist es zu spät, außer Ihr Arbeitgeber hat für dieses Arbeitsverhältnis rechtzeitig beantragt: Dann muss die Kasse auch Ihnen Ihren Teil gewähren (§ 13n Abs 4 BUAG). -/
theorem frage_abgeltungsfrist : UeberbrueckungsAbgeltung.antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 1⟩ false = some .ja ∧
    UeberbrueckungsAbgeltung.antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 2⟩ false = some .nein ∧
    UeberbrueckungsAbgeltung.antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 2⟩ true = some .ja := by decide +kernel

/-- **Frage:** Mein Arbeitsverhältnis endete Mitte Dezember 2025 und ich habe im Jahr 25 Anwartschaftswochen gesammelt. Bekomme ich die Winterfeiertage trotzdem voll abgegolten?
    **Antwort:** Nein. Mit 20 bis 25 Wochen sind es 75 Prozent, und vom Feiertagsentgelt werden vorher 30 Prozent abgezogen (§ 13j Abs 1 Z 2 und 4 BUAG). Bei 18 Euro, 39 Wochenstunden und vier Tagen sind das 353,81 Euro. Angenommen ist: Sie haben aus keinem anderen Arbeitsverhältnis Anspruch auf Feiertagsentgelt. -/
theorem frage_winterfeiertage :
    Winterfeiertage.ersatzCent 2025 1800 2340 { Winterfeiertage.beispielErsatzfall with anwartschaftswochen := 25 } = some 35381 := by decide

/-- **Frage:** Zahlt der Arbeitgeber auch im Jänner den Zuschlag für die Winterfeiertage?
    **Antwort:** Nein. Der Zuschlag fällt nur von April bis November an (§ 13k Abs 1 BUAG). -/
theorem frage_zuschlag_jaenner : Zuschlaege.feiertagszuschlagCent ⟨2026, 1⟩ 1800 39 39 39 = some 0 := by decide

/-- **Frage:** Wir haben fünf Arbeiter nicht bei der Bauarbeiterkasse gemeldet. Ist das eine einzige Verwaltungsübertretung?
    **Antwort:** Nein. Jeder Arbeitnehmer zählt gesondert, je 1 000 bis 10 000 Euro, im Wiederholungsfall 2 000 bis 20 000 Euro (§ 32 Abs 1 BUAG). Angenommen ist: Die Tat ist weder gerichtlich strafbar noch eine Übertretung nach dem Lohn- und Sozialdumping-Bekämpfungsgesetz. -/
theorem frage_meldung : Strafen.strafrahmen ⟨2026, 10, 1⟩ .meldung22 false false false 5 = some ⟨1000, 10000, 5⟩ := by decide

/-- **Frage:** Mein Mann war Bauarbeiter und ist im Mai 2026 gestorben. Gehen offene Ansprüche aus dem BUAG an mich und unsere zwei Kinder?
    **Antwort:** Ja. Die im Gesetz genannten Ansprüche gebühren dem Ehegatten und den Kindern zu gleichen Teilen, hier also jedem ein Drittel. Sie müssen sie innerhalb von drei Monaten schriftlich bei der Bauarbeiterkasse geltend machen, sonst fallen sie in die Verlassenschaft (§ 3c BUAG). -/
theorem frage_todesfall :
    Todesfall.anteilNenner ⟨2026, 5, 12⟩ 1 2 = some 3 ∧ Todesfall.antragRechtzeitig ⟨2026, 5, 12⟩ ⟨2026, 8, 12⟩ = some .ja ∧
    Todesfall.antragRechtzeitig ⟨2026, 5, 12⟩ ⟨2026, 8, 13⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.BUAGUeberbrueckung
