import AustrianLawLean.BSVG.KvKostenanteil
import AustrianLawLean.BSVG.KvMutterschaft
import AustrianLawLean.BSVG.KvAnspruch

/-!
# Fragen: Krankenversicherung der Bäuerinnen und Bauern (BSVG §§ 74 bis 101a)

Beispielfragen an die Module `BSVG/KvKostenanteil.lean`, `BSVG/KvMutterschaft.lean` und `BSVG/KvAnspruch.lean`, Stand
1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernkrankenversicherung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Was man selbst zahlt -/

/-- **Frage:** Ich bin in Österreich bei der Bauernversicherung und gehe 2027 zum Hausarzt, zweimal im selben Quartal wegen
    derselben Sache. Was zahle ich?
    **Antwort:** Einmal 13,97 Euro. Bei niedergelassenen Ärztinnen und Ärzten zahlt man statt 20 Prozent einen Beitrag je
    Behandlungsfall und Quartal (§ 80 Abs 2 BSVG). Ausnahmen, etwa für Dialyse oder mitversicherte Kinder, gehen vor. -/
theorem frage_behandlungsbeitrag :
    KvKostenanteil.behandlungsbeitragImQuartal 2027 false = some 1397 ∧
    KvKostenanteil.behandlungsbeitragImQuartal 2027 true = some 0 := by decide

/-- **Frage:** Unser mitversichertes Kind braucht in Österreich Zahnersatz. Ist es wie beim Arzt vom Kostenanteil befreit?
    **Antwort:** Das ist offen. Das Gesetz befreit mitversicherte Kinder bei Krankenbehandlung, Zahnbehandlung und
    Krankentransport, nennt den Zahnersatz aber nicht (§ 80 Abs 3 BSVG). Ob eine andere Befreiung greift, ist gesondert zu
    prüfen. -/
theorem frage_zahnersatz_kind :
    KvKostenanteil.befreitNachAbs3 .zahnersatz ⟨nein, nein, nein, nein, ja⟩ = offen ∧
    KvKostenanteil.befreitNachAbs3 .zahnbehandlung ⟨nein, nein, nein, nein, ja⟩ = ja := by decide

/-- **Frage:** Ich brauche in Österreich 2027 Einlagen um 100 Euro (keine Brille). Was zahle ich bei der Bauernversicherung?
    **Antwort:** 49,40 Euro. Man zahlt 10 Prozent, mindestens aber diesen Betrag, außer man ist befreit, etwa bei
    besonderer sozialer Schutzbedürftigkeit. Für mitversicherte Kinder über 15 ist das offen (§ 87 BSVG). -/
theorem frage_einlagen :
    KvKostenanteil.heilbehelf 2027 10000 false false = some ⟨5060, 4940⟩ ∧
    KvKostenanteil.heilbehelf 2027 10000 false true = none := by decide

/-! ## Mutterschaft -/

/-- **Frage:** Ich führe in Österreich den Hof mit, bin selbst dort pflichtversichert und bekomme 2027 ein Kind. Die
    Versicherung stellt mir keine Betriebshilfe. Bekomme ich Wochengeld?
    **Antwort:** Ja, wenn Sie eine geeignete Hilfe ständig einsetzen, also mindestens vier Tage oder 20 Stunden je Woche,
    oder wenn die Lage des Betriebs keine Hilfe zulässt. Es sind 74,63 Euro je Tag (§ 98 BSVG). -/
theorem frage_wochengeld :
    KvMutterschaft.taeglichesWochengeld ja nein ja 4 0 nein = ja ∧
    KvMutterschaft.taeglichesWochengeld ja nein nein 0 0 ja = ja ∧
    KvMutterschaft.taeglichesWochengeld ja nein nein 0 0 nein = nein ∧
    KvMutterschaft.wochengeldTag 2027 = some 7463 := by decide

/-- **Frage:** Mein Kind kommt in Österreich im März 2027. Bekomme ich als Bäuerin den neuen Zuschuss von 550 Euro?
    **Antwort:** Nein. Er gilt erst für Mutterschaftsfälle ab 1. Mai 2027, und der Fall beginnt in der Regel acht Wochen vor
    der Geburt. Ab diesem Tag braucht es unter anderem durchgehende Versicherung in den 40 Wochen davor (§§ 99, 425 BSVG). -/
theorem frage_betriebszuschuss_frueh :
    KvMutterschaft.betriebszuschuss ⟨2027, 1, 15⟩ 2027 ja ja nein = some 0 ∧
    KvMutterschaft.betriebszuschuss ⟨2027, 5, 1⟩ 2027 ja ja nein = some 55000 := by decide +kernel

/-! ## Nach dem Ende der Versicherung -/

/-- **Frage:** Meine Bauernversicherung in Österreich ist zum 31. Dezember 2026 zu Ende gegangen. Drei Wochen später werde
    ich krank und habe keine andere Versicherung. Zahlt sie noch?
    **Antwort:** Ja, wenn Sie vorher pflichtversichert oder als Angehörige mitversichert waren, bei Krankheit oder
    Zahnbehandlung. Die Erkrankung muss innerhalb von sechs Wochen nach dem Ende eintreten; die Leistung läuft höchstens 26
    Wochen (§ 77 Abs 2 BSVG). -/
theorem frage_nach_ende :
    KvAnspruch.erkrankungNachEnde .krankheit ja nein ⟨2026, 12, 31⟩ ⟨2027, 1, 21⟩ ⟨2027, 1, 22⟩ = ja ∧
    KvAnspruch.erkrankungNachEnde .krankheit ja nein ⟨2026, 12, 31⟩ ⟨2027, 2, 12⟩ ⟨2027, 2, 13⟩ = nein := by decide +kernel

end AustrianLawLean.Fragen.Bauernkrankenversicherung
