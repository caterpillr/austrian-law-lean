import AustrianLawLean.FinStrG.GerichtErmittlung
import AustrianLawLean.FinStrG.GerichtSicherung
import AustrianLawLean.FinStrG.GerichtUrteil
import AustrianLawLean.FinStrG.GerichtZustaendigkeit

/-!
# Fragen: Finanzstrafverfahren vor Staatsanwaltschaft und Gericht

Beispielfragen zu §§ 195 bis 219 FinStrG. Die Antworten gelten im Modell (siehe Kopf der Module in `FinStrG/`) und nur für Verfahren der Staatsanwaltschaften und Gerichte, nicht für die der Finanzstrafbehörden. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.FinanzstrafrechtGericht

open AustrianLawLean.Grundlagen (Datum)
open FinStrG

/-- **Frage:** Gegen mich läuft ein Strafverfahren wegen Steuerhinterziehung. Ich bin im März 2026 umgezogen; die Finanzstrafbehörde ermittelte schon seit Februar für das Strafverfahren. Welche Staatsanwaltschaft und welches Gericht sind zuständig?
    **Antwort:** In Finanzstrafsachen kommt es zuerst auf Ihren Hauptwohnsitz an, nicht auf den Tatort (§§ 197 und 198 Finanzstrafgesetz). Für das Gericht zählt der Wohnsitz bei Beginn des Strafverfahrens. Es beginnt, sobald die Finanzstrafbehörde anstelle der Polizei oder die Staatsanwaltschaft einem Verdacht nachgeht: hier im Februar, also ist das Landesgericht am alten Wohnort zuständig. Eine bloße Steuerprüfung durch das Finanzamt zählt noch nicht; gab es im Februar nur sie, kann das Gericht am neuen Wohnort zuständig sein. Für die Staatsanwaltschaft nennt das Gesetz keinen Stichtag; nach den Erläuterungen
    zählt der Tag, an dem sie zum ersten Mal mit der Sache befasst war. War das erst nach dem Umzug, ist es die am neuen Wohnort. Halten Sie das Gericht für unzuständig, können Sie das mit einem Einspruch gegen die Anklageschrift geltend machen, binnen 14 Tagen ab der Zustellung; ist die Anklage einmal rechtswirksam, ist es dafür zu spät. -/
theorem frage_umzug_im_finanzstrafverfahren :
    let o := GerichtZustaendigkeit.musterOrte
    GerichtZustaendigkeit.gericht o ⟨2026, 2, 2⟩ 2 = .eindeutig 1 .wohnsitz ∧ GerichtZustaendigkeit.staatsanwaltschaft o ⟨2026, 4, 15⟩ none = .zustaendig (.eindeutig 2 .wohnsitz) ∧ GerichtZustaendigkeit.staatsanwaltschaft o ⟨2026, 3, 9⟩ none = .zustaendig (.eindeutig 1 .wohnsitz) := by
  decide

/-- **Frage:** Kann mich mein Steuerberater vor dem Strafgericht verteidigen?
    **Antwort:** Nein, aber er kann Ihren Verteidiger unterstützen (§ 199 Finanzstrafgesetz). Er darf Sie beraten, neben dem Verteidiger an der Verhandlung teilnehmen und dort Fragen an Zeugen und Sachverständige stellen. Anträge stellen, Erklärungen für Sie abgeben oder Rechtsmittel ausführen darf er nicht; das macht der Verteidiger. Ob er selbst in den Akt sehen darf und ob
    Sie ihn auch ohne Verteidiger beiziehen können, ist unklar. In der Hauptverhandlung vor dem Schöffengericht müssen Sie ohnehin einen Verteidiger haben. Können Sie ihn nicht bezahlen, beantragen Sie Verfahrenshilfe (§ 61 Strafprozessordnung). -/
