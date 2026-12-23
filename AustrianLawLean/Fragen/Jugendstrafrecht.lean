import AustrianLawLean.JGG.Strafdrohung
import AustrianLawLean.JGG.Diversion
import AustrianLawLean.JGG.Verteidigung
import AustrianLawLean.JGG.Hauptverhandlung
import AustrianLawLean.JGG.PrivatanklageKosten

/-!
# Fragen: Jugendliche und junge Erwachsene vor Polizei und Gericht

Beispielfragen an die Module des JGG 1988. Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jugendstrafrecht

open AustrianLawLean.Grundlagen AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Verteidigung in
/-- **Frage:** Mein Kind (15) wird von der Polizei als Beschuldigte oder Beschuldigter vernommen. Wer muss dabei sein?
    **Antwort:** Es kommt auf die Art der Vernehmung an. Nach einer Festnahme oder Vorführung zur sofortigen Vernehmung, bei einer Tatrekonstruktion und bei einer Gegenüberstellung
    muss ein Verteidiger bei der Vernehmung dabei sein (§ 37 Abs 1 JGG). Bei anderen Vernehmungen ist, wenn kein Verteidiger dabei ist, eine Vertrauensperson beizuziehen, zum
    Beispiel du als gesetzliche Vertreterin oder gesetzlicher Vertreter; wer selbst verdächtig oder Zeuge ist, sonst am Verfahren beteiligt ist oder die Aussage beeinflussen könnte,
    kann ausgeschlossen werden. Ist in angemessener Zeit niemand Geeigneter erreichbar, wird in Bild und Ton aufgenommen. Davon zu trennen: Bei Verdacht eines Verbrechens muss dein
    Kind ab der Information über den Verdacht durch einen Verteidiger vertreten sein (§ 39 Abs 1 Z 1 JGG). Das heißt nicht, dass er bei jeder Vernehmung anwesend sein muss. Sorgt
    niemand dafür, wird von Amts wegen einer beigegeben (§ 39 Abs 2 JGG); nach einer Festnahme kann dein Kind auf den Verteidiger in Bereitschaft nicht verzichten (§ 39 Abs 3 JGG).
    Jeder Beschuldigte darf zur Vernehmung einen Verteidiger beiziehen (§ 164 Abs 2 StPO). Praktisch: Bleib bei deinem Kind und ruf eine Anwältin oder einen Anwalt an.
    Annahmen: Vernehmung nach dem 1. Juni 2020, Alter eindeutig. -/
theorem frage_wer_bei_vernehmung :
    beiziehung37 15 (some 15) ⟨2026, 12, 23⟩ .sonstige false true = some (.geregelt .vertrauensperson) ∧
    beiziehung37 15 (some 15) ⟨2026, 12, 23⟩ .sonstige false false = some (.geregelt .bildUndTonAufzeichnung) ∧
    beiziehung37 15 (some 15) ⟨2026, 12, 23⟩ .festnahmeOderVorfuehrung false true = some (.geregelt .verteidiger) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2026, 12, 23⟩ .gesetzlicherVertreter .nein .nein .nein .nein = some (.geregelt .inBetracht) ∧
    vertrauenspersonInBetracht37 15 (some 15) ⟨2026, 12, 23⟩ .gesetzlicherVertreter .nein .ja .nein .nein = some (.geregelt .kannAusgeschlossenWerden) ∧
    notwendig39 (some 15) ⟨2026, 12, 23⟩ false true true false .sonst = some (.geregelt true) := by
  decide

