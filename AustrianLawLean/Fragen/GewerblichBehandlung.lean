import AustrianLawLean.GSVG.KvAnstalt
import AustrianLawLean.GSVG.KvBehandlung
import AustrianLawLean.GSVG.KvBehelfe

/-!
# Fragen: Selbständig: Brille, Medikamente, Zähne und Spital

Beispielfragen an die Module zu den §§ 90 bis 99a GSVG. Die Antworten gelten im Modell (siehe Dateikopf der Module;
Lesarten sind dort ausgewiesen), Stand 31.12.2026. Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.GewerblichBehandlung

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG

/-! ## Heilbehelfe und Medikamente -/

/-- **Frage:** Ich bin in Österreich selbständig bei der SVS versichert und brauche 2027 eine neue Brille um 300 Euro. Was
    zahle ich selbst?
    **Antwort:** Mindestens 148,20 Euro. Die übrigen 151,80 Euro übernimmt die SVS nur, soweit ihr Vertragstarif für die
    Brille so hoch ist; was darüber liegt, zahlen Sie auch. Kostet die Brille höchstens 148,20 Euro, zahlen Sie alles. Fragen
    Sie den Optiker vor dem Kauf nach dem Betrag der SVS. Kinder unter 15, Personen mit erhöhter Familienbeihilfe und besonders sozial Schutzbedürftige zahlen diesen
    Anteil nicht. Gleitsichtgläser übernimmt die SVS nicht. -/
theorem frage_gsvg_brille :
    KvBehelfe.brille false 2027 30000 false false = some ⟨15180, 14820⟩ ∧
    KvBehelfe.brille false 2027 14820 false false = some ⟨0, 14820⟩ ∧
    KvBehelfe.brille false 2027 30000 true false = some ⟨30000, 0⟩ ∧
    (KvBehelfe.glaeser true false 2027 30000 false false).map (·.kasse) = some 0 := by decide

/-- **Frage:** Wie hoch ist in Österreich 2027 die Rezeptgebühr, und muss ich sie immer zahlen?
    **Antwort:** 7,90 Euro je Heilmittel. Nein, nicht immer: nicht bei anzeigepflichtigen übertragbaren Krankheiten, nicht
    bei besonderer sozialer Schutzbedürftigkeit nach den Richtlinien und nicht mehr, wenn die Jahresobergrenze erreicht ist. 2027 sind das
    1,875 Prozent Ihres Nettoeinkommens ohne Sonderzahlungen. -/
theorem frage_gsvg_rezeptgebuehr :
    KvBehandlung.zuZahlen 2027 1500 true true {} = some 790 ∧
    KvBehandlung.zuZahlen 2027 1500 true true { uebertragbareKrankheit := true } = some 0 ∧
    KvBehandlung.zuZahlen 2027 1500 true true { schutzbeduerftig := true } = some 0 ∧
    KvBehandlung.zuZahlen 2027 1500 true true { obergrenzeErreicht := true } = some 0 ∧
    KvBehandlung.obergrenzeErreicht 2027 2000000 37500 = some true := by decide

/-! ## Zähne -/

/-- **Frage:** Mein Kind ist bei der SVS mitversichert und hat in Österreich eine erhebliche Kieferfehlstellung. Zahlt die
    SVS die Zahnspange?
    **Antwort:** Ja, als Sachleistung bis zum 18. Geburtstag. Die Hauptbehandlung verlangt nach der Satzung eine
    Fehlstellung nach IOTN Grad 4 oder 5, einen Beginn vor dem 18. Geburtstag und weitere Voraussetzungen. -/
theorem frage_gsvg_spange :
    KvBehelfe.spange ⟨2012, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ ja = ja ∧
    KvBehelfe.spangeHauptbehandlung ⟨2012, 1, 1⟩ ⟨2027, 1, 1⟩ 3 ja = nein ∧
    KvBehelfe.spangeHauptbehandlung ⟨2012, 1, 1⟩ ⟨2027, 1, 1⟩ 4 ja = ja := by decide +kernel

/-- **Frage:** Bekomme ich in Österreich als SVS-Versicherte ein Implantat oder eine Brücke bezahlt?
    **Antwort:** Nur ausnahmsweise. Festsitzenden Zahnersatz gibt es, wenn ein abnehmbarer aus medizinischen Gründen nicht
    möglich ist, etwa bei Lippen-Kiefer-Gaumenspalte oder nach einem Tumor; auch dann zahlen Sie in der Regel einen Kostenanteil. Ohne solchen Grund übernimmt die SVS nichts,
    außer bestimmten Zuschüssen. -/
theorem frage_gsvg_implantat :
    KvBehelfe.festsitzendAlsSachleistung .keiner ja = nein ∧
    KvBehelfe.festsitzendAlsSachleistung .lippenKieferGaumenspalte ja = ja ∧
    KvBehelfe.festsitzendAlsSachleistung .tumor ja = ja := by decide

/-! ## Spital und Rehabilitation -/

/-- **Frage:** Ich bin in Österreich SVS-versichert und war 2027 drei Tage in einem Privatspital ohne Vertrag. Zahlt die
    SVS etwas?
    **Antwort:** Ja, einen Pflegekostenzuschuss, wenn Sie Anspruch auf Spitalspflege als Sachleistung hatten. In einer
    Anstalt ohne Vertrag und ohne Fonds sind es 2027 höchstens 458,73 Euro je Tag, nie mehr als Ihre Kosten. Wird das Spital
    über den Fonds für private Krankenanstalten finanziert, zahlt dieser den Zuschuss, und der Betrag ist ein anderer. -/
theorem frage_gsvg_privatspital :
    KvAnstalt.pflegekostenzuschuss ja nein = ja ∧
    KvAnstalt.zuschussUnvertraglich 2027 3 500000 false = some 137619 ∧
    KvAnstalt.zuschussUnvertraglich 2027 3 100000 false = some 100000 := by decide

/-- **Frage:** Ich bin in Österreich selbständig und fahre 2027 auf Rehabilitation. Was kostet mich das je Tag?
    **Antwort:** Je nach Einkommen 11,57, 19,83 oder 28,11 Euro je Tag, höchstens für 28 Tage im Kalenderjahr. Bis 1.932,95
    Euro Erwerbseinkommen oder Pension im Monat ist es der niedrigste Betrag. Bei besonderer sozialer
    Schutzbedürftigkeit wird die Zuzahlung erlassen oder herabgesetzt. -/
theorem frage_gsvg_rehazuzahlung :
    KvAnstalt.zuzahlungRehaGesamt 2027 193295 0 1 true false = some 1157 ∧
    KvAnstalt.zuzahlungRehaGesamt 2027 193296 0 1 true false = some 1983 ∧
    KvAnstalt.zuzahlungRehaGesamt 2027 300000 0 1 true false = some 2811 ∧
    KvAnstalt.zuzahlungRehaGesamt 2027 300000 0 35 true false = some 78708 := by decide

end AustrianLawLean.Fragen.GewerblichBehandlung
