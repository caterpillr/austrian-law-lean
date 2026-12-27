import AustrianLawLean.SchUG.Ausschluss
import AustrianLawLean.SchUG.Eltern
import AustrianLawLean.SchUG.Handlungsfaehigkeit
import AustrianLawLean.SchUG.Schuelervertretung
import AustrianLawLean.SchUG.Schulalltag
import AustrianLawLean.SchUG.Schulpartner
import AustrianLawLean.SchUG.Suspendierung

/-!
# Fragen: Zusammenleben in der Schule

Beispielfragen zum Schulunterrichtsgesetz: Suspendierung, Ausschluss, Strafen, Parallelklasse, Aufsicht, Impfung, Medikamente, Klassensprecher, Klassenforum, getrennte Eltern.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulLeben

open AustrianLawLean.SchUG
open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung.Wertung

/-- **Frage:** Ihr Sohn hat einen Mitschüler absichtlich verprügelt. Wie lange darf ihn die Behörde in Österreich von der Schule suspendieren? **Antwort:** Höchstens vier Wochen. Läuft ein Antrag auf Ausschluss, sind einmal zwei Wochen mehr möglich. Voraussetzung ist, dass von ihm weiter eine unmittelbare Gefahr ausgeht. Fällt sie weg, muss die Behörde die Suspendierung aufheben. -/
theorem frage_suspendierung_dauer :
    Suspendierung.gefahrInVerzug (.angriff true) ja = ja ∧ Suspendierung.gefahrInVerzug (.angriff true) nein = nein ∧ Suspendierung.aufzuheben nein = ja ∧
    Suspendierung.dauerErlaubt ⟨2027, 1, 11⟩ 28 [] false = some true ∧ Suspendierung.dauerErlaubt ⟨2027, 1, 11⟩ 29 [] false = some false ∧ Suspendierung.dauerErlaubt ⟨2027, 1, 11⟩ 28 [14] true = some true ∧
    Suspendierung.dauerErlaubt ⟨2027, 1, 11⟩ 28 [14] false = some false ∧ Suspendierung.dauerErlaubt ⟨2027, 1, 11⟩ 28 [7, 7] true = some false := by
  decide

/-- **Frage:** Ihre Tochter ist in Österreich von der Schule suspendiert, und Sie wehren sich dagegen. Darf sie bis zur Entscheidung wieder in die Schule? **Antwort:** Nein, kein Rechtsmittel hält die Suspendierung auf. Schauen Sie sofort in die Rechtsmittelbelehrung: Ist es ein Mandatsbescheid, haben Sie nur zwei Wochen für die Vorstellung bei der Behörde. Sonst sind es vier Wochen für die Beschwerde, jeweils ab der Zustellung und im Namen Ihrer Tochter. Beim Ausschluss ist es umgekehrt: Solange über eine rechtzeitige Beschwerde nicht entschieden ist, darf sie weiter hingehen, außer die Behörde hat das mit Bescheid ausgeschlossen oder die Suspendierung läuft noch. -/
theorem frage_beschwerde_aufschub :
    Suspendierung.darfInDieSchule .rechtsmittelOffen ⟨2027, 1, 11⟩ ⟨2027, 2, 7⟩ ⟨2027, 1, 20⟩ = false ∧ Suspendierung.darfInDieSchule .rechtsmittelOffen ⟨2027, 1, 11⟩ ⟨2027, 2, 7⟩ ⟨2027, 2, 8⟩ = true ∧
    Ausschluss.vorerstInDieSchule (.beschwerde false) = some true ∧ Ausschluss.vorerstInDieSchule (.beschwerde true) = some false ∧ VwGVG.Beschwerde.beschwerdefristWochen .bescheid = 4 ∧
    Suspendierung.rechtsmittel true = .vorstellung ∧ Suspendierung.Rechtsmittel.vorstellung.wochen = 2 ∧ Suspendierung.rechtsmittel false = .beschwerde ∧ Suspendierung.Rechtsmittel.beschwerde.wochen = 4 := by
  decide +kernel

