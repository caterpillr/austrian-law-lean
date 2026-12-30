import AustrianLawLean.SbgEinfG.Ablosung
import AustrianLawLean.StmkEinfG.Ablosung
import AustrianLawLean.Einforstung.Gemeinsam

/-!
# Fragen: Wald- und Weidenutzungsrechte in Salzburg und der Steiermark

Beispielfragen zu den Modulen `SbgEinfG/Ablosung.lean` (Salzburger Einforstungsrechtegesetz) und `StmkEinfG/Ablosung.lean`
(Steiermärkisches Einforstungs-Landesgesetz 1983). Die Antworten gelten nur für die modellierten Sätze (siehe Dateikopf der Module)
und für die Fassungen ab den dort genannten Tagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WaldWeideSbgStmk

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SbgEinfG.Ablosung (gegenleistungCent gegenleistungKapital vorausbezugEntgegenhaltbar zustimmungVerpflichteterSbg abloesungInGeldSbg)
open AustrianLawLean.StmkEinfG.Ablosung (preisAntragStmk gegenleistungKapitalStmk dachholzVorausbezug)

/-! ## Salzburg -/

/-- **Frage:** Sie sind neuer Eigentümer eines Gutes in Salzburg, das mit einem Holzbezugsrecht belastet ist. Ihr Vorbesitzer hat
einen Vorausbezug für 15 Jahre vereinbart, der der Agrarbehörde nicht angezeigt wurde. Müssen Sie ihn gegen sich gelten lassen?
    **Antwort:** Nein. Nach § 40 Abs 1 des Salzburger Einforstungsrechtegesetzes kann ein Vorausbezug einem neuen Eigentümer nur
    entgegengehalten werden, wenn er für höchstens zehn Jahre geleistet oder angezeigt wurde. Hier sind es 15 Jahre ohne Anzeige. -/
theorem frage_sbg_vorausbezug_nein :
    vorausbezugEntgegenhaltbar ⟨2020, 1, 1⟩ 180 .nein = some .nein := by decide

/-- **Frage:** Ist in einer Urkunde in Salzburg eine Gegenleistung von 10 Kreuzern im Jahr festgelegt, und ergibt das bei vier Prozent
ein Kapital von 2 250 Cent?
    **Antwort:** Ja. Nach § 10 Satz 1 des Salzburger Einforstungsrechtegesetzes gilt ein Kreuzer als 9 Cent, also sind es 90 Cent im Jahr.
    Der Jahresbetrag wird nach § 10 Satz 3 mit dem geltenden Zinsfuß kapitalisiert: bei vier Prozent sind es 2 250 Cent. -/
theorem frage_sbg_gegenleistung :
    gegenleistungCent ⟨2024, 1, 1⟩ 10 = some 90 ∧ gegenleistungKapital ⟨2024, 1, 1⟩ 10 40 = some 2250 := by
  constructor <;> decide

/-- **Frage:** Muss der Verpflichtete zustimmen, wenn er Grundflächen im Wert von 300 000 Euro für die Ablösung abtreten will und die
abzulösenden Rechte 100 000 Euro wert sind?
    **Antwort:** Ja. Nach § 28 Abs 3 Satz 2 des Salzburger Einforstungsrechtegesetzes ist die Zustimmung des Verpflichteten
    erforderlich, wenn der Wert der abzutretenden Grundflächen das Zweifache des Wertes der Nutzungsrechte übersteigt; hier ist es das
    Dreifache. Die Zustimmung des Berechtigten richtet sich nach der Differenz in Geld (§ 28 Abs 3 Satz 1). -/
theorem frage_sbg_zustimmung :
    zustimmungVerpflichteterSbg ⟨2024, 1, 1⟩ 30000000 10000000 =
      some AustrianLawLean.Einforstung.Zustimmung.erforderlich := by decide

/-- **Frage:** Sie sind Berechtigter in Salzburg. Das belastete Grundstück ist nicht dauernd außerstande, Ihre Bezüge zu decken; Ihre Rechte
sind für Ihr Gut nicht dauernd entbehrlich; ein dauernder Ersatz gibt es nicht. Können Sie die Ablösung in Geld verlangen?
    **Antwort:** Nein. Nach § 32 Abs 1 des Salzburger Einforstungsrechtegesetzes ist die Ablösung in Geld nur dann zulässig, wenn einer der
    drei Gründe vorliegt. Liegt keiner vor, ist sie nicht zulässig. Parteienübereinkommen über die Ablösung brauchen zudem die Genehmigung
    der Agrarbehörde (§ 53 Abs 1). -/
theorem frage_sbg_ablosung :
    abloesungInGeldSbg ⟨2010, 1, 1⟩ .nein .nein .nein = some .nein := by decide

/-! ## Steiermark -/

/-- **Frage:** Sie sind Berechtigter in der Steiermark. Der Preis Ihres Holzbezugs wurde vor vier Jahren festgesetzt, die Wertänderung seither
beträgt 10 Prozent. Dürfen Sie einen Antrag auf Änderung stellen?
    **Antwort:** Nein. Nach § 16 Satz 3 des Steiermärkischen Einforstungs-Landesgesetzes 1983 kann ein solcher Antrag, wenn die
    Wertänderung nicht mehr als 15 Prozent beträgt, nur nach zehn Jahren gestellt werden. Hier sind es vier Jahre. -/
theorem frage_stmk_preis :
    preisAntragStmk ⟨2024, 1, 1⟩ 100 48 = some .nein := by decide

/-- **Frage:** In der Steiermark sind in den Urkunden fünf Kreuzer im Jahr als Gegenleistung festgelegt. Ergibt das bei vier Prozent ein
Kapital von 250 Cent?
    **Antwort:** Ja. Nach § 22 Abs 2 des Steiermärkischen Einforstungs-Landesgesetzes 1983 gilt ein Kreuzer als zwei Cent, also zehn Cent im
    Jahr. Bei vier Prozent ergibt das nach § 37 mit dem Zinsfuß 250 Cent. Offen bleibt, ob die Geldentwertung seit 1914 (§ 37) darin
    schon enthalten ist: der Text sagt dazu nichts Ausdrückliches. -/
theorem frage_stmk_gegenleistung :
    gegenleistungKapitalStmk ⟨2024, 1, 1⟩ 5 40 = some 250 := by decide

/-- **Frage:** Ihr Haus in der Steiermark hat ein feuersicheres Dach. Sie möchten 25 Jahre Dachholz im Voraus. Ist das möglich?
    **Antwort:** Nein, nicht nach § 11 Abs 1 Satz 1 des Steiermärkischen Einforstungs-Landesgesetzes 1983: die Agrarbehörde kann einen
    Vorausbezug an Dachholz nur bis zu 20 Jahren bewilligen. Ein Vorausbezug nach der Urkunde (§ 11 Abs 2) ist davon zu unterscheiden. -/
theorem frage_stmk_dachholz :
    dachholzVorausbezug ⟨2024, 1, 1⟩ .ja 300 = some .nein := by decide

end AustrianLawLean.Fragen.WaldWeideSbgStmk
