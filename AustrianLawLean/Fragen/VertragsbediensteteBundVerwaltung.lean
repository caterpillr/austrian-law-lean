import AustrianLawLean.VBG.Krankenpflege
import AustrianLawLean.VBG.VerwaltungEinreihung
import AustrianLawLean.VBG.VerwaltungFunktionen
import AustrianLawLean.VBG.VerwaltungBezuege
import AustrianLawLean.VBG.Entlohnung

/-!
# Fragen: Vertragsbedienstete des Bundes (Krankenpflege, Verwaltungsdienst und handwerklicher Dienst)

Beispielfragen an die Module `VBG.Krankenpflege`, `VBG.VerwaltungEinreihung`, `VBG.VerwaltungFunktionen`, `VBG.VerwaltungBezuege` und `VBG.Entlohnung`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundVerwaltung

/-! ## Krankenpflegedienst -/

open AustrianLawLean.VBG.Krankenpflege in
/-- **Frage:** Ich bin in der Krankenpflege beim Bund in Österreich (Entlohnungsschema K, am 31. Dezember 2024 in k 3 oder k 4) und seit mehr als einem Monat krank. Bekomme ich die monatliche Vergütung noch?
**Antwort:** Nein, sie ruht ab dem letzten Tag des ersten Monats, bis Sie wieder im Dienst sind. Urlaubstage und Tage wegen eines Dienstunfalls zählen dabei nicht mit. Das Beispiel rechnet den ersten Tag der Abwesenheit in den Monat ein. -/
theorem frage_vbg_pflege_verguetung_krank :
    ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 4, 10⟩ 0 0 = 11 ∧ ruhensTage ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 0 0 = 0 := by
  decide

open AustrianLawLean.VBG.Krankenpflege AustrianLawLean.BDG.PostKrankenpflege in
/-- **Frage:** Ich fange 2027 neu in der Krankenpflege beim Bund in Österreich an. Komme ich in das Entlohnungsschema K?
**Antwort:** Nein. Die Regeln über das Schema K gelten nur noch für Bedienstete, die schon am 31. Dezember 2024 in den Gruppen k 3 oder k 4 waren. Für die Gesundheits- und Krankenpflege gibt es das Schema gk. -/
theorem frage_vbg_pflege_neu_kein_schema_k : schemaKMoeglich pflegeMuster none = .nein ∧ schemaKMoeglich pflegeMuster (some .k3) = .offen := by
  decide

/-! ## Übergang vom 31. Dezember 2022 -/

open AustrianLawLean.VBG.VerwaltungBezuege in
/-- **Frage:** Ich hatte als Vertragsbedienstete des Bundes in Österreich am 31. Dezember 2022 Anspruch auf eine Funktionszulage und bin weiterhin dauernd mit so einem Arbeitsplatz betraut. Bekomme ich die volle Zulage, auch wenn ich erst in der ersten Entlohnungsstufe bin?
**Antwort:** Ja, seit 1. Jänner 2023 steht Ihnen die Funktionszulage der Regelstufe zu, auch wenn Ihre Entlohnungsstufe dafür sonst noch nicht reicht. -/
theorem frage_vbg_funktionszulage_altanspruch :
    regelstufe .v1_1 1 ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, none⟩ = true ∧ regelstufe .v1_1 1 ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ keinUebergang = false := by
  decide

open AustrianLawLean.VBG.Entlohnung in
/-- **Frage:** Ich bin Vertragsbedienstete beim Bund in Österreich in v1, Entlohnungsstufe 1, und habe die frühere Ausbildungsphase bis Ende 2022 abgeschlossen. Wie viel bekomme ich?
**Antwort:** Bis Sie Stufe 2 erreichen, 3 814,00 Euro brutto im Monat statt 3 635,20 Euro (Vollzeit, Stand 2027). -/
theorem frage_vbg_v1_stufe1_altfall : monatsentgeltMit84c .v1 1 true = some 381400 ∧ monatsentgeltMit84c .v1 1 false = some 363520 := by
  decide

/-! ## Einstufung und Ergänzungszulage -/

open AustrianLawLean.VBG.VerwaltungFunktionen in
/-- **Frage:** Ich bin 52 und seit zwölf Jahren Vertragsbedienstete im Verwaltungsdienst des Bundes in Österreich. Darf der Bund mich ohne meine Zustimmung in eine niedrigere Bewertungsgruppe einstufen?
**Antwort:** Ja, in eine niedrigere Bewertungsgruppe Ihrer Entlohnungsgruppe. Eine niedrigere Entlohnungsgruppe geht nur mit Ihrem Einverständnis. Bei vielen Versetzungen (Dienstbereiche mit regelmäßigem Wechsel) braucht eine andere Bewertungsgruppe ohnehin keine Zustimmung. Für befristete Leitungsfunktionen und Kabinettsplätze gelten eigene Regeln. -/
theorem frage_vbg_niedrigere_bewertungsgruppe :
    einverstaendnisNoetig false true true true true false = .nein ∧ einverstaendnisNoetig true true true true true false = .ja := by
  decide