open AustrianLawLean.StGB.Bausteine AustrianLawLean.JGG.Strafdrohung in
/-- **Frage:** Welche Höchststrafe droht für einen Raub (ein bis zehn Jahre) mit 17 und mit 19?
    **Antwort:** Mit 17 wird das Höchstmaß halbiert und das Mindestmaß fällt weg: höchstens fünf Jahre (§ 5 Z 4 JGG). Mit 19 kommt es darauf an, wie der Raub begangen wurde.
    Bei Raub mit Gewalt gegen eine Person bleibt es bei einem bis zehn Jahren: Der Oberste Gerichtshof sieht darin eine strafbare Handlung gegen Leib und Leben, für die das
    Mindestmaß nicht wegfällt (§ 19 Abs 4 Z 1 JGG, RS0134129). Bei Raub nur mit Drohung ist das nicht geklärt; eine Entscheidung (15 Os 122/21m) hat auch bei Gewalt und Drohung
    das Mindestmaß entfallen lassen. Annahmen: Tat nach dem 1. Jänner 2020, Milderung oder Erschwerung im Einzelfall noch nicht berücksichtigt. Praktisch: Die Strafdrohung ist
    nur der Rahmen; über die Strafe entscheidet das Gericht. -/
theorem frage_raub_mit_siebzehn_und_neunzehn :
    drohung 17 ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ .nein (Strafrahmen.vonBis 12 120) = some (.drohung (.fest (Strafrahmen.bis 60))) ∧
    drohung 19 ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ .ja (Strafrahmen.vonBis 12 120) = some (.drohung (.fest (Strafrahmen.vonBis 12 120))) ∧
    drohung 19 ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ .nein (Strafrahmen.vonBis 12 120) = some (.drohung (.fest (Strafrahmen.bis 120))) := by
  decide

open AustrianLawLean.StGB.Bausteine AustrianLawLean.JGG.Geltung AustrianLawLean.JGG.Diversion in
/-- **Frage:** Mein Kind (17) hat im Geschäft etwas gestohlen. Bekommt es eine Vorstrafe?
    **Antwort:** Nicht unbedingt. Für Diebstahl (bis sechs Monate oder Geldstrafe) muss die Staatsanwaltschaft absehen, wenn ein Vorgehen nach den §§ 190 bis 192 StPO
    nicht in Betracht kommt und keine weiteren Maßnahmen nötig sind (§ 6 Abs 1 JGG). Sonst kommt eine Diversion nach § 7 JGG in Betracht. Beides ist kein Schuldspruch.
    Annahmen: keine weiteren Maßnahmen geboten, keine besonderen Gründe nach § 14 JGG, Tat und Entscheidung nach dem 1. Jänner 2008. Praktisch: Nimm Schreiben der
    Staatsanwaltschaft ernst, ersetze den Schaden, und hol Rat bei der Jugendgerichtshilfe oder einer Anwältin oder einem Anwalt. -/
theorem frage_ladendiebstahl_vorstrafe :
    absehen6 17 ⟨2026, 2, 1⟩ (Strafrahmen.bisOderGeld 6 360) .nein .nein false .nein = some (.geregelt .ja) ∧
    ruecktritt7 17 ⟨2026, 2, 1⟩ .ja .nein .nein .nein .keine = some (.geregelt .ja) := by
  decide

open AustrianLawLean.Grundlagen AustrianLawLean.JGG.PrivatanklageKosten in
/-- **Frage:** Ein 16-Jähriger hat mein Fahrrad beschädigt. Kann ich im Strafverfahren Schadenersatz verlangen?
    **Antwort:** Strafbar ist Sachbeschädigung nur bei Vorsatz (§ 125 StGB); war es ein Versehen, gibt es kein Strafverfahren, dann bleibt der Zivilweg. Gibt es ein Strafverfahren, kannst du dich als Privatbeteiligte oder Privatbeteiligter anschließen (§ 67 StPO); § 44 JGG verbietet das nicht. Einige Rechte fallen aber weg:
    Du kannst die Anklage nicht selbst weiterführen, keinen Fortführungsantrag stellen und bei einem Freispruch nicht Nichtigkeitsbeschwerde erheben (§ 44 Abs 2 JGG). Eine
    Privatanklage wegen einer Jugendstraftat gibt es nicht; bei Delikten, die sonst nur auf dein Verlangen verfolgt werden, verfolgt die Staatsanwaltschaft nur mit deiner Ermächtigung und
    nur, wenn pädagogische Gründe oder berechtigte Interessen über Vergeltung hinaus dafür sprechen. Unabhängig davon kannst du den Schaden vor dem Zivilgericht einklagen.
    Annahmen: Tat mit 16, Österreich, Stand 23. Dezember 2026. Praktisch: Melde dich bei der Polizei oder Staatsanwaltschaft als Privatbeteiligte oder Privatbeteiligter und hebe Belege auf. -/
