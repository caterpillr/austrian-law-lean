import AustrianLawLean.BUHG.Anwendung
import AustrianLawLean.BStFG.Schwellen

/-!
# Fragen: Umwelthaftung und Stiftungen des Bundes

Beispielfragen an die Module `BUHG/Anwendung.lean` (bundesgesetzliches Umwelthaftungsrecht: Übergang, Kosten, Strafen)
und `BStFG/Schwellen.lean` (Bundes-Stiftungs- und Fondsgesetz 2015: Vermögensgrenzen, Prüfer, Jahresabschluss).
Wo der Text schweigt oder eine Verschiebung offen ist, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StiftungUmwelthaftung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BUHG
open AustrianLawLean.BStFG

/-- **Frage:** Ihr Betrieb in Österreich hat am 1. März 2001 einmalig Schadstoffe in den Boden gelangen lassen. Der Schaden wurde erst heute festgestellt. Muss der Betrieb nach dem Bundes-Umwelthaftungsgesetz die Sanierung zahlen?
    **Antwort:** Nein. Das Gesetz gilt nicht für Emissionen vor seinem Inkrafttreten am 20. Juni 2009 (§ 18 Z 1 des Bundes-Umwelthaftungsgesetzes). Andere Gesetze können trotzdem gelten. -/
theorem frage_umwelt_vor_inkraft :
    uebergangAnwendbar ⟨2001, 3, 1⟩ ⟨2026, 12, 29⟩ false offen = nein := by
  decide

/-- **Frage:** Eine abgeschlossene Emission in Österreich am 1. März 2010 hat einen Schaden verursacht. Der Schaden wird am 2. März 2040 festgestellt. Ist das Umwelthaftungsgesetz noch anzuwenden?
    **Antwort:** Nein. Seit der Emission sind mehr als 30 Jahre vergangen (§ 18 Z 3 des Bundes-Umwelthaftungsgesetzes). Am Jahrestag selbst, dem 1. März 2040, ist diese Grenze noch nicht überschritten. -/
theorem frage_umwelt_dreissig_jahre :
    uebergangAnwendbar ⟨2010, 3, 1⟩ ⟨2040, 3, 2⟩ false offen = nein := by
  decide

/-- **Frage:** Ein Dritter hat in Österreich das Grundwasser verunreinigt, obwohl Sie geeignete Sicherheitsvorkehrungen getroffen haben. Müssen Sie als Betreiber die Sanierungskosten trotzdem tragen?
    **Antwort:** Das ist offen. Sie müssen nicht zahlen, wenn Sie auch nachweisen, dass ohne die Voraussetzungen des Gesetzes keine wasserrechtliche Gewässerverunreinigung vorliegt (§ 8 Abs 3 Z 1 des Bundes-Umwelthaftungsgesetzes). Ob dieser zweite Nachweis gelingt, lässt sich aus der Frage allein nicht sagen. -/
theorem frage_umwelt_kosten_dritter :
    kostenbefreit ja ja offen nein nein = offen := by
  decide

/-- **Frage:** Wie hoch kann die Strafe sein, wenn ein Betrieb in Österreich die Behörde nicht rechtzeitig über einen Umweltschaden verständigt?
    **Antwort:** Bis zu 3 500 Euro (§ 14 Abs 1 Z 1 des Bundes-Umwelthaftungsgesetzes). Ist die Tat zugleich gerichtlich strafbar, wird sie nach diesem Gesetz nicht bestraft (§ 14 Abs 4). -/
theorem frage_umwelt_strafe_verstaendigung :
    hoechststrafeCent Tatbestand.verstaendigung = 350000 := rfl

/-- **Frage:** Sie wollen eine Stiftung mit 45 000 Euro Vermögen in Österreich gründen. Ist das nach dem Bundes-Stiftungs- und Fondsgesetz 2015 zulässig?
    **Antwort:** Nein. Das Vermögen muss mindestens 50 000 Euro betragen und sofort zur Verfügung stehen (§ 8 Abs 1 Z 3 des Bundes-Stiftungs- und Fondsgesetzes 2015). Für einen Fonds gilt dieselbe Grenze. -/
theorem frage_stiftung_gruendung :
    errichtungsvermoegen true 4500000 ja ja = nein := by
  decide

/-- **Frage:** Ihre österreichische Stiftung des Bundes hatte 2026 und 2027 jeweils gewöhnliche Ausgaben von 1,2 Millionen Euro. Braucht sie einen Stiftungsprüfer?
    **Antwort:** Ja. Stiftungen, deren gewöhnliche Ausgaben in zwei aufeinanderfolgenden Jahren jeweils über 1 Million Euro liegen, müssen mindestens einen Prüfer haben (§ 19 Abs 2 des Bundes-Stiftungs- und Fondsgesetzes 2015). -/
theorem frage_stiftung_pruefer :
    pruefpflicht ja 120000000 120000000 = ja := by
  decide

/-- **Frage:** Ihre österreichische Stiftung des Bundes hatte 2026 gewöhnliche Ausgaben von 1,2 Millionen Euro und 2027 nur 900 000 Euro. Muss sie einen Jahresabschluss statt der Einnahmen-Ausgaben-Rechnung machen?
    **Antwort:** Das ist offen. Die beiden Jahre allein begründen keine Pflicht, weil das zweite Jahr nicht über 1 Million Euro liegt. Ob eine Pflicht aus früheren Jahren noch besteht, sagt die Frage nicht; ein einzelnes späteres Jahr über 1 Million Euro löst sie nicht aus (§ 20 Abs 6 des Bundes-Stiftungs- und Fondsgesetzes 2015). -/
theorem frage_stiftung_jahresabschluss :
    jahresabschlussPflicht ja 120000000 90000000 = offen := by
  decide

end AustrianLawLean.Fragen.StiftungUmwelthaftung
