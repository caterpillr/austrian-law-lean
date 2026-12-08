import AustrianLawLean.VwGG.Eingabengebuehr
import AustrianLawLean.GebG.Eingaben
import AustrianLawLean.BVwAbgV.Tarif

/-!
# Fall: Ein Bewilligungsansuchen mit Beilagen, der Bescheid und die Revision: Eingabengebühr, Beilagengebühr, Verwaltungsabgabe und Revisionsgebühr

**Der Fall ist erfunden.** Alle Zahlen und die Beschreibung sind für den Fall angenommen, es sind keine Daten von Personen oder eines
Unternehmens.

## Sachverhalt

Ein Handwerksbetrieb (erfunden) beantragt schriftlich bei einer Bundesbehörde eine Bewilligung in seinem eigenen Interesse. Dem Antrag legt er zwei Beilagen auf Papier bei: ein Gutachten
mit 3 Bogen und einen Plan mit 8 Bogen. Die Behörde weist den Antrag nach Verfahren mit Bescheid ab; der Betrieb erhebt am 1. September 2026 Revision an den Verwaltungsgerichtshof, nachdem das
Verwaltungsgericht entschieden hat. Eine Gemeinde, die am Verfahren beteiligt ist, überreicht eine Revisionsbeantwortung. Zum Vergleich: Ein Nachbar zeigt dieselbe Anlage nur an, ohne eigenes Privatinteresse.

Was kostet der Antrag samt Beilagen an Gebühren nach dem Gebührengesetz? Fällt daneben eine Verwaltungsabgabe an? Was kostet die Revision? Was ändert sich, wenn der Plan elektronisch beigelegt wird, und was bei der Anzeige des Nachbarn?

## Was der Fall zeigt

* **Eingaben- und Beilagengebühr:** Der Antrag unterliegt der Eingabengebühr von 21 Euro (Tarifpost 6 Abs 1 GebG). Die Beilagen kosten je Bogen 6 Euro, höchstens 36 Euro je Beilage: das Gutachten 18 Euro, der Plan
  mit 8 Bogen statt 48 Euro nur 36 Euro. Zusammen 21 + 54 = 75 Euro (`fall_antrag`).
* **Elektronische Beilage:** Wird der Plan elektronisch beigelegt, kostet er 6 Euro je Beilage: 21 + 18 + 6 = 45 Euro (`fall_elektronisch`).
* **Verwaltungsabgabe daneben:** Für den Bewilligungsbescheid fallen 6,50 Euro Bundesverwaltungsabgabe an (Tarifpost 1 BVwAbgV). Die Eingabengebühr ist keine Bundesverwaltungsabgabe (VwGH Ra 2017/16/0122); sie fallen nebeneinander an
  (`fall_verwaltungsabgabe`).
* **Revision:** Die Eingabengebühr nach § 24a VwGG beträgt 340 Euro für den Betrieb; die Gemeinde ist befreit (`fall_revision`).
* **Anzeige ohne Privatinteresse:** Ohne Privatinteresse des Einschreiters ist die Eingabe nicht gebührenpflichtig, auch die Beilagen kosten dann nichts (Lesart 2 in `GebG.Eingaben`, `fall_anzeige`).

## Verwendete Normen

RIS, geltende Fassung am 7./8. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: GebG §§ 11, 13, 14 TP 5 und 6, AVG § 78 und BVwAbgV (Tarifpost 1), VwGG § 24a.

## Nicht modelliert

* Die Entstehung der Gebührenschuld und ihre Fälligkeit (§ 11 GebG), die Entrichtung (§ 3 GebG), die Frage, ob das Verwaltungsgericht Gebühren vorschreibt, die Verfahrenshilfe.
* Die Beträge und der Sachverhalt sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Bundesgebuehren

/-- Der Antrag: eine einfache Eingabe im Privatinteresse, eine Ausfertigung. -/
def antrag : GebG.Eingaben.Eingabe := ⟨.einfach, true, none, 1⟩

/-- Die Beilagen auf Papier: Gutachten mit 3 Bogen, Plan mit 8 Bogen. -/
def beilagenPapier : List GebG.Eingaben.Beilage := [⟨3, false, false, false⟩, ⟨8, false, false, false⟩]

/-- Der Plan elektronisch beigelegt. -/
def beilagenElektronisch : List GebG.Eingaben.Beilage := [⟨3, false, false, false⟩, ⟨8, true, false, false⟩]

/-- **Frage:** Was kosten Antrag und Beilagen an Gebühren? **Antwort:** 75 Euro: 21 Euro Eingabengebühr und 18 + 36 = 54 Euro Beilagengebühr (der Plan mit 8 Bogen ist auf 36 Euro begrenzt, nicht 48 Euro). -/
theorem fall_antrag :
    GebG.Eingaben.gebuehr antrag beilagenPapier = .gebuehr 21 54 ∧
    (GebG.Eingaben.gebuehr antrag beilagenPapier).summe = 75 := by
  decide

/-- **Frage:** Ändert sich der Betrag, wenn der Plan elektronisch beigelegt wird? **Antwort:** Ja, 45 Euro: 21 + 18 + 6 (elektronisch je Beilage 6 Euro). -/
theorem fall_elektronisch :
    GebG.Eingaben.gebuehr antrag beilagenElektronisch = .gebuehr 21 24 ∧
    (GebG.Eingaben.gebuehr antrag beilagenElektronisch).summe = 45 := by
  decide

/-- **Frage:** Fällt neben den Gebühren nach dem Gebührengesetz eine Verwaltungsabgabe an? **Antwort:** Ja, 6,50 Euro (650 Cent) nach Tarifpost 1 BVwAbgV für den Bewilligungsbescheid. -/
theorem fall_verwaltungsabgabe :
    BVwAbgV.Tarif.abgabe (BVwAbgV.Tarif.gewoehnlich ⟨.bewilligung, 1⟩) = .abgabe 650 := by
  decide

/-- **Frage:** Was kostet die Revision an den Verwaltungsgerichtshof am 1. September 2026, und was zahlt die Gemeinde? **Antwort:** 340 Euro für den Betrieb; die Gemeinde ist befreit. -/
theorem fall_revision :
    VwGG.Eingabengebuehr.gebuehr .revision .privat .keine ⟨2026, 9, 1⟩ = .gebuehr 340 ∧
    VwGG.Eingabengebuehr.gebuehr .revision .gebietskoerperschaft .keine ⟨2026, 9, 1⟩ = .befreit .gebietskoerperschaft := by
  decide

/-- **Frage:** Kostet die Anzeige des Nachbarn ohne eigenes Privatinteresse samt Beilage etwas? **Antwort:** Nein, sie ist nicht gebührenpflichtig, auch die Beilage kostet nichts (Lesart 2). -/
theorem fall_anzeige :
    GebG.Eingaben.gebuehr ⟨.einfach, false, none, 1⟩ beilagenPapier = .nichtGebuehrenpflichtig .keinPrivatinteresse := by
  decide

end AustrianLawLean.Faelle.Bundesgebuehren
