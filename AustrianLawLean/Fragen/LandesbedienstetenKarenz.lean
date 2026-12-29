import AustrianLawLean.OoeVaeKG.Karenz
import AustrianLawLean.NoeMSchLG.Mutterschutz

/-!
# Fragen: Mutterschutz und Karenz der Landesbediensteten (Niederösterreich, Oberösterreich)

Beispielfragen an die Module `AustrianLawLean.NoeMSchLG.Mutterschutz` und `AustrianLawLean.OoeVaeKG.Karenz`. Die Antworten gelten im
Modell (siehe Dateikopf der Module) für die Fassung am 29. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesbedienstetenKarenz

open AustrianLawLean.OoeVaeKG.Karenz
open AustrianLawLean.NoeMSchLG.Mutterschutz

/-! ## Oberösterreich: Karenz des Vaters im Landesdienst -/

/-- **Frage:** Ich bin Beamter des Landes Oberösterreich. Unser Kind wird am 1. März 2027 geboren, meine Frau hat keinen Anspruch auf
Karenz. Ab wann kann ich Karenz nehmen?
    **Antwort:** Ab dem 27. April 2027, also am 57. Tag nach der Geburt (Oö. Väter-Karenzgesetz § 2 Abs 3, acht Wochen). Bei einer Früh-,
    Mehrlings- oder Kaiserschnittgeburt erst ab dem 25. Mai 2027 (zwölf Wochen). Hat die Mutter einen Anspruch auf Karenz, beginnt meine Karenz frühestens
    nach dem Ende ihres Beschäftigungsverbots (§ 2 Abs 2). -/
theorem frage_oo_vater_frueheste_karenz :
    fruehesterBeginn geburtBeispiel = some ⟨2027, 4, 27⟩ ∧ fruehesterBeginn fruehgeburtBeispiel = some ⟨2027, 5, 25⟩ := by
  decide +kernel

/-- **Frage:** Kann ich als Beamter in Oberösterreich meine Karenz für unser Kind (Geburt am 1. März 2027) bis zum 31. Dezember 2028 nehmen?
    **Antwort:** Ja, wenn ich mit dem Kind im gemeinsamen Haushalt lebe und nicht gleichzeitig mit der Mutter in Karenz bin (außer dem
    einen Monat beim ersten Wechsel, § 3 Abs 2): Der 31. Dezember 2028 ist das Ende des 22. Lebensmonats (§ 2 Abs 1). Bin ich alleinerziehend und
    bestätige das schriftlich, reicht der Anspruch bis zum 28. Februar 2029 (24. Lebensmonat, § 2 Abs 1a).
    Bis zum 24. Lebensmonat reicht er auch, wenn die Mutter keinen Anspruch hat und ich den Antritt frühestens zwei Monate nach dem
    frühestmöglichen Zeitpunkt melde (§ 2 Abs 5a). -/
theorem frage_oo_vater_karenzende :
    karenzEnde ⟨2027, 3, 1⟩ false = some ⟨2028, 12, 31⟩ ∧ karenzEnde ⟨2027, 3, 1⟩ true = some ⟨2029, 2, 28⟩ := by
  decide +kernel

/-- **Frage:** Kann ich als Beamter in Oberösterreich meine Karenz dreimal teilen, also Abschnitte mit meiner Frau abwechseln?
    **Antwort:** Nein, nach § 3 Abs 1 kann die Karenz zweimal geteilt werden: Das ergibt bis zu drei Teile insgesamt, davon zwei für mich.
    Drei Teile von mir sind nicht zulässig (Lesart des Wortes ‚zweimal‘). Jeder Teil muss mindestens zwei Monate dauern. -/
theorem frage_oo_vater_teilung :
    teileZulaessig 2 .ja .ja = .ja ∧ teileZulaessig 3 .ja .ja = .nein := by
  decide +kernel

/-- **Frage:** Ich möchte als Beamter in Oberösterreich drei Monate meiner Karenz aufschieben. Meine Karenz endet am 30. September 2028, das Kind ist am 1. März 2027
geboren, und meine Frau schiebt nicht auf.
    **Antwort:** Zeitlich ja, das ist innerhalb des 19. Lebensmonats (§ 4 Abs 1 Z 1), sofern nicht wichtige dienstliche Erfordernisse entgegenstehen.
    Ende ich später, etwa am 1. Oktober 2028, ist der Aufschub nicht möglich, außer ich bin alleinerziehend, habe geteilt oder § 2 Abs 5a gilt;
    dann gilt der 21. Monat. -/
theorem frage_oo_vater_aufschub :
    aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 9, 30⟩ false false = .ja ∧
    aufschubZeitlichMoeglich ⟨2027, 3, 1⟩ ⟨2028, 10, 1⟩ false false = .nein := by
  decide +kernel

/-! ## Niederösterreich: Mutterschutz und Karenz der Landesbediensteten -/

/-- **Frage:** Ich bin Bedienstete des Landes Niederösterreich, mein Kind kommt am 1. März 2027 zur Welt. Bis wann darf ich nach der Geburt
nicht arbeiten?
    **Antwort:** Acht Wochen lang, also bis einschließlich 26. April 2027. Bei einer Früh-, Mehrlings- oder Kaiserschnittgeburt
    mindestens zwölf Wochen, bis 24. Mai 2027 (NÖ Mutterschutz-Landesgesetz § 4 Abs 1). Länger gilt das Verbot, solange ich danach
    arbeitsunfähig bin (§ 4 Abs 2) oder wenn die Achtwochenfrist vor der Geburt verkürzt war. -/
theorem frage_noe_schutzfrist :
    schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧ schutzEnde ⟨2027, 3, 1⟩ true 0 = ⟨2027, 5, 24⟩ := by
  decide +kernel

/-- **Frage:** Kann mir mein Dienstgeber beim Land Niederösterreich während der Schwangerschaft und danach kündigen?
    **Antwort:** Nein, nicht rechtswirksam: Während der Schwangerschaft und bis vier Monate nach der Geburt (bei einer Geburt am 1. März 2027
    bis 1. Juli 2027) darf nicht gekündigt werden, wenn dem Dienstgeber die Schwangerschaft oder Geburt bekannt ist (§ 9 Abs 1). Wird sie
    erst später bekanntgegeben, gilt eine Frist von fünf Arbeitstagen (§ 9 Abs 2), die hier nicht gerechnet ist. -/
theorem frage_noe_kuendigungsschutz :
    NoeMSchLG.Mutterschutz.kuendigungsschutzEnde ⟨2027, 3, 1⟩ = some ⟨2027, 7, 1⟩ := by
  decide +kernel

/-- **Frage:** Ich bin Bedienstete des Landes Niederösterreich und möchte nach dem Mutterschutz Teilzeit arbeiten und meine Arbeitszeit von 40 auf 25 Stunden in der Woche senken. Geht das?
    **Antwort:** Nein, nicht nach § 15f Abs 2: Die Arbeitszeit muss um mindestens zwei Fünftel (16 von 40 Stunden) herabgesetzt werden,
    eine Senkung um 15 Stunden auf 25 Stunden reicht nicht. Bei höchstens 24 Stunden wäre die Grenze erfüllt. -/
theorem frage_landesbedienstetenkarenz_noe_teilzeit :
    herabsetzungReicht (16 * 60) (40 * 60) = true ∧ herabsetzungReicht (15 * 60) (40 * 60) = false := by
  decide +kernel

end AustrianLawLean.Fragen.LandesbedienstetenKarenz