open AustrianLawLean.VBG.VerwaltungBezuege in
/-- **Frage:** Ich werde als Vertragsbedienstete im Verwaltungsdienst des Bundes in Österreich in eine niedrigere Bewertungsgruppe eingestuft und verdiene weniger. Bekomme ich einen Ausgleich?
**Antwort:** Ja, als Ergänzungszulage für den Unterschied, wenn Sie in derselben Entlohnungsgruppe bleiben und Ihr neues Monatsentgelt niedriger ist. Nicht, wenn Sie in eine andere Entlohnungsgruppe oder in ein anderes Schema wechseln, der neue Arbeitsplatz einer höheren Entlohnungsgruppe angehört oder eine befristete Funktion ausgelaufen ist. Bei Abberufung von bestimmten Leitungs- und Büroplätzen braucht es zudem drei Jahre Verwendungszeiten, und wer die frühere Funktion weiter ausgeübt hat, bekommt sie ebenfalls nicht. Waren mit der alten Funktionszulage oder dem fixen Entgelt alle Überstunden abgegolten und ist das am neuen Platz nicht mehr so, zählt das alte Entgelt nur vermindert (69,11 % der Zulage oder 86,35 % des fixen Entgelts). Die Zulage erlischt unter anderem, sobald Ihr neues Entgelt das alte erreicht. -/
theorem frage_vbg_ergaenzungszulage :
    ergaenzungszulageGebuehrt ezMuster 300000 400000 = true ∧ ergaenzungszulageGebuehrt { ezMuster with anderesSchemaOderEntlohnungsgruppe := true } 300000 400000 = false ∧
    ergaenzungszulageGebuehrt { ezMuster with befristeteFunktionAbgelaufen := true } 300000 400000 = false ∧ ergaenzungszulageHoehe 300000 400000 = 100000 ∧
    ergaenzungszulageErlischt false 400000 400000 false false false false false = true := by
  decide

open AustrianLawLean.VBG.VerwaltungBezuege in
/-- **Frage:** Wie hoch ist 2027 das fixe Monatsentgelt in der Bewertungsgruppe v1/5 beim Bund in Österreich?
**Antwort:** 11 411,80 Euro brutto im Monat in den ersten fünf Jahren, ab dem sechsten Jahr 12 045,30 Euro. Das sind die Beträge in der am 1. Jänner 2027 geltenden Fassung. -/
theorem frage_vbg_fixentgelt_v15 : fixesEntgelt .v1_5 0 false = some 1141180 ∧ fixesEntgelt .v1_5 60 false = some 1204530 := by
  decide

/-! ## Grundausbildung und Kündigung -/

open AustrianLawLean.VBG.VerwaltungEinreihung in
/-- **Frage:** Ich bin Vertragsbedienstete im Verwaltungsdienst des Bundes in Österreich und habe die vorgeschriebene Grundausbildung noch nicht abgeschlossen. Muss ich die Vertretung meiner Kollegin übernehmen?
**Antwort:** In der Regel nicht, außer zwingende Gründe verlangen es. Das gilt nicht für Ersatzkräfte, für ausgeschriebene Leitungsfunktionen und für Kabinettsverwendungen. Wechselnde Probeeinsätze gelten nicht als Vertretung. -/
theorem frage_vbg_vertretung_ohne_grundausbildung :
    vertretungstaetigkeit true false false false false false .nein = .nein ∧ vertretungstaetigkeit true false true false false false .nein = .offen ∧
    vertretungstaetigkeit true false false false false true .nein = .offen := by
  decide

open AustrianLawLean.VBG.VerwaltungFunktionen in
/-- **Frage:** Der Bund in Österreich will mir als Vertragsbedienstete im Verwaltungsdienst wegen Wegfalls meines Arbeitsplatzes kündigen und bietet mir am 1. März 2027 schriftlich einen anderen an. Wie lange habe ich Zeit?
**Antwort:** Zwei Wochen ab der nachweislichen Zustellung; bei Zustellung am 1. März 2027 also bis 15. März. Nehmen Sie bis dahin nachweislich an, ist die Kündigung unzulässig. Am 16. März ist es zu spät. -/
theorem frage_vbg_angebot_frist :
    kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) ⟨2027, 3, 20⟩ = .unzulaessig ∧
    kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) ⟨2027, 3, 20⟩ = .inAussichtGenommen := by
  decide +kernel

end AustrianLawLean.Fragen.VertragsbediensteteBundVerwaltung
