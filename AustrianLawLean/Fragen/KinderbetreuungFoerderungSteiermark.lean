import AustrianLawLean.StKBFG.Sozialstaffel
import AustrianLawLean.StKBFG.Kuerzung
import AustrianLawLean.StKBFG.Ueberbrueckung

/-!
# Fragen: Elternbeiträge und Förderung der Kinderbetreuung in der Steiermark

Beispielfragen an die Module zum Steiermärkischen Kinderbetreuungsförderungsgesetz 2019. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbetreuungFoerderungSteiermark

open AustrianLawLean.StKBFG.Sozialstaffel
open AustrianLawLean.StKBFG.Ueberbrueckung
open AustrianLawLean.StKBFG.Kuerzung
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ihr vierjähriges Kind geht in der Steiermark in einen Kindergarten, der die Sozialstaffel anbietet. Sie legen Ihre
Einkommensnachweise vor und bekommen für zwei weitere Kinder Familienbeihilfe. Zahlen Sie weniger als eine Familie mit einem Kind und
gleichem Einkommen?
**Antwort:** Ja, im Regelfall: Je weiteres Kind zählt eine Einkommensstufe weniger. Nichts ändert sich, wenn Sie schon in der
untersten Stufe sind oder so viel verdienen, dass auch danach die höchste gilt, oder wenn im Pflichtjahr ohnehin kein Beitrag anfällt.
Mit 2 500 Euro Familiennettoeinkommen im Monat sind es nach den Beträgen im Gesetzestext von 2023, die jährlich angepasst werden,
höchstens 20,05 statt 30,11 Euro für je zwei tägliche Betreuungsstunden (§ 9 Abs 3 Steiermärkisches
Kinderbetreuungsförderungsgesetz 2019). -/
theorem frage_stmk_geschwister :
    tarif kindergartenStaffel 250000 2 = 2005 ∧ tarif kindergartenStaffel 250000 0 = 3011 := by decide

/-- **Frage:** Ihr Kindergarten in der Steiermark bietet die Sozialstaffel an, und Sie geben ihm für Ihr Kind vor dem Schuleintritt keine
oder nur unzureichende Einkommensunterlagen. Haben Sie trotzdem Anspruch auf den ermäßigten Beitrag?
**Antwort:** Nein. Er darf dann höchstens den Beitrag der höchsten Stufe vorschreiben, und vom Land bekommt er dafür keinen Ersatz.
Reichen Sie die Nachweise nach, wenn Sie den ermäßigten Beitrag wollen (§ 9 Abs 6 Steiermärkisches
Kinderbetreuungsförderungsgesetz 2019). -/
theorem frage_stmk_ohne_nachweis :
    hoechstbeitragMonat kindergartenStaffel { musterFall with unterlagen := false } 100000 0 8 false false = some 20072 ∧
      ersatzMonat kindergartenStaffel { musterFall with unterlagen := false } 100000 0 8 false false true = some 0 := by decide

/-- **Frage:** Sie sind Tagesmutter in der Steiermark mit 120 vereinbarten Betreuungsstunden im Monat und wollen die
Überbrückungshilfe. Werden dafür alle 407 Stunden gefördert?
**Antwort:** Nein. Gefördert wird die Differenz zu 407 Stunden, hier also 287 Stunden. Dafür müssen mindestens 100 und höchstens 407
Stunden vereinbart sein, die Hilfe läuft mindestens drei Monate und es gelten weitere Voraussetzungen, etwa sechs Monate
Beschäftigung (§ 3 Abs 5 und 6 Steiermärkisches Kinderbetreuungsförderungsgesetz 2019). -/
theorem frage_stmk_ueberbrueckung : foerderStunden 120 = some 287 := by decide

/-- **Frage:** Sie wählen als Tagesmutter in der Steiermark den Vormonat für die Überbrückungshilfe erst am 25. des Folgemonats, obwohl
der 20. ein Werktag war. Ist das rechtzeitig?
**Antwort:** Nein, die Wahl ist bis zum 20. des Folgemonats bekannt zu geben (§ 3 Abs 5 Z 6 Steiermärkisches
Kinderbetreuungsförderungsgesetz 2019). -/
theorem frage_stmk_wahl : wahlRechtzeitig 25 20 = .nein := by decide

/-- **Frage:** Ein Kindergarten in der Steiermark bekommt eine Ausnahmegenehmigung nur deshalb nicht, weil er sie zu spät beantragt
hat, und die Fehlzeit dauert in den vierten Monat ab September 2026. Bleibt ihm im vierten angefangenen Monat noch die Hälfte der
Förderung?
**Antwort:** Nein. Im vierten angefangenen Betriebsmonat wird um 70 Prozent gekürzt, ab dem fünften ganz (§ 4 Abs 4 Steiermärkisches
Kinderbetreuungsförderungsgesetz 2019). -/
theorem frage_stmk_kuerzung : kuerzungSpaetAm ⟨2026, 12, 1⟩ 4 = some 70 := by decide

/-- **Frage:** Ihr Kindergarten in der Steiermark sperrt im Jänner 2027 drei Wochen Ferien direkt nach den Weihnachtsferien. Zählen diese
drei Wochen als Betriebszeit für den Förderbeitrag des Landes?
**Antwort:** Das ist für die dritte Woche offen; zwei Wochen zählen sicher. Ferien bis drei Wochen zählen, in Verbindung mit den
Weihnachtsferien nennt das Gesetz aber nur zwei Wochen. Diese Regel gilt für Ferien ab 14. September 2026 (§ 1 Abs 4 Z 4
Steiermärkisches Kinderbetreuungsförderungsgesetz 2019). -/
theorem frage_stmk_ferien : ferienBetriebswochen ⟨2027, 1, 7⟩ 3 true = none ∧ ferienBetriebswochen ⟨2027, 1, 7⟩ 2 true = some 2 := by
  decide

end AustrianLawLean.Fragen.KinderbetreuungFoerderungSteiermark