/-- **Frage:** Ihr Sohn ist für zwei Wochen suspendiert. Hat er in dieser Zeit frei? **Antwort:** Nein. In Österreich muss er bei einer Suspendierung von mindestens vier Tagen eine begleitende Maßnahme besuchen, 8 bis 20 Stunden in jeder ganzen Woche und höchstens zur Hälfte Unterricht. Umfasst sie weniger als vier Schultage, ist das nicht sicher. Ort und Plan muss die Behörde binnen vier Schultagen mitteilen. Eine Ausnahme gilt, wenn wegen desselben Vorfalls ein sonderpädagogischer Förderbedarf geprüft wird. -/
theorem frage_suspendierung_begleitung :
    Suspendierung.begleitung ⟨2027, 1, 11⟩ 14 10 false = ja ∧ Suspendierung.begleitung ⟨2027, 1, 11⟩ 4 4 false = ja ∧ Suspendierung.begleitung ⟨2027, 1, 11⟩ 3 3 false = nein ∧ Suspendierung.begleitung ⟨2027, 1, 11⟩ 14 10 true = nein ∧ Suspendierung.begleitung ⟨2027, 1, 11⟩ 5 3 false = offen ∧
    Suspendierung.Foerderplan.erlaubt ⟨4, 4⟩ = true ∧ Suspendierung.Foerderplan.erlaubt ⟨10, 10⟩ = true ∧ Suspendierung.Foerderplan.erlaubt ⟨4, 3⟩ = false ∧
    Suspendierung.Foerderplan.erlaubt ⟨11, 10⟩ = false ∧ Suspendierung.Foerderplan.erlaubt ⟨5, 6⟩ = false ∧
    Suspendierung.mitteilungBis (fun _ => false) ⟨2027, 1, 14⟩ = some ⟨2027, 1, 20⟩ := by
  decide +kernel

/-- **Frage:** Ihre Tochter stört in der Mittelschule ständig den Unterricht. Kann sie in Österreich deshalb von der Schule ausgeschlossen werden? **Antwort:** Nein, nicht allein deshalb. In Volksschule, Mittelschule, Sonderschule und Polytechnischer Schule braucht es eine dauernde Gefährdung anderer, und die Schulpflicht muss gesichert sein. Im Gymnasium genügt auch eine schwere Verletzung der Pflichten, wenn Erziehungsmittel nichts genützt haben. Viele kleine Verstöße ergeben dabei keinen schweren. -/
theorem frage_ausschluss_mittelschule :
    Ausschluss.auszuschliessen ⟨2027, 1, 11⟩ ⟨true, ja, true, nein, true⟩ = nein ∧ Ausschluss.auszuschliessen ⟨2027, 1, 11⟩ ⟨true, nein, false, ja, true⟩ = ja ∧ Ausschluss.auszuschliessen ⟨2027, 1, 11⟩ ⟨true, nein, false, ja, false⟩ = nein ∧
    Ausschluss.auszuschliessen ⟨2027, 1, 11⟩ ⟨false, ja, true, nein, true⟩ = ja ∧ Ausschluss.auszuschliessen ⟨2027, 1, 11⟩ ⟨false, ja, false, nein, true⟩ = nein ∧
    ∀ n, Ausschluss.schwereVerletzung (List.replicate n .schularbeitVerweigert) = nein :=
  ⟨by decide, by decide, by decide, by decide, by decide, fun n => Ausschluss.kleine_verstoesse_summieren_nicht _ fun v hv => by rw [List.eq_of_mem_replicate hv]; rfl⟩

