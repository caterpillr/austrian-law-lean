import AustrianLawLean.SchUG.Aufzeichnungen
import AustrianLawLean.SchUG.Elternpflichten
import AustrianLawLean.SchUG.Entscheidungsfristen
import AustrianLawLean.SchUG.Handlungsfaehigkeit
import AustrianLawLean.SchUG.Nostrifikation

/-!
# Fragen: Beschwerden, Anträge und Zeugnisse in der Schule

Beispielfragen zum Schulunterrichtsgesetz: Beschwerde gegen den Bescheid der Bildungsdirektion, Anträge ab der 9. Schulstufe, Zustellung, ausländische und verlorene Zeugnisse, Klassenbuch, Strafen für Eltern.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulVerfahren

open AustrianLawLean.SchUG
open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung.Wertung

/-- **Frage:** Ihr Sohn hat die Wiederholungsprüfung nicht bestanden, und die Bildungsdirektion in Österreich hat Ihren Widerspruch abgewiesen. Der Bescheid kam am Montag, 27. September 2027. Haben Sie für die Beschwerde vier Wochen Zeit? **Antwort:** Nein, nur fünf Tage ab der Zustellung. Weil der fünfte Tag ein Samstag ist, endet die Frist am Montag, 4. Oktober. Bringen Sie die Beschwerde bei der Bildungsdirektion ein, nicht beim Gericht. Solange Ihre Beschwerde läuft, darf Ihr Sohn die nächste Klasse besuchen. -/
theorem frage_beschwerde_wiederholungspruefung :
    Entscheidungsfristen.beschwerdefrist (.schule .nichtAufsteigenNachWH) = .tage 5 ∧
    Entscheidungsfristen.beschwerdeBis (.schule .nichtAufsteigenNachWH) ⟨2027, 9, 27⟩ = some (.am (Datum.toTag ⟨2027, 10, 4⟩)) ∧
    Entscheidungsfristen.naechsteStufeVorlaeufig (.schule .nichtAufsteigenNachWH) ⟨2027, 10, 5⟩ .beschwerdeLaeuft = ja := by
  decide +kernel

/-- **Frage:** Ihre Tochter darf wegen dreier „Nicht genügend“ nicht aufsteigen. Der Bescheid der Bildungsdirektion kam am Donnerstag, 5. August 2027. Steht die Frist für die Beschwerde in Österreich während der Sommerferien still? **Antwort:** Nein. Sie haben zwei Wochen ab der Zustellung, also bis Donnerstag, 19. August. Am Tag danach ist die Beschwerde verspätet. Nur die Fristen der Schule stehen in den Ferien still. -/
theorem frage_beschwerde_sommerferien :
    Entscheidungsfristen.beschwerdefrist (.schule .nichtAufsteigenKonferenz) = .wochen 2 ∧
    Entscheidungsfristen.beschwerdeRechtzeitig (.schule .nichtAufsteigenKonferenz) ⟨2027, 8, 5⟩ ⟨2027, 8, 19⟩ = ja ∧
    Entscheidungsfristen.beschwerdeRechtzeitig (.schule .nichtAufsteigenKonferenz) ⟨2027, 8, 5⟩ ⟨2027, 8, 20⟩ = nein ∧ Entscheidungsfristen.hemmt .hauptferien = true := by
  decide +kernel

