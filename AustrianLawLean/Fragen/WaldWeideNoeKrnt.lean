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

/-- **Frage:** Sie besitzen in Niederösterreich eine Liegenschaft, zu deren Gunsten ein Weiderecht auf einem fremden Grundstück besteht. Sie hat insgesamt 9 000 m². Sie möchten davon 1 500 m² abschreiben, sie sind im Grundbuch nicht als Baufläche ersichtlich gemacht, und das Weiderecht geht nicht mit. Brauchen Sie die Genehmigung der Agrarbehörde?
    **Antwort:** Nein. Nach § 3 Abs 2 NÖ WWSG braucht es bei der Teilung einer berechtigten Liegenschaft keine Genehmigung, wenn die Fläche im Grundbuch nicht als Baufläche ersichtlich gemacht ist, höchstens 2 000 m² und höchstens ein Fünftel der Gesamtfläche ausmacht und keine Nutzungsrechte mitübertragen werden. Ist eine dieser Voraussetzungen nicht erfüllt, brauchen Sie die Genehmigung. -/
theorem frage_abschreibung_ohne_genehmigung :
    NOeWWSG.Teilung.genehmigung ⟨2027, 1, 2⟩ .ja ⟨false, 1500, 9000, false⟩ = .nein := by
  decide

/-- **Frage:** In Niederösterreich soll Ihr Weiderecht durch die Abtretung eines Grundstücks abgelöst werden. Der Geldausgleich, den Sie bekommen,
    beträgt mehr als die Hälfte des Werts des Rechts. Müssen Sie zustimmen?
    **Antwort:** Nein, Sie müssen nicht. Ohne Ihre Zustimmung ist diese Ablösung aber nicht möglich, wenn die Differenz in Geld mehr als die Hälfte
    des Werts Ihres Rechts ist. Über ein Viertel des Werts geht der Geldausgleich nur mit Zustimmung der Berechtigten. (§§ 19 Abs 3 und 22 Abs 4 NÖ WWSG) -/
theorem frage_ablosung_zustimmung :
    NOeWWSG.Ablosung.zustimmungHalberWert ⟨2027, 1, 2⟩ 1000 501 = .ja ∧
    NOeWWSG.Ablosung.zustimmungHalberWert ⟨2027, 1, 2⟩ 1000 500 = .offen := by
  decide

/-- **Frage:** In Niederösterreich ist nach einem Sturm am 1. Jänner 2027 das Wohnhaus auf Ihrem Heimgut beschädigt. Sie haben nach der
    Regulierungsurkunde einen Anspruch auf Holz aus dem Wald. Haben Sie für die Meldung des Schadens vier Wochen Zeit, also bis 29. Jänner 2027?
    **Antwort:** Ja, melden Sie dem Verpflichteten bis 29. Jänner 2027 und nennen Sie die Holzmenge. Reißen Sie vor der Meldung nichts ab und bauen
    Sie nichts wieder auf, sonst erlischt der Anspruch. Bei abgelegenen anderen Gebäuden laufen die vier Wochen ab Ihrer Kenntnis. (§§ 37 Abs 1 und
    38 Abs 1 NÖ WWSG) -/
theorem frage_elementarholz_meldung :
    Elementarholz.meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 29⟩ = .ja ∧
    Elementarholz.meldungRechtzeitig ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 20⟩, false⟩ ⟨2027, 1, 30⟩ = .nein ∧
    Elementarholz.anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2027, 1, 1⟩, ⟨2027, 1, 1⟩, true⟩ none ⟨2027, 1, 5⟩ = .nein := by
  decide

/-- **Frage:** Ihr Heimgut in Niederösterreich ist im Juni 2026 durch ein Unwetter beschädigt worden. Sie haben noch nicht gemeldet und auch
    keinen Holzanspruch erhoben. Haben Sie dafür bis zum 31. Dezember 2027 Zeit?
    **Antwort:** Das ist offen. Die Meldefrist von vier Wochen ist abgelaufen, und das Gesetz nennt keine Folge dafür. Erheben Sie den Anspruch
    sofort, spätestens bis 31. Dezember 2027, und verändern Sie das Gebäude vorher nicht. (§§ 37 und 38 NÖ WWSG) -/