/-- **Frage:** Die Schule will den Ausschluss Ihres 15-jährigen Sohnes aus der 5. Klasse Gymnasium beantragen. Darf er sich in Österreich vorher dazu äußern? **Antwort:** Ja, er muss sich rechtfertigen können, bevor die Schule den Antrag stellt. Auch Sie müssen Gelegenheit zur Stellungnahme bekommen, ob schon vor dem Antrag, sagt das Gesetz nicht klar. Anzuhören sind außerdem die Vertreter der Eltern und ab der 9. Schulstufe jene der Schüler. -/
theorem frage_ausschluss_anhoerung :
    Ausschluss.anzuhoeren 9 true true = [.schueler, .erziehungsberechtigte, .schuelervertreter, .elternvertreter] ∧
    Ausschluss.anzuhoeren 8 true true = [.schueler, .erziehungsberechtigte, .elternvertreter] ∧ Ausschluss.vorDemAntrag .schueler = ja ∧ Ausschluss.vorDemAntrag .erziehungsberechtigte = offen := by
  decide

/-- **Frage:** Zwei Kinder haben geschwätzt, und die Lehrerin lässt zur Strafe die ganze Klasse nachschreiben. Darf sie das in Österreich? **Antwort:** Nein. Strafen für alle wegen des Verhaltens Einzelner sind verboten, ebenso Schläge und Beleidigungen. Auch andere Aufgaben statt der Teilnahme am Unterricht sind grundsätzlich nicht erlaubt. Eine Zurechtweisung der beiden Kinder ist erlaubt. -/
theorem frage_kollektivstrafe :
    Ausschluss.mittelErlaubt .kollektivstrafe = nein ∧ Ausschluss.mittelErlaubt .koerperlicheGewalt = nein ∧ Ausschluss.mittelErlaubt .beleidigung = nein ∧
    Ausschluss.mittelErlaubt .andereAufgabenStattUnterricht = nein ∧ Ausschluss.mittelErlaubt .zurechtweisung = ja := by
  decide

/-- **Frage:** Ihr Sohn hat am Wochenende im Park gerauft. Darf ihn die Schule in Österreich deshalb in die Parallelklasse versetzen? **Antwort:** Nein. Ein Verhalten außerhalb der Schule ist kein Grund für eine Versetzung. Die Schule darf es aber ansprechen und mit Ihnen darüber reden. Bestrafen darf sie ihn nicht für etwas, das ein Fall für Eltern, Jugendhilfe, Behörden oder Gerichte ist. -/
theorem frage_verhalten_im_park :
    Ausschluss.ausserhalbDerSchule .versetzung false true = nein ∧ Ausschluss.ausserhalbDerSchule .erziehungsmittel false true = ja ∧
    Ausschluss.ausserhalbDerSchule .verstaendigung false true = ja ∧ Ausschluss.ausserhalbDerSchule .erziehungsmittel true true = nein := by
  decide

/-- **Frage:** Ab wann müssen Lehrer in Österreich in der Früh auf Ihr Kind in der Volksschule aufpassen? **Antwort:** Ab 15 Minuten vor Beginn des Unterrichts. Die Aufsicht gilt auch in den Pausen, beim Verlassen der Schule und bei Schulveranstaltungen, soweit das Alter der Kinder sie erfordert. In der Zeit zwischen Vormittags- und Nachmittagsunterricht besteht sie nicht, im Betreuungsteil einer Ganztagsschule schon. -/
theorem frage_aufsicht_frueh :
    Schulalltag.aufsicht (.vorUnterricht 15) ja = ja ∧ Schulalltag.aufsicht (.vorUnterricht 16) ja = nein ∧ Schulalltag.aufsicht .pause ja = ja ∧
    Schulalltag.aufsicht .verlassen ja = ja ∧ Schulalltag.aufsicht .veranstaltung ja = ja ∧ Schulalltag.aufsicht .pause nein = nein ∧
    Schulalltag.aufsicht .mittagspause ja = nein ∧ Schulalltag.aufsicht .betreuungsteil ja = ja := by
  decide