/-- **Frage:** Die Schule in Österreich lässt Ihren Sohn nicht aufsteigen. Sie erheben rechtzeitig Widerspruch. Muss er bis zur Entscheidung in der alten Klasse bleiben? **Antwort:** Nein. Bis zum Bescheid der Schulbehörde darf er die nächste Klasse besuchen, und dann wieder, sobald eine Beschwerde beim Gericht läuft. Entscheidet das Gericht gegen ihn, muss er zurück. Den Widerspruch bringen Sie binnen fünf Tagen schriftlich bei der Schule ein, aber nicht per E-Mail. -/
theorem frage_naechste_klasse :
    Entscheidungsfristen.naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 9, 14⟩ .widerspruchLaeuft = ja ∧
    Entscheidungsfristen.naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 10, 5⟩ .beschwerdeLaeuft = ja ∧
    Entscheidungsfristen.naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 11, 9⟩ (.gerichtGegenSchueler false) = nein ∧
    Entscheidungsfristen.naechsteStufeVorlaeufig (.schule .nichtAufsteigenKonferenz) ⟨2026, 9, 21⟩ .keinWiderspruch = nein ∧
    Widerspruch.zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 14⟩, true, false, true⟩ = .zulaessig ∧
    Widerspruch.zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 14⟩, true, true, true⟩ = .formfehler := by
  decide +kernel

/-- **Frage:** Sie haben am 11. Jänner 2027 um Befreiung Ihrer Tochter von einem Unterrichtsfach angesucht. Die Schule in Österreich antwortet nicht. Können Sie etwas tun? **Antwort:** Ja, nach vier Wochen. Die Semesterferien zählen dabei nicht mit. Dauern sie vom 1. bis 7. Februar, hat die Schule bis 15. Februar Zeit. Danach können Sie direkt bei der Schulbehörde schriftlich verlangen, dass sie entscheidet. Das geht nur, wenn allein die Schule an der Verzögerung schuld ist. -/
theorem frage_schule_antwortet_nicht :
    Entscheidungsfristen.schuleBis (fun d => if Datum.le ⟨2027, 2, 1⟩ d && Datum.le d ⟨2027, 2, 7⟩ then some .semester else none) false ⟨2027, 1, 11⟩ = some (.am (Datum.toTag ⟨2027, 2, 15⟩)) ∧
    Entscheidungsfristen.behoerdeEntscheidet ja true ja = ja ∧ Entscheidungsfristen.behoerdeEntscheidet ja false ja = nein ∧ Entscheidungsfristen.behoerdeEntscheidet ja true nein = nein := by
  decide +kernel

/-- **Frage:** Ihre Tochter ist 15 und geht in die 5. Klasse Gymnasium. Darf sie sich in Österreich selbst entschuldigen, wenn sie krank ist? **Antwort:** Ja, wenn Sie nachweislich davon wissen oder schriftlich beim Klassenvorstand darauf verzichtet haben. Den Verzicht können Sie jederzeit schriftlich widerrufen. In der 4. Klasse geht das noch nicht, dort entschuldigen die Eltern. -/
theorem frage_selbst_entschuldigen :
    Handlungsfaehigkeit.handeltSelbst false 9 ja false ⟨true, false⟩ .fernbleiben = ja ∧ Handlungsfaehigkeit.handeltSelbst false 9 ja false ⟨false, true⟩ .fernbleiben = ja ∧
    Handlungsfaehigkeit.handeltSelbst false 9 ja false ⟨false, false⟩ .fernbleiben = nein ∧ Handlungsfaehigkeit.handeltSelbst false 8 ja false ⟨true, false⟩ .fernbleiben = nein := by
  decide

/-- **Frage:** Ihr Sohn ist 16 und darf nicht aufsteigen. Kann er in Österreich selbst Widerspruch erheben? **Antwort:** Nein, das müssen Sie als Eltern für ihn tun, binnen fünf Tagen schriftlich bei der Schule. Der Widerspruch steht nicht auf der Liste der Dinge, die Schüler ab der 9. Schulstufe selbst erledigen können. Ab 18 erhebt er ihn selbst. Hat er es schon getan, können Sie den Widerspruch noch genehmigen. -/
theorem frage_selbst_widerspruch :
    Handlungsfaehigkeit.handeltSelbst false 11 ja false ⟨true, true⟩ .andere = nein ∧ Handlungsfaehigkeit.handeltSelbst true 11 ja false ⟨false, false⟩ .andere = ja := by
  decide