theorem frage_steuerberater_vor_gericht :
    let t : Datum := ⟨2026, 12, 24⟩
    let d := GerichtZustaendigkeit.steuerberaterDarf
    GerichtZustaendigkeit.beiziehbar t .steuerberater true = some .ja ∧ GerichtZustaendigkeit.beiziehbar t .steuerberater false = some .offen ∧ d .fragenStellen = .ja ∧ d .antragOderErklaerung = .nein ∧ d .rechtsmittelAusfuehren = .nein ∧ d .akteneinsicht = .offen := by
  decide

/-- **Frage:** Die Finanzstrafbehörde ermittelt gegen mich im Auftrag der Staatsanwaltschaft. Ihr erster Bericht an die Staatsanwaltschaft ist vom 24. Juni 2026. Kann ich verlangen, dass das Verfahren eingestellt wird?
    **Antwort:** Ja, mit einem Antrag, den Sie bei der Staatsanwaltschaft einbringen (§ 108 Strafprozessordnung). Stellt sie nicht selbst ein, entscheidet das Gericht. Meinen Sie, dass der Verdacht für eine weitere Verfolgung zu schwach ist, geht das in Finanzstrafsachen frühestens sechs Monate nach dem ersten Bericht der Behörde (§ 201 Finanzstrafgesetz), hier sicher ab 25. Dezember 2026; ob schon der 24. Dezember reicht, ist unklar.
    Meinen Sie, dass die Tat gar nicht gerichtlich strafbar ist, müssen Sie nicht warten. Das Datum des Berichts finden Sie im Akt, in den Sie Einsicht nehmen können. -/
theorem frage_einstellung_bei_staatsanwaltschaft :
    let b : Option Datum := some ⟨2026, 6, 24⟩
    let f := GerichtErmittlung.antragNichtGesperrt
    f .z2 b ⟨2026, 12, 23⟩ = some .nein ∧ f .z2 b ⟨2026, 12, 24⟩ = some .offen ∧ f .z2 b ⟨2026, 12, 25⟩ = some .ja ∧ f .z1 b ⟨2026, 7, 1⟩ = some .ja := by
  decide

/-- **Frage:** Kann ich ein gerichtliches Finanzstrafverfahren mit einer Zahlung an die Staatsanwaltschaft ohne Verurteilung beenden?
    **Antwort:** Nein. Die Diversion, also Geldbetrag, gemeinnützige Leistungen, Probezeit oder Tatausgleich, ist in Finanzstrafsachen ausgeschlossen (§ 203 Finanzstrafgesetz). Eine Ausnahme gibt es bei Jugendstraftaten: Dort sind alle diese Formen außer dem Tatausgleich möglich (§ 24). Eine Selbstanzeige (§ 29) hilft für
    diese Tat nicht mehr, wenn deswegen schon gegen Sie ermittelt wird. Sind die Vorwürfe unbegründet, können Sie die Einstellung beantragen (§ 108 Strafprozessordnung). -/
theorem frage_diversion_finanzstrafsache :
    let d := GerichtErmittlung.diversionOffen ⟨2026, 12, 24⟩
    d false .geldbetrag = some .nein ∧ d false .gemeinnuetzigeLeistungen = some .nein ∧ d false .probezeit = some .nein ∧ d false .tatausgleich = some .nein ∧ d true .geldbetrag = some .ja ∧ d true .tatausgleich = some .nein := by
  decide

/-- **Frage:** Die Staatsanwaltschaft hat mein Verfahren eingestellt, weil das Gericht nicht zuständig ist. Ist die Sache damit erledigt?
    **Antwort:** Nein. Die Staatsanwaltschaft verständigt die Finanzstrafbehörde (§ 202 Finanzstrafgesetz), und diese führt ihr eigenes Verfahren gegen Sie weiter (§ 54). Sie kann eine Geldstrafe verhängen. Dass vielleicht auch der Verdacht zu schwach war, prüft die Staatsanwaltschaft in diesem Fall nicht; das können Sie im Verfahren der Behörde einwenden. Wird dagegen aus einem
    anderen Grund eingestellt, sagt das Finanzstrafgesetz nicht ausdrücklich, was für die Behörde gilt. Lesen Sie daher in der Verständigung nach, welcher Grund genannt ist. -/