theorem frage_elementarholz_jahresende :
    Elementarholz.anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, false⟩ none ⟨2027, 12, 31⟩ = .offen ∧
    Elementarholz.anspruchNochMoeglich ⟨2027, 1, 2⟩ ⟨true, ⟨2026, 6, 1⟩, ⟨2026, 6, 1⟩, true⟩ none ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie haben bei Arbeiten zur Trennung von Wald und Weide in Niederösterreich ein Grenzzeichen versetzt. Kann dafür eine Geldstrafe bis
    2 150 Euro verhängt werden?
    **Antwort:** Ja, die Bezirksverwaltungsbehörde kann eine Geldstrafe bis 2 150 Euro verhängen. Ist sie nicht einbringlich, droht Freiheitsstrafe bis zu
    zwei Wochen. Ist die Tat zugleich gerichtlich strafbar, entscheidet das Gericht. (§ 50 Abs 1 NÖ WWSG) -/
theorem frage_strafe_niederoesterreich :
    Strafe.strafrahmen ⟨2027, 1, 2⟩ = some 215000 ∧
    Strafe.uebertretung ⟨.nein, .ja, .nein, .nein⟩ = .ja := by
  decide

/-- **Frage:** Sie möchten in Kärnten ein Waldgrundstück so teilen, dass beide Teile Wald haben: der eine 6 000 m², der andere 4 000 m², beide im
    Durchschnitt 45 m breit. Es geht um keine Straße, Bahn, Wasser- oder Schutzanlage. Dürfen Sie das ohne Ausnahme?
    **Antwort:** Nein. Ein Teil mit Wald hat weniger als einen Hektar bei mindestens 40 m Breite, und das ist verboten. Eine Bewilligung gibt es nur in
    besonders begründeten Fällen, etwa bei einer Enteignung oder für militärische Anlagen. Anderes gilt für Flächen solcher Anlagen, abgeschnittene
    Reste und aufgelassene Straßen oder Gewässerbetten. (§§ 1 und 2 K-LFG, § 15 Liegenschaftsteilungsgesetz) -/
theorem frage_teilung_kaernten_verboten :
    KrntLFG.Teilung.teilung ⟨2027, 1, 2⟩ true [⟨6000, 45⟩, ⟨4000, 45⟩] = some .verboten ∧
    KrntLFG.Teilung.ausnahmeLiegTeilG .nein .verboten = .verboten ∧ KrntLFG.Teilung.ausnahmeLiegTeilG .ja .verboten = .nichtVerboten := by
  decide

/-- **Frage:** Ihr Waldstreifen in Kärnten ist im Durchschnitt 39 m breit und hat 5 000 m². Dürfen Sie ihn abtrennen?
    **Antwort:** Das ist offen. § 1 Abs 2 K-LFG nennt ein Mindestausmaß nur für eine Breite von mindestens 40 m. Man kann das so lesen, dass für schmalere
    Streifen kein Maß gilt, oder so, dass ein schmalerer Streifen das Mindestausmaß gar nicht erreichen kann (dann wäre die
    Teilung verboten). Für das Verbot spricht ein Beschluss des Landesverwaltungsgerichts Kärnten aus dem Jahr 2021, der 40 m und 1 ha
    nebeneinander als erforderlich nennt; entschieden hat er die Frage nicht. -/
theorem frage_teilung_kaernten_schmal :
    KrntLFG.Teilung.teilung ⟨2027, 1, 2⟩ true [⟨5000, 39⟩] = some .offen := by
  decide

/-- **Frage:** Sie haben in Kärnten Holz am Ufer eines Wildbaches gelagert, und das Wasser steigt. Ist das verboten?
    **Antwort:** Das ist offen. Verboten ist es, wenn die Lagerung den Hochwasserabfluss beeinträchtigt und nicht ausgeschlossen ist, dass dadurch Verklausungen entstehen oder Ufer und Brücken beschädigt werden (§ 4 Abs 1 und 2 K-LFG). Holzlagerungen im Zuge einer Bringung sind ausgenommen. Eine Verwaltungsübertretung kann mit bis zu 7 260 Euro bestraft werden (§ 15 K-LFG). -/
theorem frage_lagerung_kaernten :
    Wildbach.verbot ⟨false, .nein, .nein, .ja⟩ = .ja ∧ Wildbach.verbot ⟨true, .nein, .nein, .ja⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.WaldWeideNoeKrnt
