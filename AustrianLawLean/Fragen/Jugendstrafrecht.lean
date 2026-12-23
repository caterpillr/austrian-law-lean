import AustrianLawLean.JGG.Strafdrohung
import AustrianLawLean.JGG.Diversion
import AustrianLawLean.JGG.Verteidigung

/-!
# Fragen: Jugendliche und junge Erwachsene vor Polizei und Gericht

Beispielfragen an die Module des JGG 1988. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jugendstrafrecht

open AustrianLawLean.Grundlagen AustrianLawLean.JGG.Verteidigung in
/-- **Frage:** Mein Kind (15) wird von der Polizei als Beschuldigte oder Beschuldigter vernommen. Wer muss dabei sein?
    **Antwort:** Bei einer Vernehmung, die nicht nach Festnahme oder Vorführung stattfindet, muss eine Verteidigung oder eine Vertrauensperson dabei sein, zum Beispiel du als gesetzliche
    Vertreterin oder gesetzlicher Vertreter. Ist in angemessener Zeit niemand Geeigneter erreichbar, wird in Bild und Ton aufgenommen (§ 37 Abs 1 JGG). Nach Festnahme oder
    Vorführung muss immer eine Verteidigung dabei sein, ebenso bei Verdacht eines Verbrechens (§ 39 Abs 1 Z 1 JGG) ab der Information über den Verdacht. Praktisch: Bleib
    bei deinem Kind, ruf eine Anwältin oder einen Anwalt an und verlange nach einer Festnahme den Verteidiger in Bereitschaft (§ 39 Abs 3 JGG). Annahmen: Vernehmung nach dem 1. Juni 2020,
    Alter eindeutig. -/
theorem frage_wer_bei_vernehmung :
    beiziehung37 (some 15) ⟨2026, 12, 23⟩ .sonstige false false true = some .vertrauensperson ∧
    beiziehung37 (some 15) ⟨2026, 12, 23⟩ .sonstige false false false = some .bildUndTonAufzeichnung ∧
    beiziehung37 (some 15) ⟨2026, 12, 23⟩ .festnahmeOderVorfuehrung false false true = some .verteidiger ∧
    notwendig39 (some 15) ⟨2026, 12, 23⟩ false true true false .sonst = some true := by
  decide

open AustrianLawLean.StGB.Bausteine AustrianLawLean.JGG.Strafdrohung in
/-- **Frage:** Welche Höchststrafe droht für einen Raub (ein bis zehn Jahre) mit 17 und mit 19?
    **Antwort:** Mit 17 wird das Höchstmaß halbiert und das Mindestmaß fällt weg: höchstens fünf Jahre (§ 5 Z 4 JGG). Mit 19 bleibt das Höchstmaß bei zehn Jahren, aber das
    Mindestmaß fällt weg (§ 19 Abs 1 JGG). Annahmen: Raub ist keine der in § 19 Abs 4 genannten Gruppen (etwa gegen Leib und Leben), die Tat lag nach dem 1. Jänner 2016, und
    die Milderung oder Erschwerung im Einzelfall ist noch nicht berücksichtigt. Praktisch: Die Strafdrohung ist nur der Rahmen; über die Strafe entscheidet das Gericht. -/
theorem frage_raub_mit_siebzehn_und_neunzehn :
    drohung 17 ⟨2026, 1, 1⟩ .nein (Strafrahmen.vonBis 12 120) = some (.fest (Strafrahmen.bis 60)) ∧
    drohung 19 ⟨2026, 1, 1⟩ .nein (Strafrahmen.vonBis 12 120) = some (.fest (Strafrahmen.bis 120)) := by
  decide

open AustrianLawLean.StGB.Bausteine AustrianLawLean.JGG.Diversion in
/-- **Frage:** Mein Kind (17) hat im Geschäft etwas gestohlen. Bekommt es eine Vorstrafe?
    **Antwort:** Nicht unbedingt. Für Diebstahl (bis sechs Monate oder Geldstrafe) muss die Staatsanwaltschaft absehen, wenn ein Vorgehen nach den §§ 190 bis 192 StPO
    nicht in Betracht kommt und keine weiteren Maßnahmen nötig sind (§ 6 Abs 1 JGG). Sonst kommt eine Diversion nach § 7 JGG in Betracht. Beides ist kein Schuldspruch.
    Annahmen: keine weiteren Maßnahmen geboten, keine besonderen Gründe nach § 14 JGG, Tat und Entscheidung nach dem 1. Jänner 2008. Praktisch: Nimm Schreiben der
    Staatsanwaltschaft ernst, ersetze den Schaden, und hol Rat bei der Jugendgerichtshilfe oder einer Anwältin oder einem Anwalt. -/
theorem frage_ladendiebstahl_vorstrafe :
    absehen6 17 ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ (Strafrahmen.bisOderGeld 6 360) .nein .nein false .nein = some .ja ∧
    ruecktritt7 17 ⟨2026, 2, 1⟩ .ja .nein .nein .nein .keine = some .ja := by
  decide

end AustrianLawLean.Fragen.Jugendstrafrecht