/-- **Frage:** Die Schule in Österreich schickt Ihnen die Entscheidung, dass Ihr Kind nicht aufsteigen darf, nur über eine private App. Beginnt damit die Frist für den Widerspruch? **Antwort:** Nicht sicher. Eine private App ist keine gültige Zustellung, auch nicht mit Lesebestätigung. Haben Sie die Entscheidung aber tatsächlich bekommen, kann die Frist trotzdem laufen. Erheben Sie den Widerspruch deshalb binnen fünf Tagen ab dem Tag, an dem Sie sie gesehen haben. -/
theorem frage_app_zustellung :
    Handlungsfaehigkeit.nachweislich .privateApp = false ∧ Handlungsfaehigkeit.nachweislich .zustelldienst = true ∧ Handlungsfaehigkeit.nachweislich .mitNachweis = true := by
  decide

/-- **Frage:** Ihre Familie ist nach Österreich gezogen. Ihr Sohn soll hier ins Gymnasium gehen und kann dafür Einstufungsprüfungen ablegen. Müssen Sie sein ausländisches Zeugnis anerkennen lassen? **Antwort:** Nein. Für die Aufnahme in eine Schule ist keine Nostrifikation nötig, wenn Einstufungsprüfungen möglich sind. Ein Antrag würde sogar abgewiesen. Anders ist es, wenn man die Gleichwertigkeit für eine Berechtigung braucht, etwa für einen Beruf. -/
theorem frage_nostrifikation_schulwechsel (v : Nostrifikation.Vergleich) :
    Nostrifikation.ergebnis (Nostrifikation.noetig ja true) v = .abgewiesen ∧ Nostrifikation.ergebnis (Nostrifikation.noetig ja false) .ganz = .anerkannt := by
  cases v <;> decide

/-- **Frage:** Sie wollen Ihr ausländisches Reifezeugnis in Österreich nostrifizieren lassen. Alle Unterlagen sind seit 11. Jänner 2027 beim Ministerium. Wie lange darf es dauern? **Antwort:** Vier Monate, also bis 11. Mai 2027. Fehlen Unterlagen, beginnt die Zeit erst, wenn alles da ist. Entspricht Ihre Ausbildung nur zum Teil, müssen Sie Prüfungen oder Unterricht nachholen. -/
theorem frage_nostrifikation_dauer :
    Nostrifikation.ministeriumBis ⟨2027, 1, 11⟩ = some ⟨2027, 5, 11⟩ ∧ Nostrifikation.ministeriumSaeumig ⟨2027, 1, 11⟩ ⟨2027, 5, 12⟩ = ja ∧
    Nostrifikation.ergebnis ja .teilweise = .nachErgaenzung := by
  decide +kernel

/-- **Frage:** Sie haben Ihr österreichisches Maturazeugnis verloren, und die Schule kann keine Zweitschrift ausstellen. Bekommen Sie einen Ersatz? **Antwort:** Ja, bei der Bildungsdirektion, wenn zweifelsfrei feststeht, dass Sie das Zeugnis erworben haben, und Sie am Scheitern der Suche nicht schuld sind. Die Ersatzbestätigung gibt Ihnen dieselben Berechtigungen. Als Beweis kann das Protokoll der Matura dienen. Für Prüfungen ab September 2016 muss es etwa sechzig Jahre aufbewahrt werden, für ältere gelten andere Regeln. -/
theorem frage_zeugnis_verloren :
    Nostrifikation.ersatzStelle true true = some .bildungsdirektion ∧ Nostrifikation.ersatzAuszustellen (Nostrifikation.ersatzStelle true true) ja true = ja ∧
    Nostrifikation.ersatzAuszustellen (Nostrifikation.ersatzStelle true true) ja false = nein ∧ Nostrifikation.ersatzAuszustellen (Nostrifikation.ersatzStelle true true) nein true = nein ∧
    Nostrifikation.gleicheBerechtigung .ersatzbestaetigung = ja ∧ Aufzeichnungen.nochAufzubewahren (.protokoll .abschliessend ⟨2017, 6, 1⟩) ⟨2076, 12, 31⟩ = ja ∧
    Aufzeichnungen.nochAufzubewahren (.protokoll .abschliessend ⟨1995, 6, 1⟩) ⟨2027, 1, 11⟩ = offen := by
  decide +kernel

