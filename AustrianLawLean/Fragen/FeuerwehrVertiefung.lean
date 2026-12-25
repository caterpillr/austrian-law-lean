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

/-- **Frage:** In Niederösterreich bin ich grob fahrlässig in eine Lage geraten, aus der mich die Feuerwehr 2027 retten
musste. Muss ich den Einsatz bezahlen, obwohl Rettungseinsätze an sich frei sind?
**Antwort:** Ja. § 79 Abs 4 NÖ FG 2015 verpflichtet den, der den Einsatz grob fahrlässig auslöst; das
Landesverwaltungsgericht Niederösterreich (LVwG-AV-372/001-2020) versteht das auch für Rettungen (dort nicht tragend). Ob die Fahrlässigkeit
grob war, ist hier vorausgesetzt. -/
theorem frage_noe_rettung_leichtsinn :
    NOeFwG.Pflichten.ersatzVerschulden ⟨.nein, .ja, true, .ja, .nein, false⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Ich habe in Niederösterreich die vorgeschriebene Kommandantenausbildung noch nicht abgeschlossen. Kann ich
2027 trotzdem erstmals zum Feuerwehrkommandanten gewählt werden?
**Antwort:** Ja, wenn die übrigen Voraussetzungen vorliegen (aktiver Dienst, drei Jahre Dienstzeit, 18 Jahre, kein
Ausschließungsgrund, Wahlvorschlag). Die Ausbildung muss binnen zwei Jahren nachgeholt werden, sonst erlischt die Funktion
(§ 70 Abs 2 und 3 NÖ FG 2015). -/
theorem frage_noe_waehlbar_ohne_ausbildung :
    NOeFwG.Mitglieder.waehlbar ⟨true, 36, false, 25, false, true, false, none⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Ich habe in der Steiermark 2027 durch grobe Fahrlässigkeit einen Brand verursacht. Muss ich den Einsatz
bezahlen, obwohl Brandeinsätze an sich frei sind?
**Antwort:** Ja. Nach § 37 Abs 2 StFWG haftet, wer den Einsatz vorsätzlich oder grob fahrlässig herbeiführt, auch beim
Brand. Die grobe Fahrlässigkeit ist hier vorausgesetzt. -/
theorem frage_stmk_brand_grob_fahrlaessig :
    StmkFwG.Pflichten.ersatzpflicht ⟨true, .ja, .nein, .nein, false, .ja, .nein⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Ich habe das Amt des Kommandanten in der Steiermark und gebe 2027 meine aktive Mitgliedschaft auf. Behalte ich
die Funktion?
**Antwort:** Nein. Die Funktion erlischt mit dem Ausscheiden aus dem aktiven Dienst (§ 27 Abs 1 StFWG). -/
theorem frage_stmk_funktion_ausscheiden :
    StmkFwG.Mitglieder.funktionErloschen ⟨1980, 5, 1⟩ ⟨2027, 1, 1⟩ true false = some .ja := by decide +kernel

/-- **Frage:** Mein zehnjähriges Kind möchte in Kärnten 2027 zur Feuerwehrjugend. Ist das nach dem Alter möglich?
**Antwort:** Ja. Seit 1. August 2025 nimmt die Jugendgruppe Kinder ab dem vollendeten sechsten Lebensjahr bis zum
vollendeten 15. auf (§ 11 Abs 3 K-FWG 2021). -/
theorem frage_ktn_jugend : KtnFwG.Mitglieder.jugendAlter 10 ⟨2027, 1, 1⟩ = .ja := by decide

/-- **Frage:** Ich habe 2027 in Kärnten die Feuerwehr ohne hinreichenden Grund ausrücken lassen. Muss ich die Kosten
ersetzen?
**Antwort:** Ja. § 28 Abs 5 K-FWG 2021 verpflichtet dazu; die Gemeinde kann in berücksichtigungswürdigen Fällen davon
absehen. Dass kein hinreichender Grund vorlag, ist vorausgesetzt. -/
theorem frage_ktn_fehlalarm :
    KtnFwG.Pflichten.kostenersatzPflicht ⟨.nein, .ja⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Ich bin 17, habe die ausdrückliche schriftliche Zustimmung meiner Eltern und möchte 2027 in Oberösterreich aktives Mitglied werden.
Ich bin gesundheitlich geeignet, unbescholten und in keiner anderen Feuerwehr. Steht dem etwas entgegen?
**Antwort:** Nein. Die im Modell geprüften Voraussetzungen des § 23 Abs 2 und 3 Oö. FWG 2015 sind erfüllt. -/
theorem frage_ooe_aufnahme :
    OoeFwG.Mitglieder.aufnahme ⟨17, false, .ja, [], true⟩ ⟨2027, 1, 1⟩ = some .ja := by decide

/-- **Frage:** Ich habe am 1. März 2027 in Oberösterreich meinen Austritt schriftlich erklärt. Wirkt er sofort?
**Antwort:** Nein. Er wird vier Wochen nach dem Einlangen wirksam, hier am 29. März 2027 (§ 23 Abs 7 Oö. FWG 2015). -/
theorem frage_ooe_austritt :
    OoeFwG.Mitglieder.austrittWirksam ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

/-- **Frage:** Bin ich als 45-jährige Frau, ständig in einer Vorarlberger Gemeinde wohnhaft, ohne eigene Meldung beim
Bürgermeister Mitglied der Feuerwehr?
**Antwort:** Nein. Frauen nimmt die Feuerwehr nur auf, wenn sie sich freiwillig melden (§ 30 Abs 1 Feuerpolizeiordnung). -/
theorem frage_vbg_frau_ohne_meldung :
    VbgFwG.Mitglieder.freiwilligMeldbar false true false 45 ⟨2027, 1, 1⟩ = some .nein := by decide

/-- **Frage:** Ein Feuerwehrmitglied in Vorarlberg hat am 1. März 2025 Dienst geleistet und dadurch Lohn verloren. Ist die Geltendmachung am
3. März 2027 noch rechtzeitig?
**Antwort:** Nein. Die zwei Jahre des § 48 Abs 6 sind abgelaufen. -/
theorem frage_vbg_frist :
    VbgFwG.Pflichten.geltendmachungRechtzeitig ⟨2025, 3, 1⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel

/-- **Frage:** In Niederösterreich löst ein grob fahrlässig verursachter Brand einen Einsatz aus. Muss die Person die
Einsatzkosten nach § 79 ersetzen?
**Antwort:** Offen. Abs 2 nimmt Brandeinsätze aus, Abs 4 verpflichtet bei grober Fahrlässigkeit; wie sich das beim Brand
verhält, sagen Wortlaut und gefundene Rechtsprechung nicht. -/
theorem frage_noe_brand_leichtsinn :
    NOeFwG.Pflichten.ersatzVerschulden ⟨.ja, .nein, true, .ja, .nein, false⟩ ⟨2027, 1, 1⟩ = some .offen := by decide

end AustrianLawLean.Fragen.FeuerwehrVertiefung
