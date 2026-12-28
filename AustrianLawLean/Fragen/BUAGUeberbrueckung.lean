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

/-- **Frage:** Sie sind Maurer, werden am 10. Juni 2026 58 und haben 520 Beschäftigungswochen seit Ihrem 40. und 30 seit Ihrem 56.
    Geburtstag. Können Sie Überbrückungsgeld bekommen, wenn Sie danach in Pension gehen können?
    **Antwort:** Ja. Sie müssen es mindestens zwei Monate vor dem Beginn beantragen und dürfen dann in keinem Arbeitsverhältnis mehr
    stehen (§§ 13l und 13n BUAG). Angenommen ist, dass Sie keine Invaliditätspension beziehen und noch nie Überbrückungsgeld hatten. -/
theorem frage_anspruch : Ueberbrueckungsgeld.anspruch Ueberbrueckungsgeld.beispielAntrag = some true := by decide

/-- **Frage:** Im Gesetz steht, das Überbrückungsgeld gibt es höchstens zwölf Monate. Stimmt das für eine Zuerkennung im Jahr 2026?
    **Antwort:** Nein. Eine Verordnung verlängert die Höchstdauer auf 18 Monate für alle, denen es ab dem 1. Jänner 2016 zuerkannt wird (§ 1 und § 2 BUAG-Überbrückungsgeldverordnung). -/
theorem frage_dauer_buag : Ueberbrueckungsgeld.hoechstMonate ⟨2026, 3, 2⟩ = some 18 := by decide

/-- **Frage:** Ihr kollektivvertraglicher Stundenlohn als Bauarbeiter ist 18 Euro. Sind das rund 3 051 Euro Überbrückungsgeld im Monat?
    **Antwort:** Ja. Es ist das 169,5-fache des Stundenlohns, ohne den Zuschlag von 20 Prozent (§ 13l Abs 2 BUAG). Angenommen ist
    Vollzeit. -/
theorem frage_betrag : Ueberbrueckungsgeld.monatsbetragCent 1800 = 305100 := by decide

/-- **Frage:** Sie haben neben dem Überbrückungsgeld ein Nebeneinkommen genau in Höhe der Geringfügigkeitsgrenze. Ruht das
    Überbrückungsgeld dann?
    **Antwort:** Nein. Es ruht nur in Monaten, in denen das Einkommen die Grenze übersteigt (§ 13l Abs 7 Z 2 BUAG). Angenommen ist, dass
    Sie angemeldet sind und kein anderer Ruhensgrund vorliegt. -/
theorem frage_nebeneinkommen : Ueberbrueckungsgeld.ruht ⟨2026, 3, 2⟩ { Ueberbrueckungsgeld.beispielMonat with andereEinkuenfteCent := 55110 } = some false := by decide

/-- **Frage:** Sie nehmen das Überbrückungsgeld nicht und arbeiten weiter. Bekommen Sie beim Pensionsantritt am 1. Juli 2026 etwas dafür?
    **Antwort:** Ja, wenn Sie weiter als Bauarbeiter beschäftigt sind und binnen zwölf Monaten nach Pensionsantritt ein Antrag gestellt
    wird. Sie bekommen die Hälfte dessen, was Sie sonst bekommen hätten, Ihr Arbeitgeber 30 Prozent (§§ 13m und 13n BUAG). Bei 3 051
    Euro im Monat und zwölf Monaten sind das 18 306 Euro für Sie und 10 983,60 Euro für den Arbeitgeber. Angenommen sind Jahrgang 1964,
    erfüllte Voraussetzungen und keine wiederholte Strafe Ihres Arbeitgebers wegen Meldeverstößen. -/
theorem frage_abgeltung :
    UeberbrueckungsAbgeltung.abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitnehmer false = some 1830600 ∧
    UeberbrueckungsAbgeltung.abgeltungCent ⟨2026, 7, 1⟩ 1964 305100 12 0 .arbeitgeber false = some 1098360 ∧
    UeberbrueckungsAbgeltung.antragFristWertung ⟨2026, 7, 1⟩ ⟨2027, 7, 1⟩ false = some .ja ∧
    UeberbrueckungsAbgeltung.antragFristWertung ⟨2026, 7, 1⟩ ⟨2027, 7, 2⟩ false = some .nein := by decide +kernel