/-- **Frage:** Ihre Schule in Österreich führt das Klassenbuch elektronisch. Darf sie Ihnen zeigen, wie oft ein anderes Kind gefehlt hat? **Antwort:** Nein. Eltern dürfen nur Daten zum eigenen Kind sehen und Angaben ohne Bezug auf Personen, etwa den Lehrstoff. In ein Klassenbuch aus Papier darf nur das Personal der Schule sehen. Eine Auskunft über die Daten Ihres Kindes können Sie trotzdem verlangen (Datenschutz-Grundverordnung). -/
theorem frage_klassenbuch :
    Aufzeichnungen.zugriffErlaubt true .eltern .fremde = false ∧ Aufzeichnungen.zugriffErlaubt true .eltern .eigene = true ∧ Aufzeichnungen.zugriffErlaubt true .eltern .ohnePerson = true ∧
    Aufzeichnungen.zugriffErlaubt true .schueler .fremde = false ∧ Aufzeichnungen.zugriffErlaubt false .eltern .eigene = false ∧ Aufzeichnungen.zugriffErlaubt false .personal .fremde = true := by
  decide

/-- **Frage:** Ihr 15-jähriger Sohn bricht die HTL ab. Sie versäumen das Perspektivengespräch, zu dem die Schule geladen hat. Droht Ihnen in Österreich eine Strafe? **Antwort:** Noch nicht. Dann lädt die Schulbehörde zu einem weiteren Termin. Kommt auch dort ohne guten Grund kein Elternteil, droht eine Geldstrafe von 150 bis 800 Euro. Es genügt, wenn einer von Ihnen hingeht. Ist Ihr Kind volljährig, müssen Sie nicht kommen. -/
theorem frage_perspektivengespraech_strafe :
    Suspendierung.perspektivengespraech ⟨2027, 1, 11⟩ true 9 .abmeldung = some .pflicht ∧ Elternpflichten.gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht true .schule false ja = nein ∧
    Elternpflichten.gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht true .behoerde false ja = ja ∧ Elternpflichten.gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht true .behoerde false nein = nein ∧
    Elternpflichten.gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht true .behoerde true ja = nein ∧ Elternpflichten.gespraechStrafbar ⟨2027, 1, 11⟩ .pflicht false .behoerde false ja = nein ∧
    Kopftuchverbot.imStrafrahmen 15000 = true ∧ Kopftuchverbot.imStrafrahmen 80000 = true := by
  decide

/-- **Frage:** Ihr Sohn wurde suspendiert. Laut Bescheid müssen Sie der Schulbehörde in Österreich Unterlagen vorlegen, und Sie haben das vergessen. Werden Sie sofort bestraft? **Antwort:** Nein. Die Behörde muss Sie zuerst zu einem Gespräch laden und eine angemessene Nachfrist setzen. Legen Sie die Unterlagen bis dahin vor, bleiben Sie straflos. Sonst drohen 150 bis 800 Euro. -/
theorem frage_mitwirkung_strafe :
    Elternpflichten.mitwirkungStrafbar ⟨2027, 1, 11⟩ .dokumente true false false ja = nein ∧ Elternpflichten.mitwirkungStrafbar ⟨2027, 1, 11⟩ .dokumente true true true ja = nein ∧
    Elternpflichten.mitwirkungStrafbar ⟨2027, 1, 11⟩ .dokumente true true false ja = ja ∧ Kopftuchverbot.imStrafrahmen 15000 = true ∧ Kopftuchverbot.imStrafrahmen 80001 = false := by
  decide

end AustrianLawLean.Fragen.SchulVerfahren