theorem frage_einstellung_unzustaendig :
    let t : Datum := ⟨2026, 12, 24⟩
    GerichtErmittlung.einstellung t .spruchsenatWertbetrag true = some .wegenUnzustaendigkeit ∧ Verfahrensgrundsaetze.folgeFuerBehoerde .einstellung202 = .fortzusetzen ∧ Verfahrensgrundsaetze.folgeFuerBehoerde .andereEinstellungStaatsanwaltschaft = .offen := by
  decide

/-- **Frage:** Die Staatsanwaltschaft hat mein Auto beschlagnahmen lassen, weil damit geschmuggelt worden sein soll und es für verfallen erklärt werden könnte. Bekomme ich es zurück, wenn ich seinen Wert bezahle?
    **Antwort:** Grundsätzlich ja. Erlegen Sie einen Geldbetrag in der Höhe des Wertes, muss die Staatsanwaltschaft das Auto freigeben (§ 206 Finanzstrafgesetz). Das gilt nicht, solange es als Beweismittel gebraucht wird, wenn eine gesetzwidrige Verwendung zu befürchten ist, wenn der Verkehr mit solchen Sachen gesetzlich beschränkt ist oder wenn es auch in einem anderen Verfahren
    beschlagnahmt ist oder nach dem Akt eine solche Beschlagnahme droht. Auch andere gewichtige Gründe können dagegen sprechen. Das Geld tritt an die Stelle des Autos: Kommt es zum Verfall, verlieren Sie das Geld. Verweigert die Staatsanwaltschaft im Ermittlungsverfahren die Freigabe, können Sie binnen sechs Wochen
    bei ihr Einspruch wegen Rechtsverletzung erheben, über den das Gericht entscheidet (§ 106 Strafprozessordnung). Ist schon Anklage erhoben, wenden Sie sich an das Gericht; gegen seinen Beschluss können Sie binnen 14 Tagen Beschwerde erheben (§§ 87 und 88). -/
theorem frage_auto_freigeben :
    let l := Beschlagnahme.musterFreigabe
    let f := GerichtSicherung.freizugeben
    f l .nein = .ja ∧ f { l with alsBeweisBenoetigt := true } .nein = .nein ∧ f { l with gesetzwidrigeVerwendung := .ja } .nein = .nein ∧ f { l with verkehrsbeschraenkt := true } .nein = .nein ∧ f { l with andereBeschlagnahme := true } .nein = .nein ∧ f l .ja = .nein ∧ GerichtSicherung.verfallErfasst .gegenGeldFreigegeben = .erlegterBetrag := by
  decide

/-- **Frage:** Das Gericht hat mein Konto beschlagnahmt, um die Geldstrafe zu sichern, die ich vielleicht bekomme. Ich bin noch nicht verurteilt. Darf es das, und wie werde ich das los?
    **Antwort:** Ja, wenn gegen Sie ein Verdacht besteht und die Beschlagnahme zur Sicherung der voraussichtlichen Geldstrafe nötig ist (§ 207a Finanzstrafgesetz, § 115 Strafprozessordnung). Im Beschluss steht ein Geldbetrag. Erlegen Sie ihn, darf die Beschlagnahme nicht weiter vollzogen werden. Aufgehoben wird sie aber erst, wenn Sie das beantragen; stellen Sie den Antrag daher gleich mit. Weniger als der ganze Betrag bewirkt nichts. Gegen den Beschluss können Sie
    binnen 14 Tagen beim Gericht Beschwerde an das Oberlandesgericht erheben, auch wegen der Höhe des Betrags (§§ 87 und 88 Strafprozessordnung). -/
theorem frage_konto_gesperrt :
    GerichtSicherung.sicherungZulaessig ⟨2026, 12, 24⟩ .beschlagnahme .geldstrafe .ja = some .ja ∧ GerichtSicherung.sicherungZulaessig ⟨2026, 12, 24⟩ .beschlagnahme .geldstrafe .nein = some .nein ∧ GerichtSicherung.nachErlag 5000000 5000000 false = .gehemmt ∧
    GerichtSicherung.nachErlag 5000000 5000000 true = .aufzuheben ∧ GerichtSicherung.nachErlag 5000000 4999999 true = .wirksam := by
  decide