/-- **Frage:** In der Schule wird geimpft. Ihre Tochter ist 15 und will das, Sie wollen es nicht. Wer entscheidet in Österreich? **Antwort:** Ihre Tochter, solange nicht feststeht, dass sie das nicht selbst beurteilen kann. Ab 14 wird das vermutet. Ist ein Kind jünger und nicht klar, ob es selbst entscheiden kann, sollten Kind und Eltern beide zustimmen. Eine Pflicht zur Impfung in der Schule gibt es nicht. -/
theorem frage_impfung_schule :
    Schulalltag.zugestimmtMitAlter 15 offen true false = ja ∧ Schulalltag.zugestimmtMitAlter 14 offen true false = ja ∧ Schulalltag.zugestimmtMitAlter 15 nein true false = nein ∧
    Schulalltag.zugestimmtMitAlter 13 offen true false = offen ∧ Schulalltag.zugestimmtMitAlter 13 offen true true = ja ∧ Schulalltag.pflicht .impfung = false := by
  decide

/-- **Frage:** Ihr Sohn hat Diabetes. Muss ihm die Lehrerin in Österreich Insulin spritzen? **Antwort:** Nein. Sie darf es übernehmen, wenn ein Arzt es ihr nach dem Ärztegesetz überträgt, alle Voraussetzungen dafür erfüllt sind und die nötige Zustimmung da ist. Das ist aber freiwillig. In einem Notfall darf sie immer helfen. -/
theorem frage_insulin_lehrerin :
    Schulalltag.lehrerDarf .uebertragen true false ja = nein ∧ Schulalltag.lehrerDarf .uebertragen true true ja = ja ∧ Schulalltag.lehrerDarf .uebertragen true true nein = nein ∧
    Schulalltag.lehrerDarf .uebertragen false true ja = nein ∧ Schulalltag.lehrerDarf .notfall false false nein = ja := by
  decide

/-- **Frage:** Ihre Tochter wird am 10. März 2027 vierzehn. Kann sie die digitale Schülerkarte (edu.digicard) in Österreich dann selbst beantragen? **Antwort:** Ja, ab ihrem 14. Geburtstag und sobald es die Karte technisch gibt. Sie braucht dafür die ID Austria. Davor machen das Sie. Die digitale Karte kostet nichts, für die gedruckte darf die Schule die Herstellungskosten verlangen. -/
theorem frage_digitale_schuelerkarte :
    Schulalltag.digicardSelbst ⟨2013, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧ Schulalltag.digicardSelbst ⟨2013, 3, 10⟩ ⟨2027, 3, 9⟩ = false ∧
    Schulalltag.digicardMoeglich true true = true ∧ Schulalltag.digicardMoeglich false true = false ∧ Schulalltag.digicardMoeglich true false = false ∧
    Schulalltag.kostetGeld .digital = false ∧ Schulalltag.kostetGeld .gedruckt = true := by
  decide +kernel

/-- **Frage:** Die 24 Kinder der 6. Schulstufe sind mit dem Klassensprecher unzufrieden. Können sie ihn in Österreich abwählen? **Antwort:** Ja. Acht Kinder, also ein Drittel, müssen die Abwahl beantragen, und 13 müssen dafür stimmen. Wer nicht mitstimmt, zählt wie ein Nein. Danach wird neu gewählt, auch wenn es einen Stellvertreter gibt. -/
theorem frage_klassensprecher_abwaehlen :
    Schuelervertretung.abgewaehlt 24 8 13 = some true ∧ Schuelervertretung.abgewaehlt 24 7 13 = some false ∧ Schuelervertretung.abgewaehlt 24 8 12 = some false ∧ Schuelervertretung.neuwahl true true = true := by
  decide

