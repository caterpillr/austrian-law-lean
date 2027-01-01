import AustrianLawLean.NOeWWSG.Teilung
import AustrianLawLean.NOeWWSG.Ablosung
import AustrianLawLean.NOeWWSG.Elementarholz
import AustrianLawLean.NOeWWSG.Strafe
import AustrianLawLean.KrntLFG.Teilung
import AustrianLawLean.KrntLFG.Wildbach

/-!
# Fragen: Wald- und Weidenutzungsrechte in Niederösterreich und Kärnten

Beispielfragen an die Module `NOeWWSG/Teilung.lean` (§ 3), `NOeWWSG/Ablosung.lean` (§§ 19, 22, 26), `NOeWWSG/Elementarholz.lean`
(§§ 37, 38), `NOeWWSG/Strafe.lean` (§ 50), `KrntLFG/Teilung.lean` (§§ 1, 2) und `KrntLFG/Wildbach.lean` (§§ 4, 15). Wo der Text
schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeideNoeKrnt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NOeWWSG
open AustrianLawLean.KrntLFG

/-- **Frage:** Ich besitze in Niederösterreich eine Liegenschaft, zu deren Gunsten ein Weiderecht auf einem fremden Grundstück besteht. Sie hat insgesamt 9 000 m². Ich möchte davon 1 500 m² abschreiben, sie sind im Grundbuch nicht als Baufläche ersichtlich gemacht, und das Weiderecht geht nicht mit. Brauche ich die Genehmigung der Agrarbehörde?
    **Antwort:** Nein. Nach § 3 Abs 2 NÖ WWSG braucht es bei der Teilung einer berechtigten Liegenschaft keine Genehmigung, wenn die Fläche im Grundbuch nicht als Baufläche ersichtlich gemacht ist, höchstens 2 000 m² und höchstens ein Fünftel der Gesamtfläche ausmacht und keine Nutzungsrechte mitübertragen werden. Ist eine dieser Voraussetzungen nicht erfüllt, brauchen Sie die Genehmigung. -/
theorem frage_abschreibung_ohne_genehmigung :
    NOeWWSG.Teilung.genehmigung ⟨2027, 1, 2⟩ .ja ⟨false, 1500, 9000, false⟩ = .nein := by
  decide

/-- **Frage:** In Niederösterreich soll mein Weiderecht durch die Abtretung eines Grundstücks abgelöst werden. Der Geldausgleich, den ich bekomme, beträgt mehr als die Hälfte des Werts des Rechts. Muss ich zustimmen?
    **Antwort:** Ja, Ihre Zustimmung ist erforderlich, wenn die Differenz in Geld mehr als die Hälfte des Werts Ihres Rechts ist (§ 22 Abs 4 NÖ WWSG). Für den Geldausgleich gilt außerdem eine Obergrenze von einem Viertel des Werts, sofern die Berechtigten keiner höheren Ausgleichung zustimmen (§ 19 Abs 3 NÖ WWSG). Für eine Differenz von nicht mehr als der Hälfte sagt § 22 dazu nichts. -/
theorem frage_ablosung_zustimmung :
    NOeWWSG.Ablosung.zustimmungHalberWert ⟨2027, 1, 2⟩ 1000 501 = .ja ∧
    NOeWWSG.Ablosung.zustimmungHalberWert ⟨2027, 1, 2⟩ 1000 500 = .offen := by
  decide

/-- **Frage:** In Niederösterreich ist nach einem Sturm am 1. Jänner 2027 das Wohnhaus auf unserem Heimgut beschädigt. Wir haben einen Anspruch auf Holz aus dem Wald. Haben wir für die Meldung des Schadens vier Wochen Zeit, also bis 29. Jänner 2027?
    **Antwort:** Ja, vier Wochen, also bis 29. Jänner 2027 (§ 37 Abs 1 NÖ WWSG). Wer später meldet, ist verspätet; welche Folge das hat, nennt das Gesetz nicht. Betrifft der Schaden andere, abgelegene Gebäude, laufen die vier Wochen ab dem Tag, an dem Sie ihn erfahren. -/
theorem frage_elementarholz_meldung :
    Elementarholz.meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 29⟩ = .ja ∧
    Elementarholz.meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 30⟩ = .nein := by
  decide

