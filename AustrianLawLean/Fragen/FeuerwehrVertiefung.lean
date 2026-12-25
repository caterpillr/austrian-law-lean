import AustrianLawLean.StmkFwG.Mitglieder
import AustrianLawLean.StmkFwG.Pflichten
import AustrianLawLean.KtnFwG.Mitglieder
import AustrianLawLean.KtnFwG.Pflichten
import AustrianLawLean.NOeFwG.Mitglieder
import AustrianLawLean.NOeFwG.Pflichten
import AustrianLawLean.OoeFwG.Mitglieder
import AustrianLawLean.OoeFwG.Pflichten
import AustrianLawLean.VbgFwG.Mitglieder
import AustrianLawLean.VbgFwG.Pflichten

/-!
# Fragen: Feuerwehr in der Steiermark, in Kärnten, Niederösterreich, Oberösterreich und Vorarlberg

Kosten eines Einsatzes, Mitgliedschaft, Wahlen und Fristen. Die Antworten gelten im Modell (siehe Dateikopf der Module)
und für die genannten Daten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeuerwehrVertiefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind in Niederösterreich grob fahrlässig in eine Notlage geraten, und die Feuerwehr hat Sie 2027
gerettet. Müssen Sie den Einsatz bezahlen?
**Antwort:** Ja, nach der bisherigen Auslegung. Rettungen sind in Niederösterreich grundsätzlich frei. Wer den Einsatz
grob fahrlässig auslöst, zahlt aber trotzdem. Das Landesverwaltungsgericht hat das so verstanden, musste es aber nicht
entscheiden. Dass Ihre Fahrlässigkeit grob war, ist hier angenommen. -/
theorem frage_noe_rettung_leichtsinn :
    NOeFwG.Pflichten.ersatzVerschulden ⟨.nein, .ja, true, .ja, .nein, false⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Sie haben in Niederösterreich die Kommandantenausbildung noch nicht abgeschlossen. Können Sie 2027
trotzdem erstmals zum Feuerwehrkommandanten gewählt werden?
**Antwort:** Ja, wenn alles Übrige passt. Sie brauchen aktiven Dienst, drei Jahre Dienstzeit, mindestens 18 Jahre, einen
Wahlvorschlag und dürfen keinen Ausschließungsgrund haben. Die Ausbildung müssen Sie binnen zwei Jahren nachholen.
Sonst erlischt Ihre Funktion. -/
theorem frage_noe_waehlbar_ohne_ausbildung :
    NOeFwG.Mitglieder.waehlbar ⟨true, 36, false, 25, false, true, false, none⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Sie haben 2027 in der Steiermark durch grobe Fahrlässigkeit einen Brand verursacht. Müssen Sie den
Einsatz bezahlen?
**Antwort:** Ja. Brandeinsätze sind grundsätzlich frei. Wer den Brand vorsätzlich oder grob fahrlässig verursacht, muss
die Kosten aber trotzdem ersetzen. Dass Ihre Fahrlässigkeit grob war, ist hier angenommen. -/
theorem frage_stmk_brand_grob_fahrlaessig :
    StmkFwG.Pflichten.ersatzpflicht ⟨true, .ja, .nein, .nein, false, .ja, .nein⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Sie sind Feuerwehrkommandant in der Steiermark und geben 2027 Ihre aktive Mitgliedschaft auf. Behalten
Sie die Funktion?
**Antwort:** Nein. Die Funktion erlischt, sobald Sie aus dem aktiven Dienst ausscheiden. -/
theorem frage_stmk_funktion_ausscheiden :
    StmkFwG.Mitglieder.funktionErloschen ⟨1980, 5, 1⟩ ⟨2027, 1, 1⟩ true false = some .ja := by decide +kernel

