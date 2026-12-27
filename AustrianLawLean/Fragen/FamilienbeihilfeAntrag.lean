import AustrianLawLean.EO.Kontenschutz292i
import AustrianLawLean.FLAG.Anpassung
import AustrianLawLean.FLAG.Auszahlung
import AustrianLawLean.FLAG.DiagrammFamilienbeihilfe
import AustrianLawLean.FLAG.ErhoehteBeihilfe
import AustrianLawLean.FLAG.Rueckforderung

/-!
# Fragen: Familienbeihilfe beantragen, bekommen und auszahlen lassen

Fragen zu §§ 3, 7 und 10 bis 29 des Familienlastenausgleichsgesetzes 1967. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zu Verzicht, Waisen und Rückforderung siehe `Fragen.FamilienbeihilfeAnspruch`, zu Kindern ab 24 `Fragen.FamilienbeihilfeVerlaengerung`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienbeihilfeAntrag

open Grundlagen.Wertung.Wertung
open FLAG
open SPG.DiagrammFingerabdruecke (auswerten)
open ZPO.UebergangRegel (kt)
open DiagrammFamilienbeihilfe (mutterMitKind lageZu baum)

/-- **Frage:** Ihr Kind kommt in Österreich zur Welt. Müssen Sie die Familienbeihilfe beantragen? **Antwort:** Nein, meistens nicht. Hat das Finanzamt alle Daten und steht Ihnen die Beihilfe zu, kann es sie nach der Geburt von selbst auszahlen. Bekommen Sie binnen einiger Wochen weder Geld noch einen Brief, stellen Sie den Antrag selbst. Verlieren können Sie dadurch nichts: Die Beihilfe gibt es bis zu fünf Jahre rückwirkend. -/
theorem frage_geburt_ohne_antrag :
    Auszahlung.ohneAntragMoeglich true true true = true ∧ Auszahlung.ohneAntragMoeglich true true false = false ∧ Familienbeihilfe.ersterBezugsmonat 100 20 = 40 := by
  decide

/-- **Frage:** Ihre Tochter hat vor zwei Jahren zu studieren begonnen, und Sie haben keine Familienbeihilfe beantragt. Bekommen Sie das Geld noch? **Antwort:** Ja, wenn Ihnen die Beihilfe in diesen Monaten zugestanden wäre. In Österreich zahlt das Finanzamt höchstens fünf Jahre zurück, gerechnet vom Beginn des Monats, in dem Sie den Antrag stellen. Ab dem zweiten Studienjahr brauchen Sie auch einen Leistungsnachweis, etwa 16 ECTS-Punkte oder die ganze Eingangsphase mit mindestens 14. Ist Ihre Tochter erheblich behindert, entfällt er. -/
theorem frage_familienbeihilfe_rueckwirkend :
    Familienbeihilfe.ersterBezugsmonat 100 76 = 76 ∧ Familienbeihilfe.ersterBezugsmonat 100 30 = 40 ∧ (Familienbeihilfe.anspruch ⟨20, false⟩ (some ⟨true, 0, false, true⟩)).besteht = true ∧ (Familienbeihilfe.anspruch ⟨20, false⟩ (some ⟨true, 0, false, false⟩)).besteht = false ∧ (Familienbeihilfe.anspruch ⟨20, true⟩ (some ⟨true, 0, false, false⟩)).besteht = true := by
  decide

/-- **Frage:** Sie sind geschieden, das Kind lebt bei der Mutter, und Sie zahlen Unterhalt. Bekommen Sie die Familienbeihilfe? **Antwort:** Nein. In Österreich bekommt sie, wer mit dem Kind im Haushalt lebt, hier die Mutter. Wer nur zahlt, hat erst Anspruch, wenn das Kind bei niemandem lebt, der die Beihilfe bekommen kann. Für dasselbe Kind gibt es sie nur einmal, auch wenn es abwechselnd bei beiden wohnt. -/
theorem frage_geschieden_unterhalt :
    let vater := { mutterMitKind with imHaushalt := false, traegtUnterhalt := true, beiAndererPerson := true }
    vater.anspruch = nein ∧ mutterMitKind.anspruch = ja ∧ { vater with beiAndererPerson := false }.anspruch = ja ∧ Auszahlung.empfaenger 2 = 1 := by
  decide

/-- **Frage:** Ihr Asylverfahren läuft noch. Bekommen Sie Familienbeihilfe für Ihr Kind? **Antwort:** Nein, solange nur das Verfahren läuft. Bekommen Sie und Ihr Kind Asyl oder subsidiären Schutz, haben Sie in Österreich Anspruch wie andere Familien. Sie dürfen dann aber keine Grundversorgung mehr beziehen. Ist Ihr Kind erheblich behindert, schadet Ihre eigene Grundversorgung nicht; bekommt das Kind selbst welche, fragen Sie das Finanzamt. Stellen Sie den Antrag, sobald der Bescheid da ist. -/
theorem frage_asylverfahren :
    let f := { mutterMitKind with person := .asylwerber, kindStatus := .asylwerber }
    let g := { mutterMitKind with person := .asyl, kindStatus := .asyl }
    f.anspruch = nein ∧ g.anspruch = ja ∧ { mutterMitKind with person := .subsidiaererSchutz, kindStatus := .subsidiaererSchutz }.anspruch = ja ∧ { g with grundversorgung := ⟨some ⟨2026, 5, 4⟩, none, false, false, true⟩ }.anspruch = nein ∧ { g with grundversorgung := ⟨some ⟨2026, 5, 4⟩, none, true, false, true⟩ }.anspruch = ja ∧ { g with grundversorgung := ⟨none, some ⟨2026, 5, 4⟩, true, false, true⟩ }.anspruch = offen := by
  decide