/-- **Frage:** Unser Heimgut in Niederösterreich ist im Juni 2026 durch ein Unwetter beschädigt worden. Wir haben noch nicht gemeldet und auch keinen Holzanspruch erhoben. Haben wir dafür bis zum 31. Dezember 2027 Zeit?
    **Antwort:** Ja, bis zum 31. Dezember 2027: den Anspruch auf Elementarholz müssen Sie bis zum Ende des Kalenderjahres erheben, das auf das Ereignisjahr folgt (§ 38 Abs 1 Z 2 NÖ WWSG). Ist das Gebäude vor der Meldung ganz oder teilweise abgetragen oder wiederhergestellt worden, erlischt der Anspruch schon früher (§ 38 Abs 1 Z 1). Fällt das Jahresende auf ein Wochenende, ist ein Erheben in den zwei folgenden Tagen offen. Die Meldung nach § 37 ist nach vier Wochen verspätet; welche Folge das hat, ist offen. -/
theorem frage_elementarholz_jahresende :
    Elementarholz.anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ ⟨2027, 12, 31⟩ = .ja ∧
    Elementarholz.anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, true⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide

/-- **Frage:** Ich habe bei Arbeiten zur Trennung von Wald und Weide in Niederösterreich ein Grenzzeichen versetzt. Kann dafür eine Geldstrafe bis 2 150 Euro verhängt werden?
    **Antwort:** Ja, eine Geldstrafe bis 2 150 Euro durch die Bezirksverwaltungsbehörde (§ 50 Abs 1 NÖ WWSG). Kann die Geldstrafe nicht eingebracht werden, droht Freiheitsstrafe bis zu zwei Wochen. Ist die Tat zugleich eine gerichtlich strafbare Handlung, entscheidet das Gericht. Ob die Verfolgung verjährt ist, ist hier nicht geprüft: das ist offen. -/
theorem frage_strafe_niederoesterreich :
    Strafe.strafrahmen ⟨2027, 1, 2⟩ = some 215000 ∧
    Strafe.uebertretung ⟨.nein, .ja, .nein, .nein⟩ = .ja := by
  decide

/-- **Frage:** Ich möchte in Kärnten ein Waldgrundstück so teilen, dass beide Teile Wald haben: der eine 6 000 m², der andere 4 000 m², beide im Durchschnitt 45 m breit. Darf ich das ohne Ausnahme?
    **Antwort:** Nein. Nach § 1 Abs 1 und 2 K-LFG ist die Teilung verboten, wenn ein Teil mit Wald bei einer Breite von mindestens 40 m weniger als einen Hektar hat. Eine Bewilligung gibt es nur in besonders begründeten Fällen, etwa bei einer Enteignung oder für militärische Anlagen;
    bestimmte Teilungen nach § 15 Liegenschaftsteilungsgesetz sind vom Verbot ausgenommen (§ 2 Abs 4 K-LFG). -/
theorem frage_teilung_kaernten_verboten :
    KrntLFG.Teilung.teilung ⟨2027, 1, 2⟩ true [⟨6000, 45⟩, ⟨4000, 45⟩] = some .verboten := by
  decide

/-- **Frage:** Mein Waldstreifen in Kärnten ist im Durchschnitt 39 m breit und hat 5 000 m². Darf ich ihn abtrennen?
    **Antwort:** Das ist offen. § 1 Abs 2 K-LFG nennt ein Mindestausmaß nur für eine Breite von mindestens 40 m. Man kann das so lesen, dass für schmalere
    Streifen kein Maß gilt, oder so, dass ein schmalerer Streifen das Mindestausmaß gar nicht erreichen kann (dann wäre die
    Teilung verboten). Für das Verbot spricht ein Beschluss des Landesverwaltungsgerichts Kärnten aus dem Jahr 2021, der 40 m und 1 ha
    nebeneinander als erforderlich nennt; entschieden hat er die Frage nicht. -/
theorem frage_teilung_kaernten_schmal :
    KrntLFG.Teilung.teilung ⟨2027, 1, 2⟩ true [⟨5000, 39⟩] = some .offen := by
  decide

/-- **Frage:** Ich habe in Kärnten Holz am Ufer eines Wildbaches gelagert, und das Wasser steigt. Ist das verboten?
    **Antwort:** Offen. Verboten ist es, wenn die Lagerung den Hochwasserabfluss beeinträchtigt und nicht ausgeschlossen ist, dass dadurch Verklausungen entstehen oder Ufer und Brücken beschädigt werden (§ 4 Abs 1 und 2 K-LFG). Holzlagerungen im Zuge einer Bringung sind ausgenommen. Eine Verwaltungsübertretung kann mit bis zu 7 260 Euro bestraft werden (§ 15 K-LFG). -/
theorem frage_lagerung_kaernten :
    Wildbach.verbot ⟨false, .nein, .nein, .ja⟩ = .ja ∧ Wildbach.verbot ⟨true, .nein, .nein, .ja⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.WaldWeideNoeKrnt
