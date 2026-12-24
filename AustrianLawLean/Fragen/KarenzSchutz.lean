import AustrianLawLean.MSchG.KarenzSchutz

/-!
# Fragen: Kündigungsschutz bei Karenz und Elternteilzeit (§§ 15, 15n MSchG)

Keine Rechtsauskunft. Siehe README. Die Antworten gelten nur für den Schutz aus den genannten Bestimmungen und nach den im
Modul `MSchG/KarenzSchutz` genannten Lesarten.
-/

namespace AustrianLawLean.Fragen.KarenzSchutz

open AustrianLawLean.MSchG.KarenzSchutz

/-- **Frage:** Meine Karenz (Kind geboren am 1. 6. 2025, Antritt 1. 8. 2025) endet mit 31. 3. 2027. Am 20. 4. 2027 kommt die
    Kündigung. Bin ich noch geschützt?
    **Antwort:** Ja, bis vier Wochen nach dem Ende der Karenz, hier bis 28. 4. 2027 (§ 15 Abs 4). Kündigen geht in dieser Zeit
    nur mit vorheriger Zustimmung des Gerichts (außer der Betrieb ist stillgelegt), sonst ist die Kündigung unwirksam (§ 10
    Abs 3 und 6); auch eine Entlassung braucht grundsätzlich das Gericht (§ 12). Am besten bald Rat holen (Arbeiterkammer, Gewerkschaft). -/
theorem frage_kuendigung_nach_karenz :
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 20⟩ .gesetzlich .nein = some .ja := by
  decide

/-- **Frage:** Die gesetzliche Karenz (Kind geboren am 1. 6. 2025) endet mit 31. 3. 2027; danach ist eine unbezahlte Auszeit bis
    30. 9. 2027 vereinbart. Schützt mich das bis dahin vor Kündigung?
    **Antwort:** Nein (OGH RS0124516). Der Schutz endet vier Wochen nach der gesetzlichen Karenz, hier mit dem 28. 4. 2027. Die
    vereinbarte Auszeit verlängert ihn nicht. Vor so einer Vereinbarung lohnt sich Rat (Arbeiterkammer, Gewerkschaft). -/
theorem frage_vereinbarte_karenz :
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ .vereinbartAusserhalb .nein = none ∧
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 28⟩ .gesetzlich .nein = some .ja ∧
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 29⟩ .gesetzlich .nein = some .nein := by
  decide

/-- **Frage:** Meine Elternteilzeit läuft bis 14. 3. 2031, mein Kind wurde am 15. 3. 2024 geboren. Am 1. 6. 2029 werde ich wegen
    der Teilzeit gekündigt. Ist die Kündigung verboten?
    **Antwort:** Nein, nicht nach § 15n Abs 1: Der besondere Schutz ist vier Wochen nach dem vierten Geburtstag zu Ende. Die
    Kündigung kann aber beim Gericht angefochten werden (§ 15n Abs 2). Dafür gleich Rat holen (Arbeiterkammer, Gewerkschaft) und,
    wenn die Teilzeit ab 1. 11. 2023 angekündigt wurde, schriftlich eine Begründung der Kündigung verlangen, und zwar binnen fünf
    Kalendertagen ab ihrem Zugang. Bis wann die Klage beim Gericht sein muss, sagt § 15n nicht; deshalb nicht warten. -/
theorem frage_teilzeit_im_sechsten_jahr :
    teilzeitSchutz beispielLang ⟨2029, 6, 1⟩ .steht = some .nein ∧ anfechtbarAbs2 beispielLang .ja = some .ja := by
  decide

/-- **Frage:** Ich will ab 1. 9. 2027 in Elternteilzeit, habe das am 1. 2. 2027 bekannt gegeben (Kind geboren am 15. 3. 2025) und
    der Dienstgeber ist einverstanden. Schützt mich die Teilzeit schon am 1. 3. 2027 vor Kündigung?
    **Antwort:** Noch nicht. Der Schutz aus der Teilzeit beginnt frühestens vier Monate vor dem Antritt, hier am 1. 5. 2027.
    Wer bis kurz davor in gesetzlicher Karenz war, ist noch bis vier Wochen nach deren Ende geschützt (§ 15 Abs 4); sonst bald
    Rat holen (Arbeiterkammer, Gewerkschaft). -/
theorem frage_teilzeit_frueh_gemeldet :
    teilzeitSchutz ⟨⟨2025, 3, 15⟩, ⟨2027, 2, 1⟩, ⟨2027, 9, 1⟩, ⟨2028, 8, 31⟩, .ja⟩ ⟨2027, 3, 1⟩ .steht = some .nein ∧
    teilzeitSchutz ⟨⟨2025, 3, 15⟩, ⟨2027, 2, 1⟩, ⟨2027, 9, 1⟩, ⟨2028, 8, 31⟩, .ja⟩ ⟨2027, 5, 1⟩ .steht = some .ja := by
  decide

/-- **Frage:** Ich habe am 1. 2. 2027 Elternteilzeit ab 1. 6. 2027 verlangt (Kind geboren am 1. 1. 2026). Am 10. 5. 2027 ist klar,
    dass wir uns nicht einigen, und ich klage nicht. Bin ich am 8. 6. 2027 noch durch die Teilzeit geschützt?
    **Antwort:** Nein. Kommt keine Teilzeit zustande, endet der Schutz vier Wochen danach, hier mit dem 7. 6. 2027 (OGH
    8 ObS 7/17p). Zwei Wege halten ihn länger: Wer rechtzeitig beim Gericht klagt, ist während des Verfahrens geschützt
    (§ 15n Abs 1, § 15l). Und wer keine Einigung erreicht, kann binnen einer Woche bekannt geben, stattdessen Karenz zu nehmen
    (§ 15m Abs 1); wie lange diese Karenz schützt, sagt das Modell nicht. Am besten sofort Rat holen (Arbeiterkammer, Gewerkschaft). -/
theorem frage_teilzeit_abgelehnt :
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 5, 10⟩ ⟨2027, 6, 7⟩ = some .ja ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 5, 10⟩ ⟨2027, 6, 8⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.KarenzSchutz
