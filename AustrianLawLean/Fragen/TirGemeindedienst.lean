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

/-- **Frage:** Darf Ihre Tiroler Gemeinde Sie an einem gewöhnlichen Tag 14 Stunden arbeiten lassen? **Antwort:** Nein,
    in Tirol nicht ohne besonderen Grund und ohne Notfall. Für Vorgesetzte, Gesundheitsberufe und Dienste wie
    Winterdienst oder Sitzungen kann anderes gelten. -/
theorem frage_tir_vierzehn_stunden :
    Arbeitszeit.tagesdienstzeit .allgemein 840 .keine .nein = some .nein := by decide

/-- **Frage:** Ihre Tiroler Gemeinde hat Ihre Wochenruhe diese Woche auf 30 Stunden gekürzt. Bekommen Sie das nächste
    Woche zurück? **Antwort:** Ja. In Tirol wird die Ruhezeit der nächsten Kalenderwoche um die fehlenden fünf Stunden
    verlängert, also auf 40 Stunden. -/
theorem frage_wochenruhe : Arbeitszeit.ruheFolgewoche .allgemein 1800 = some 2400 := by decide

/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde, und Ihr krankes Kind wird am Tag der Pflege zwölf Jahre alt.
    Sie beziehen keine erhöhte Familienbeihilfe. Steht Ihnen eine zweite Woche Pflegefreistellung zu? **Antwort:**
    Nein. In Tirol gibt es die zweite Woche nur für ein Kind unter zwölf Jahren. Am zwölften Geburtstag ist Ihr Kind
    nicht mehr darunter. -/
theorem frage_pflege_zwoelf :
    Freistellung.pflegeWochen ⟨2026, 6, 15⟩ (.kindPflege ⟨2014, 6, 15⟩ false) = some 1 ∧
      Freistellung.pflegeWochen ⟨2026, 6, 14⟩ (.kindPflege ⟨2014, 6, 15⟩ false) = some 2 := by decide

/-- **Frage:** Ihr Kind kommt zur Welt, Sie sind Vater und arbeiten bei einer Tiroler Gemeinde. Sie leben mit Kind und
    Mutter im gemeinsamen Haushalt und wollen noch während des Beschäftigungsverbots der Mutter frei haben. Bekommen
    Sie bis zu 31 Tage? **Antwort:** Ja, ungeteilt bis zu 31 Tage. Ihre Bezüge werden in Tirol grundsätzlich um 20
    Prozent gekürzt. Sie dürfen dabei netto nicht unter den Familienzeitbonus fallen. Geben Sie den Beginn spätestens
    eine Woche vor dem geplanten Antritt bekannt. -/
theorem frage_babymonat :
    Freistellung.kinderFreistellungTage ⟨2026, 3, 1⟩ (.geburt true true) = some 31 ∧ Freistellung.bezuegeHundertstel 100 = 8000 ∧
      Freistellung.meldungGeburt ⟨2026, 3, 16⟩ ⟨2026, 3, 9⟩ = some .ja ∧
      Freistellung.meldungGeburt ⟨2026, 3, 16⟩ ⟨2026, 3, 10⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre Mutter liegt im Sterben, und Sie arbeiten bei einer Tiroler Gemeinde. Bekommen Sie nach dem 1.
    September 2026 länger als sechs Monate Familienhospizfreistellung dafür? **Antwort:** Nein. In Tirol sind es mit
    Verlängerung höchstens sechs Monate. Beim schwerst erkrankten Kind sind es höchstens neun Monate. -/
theorem frage_hospiz :
    Freistellung.hospizGesamt ⟨2026, 9, 1⟩ .sterbebegleitung = some 6 ∧
      Freistellung.hospizGesamt ⟨2026, 9, 1⟩ (.schwerstkrankesKind false 0 false) = some 9 := by decide

/-- **Frage:** Sie nehmen bei Ihrer Tiroler Gemeinde sieben Monate Karenzurlaub, aber keine Elternkarenz. Verlieren Sie
    dadurch Ihren Arbeitsplatz? **Antwort:** Ja, Sie werden von ihm abberufen, wenn kein Gesetz etwas anderes bestimmt.
    Bis sechs Monate, mit Karenzen der letzten zwölf Monate zusammengezählt, geschieht das nicht. Nach einer
    Elternkarenz haben Sie in Tirol dagegen Anspruch auf den früheren oder einen gleichwertigen Arbeitsplatz. -/
theorem frage_karenz_arbeitsplatz :
    Karenz.abberufung ⟨2026, 3, 1⟩ 7 false = some true ∧ Karenz.abberufung ⟨2026, 3, 1⟩ 6 false = some false ∧
      Karenz.rueckkehr ⟨2026, 3, 1⟩ true true false = some .frueherer ∧
      Karenz.rueckkehr ⟨2026, 3, 1⟩ true false false = some .gleichwertigAndereDienststelle := by decide

/-- **Frage:** Sie haben bei Ihrer Tiroler Gemeinde acht Monate Bildungskarenz verbraucht. Können Sie den Rest als
    Bildungsteilzeit nehmen? **Antwort:** Ja, wenn die Gemeinde zustimmt. In Tirol sind es dann mindestens vier und
    höchstens acht Monate. Von der Frist von vier Jahren muss noch so viel Zeit übrig sein. -/
theorem frage_bildungsteilzeit : Karenz.bildungsteilzeit ⟨2027, 6, 1⟩ 8 36 = some (4, 8) := by decide

/-- **Frage:** Ihre Tiroler Gemeinde hat für Sie 6 000 Euro Ausbildung in Spezialkenntnissen bezahlt, keine
    Grundausbildung, und die Rückzahlung war vorher schriftlich vereinbart. Sie kündigen zwölf volle Monate nach dem
    Ende. Müssen Sie zurückzahlen? **Antwort:** Ja. In Tirol sind es dann vier Fünftel, also 4 800 Euro. -/
theorem frage_ausbildungskosten :
    Ausscheiden.ersatzSechzigstel .kuendigungVb (Ausscheiden.demGrunde true false true 600000 300000) 600000 12 false
      = 480000 * 60 := by decide

/-- **Frage:** Sie haben bei einer Tiroler Gemeinde wenig verdient. Darf Ihnen nach dem Ausscheiden der Wechsel zu
    einer Firma verboten sein, mit der Sie dienstlich zu tun hatten? **Antwort:** Nein, wenn Sie im letzten Monat
    höchstens das Siebzehnfache der täglichen Höchstbeitragsgrundlage der Sozialversicherung verdient haben. Dann gilt
    das Verbot in Tirol nicht. -/
theorem frage_folgebeschaeftigung :
    Ausscheiden.verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 170 10 false = some .nein := by decide

/-- **Frage:** Sie fordern von Ihrer Tiroler Gemeinde am 3. März 2026 eine Zulage, die am 2. März 2023 entstanden ist.
    Ist das rechtzeitig? **Antwort:** Nein. In Tirol endeten die drei Jahre am Montag, dem 2. März 2026. Anders kann es
    sein, wenn die Verjährung gehemmt oder unterbrochen war. -/
theorem frage_zulage_verjaehrt : Ausscheiden.rechtzeitigGeltend ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ false = some .nein := by decide

end AustrianLawLean.Fragen.TirGemeindedienst