/-- **Frage:** Sie sind am 1. Juli 2025 als Bauarbeiter in Pension gegangen. Können Sie die Abgeltung noch ein Jahr danach beantragen?
    **Antwort:** Ja. Die Frist von zwölf Monaten endet am 1. Juli 2026. Am 2. Juli 2026 ist es zu spät, außer Ihr Arbeitgeber hat für
    dieses Arbeitsverhältnis rechtzeitig beantragt (§ 13n Abs 4 BUAG). -/
theorem frage_abgeltungsfrist : UeberbrueckungsAbgeltung.antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 1⟩ false = some .ja ∧
    UeberbrueckungsAbgeltung.antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 2⟩ false = some .nein ∧
    UeberbrueckungsAbgeltung.antragFristWertung ⟨2025, 7, 1⟩ ⟨2026, 7, 2⟩ true = some .ja := by decide +kernel

/-- **Frage:** Ihr Arbeitsverhältnis als Bauarbeiter endete Mitte Dezember 2025, und Sie haben im Jahr 25 Anwartschaftswochen gesammelt.
    Bekommen Sie die Winterfeiertage voll abgegolten?
    **Antwort:** Nein. Mit 20 bis 25 Wochen sind es 75 Prozent, und vorher werden 30 Prozent abgezogen (§ 13j Abs 1 Z 2 und 4 BUAG). Bei
    18 Euro, 39 Wochenstunden und vier Tagen sind das 353,81 Euro. Angenommen ist, dass Sie aus keinem anderen Arbeitsverhältnis
    Feiertagsentgelt bekommen. -/
theorem frage_winterfeiertage :
    Winterfeiertage.ersatzCent 2025 1800 2340 { Winterfeiertage.beispielErsatzfall with anwartschaftswochen := 25 } = some 35381 := by decide

/-- **Frage:** Zahlt der Arbeitgeber auch im Jänner den Zuschlag für die Winterfeiertage?
    **Antwort:** Nein. Der Zuschlag fällt nur von April bis November an (§ 13k Abs 1 BUAG). -/
theorem frage_zuschlag_jaenner : Zuschlaege.feiertagszuschlagCent ⟨2026, 1⟩ 1800 39 39 39 = some 0 := by decide

/-- **Frage:** Sie haben fünf Arbeiter nicht bei der Bauarbeiterkasse gemeldet. Ist das eine einzige Verwaltungsübertretung?
    **Antwort:** Nein. Jeder Arbeitnehmer zählt gesondert, je 1 000 bis 10 000 Euro, im Wiederholungsfall 2 000 bis 20 000 Euro (§ 32
    Abs 1 BUAG). Angenommen ist, dass die Tat nicht gerichtlich strafbar ist und nicht unter das Lohn- und
    Sozialdumping-Bekämpfungsgesetz fällt. -/
theorem frage_meldung : Strafen.strafrahmen ⟨2026, 10, 1⟩ .meldung22 false false false 5 = some ⟨1000, 10000, 5⟩ := by decide

/-- **Frage:** Ihr Ehemann war Bauarbeiter und ist im Mai 2026 gestorben. Gehen offene Ansprüche aus dem Bauarbeiter-Urlaubs- und
    Abfertigungsgesetz an Sie und Ihre zwei Kinder?
    **Antwort:** Ja. Die im Gesetz genannten Ansprüche gebühren Ehegatten und Kindern zu gleichen Teilen, hier jedem ein Drittel. Sie
    müssen sie innerhalb von drei Monaten schriftlich bei der Bauarbeiterkasse geltend machen, sonst fallen sie in die Verlassenschaft
    (§ 3c BUAG). -/
theorem frage_todesfall :
    Todesfall.anteilNenner ⟨2026, 5, 12⟩ 1 2 = some 3 ∧ Todesfall.antragRechtzeitig ⟨2026, 5, 12⟩ ⟨2026, 8, 12⟩ = some .ja ∧
    Todesfall.antragRechtzeitig ⟨2026, 5, 12⟩ ⟨2026, 8, 13⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.BUAGUeberbrueckung