/-- **Frage:** Im Klassenforum stimmen 14 Eltern für eine Projektwoche, zwei Eltern und der Klassenlehrer dagegen. Ist sie in Österreich damit beschlossen? **Antwort:** Nein. Wird der Klassenlehrer überstimmt, ist der Beschluss ausgesetzt, und das Schulforum entscheidet. Stimmt er mit der Mehrheit, ist die Projektwoche beschlossen. Je Kind gibt es nur eine Stimme, auch wenn beide Eltern kommen. -/
theorem frage_klassenforum_ueberstimmt :
    Schulpartner.forum .mehrtaegigeVeranstaltung true false = .klassenforum ∧ Schulpartner.ergebnis .klassenforum .entscheidung 14 3 false = .anSchulforum ∧
    Schulpartner.ergebnis .klassenforum .entscheidung 15 2 true = .angenommen ∧ Schulpartner.stimmenImKlassenforum (List.replicate 24 1) false = 25 := by
  decide

/-- **Frage:** Zum Klassenforum der Volksschule sind nur drei Eltern gekommen. Kann es in Österreich trotzdem etwas beschließen? **Antwort:** Ja, eine halbe Stunde nach dem geplanten Beginn. Dafür muss richtig eingeladen worden sein, und der Klassenlehrer oder die Schulleitung muss da sein. Vorher müssen der Klassenlehrer und die Eltern von zwei Dritteln der Kinder anwesend sein. Die Einladung muss spätestens zwei Wochen vor der Sitzung kommen. -/
theorem frage_klassenforum_wenige_eltern :
    Schulpartner.klassenforumBeschlussfaehig 24 3 true false true 30 = some true ∧ Schulpartner.klassenforumBeschlussfaehig 24 3 false true true 30 = some true ∧
    Schulpartner.klassenforumBeschlussfaehig 24 3 true false true 29 = some false ∧ Schulpartner.klassenforumBeschlussfaehig 24 3 true false false 30 = some false ∧
    Schulpartner.klassenforumBeschlussfaehig 24 3 false false true 30 = some false ∧ Schulpartner.klassenforumBeschlussfaehig 24 16 true false false 0 = some true ∧
    Schulpartner.klassenforumBeschlussfaehig 24 15 true false false 0 = some false ∧
    Schulpartner.einladungFruehGenug .klassenforum ⟨2027, 1, 14⟩ ⟨2027, 1, 28⟩ false = some ja ∧ Schulpartner.einladungFruehGenug .klassenforum ⟨2027, 1, 15⟩ ⟨2027, 1, 28⟩ false = some nein := by
  decide +kernel

/-- **Frage:** Sie sind geschieden und haben beide die Obsorge. Darf der andere Elternteil in Österreich bei der Schule allein einen Antrag für Ihr Kind stellen? **Antwort:** Ja, jeder von Ihnen darf allein handeln, auch mit Wirkung für den anderen. Sie können seinen Antrag aber wieder zurückziehen, solange die Schule nicht entschieden hat. So hat das Bundesverwaltungsgericht 2021 entschieden. Ein Elternteil ohne Erziehungsrecht kann keinen Antrag stellen. Ab der 9. Schulstufe kann Ihr Kind manche Anträge auch selbst stellen, wenn Sie davon wissen. -/
theorem frage_antrag_getrennte_eltern :
    Eltern.antragLiegtVor [⟨true, true⟩] = true ∧ Eltern.antragLiegtVor [⟨true, true⟩, ⟨true, false⟩] = false ∧ Eltern.antragLiegtVor [⟨false, true⟩] = false ∧
    Handlungsfaehigkeit.handeltSelbst false 9 ja false ⟨true, false⟩ .wiederholen = ja ∧ Handlungsfaehigkeit.handeltSelbst false 8 ja false ⟨true, false⟩ .wiederholen = nein ∧
    Handlungsfaehigkeit.handeltSelbst false 9 ja false ⟨false, false⟩ .wiederholen = nein ∧ Handlungsfaehigkeit.handeltSelbst false 9 ja false ⟨true, false⟩ .andere = nein := by
  decide

end AustrianLawLean.Fragen.SchulLeben