/-- **Frage:** Ihr zehnjähriges Kind möchte 2027 in Kärnten zur Feuerwehrjugend. Ist es dafür alt genug?
**Antwort:** Ja. Die Jugendgruppe nimmt Kinder vom sechsten bis zum fünfzehnten Geburtstag auf. Körperlich und geistig
geeignet muss Ihr Kind auch sein. -/
theorem frage_ktn_jugend : KtnFwG.Mitglieder.jugendAlter 10 ⟨2027, 1, 1⟩ = .ja := by decide

/-- **Frage:** Sie haben 2027 in Kärnten die Feuerwehr ohne hinreichenden Grund ausrücken lassen. Müssen Sie die
Kosten ersetzen?
**Antwort:** Ja. Die Gemeinde kann in berücksichtigungswürdigen Fällen davon absehen. Dass es keinen hinreichenden Grund
gab, ist hier angenommen. -/
theorem frage_ktn_fehlalarm :
    KtnFwG.Pflichten.kostenersatzPflicht ⟨.nein, .ja⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Sie sind 17 und möchten 2027 in Oberösterreich aktives Mitglied einer Freiwilligen Feuerwehr werden. Ihre
Eltern haben ausdrücklich schriftlich zugestimmt, und Sie sind gesundheitlich geeignet, unbescholten und in keiner
anderen Feuerwehr. Steht dem etwas entgegen?
**Antwort:** Nein, diese Voraussetzungen erfüllen Sie. Den Beitritt muss aber noch das Feuerwehrkommando annehmen. -/
theorem frage_ooe_aufnahme :
    OoeFwG.Mitglieder.aufnahme ⟨17, false, .ja, [], true⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Ihre schriftliche Austrittserklärung ist am 1. März 2027 bei Ihrem Feuerwehrkommandanten in
Oberösterreich eingelangt. Sind Sie sofort ausgetreten?
**Antwort:** Nein. Der Austritt wirkt erst vier Wochen nach dem Einlangen, hier am 29. März 2027. -/
theorem frage_ooe_austritt :
    OoeFwG.Mitglieder.austrittWirksam ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

/-- **Frage:** Sie sind eine 45-jährige Frau, wohnen ständig in einer Vorarlberger Gemeinde und haben sich nicht beim
Bürgermeister gemeldet. Gehören Sie zu dem Kreis, aus dem die Feuerwehr ihre Mitglieder auswählt?
**Antwort:** Nein. Bei Frauen setzt das eine freiwillige Meldung beim Bürgermeister voraus. -/
theorem frage_vbg_frau_ohne_meldung :
    VbgFwG.Mitglieder.kreisZugehoerig false true false 45 ⟨2027, 1, 1⟩ = some .nein := by decide

/-- **Frage:** Sie haben am 1. März 2025 in Vorarlberg Feuerwehrdienst geleistet und dadurch Lohn verloren. Können Sie
den Lohnausfall am 3. März 2027 noch geltend machen?
**Antwort:** Nein. Sie hatten dafür zwei Jahre Zeit, und diese sind abgelaufen. Danach ist der Anspruch verloren. -/
theorem frage_vbg_feuerwehr_frist :
    VbgFwG.Pflichten.geltendmachungRechtzeitig ⟨2025, 3, 1⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie haben in Niederösterreich grob fahrlässig einen Brand verursacht, und die Feuerwehr ist ausgerückt.
Müssen Sie die Einsatzkosten bezahlen?
**Antwort:** Das ist offen. Brandeinsätze sind grundsätzlich frei, wer aber grob fahrlässig einen Einsatz auslöst,
zahlt. Wie beides beim Brand zusammengeht, sagt das Gesetz nicht. Eine Entscheidung dazu wurde nicht gefunden. -/
theorem frage_noe_brand_leichtsinn :
    NOeFwG.Pflichten.ersatzVerschulden ⟨.ja, .nein, true, .ja, .nein, false⟩ ⟨2027, 1, 1⟩ = some .offen := by decide

end AustrianLawLean.Fragen.FeuerwehrVertiefung