/-- **Frage:** Sie sind mit Ihrem Kind aus der Ukraine geflüchtet und leben ohne Grundversorgung in Österreich. Bekommen Sie Familienbeihilfe? **Antwort:** Ja, wenn Sie beide das Aufenthaltsrecht für Vertriebene haben. Ihren Lebensmittelpunkt in Österreich müssen Sie dann nicht nachweisen. Nach heutigem Stand endet dieses Aufenthaltsrecht am 4. März 2028. Verlassen Sie Österreich nicht nur kurz, erlischt es schon früher. -/
theorem frage_ukraine :
    let f := { mutterMitKind with person := .vertrieben nein, kindStatus := .vertrieben nein, mittelpunktHier := offen }
    f.anspruch = ja ∧ { f with tag := ⟨2028, 3, 4⟩ }.anspruch = ja ∧ { f with tag := ⟨2028, 3, 5⟩ }.anspruch = nein ∧ { f with kindStatus := .sonst }.anspruch = nein ∧ { f with person := .vertrieben ja }.anspruch = nein := by
  decide

/-- **Frage:** Sie haben einen Aufenthaltstitel, Ihr hier geborenes Baby noch nicht. Bekommen Sie schon Familienbeihilfe? **Antwort:** Nein, noch nicht. Auch das Kind braucht ein Aufenthaltsrecht oder die österreichische Staatsbürgerschaft. Bekommt es den Aufenthaltstitel, zahlt das Finanzamt rückwirkend, weil es nach der Erteilung Ihres Titels geboren ist. Die übrigen Voraussetzungen müssen in jedem dieser Monate erfüllt sein. -/
theorem frage_baby_ohne_titel :
    { mutterMitKind with person := .aufenthaltstitel, kindStatus := .sonst }.anspruch = nein ∧ { mutterMitKind with person := .aufenthaltstitel, kindStatus := .aufenthaltstitel }.anspruch = ja ∧ Staatsbuergerschaft.rueckwirkendFuerNachgeborene .aufenthaltstitel .aufenthaltstitel ⟨2025, 3, 10⟩ ⟨2026, 11, 20⟩ = ja ∧ Staatsbuergerschaft.rueckwirkendFuerNachgeborene .aufenthaltstitel .aufenthaltstitel ⟨2026, 11, 21⟩ ⟨2026, 11, 20⟩ = nein := by
  decide

/-- **Frage:** Sie sind 19, studieren und wohnen in einer WG. Können Sie sich die Familienbeihilfe auf Ihr eigenes Konto überweisen lassen? **Antwort:** Ja, ab 18, wenn der Elternteil zustimmt, dem die Beihilfe zusteht. Den Antrag stellen Sie beim Finanzamt. In Österreich kann der Elternteil die Zustimmung widerrufen, aber nur für Monate, die noch nicht ausgezahlt sind. Ohne Zustimmung bleibt es bei seinem Konto. Steht Ihnen die Beihilfe selbst zu, etwa als Vollwaise, brauchen Sie niemanden zu fragen. -/
theorem frage_eigenes_konto :
    Auszahlung.aufKontoDesKindes (.kind 19 true) false = true ∧ Auszahlung.aufKontoDesKindes (.kind 19 false) false = false ∧ Auszahlung.aufKontoDesKindes (.kind 17 true) false = false ∧ Auszahlung.widerrufWirkt true = false ∧ Auszahlung.widerrufWirkt false = true := by
  decide

/-- **Frage:** Das Finanzamt zahlt Ihnen weniger, als Sie beantragt haben. Muss es das begründen? **Antwort:** Ja. Lehnt es Ihren Antrag ganz oder zum Teil ab, muss es in Österreich einen Bescheid schicken. Gegen den Bescheid können Sie sich binnen eines Monats beschweren. Zahlt es alles wie beantragt, kommt nur eine Mitteilung. -/
theorem frage_weniger_als_beantragt :
    Auszahlung.antwortAufAntrag 240480 200400 = .bescheid ∧ Auszahlung.antwortAufAntrag 240480 0 = .bescheid ∧ Auszahlung.antwortAufAntrag 240480 240480 = .mitteilung := by
  decide