/-- **Frage:** In meinem Finanzstrafprozess sollen Journalisten zuhören. Kann ich verlangen, dass die Öffentlichkeit ausgeschlossen wird?
    **Antwort:** Beantragen können Sie es, aber Ihr Wunsch allein reicht seit 1. September 2025 nicht mehr (§ 213 Finanzstrafgesetz). Das Gericht muss die Öffentlichkeit ausschließen, wenn und solange zur Aufklärung Umstände erörtert werden müssen, die unter das Abgabengeheimnis fallen, etwa Ihre Einkünfte oder die eines Zeugen. Sagen Sie im Antrag, um welche Umstände es geht.
    Aus den allgemeinen Gründen der Strafprozessordnung, etwa zum Schutz des Privatlebens, darf es sie ausschließen, muss es aber nicht (§ 229). Bei der Verkündung der Urteilsgründe wird die Öffentlichkeit nur ausgeschlossen, soweit solche Umstände vorkommen; das Urteil selbst wird öffentlich verkündet. -/
theorem frage_oeffentlichkeit_finanzstrafprozess :
    let a := GerichtUrteil.oeffentlichkeit
    a ⟨2026, 12, 24⟩ .nein .nein true = some .oeffentlich ∧ a ⟨2025, 8, 31⟩ .nein .nein true = some .auszuschliessen ∧ a ⟨2026, 12, 24⟩ .nein .ja false = some .auszuschliessen ∧ a ⟨2026, 12, 24⟩ .ja .nein false = some .darfAusgeschlossenWerden ∧ GerichtUrteil.gruendeNichtOeffentlich true .nein = .nein := by
  decide

/-- **Frage:** Das Gericht hat mich „wegen Unzuständigkeit“ freigesprochen, weil weniger als 150 000 Euro hinterzogen wurden. Kann ich trotzdem noch bestraft werden?
    **Antwort:** Ja, aber von der Finanzstrafbehörde. Dieser Freispruch sagt nur, dass nicht das Gericht zuständig ist (§ 214 Finanzstrafgesetz); die Behörde setzt ihr Verfahren fort (§ 54). An die Meinung des Gerichts, dass Sie ein Finanzvergehen begangen haben, ist sie nicht gebunden; Sie können sich dort weiter verteidigen. Das Gericht selbst kann die Sache nur nach
    einer Wiederaufnahme noch einmal aufgreifen. Steht schon fest, dass auch die Behörde nichts mehr ahnden kann, etwa wegen Verjährung, ist nach der Rechtsprechung stattdessen endgültig
    freizusprechen (§ 259 Strafprozessordnung), obwohl der Wortlaut des § 214 Abs. 2 auch dann den Freispruch wegen Unzuständigkeit vorsieht. Halten Sie Ihren Freispruch deshalb für falsch, können Sie ihn mit Nichtigkeitsbeschwerde bekämpfen, die Sie binnen drei Tagen ab der Verkündung anmelden müssen. War Ihre Tat zugleich eine andere Straftat, etwa eine Urkundenfälschung, kann das Gericht Sie dafür verurteilen. -/
theorem frage_freispruch_unzustaendigkeit :
    GerichtUrteil.urteil ⟨false, true, .ja, false⟩ = .freispruchWegenUnzustaendigkeit ∧ GerichtUrteil.danachBehoerde .freispruchWegenUnzustaendigkeit true = .fortzusetzen ∧ GerichtUrteil.wiederaufnahmeNoetig .freispruch = true ∧ GerichtUrteil.urteil ⟨false, true, .nein, false⟩ = .freispruch ∧ GerichtUrteil.urteil ⟨false, true, .ja, true⟩ = .freispruchWegenUnzustaendigkeit ∧ GerichtUrteil.nebenVerurteilung true true = true := by
  decide

end AustrianLawLean.Fragen.FinanzstrafrechtGericht
