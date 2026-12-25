import AustrianLawLean.TirGVBG.Arbeitszeit
import AustrianLawLean.TirGVBG.Freistellung
import AustrianLawLean.TirGVBG.Karenz
import AustrianLawLean.TirGVBG.Einstufung
import AustrianLawLean.TirGVBG.Ausscheiden

/-!
# Fragen: Tiroler Gemeindedienst (Dienstzeit, Freistellungen, Karenz, Vorrückung, Ausscheiden)

Beispielfragen an die Module `TirGVBG/Arbeitszeit`, `TirGVBG/Freistellung`, `TirGVBG/Karenz`, `TirGVBG/Einstufung` und
`TirGVBG/Ausscheiden`. Gemeint sind Vertragsbedienstete von Tiroler Gemeinden (außer Innsbruck) und Gemeindeverbänden nach
dem G-VBG 2012 in der am 25. Dezember 2026 geltenden Fassung; Sonderregeln für Kinderbetreuung und Gesundheitsberufe und
günstigere Sonderverträge bleiben außer Betracht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirGemeindedienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirGVBG

/-- **Frage:** Darf mich die Gemeinde an einem gewöhnlichen Tag 14 Stunden arbeiten lassen?
**Antwort:** Nein, wenn kein Grund nach § 23 Abs 2 und kein Notfall nach Abs 5 vorliegt und ich nicht zu den ausgenommenen
Vorgesetzten oder Gesundheitsberufen gehöre. -/
theorem frage_vierzehn_stunden :
    Arbeitszeit.tagesdienstzeit .allgemein 840 .keine .nein = some .nein := by decide

/-- **Frage:** Meine Wochenruhe wurde diese Woche auf 30 Stunden gekürzt. Muss ich sie nächste Woche nachbekommen?
**Antwort:** Ja. Die Ruhezeit der nächsten Kalenderwoche ist um die fehlenden fünf Stunden zu verlängern, also auf 40
Stunden. -/
theorem frage_wochenruhe : Arbeitszeit.ruheFolgewoche 1800 = 2400 := by decide

/-- **Frage:** Bekomme ich eine zweite Woche Pflegefreistellung für mein krankes Kind, das am Tag der Pflege genau zwölf
Jahre alt wird und keine erhöhte Familienbeihilfe bezieht?
**Antwort:** Nein. **Lesart:** Am zwölften Geburtstag ist das zwölfte Lebensjahr vollendet; bis zum Vortag wäre es die
zweite Woche. -/
theorem frage_pflege_zwoelf :
    Freistellung.pflegeWochen ⟨2026, 6, 15⟩ (.kindPflege ⟨2014, 6, 15⟩ false) = some 1 := by decide

/-- **Frage:** Kann ich als Vater für die Zeit nach der Geburt bis zu 31 Tage frei bekommen, wenn ich mit Kind und Mutter
im gemeinsamen Haushalt lebe?
**Antwort:** Ja, ungeteilt, längstens bis zum Ende des Beschäftigungsverbots der Mutter, mit Bezügen um 20 % gekürzt. -/
theorem frage_babymonat : Freistellung.kinderFreistellungTage ⟨2026, 3, 1⟩ (.geburt true) = some 31 := by decide

/-- **Frage:** Meine Mutter liegt im Sterben. Kann ich nach dem 1. September 2026 länger als sechs Monate
Familienhospizfreistellung für diesen Anlass bekommen?
**Antwort:** Nein. Drei Monate, mit Verlängerung höchstens sechs; beim schwerst erkrankten Kind sind es fünf und neun
Monate. -/
theorem frage_hospiz :
    Freistellung.hospizGesamt ⟨2026, 9, 1⟩ .sterbebegleitung = some 6 ∧
      Freistellung.hospizGesamt ⟨2026, 9, 1⟩ (.schwerstkrankesKind false 0) = some 9 := by decide

/-- **Frage:** Werde ich bei einem Karenzurlaub von sieben Monaten von meinem Arbeitsplatz abberufen?
**Antwort:** Ja, sofern gesetzlich nichts anderes bestimmt ist. Bis sechs Monate (auch zusammengezählt mit Karenzen der
letzten zwölf Monate) nicht. -/
theorem frage_karenz_arbeitsplatz :
    Karenz.abberufung ⟨2026, 3, 1⟩ 7 0 false = some true ∧ Karenz.abberufung ⟨2026, 3, 1⟩ 6 0 false = some false := by decide

/-- **Frage:** Ich habe acht Monate Bildungskarenz verbraucht. Kann ich den Rest als Bildungsteilzeit nehmen?
**Antwort:** Ja, einmal: mindestens vier und höchstens acht Monate (das Doppelte der vier nicht verbrauchten), innerhalb der
Frist von vier Jahren. -/
theorem frage_bildungsteilzeit : Karenz.bildungsteilzeit 8 = some (4, 8) := by decide

/-- **Frage:** Mein Zweijahreszeitraum endet am 30. September 2027. Rücke ich schon am 1. Juli 2027 vor?
**Antwort:** Ja: Eine Frist, die vor Ablauf des 30. September endet, gilt als am 1. Juli vollstreckt. -/
theorem frage_vorrueckung : Einstufung.vorrueckungstermin ⟨2027, 9, 30⟩ = some ⟨2027, 7, 1⟩ := by decide

/-- **Frage:** Beträgt die Jubiläumszuwendung nach 25 Dienstjahren zwei Monatsentgelte, wenn die Gemeinde sie im Oktober
2026 gewährt?
**Antwort:** Ja, 200 % samt Kinderzulage. Einen Anspruch darauf gibt das Gesetz nicht: Die Gemeinde „kann“ gewähren. -/
theorem frage_jubilaeum : Einstufung.jubilaeumProzent ⟨2026, 10, 1⟩ 25 false = some 200 := by decide

/-- **Frage:** Muss ich Ausbildungskosten von 6 000 Euro zurückzahlen, wenn ich zwölf volle Monate nach Ende der Ausbildung
selbst kündige (Spezialkenntnisse, vorher schriftlich vereinbart, keine Grundausbildung)?
**Antwort:** Ja, vier Fünftel, also 4 800 Euro. -/
theorem frage_ausbildungskosten :
    Ausscheiden.ersatzSechzigstel .kuendigungVb (Ausscheiden.demGrunde true false true 600000 300000) 600000 12 false
      = 480000 * 60 := by decide

/-- **Frage:** Gilt für mich nach dem Ausscheiden das Beschäftigungsverbot, wenn mein letztes Monatsentgelt das Siebzehnfache
der täglichen Höchstbeitragsgrundlage nicht übersteigt?
**Antwort:** Nein, unabhängig von allem anderen (hier: 100 bei einer Höchstbeitragsgrundlage von 10, also unter 170). -/
theorem frage_folgebeschaeftigung :
    Ausscheiden.verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein 170 10 false = some .nein := by decide

/-- **Frage:** Ich mache am 3. März 2026 eine Zulage geltend, die am 2. März 2023 entstanden ist. Ist das rechtzeitig?
**Antwort:** Nein, die drei Jahre endeten am 2. März 2026 (ein Montag). -/
theorem frage_verjaehrung : Ausscheiden.rechtzeitigGeltend ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein := by decide

end AustrianLawLean.Fragen.TirGemeindedienst