theorem frage_schadenersatz_sechzehnjaehrige :
    rechtAusgeschlossen44 16 ⟨2026, 12, 23⟩ .anderes = some (.geregelt false) ∧
    rechtAusgeschlossen44 16 ⟨2026, 12, 23⟩ .subsidiaranklage = some (.geregelt true) ∧
    rechtAusgeschlossen44 16 ⟨2026, 12, 23⟩ .nichtigkeitsbeschwerde = some (.geregelt true) ∧
    privatanklageUnzulaessig44 16 ⟨2026, 12, 23⟩ = some (.geregelt true) := by
  decide

open AustrianLawLean.Grundlagen AustrianLawLean.JGG.Hauptverhandlung in
/-- **Frage:** Ist die Gerichtsverhandlung gegen meine Tochter (16) öffentlich?
    **Antwort:** Grundsätzlich ja. Das Gericht muss die Öffentlichkeit ausschließen, wenn das in ihrem Interesse geboten ist, von Amts wegen oder auf Antrag (§ 42 Abs 1 JGG).
    Wer den Antrag stellt, muss erklären, warum (OGH 13Os95/89, RS0087061), wenn das nicht offenkundig ist. Du darfst als gesetzliche Vertreterin oder gesetzlicher Vertreter auch bei
    Ausschluss dabei sein (§ 42 Abs 2 JGG). Annahmen: Verhandlung in Österreich, heutige Rechtslage. Praktisch: Sprich mit der Verteidigung, ob ein Antrag sinnvoll ist. -/
theorem frage_verhandlung_oeffentlich :
    oeffentlichkeitAuszuschliessen42 16 (some 16) ⟨2026, 12, 23⟩ .ja = some (.geregelt .ja) ∧
    oeffentlichkeitAuszuschliessen42 16 (some 16) ⟨2026, 12, 23⟩ .nein = some (.geregelt .nein) ∧
    darfBeiwohnen42 16 (some 16) ⟨2026, 12, 23⟩ .gesetzlicherVertreter = some (.geregelt true) := by
  decide

open AustrianLawLean.Grundlagen AustrianLawLean.JGG.PrivatanklageKosten in
/-- **Frage:** Mein Sohn (17) ist verurteilt worden. Muss er die Kosten des Strafverfahrens zahlen?
    **Antwort:** Grundsätzlich ja. Würde die Zahlung sein Fortkommen erschweren, muss das Gericht die Kosten samt Pauschalkostenbeitrag ganz oder teilweise für uneinbringlich
    erklären (§ 45 Abs 1 JGG). Kosten von Ton- und Bildaufnahmen der Vernehmung, ärztlichen Untersuchungen und Jugenderhebungen zählen seit 30. Oktober 2026 nicht mit
    (§ 45 Abs 3 JGG). Anderer Fall: Endet das Verfahren durch Diversion statt durch ein Urteil, ist vom Pauschalbeitrag (§ 388 StPO) abzusehen, wenn die Zahlung das
    Fortkommen erschweren würde (§ 45 Abs 2 JGG). Annahmen: Österreich, heutige Rechtslage. Praktisch: Legt dem Gericht Einkommen und Ausbildung offen. -/
theorem frage_verfahrenskosten_sohn :
    uneinbringlich45 17 (some 17) ⟨2026, 12, 23⟩ .ja = some (.geregelt .ja) ∧
    pauschalbeitragAbsehen45 17 (some 17) ⟨2026, 12, 23⟩ .ja = some (.geregelt .ja) ∧
    kostenBemessung45 17 (some 17) ⟨2026, 12, 23⟩ ⟨40000, 5000, 3000, 2000⟩ = some (.geregelt 40000) := by
  decide

end AustrianLawLean.Fragen.Jugendstrafrecht