/-- **Frage:** Sie haben Schulden. Kann man Ihnen die Familienbeihilfe pfänden? **Antwort:** Nein, der Anspruch auf die Beihilfe ist in Österreich unpfändbar. Wird aber Ihr Konto gepfändet, ist auch dieses Geld zunächst gesperrt. Beantragen Sie sofort beim Exekutionsgericht, dass es den Teil bis zur nächsten Zahlung freigibt. Ältere Ersparnisse aus der Beihilfe sind nicht geschützt. -/
theorem frage_beihilfe_pfaenden :
    Auszahlung.Zugriff.pfaendung.zulaessig = false ∧
    EO.Kontenschutz292i.aufhebungNach292i .rechtsprechung (.unpfaendbar 20040) .pfaendung false 20040 (kt 2027 1 1) (kt 2027 1 2) (kt 2027 2 1) 10000 = some .ausgeschlossen ∧
    EO.Kontenschutz292i.aufhebungNach292i .rechtsprechung (.unpfaendbar 20040) .pfaendung true 20040 (kt 2027 1 1) (kt 2027 1 2) (kt 2027 2 1) 10000 = some .besteht := by
  decide +kernel

/-- **Frage:** Ihr Sohn hat sein Studium abgebrochen, und Sie haben das dem Finanzamt nicht gemeldet. Droht Ihnen eine Strafe? **Antwort:** Ja, wenn Sie vorsätzlich oder grob fahrlässig geschwiegen und deshalb zu viel bekommen haben. Dann droht in Österreich eine Geldstrafe bis zu 360 Euro oder Arrest bis zu zwei Wochen, in besonders schweren Fällen beides. Zurückzahlen müssen Sie das Geld auch, wenn Sie nichts dafür können. Melden Sie den Abbruch binnen eines Monats. -/
theorem frage_studienabbruch_nicht_gemeldet :
    Auszahlung.strafbar true .grobFahrlaessig nein = ja ∧ Auszahlung.strafbar true .leichtFahrlaessig nein = nein ∧ Auszahlung.hoechststrafeEuro = 360 ∧ Auszahlung.Strafe.imRahmen nein (.arrest 14) = ja ∧ Auszahlung.Strafe.imRahmen ja (.beides 360 14) = ja ∧ Rueckforderung.rueckzahlungCent ⟨2026, 1, 1⟩ 240480 0 = some 240480 := by
  decide

/-- **Frage:** Die Familienbeihilfe steigt bis 2028 nicht. Holt Österreich die Erhöhung 2029 nach? **Antwort:** Nein, nach heutigem Stand nicht. 2029 wird der Betrag von 2028 nur mit dem Faktor für 2029 erhöht. Die ausgefallenen Erhöhungen von 2026 bis 2028 kommen nicht dazu. -/
theorem frage_erhoehung_nachgeholt :
    Anpassung.neuerBetragCent 2027 20040 1030 = some 20040 ∧ Anpassung.neuerBetragCent 2028 20040 1030 = some 20040 ∧ Anpassung.neuerBetragCent 2029 20040 1020 = some 20440 := by
  decide

/-- **Frage:** Ihr Kind hat eine Behinderung, und Sie bekommen schon Familienbeihilfe. Gibt es den Zuschlag von selbst? **Antwort:** Nein, Sie müssen die erhöhte Familienbeihilfe eigens beantragen. Das Sozialministeriumservice lässt Ihr Kind ärztlich begutachten; das kostet Sie nichts. In Österreich braucht es meist einen Grad der Behinderung von mindestens 50 Prozent und eine Dauer von voraussichtlich mehr als sechs Monaten. Der Zuschlag beträgt 189,20 Euro im Monat und wird höchstens fünf Jahre rückwirkend gezahlt. -/
theorem frage_erhoehte_beihilfe :
    ErhoehteBeihilfe.zuschlag ⟨2027, 1, 11⟩ true false ja 12 60 nein (.bescheinigung ja) = some nein ∧ ErhoehteBeihilfe.zuschlag ⟨2027, 1, 11⟩ true true ja 12 60 nein (.bescheinigung ja) = some ja ∧ ErhoehteBeihilfe.zuschlag ⟨2027, 1, 11⟩ true true ja 12 49 nein (.bescheinigung ja) = some nein ∧ ErhoehteBeihilfe.zuschlag ⟨2027, 1, 11⟩ true true ja 6 50 nein (.bescheinigung ja) = some nein ∧ Familienbeihilfe.ersterBezugsmonat 100 20 = 40 := by
  decide

/-- **Frage:** Ihr Kind bekommt den Zuschlag wegen einer Behinderung. Muss es immer wieder zum Gutachter? **Antwort:** Ja, meistens. Ist eine Änderung möglich, wird die Behinderung in Österreich spätestens alle fünf Jahre neu festgestellt. Ist die dauernde Erwerbsunfähigkeit als Dauerzustand festgestellt, braucht es kein weiteres Gutachten. -/
theorem frage_neues_gutachten :
    ErhoehteBeihilfe.neuePruefungBis ⟨2024, 6, 12⟩ true false = some ⟨2029, 6, 12⟩ ∧ ErhoehteBeihilfe.neuePruefungBis ⟨2024, 6, 12⟩ true true = none := by
  decide

end AustrianLawLean.Fragen.FamilienbeihilfeAntrag
