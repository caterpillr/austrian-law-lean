import AustrianLawLean.TirGVBG.Arbeitszeit
import AustrianLawLean.TirGVBG.Freistellung
import AustrianLawLean.TirGVBG.Karenz
import AustrianLawLean.TirGVBG.Ausscheiden

/-!
# Fragen: Tiroler Gemeindedienst (Dienstzeit, Freistellungen, Karenz, Ausscheiden)

Beispielfragen an die Module `TirGVBG/Arbeitszeit`, `TirGVBG/Freistellung`, `TirGVBG/Karenz` und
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
Vorgesetzten oder Gesundheitsberufen gehöre. Vorausgesetzt ist auch, dass nicht § 28 Abs 2 eingreift (etwa Winter- oder
Feuerwehrdienst, Sitzungen). -/
theorem frage_vierzehn_stunden :
    Arbeitszeit.tagesdienstzeit .allgemein 840 .keine .nein = some .nein := by decide

/-- **Frage:** Meine Wochenruhe wurde diese Woche auf 30 Stunden gekürzt. Muss ich sie nächste Woche nachbekommen?
**Antwort:** Ja. Die Ruhezeit der nächsten Kalenderwoche ist um die fehlenden fünf Stunden zu verlängern, also auf 40
Stunden (soweit die Ruhezeitregeln für die Tätigkeit gelten, § 28 G-VBG 2012). -/
theorem frage_wochenruhe : Arbeitszeit.ruheFolgewoche .allgemein 1800 = some 2400 := by decide

/-- **Frage:** Bekomme ich eine zweite Woche Pflegefreistellung für mein krankes Kind, das am Tag der Pflege genau zwölf
Jahre alt wird und keine erhöhte Familienbeihilfe bezieht?
**Antwort:** Nein. **Lesart:** Am zwölften Geburtstag ist das zwölfte Lebensjahr vollendet; bis zum Vortag wäre es die
zweite Woche. -/
theorem frage_pflege_zwoelf :
    Freistellung.pflegeWochen ⟨2026, 6, 15⟩ (.kindPflege ⟨2014, 6, 15⟩ false) = some 1 := by decide

/-- **Frage:** Kann ich als Vater für die Zeit nach der Geburt bis zu 31 Tage frei bekommen, wenn ich mit Kind und Mutter
im gemeinsamen Haushalt lebe und die Freistellung vor dem Ende des Beschäftigungsverbotes der Mutter liegt?
**Antwort:** Ja, ungeteilt bis zu 31 Tage. (Lage und Kürzung der Bezüge sagt der Satz nicht.) -/
theorem frage_babymonat : Freistellung.kinderFreistellungTage ⟨2026, 3, 1⟩ (.geburt true true) = some 31 := by decide

/-- **Frage:** Meine Mutter liegt im Sterben. Kann ich nach dem 1. September 2026 länger als sechs Monate
Familienhospizfreistellung für diesen Anlass bekommen?
**Antwort:** Nein. Drei Monate, mit Verlängerung höchstens sechs; beim schwerst erkrankten Kind sind es fünf und neun
Monate. -/
theorem frage_hospiz :
    Freistellung.hospizGesamt ⟨2026, 9, 1⟩ .sterbebegleitung = some 6 ∧
      Freistellung.hospizGesamt ⟨2026, 9, 1⟩ (.schwerstkrankesKind false 0 false) = some 9 := by decide

/-- **Frage:** Werde ich bei einem Karenzurlaub von sieben Monaten von meinem Arbeitsplatz abberufen?
**Antwort:** Ja, sofern gesetzlich nichts anderes bestimmt ist. Bis sechs Monate (auch zusammengezählt mit Karenzen der
letzten zwölf Monate) nicht. -/
theorem frage_karenz_arbeitsplatz :
    Karenz.abberufung ⟨2026, 3, 1⟩ 7 false = some true ∧ Karenz.abberufung ⟨2026, 3, 1⟩ 6 false = some false := by decide

/-- **Frage:** Ich habe acht Monate Bildungskarenz verbraucht. Kann ich den Rest als Bildungsteilzeit nehmen?
**Antwort:** Ja, wenn die Gemeinde zustimmt: einmalig, mindestens vier und höchstens acht Monate, sofern von der Frist von
vier Jahren noch so viel übrig ist (hier: 36 Monate). -/
theorem frage_bildungsteilzeit : Karenz.bildungsteilzeit ⟨2027, 6, 1⟩ 8 36 = some (4, 8) := by decide

/-- **Frage:** Muss ich Ausbildungskosten von 6 000 Euro zurückzahlen, wenn ich zwölf volle Monate nach Ende der Ausbildung
selbst kündige (Spezialkenntnisse, vorher schriftlich vereinbart, keine Grundausbildung)?
**Antwort:** Ja, vier Fünftel, also 4 800 Euro. -/
theorem frage_ausbildungskosten :
    Ausscheiden.ersatzSechzigstel .kuendigungVb (Ausscheiden.demGrunde true false true 600000 300000) 600000 12 false
      = 480000 * 60 := by decide

/-- **Frage:** Ich habe bei der Gemeinde wenig verdient. Kann mir nach dem Ausscheiden ein Wechsel zu einer Firma verboten sein,
mit der ich dienstlich zu tun hatte?
**Antwort:** Nach § 97a nicht, wenn das Entgelt des letzten Monats höchstens das Siebzehnfache der täglichen
Höchstbeitragsgrundlage der Sozialversicherung ausmacht (hier: genau 170 bei einer Grundlage von 10). -/
theorem frage_folgebeschaeftigung :
    Ausscheiden.verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 170 10 false = some .nein := by decide

/-- **Frage:** Ich mache am 3. März 2026 eine Zulage geltend, die am 2. März 2023 entstanden ist. Ist das rechtzeitig?
**Antwort:** Nein, die drei Jahre endeten am 2. März 2026 (ein Montag), wenn die Verjährung weder gehemmt noch
unterbrochen war. -/
theorem frage_zulage_verjaehrt : Ausscheiden.rechtzeitigGeltend ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ false = some .nein := by decide

end AustrianLawLean.Fragen.TirGemeindedienst
