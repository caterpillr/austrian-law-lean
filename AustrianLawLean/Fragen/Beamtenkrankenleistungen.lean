import AustrianLawLean.BKUVG.KvBehandlung
import AustrianLawLean.BKUVG.KvBehelfe
import AustrianLawLean.BKUVG.KvAnstalt

/-!
# Fragen: Krankenversicherung der Beamten (BVAEB): was Sie selbst zahlen

Beispielfragen an die Module zu den Leistungen der Krankenversicherung nach dem B-KUVG. Die Antworten gelten im Modell (siehe Dateikopf der Module), Stand 1. Jänner 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Beamtenkrankenleistungen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Arztbesuch -/

open BKUVG.KvBehandlung in
/-- **Frage:** Ihr Arztbesuch kostet die österreichische Beamtenkasse 2027 nach Vertrag 50 Euro. Zahlen Sie 5 Euro Behandlungsbeitrag?
    **Antwort:** Nein, 10 Euro. Seit Juni 2026 verlangt die Satzung der Kasse 20 Prozent statt 10 Prozent. Ausgenommen sind etwa Waisen und meldepflichtige ansteckende Krankheiten. -/
theorem frage_behandlungsbeitrag_beamte :
    satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 true false false false = some 1000 ∧
    satzungBehandlungsbeitrag ⟨2026, 5, 31⟩ 5000 true false false false = some 500 ∧
    satzungBehandlungsbeitrag ⟨2027, 1, 7⟩ 5000 true false true false = some 0 := by decide

/-! ## Medikamente und Heilbehelfe -/

open BKUVG.KvBehandlung in
/-- **Frage:** Sie sind bei der österreichischen Beamtenkasse versichert. Zahlen Sie 2027 für ein Medikament auf Rezept 7,90 Euro?
    **Antwort:** Ja, für jedes verordnete Medikament 7,90 Euro. Ist es billiger, zahlen Sie nur seinen Preis. Keine Gebühr gibt es bei einer meldepflichtigen ansteckenden Krankheit, wenn die Kasse Sie als besonders bedürftig befreit, und sobald die Obergrenze für das Jahr erreicht ist. -/
theorem frage_rezeptgebuehr_beamte :
    rezeptgebuehrZuZahlen 2027 2000 true true {} = some 790 ∧
    rezeptgebuehrZuZahlen 2027 500 true true {} = some 0 ∧
    rezeptgebuehrZuZahlen 2027 2000 true true { uebertragbareKrankheit := true } = some 0 ∧
    rezeptgebuehrZuZahlen 2027 2000 true true { schutzbeduerftig := true } = some 0 ∧
    rezeptgebuehrZuZahlen 2027 2000 true true { obergrenzeErreicht := true } = some 0 := by decide

open BKUVG.KvBehelfe in
/-- **Frage:** Ein Heilbehelf kostet 2027 in Österreich 100 Euro. Übernimmt die Beamtenkasse alles?
    **Antwort:** Nein, Sie zahlen mindestens 49,40 Euro selbst. Kinder unter 15, Personen mit Anspruch auf erhöhte Familienbeihilfe und besonders Bedürftige zahlen diesen Anteil nicht. -/
theorem frage_heilbehelf_beamte :
    (aufteilung .behelf 2027 10000 false false false false 100000).map (·.versicherte) = some 4940 ∧
    (aufteilung .behelf 2027 10000 true false false false 100000).map (·.versicherte) = some 0 := by decide

/-! ## Fahrten und Pflege zu Hause -/

open BKUVG.KvAnstalt in
/-- **Frage:** Ihr Arzt ist 15 Kilometer entfernt. Bekommen Sie 2027 von der österreichischen Beamtenkasse Fahrtkosten?
    **Antwort:** Nein. Nach der Satzung ersetzt die Kasse Fahrten erst über 20 Kilometer, und auch dann besteht kein Anspruch darauf. -/
theorem frage_fahrtkosten_beamte :
    satzungFahrtkostenHoechstens ⟨2027, 1, 7⟩ 15000 false false = some 0 ∧ satzungFahrtkostenHoechstens ⟨2027, 1, 7⟩ 30000 false false = some 480 := by decide

open BKUVG.KvAnstalt in
/-- **Frage:** Sie bekommen in Österreich seit vier Wochen medizinische Hauskrankenpflege. Geht sie am 29. Tag ohne weiteres weiter?
    **Antwort:** Nein. Nach vier Wochen braucht die Pflege die Bewilligung der Beamtenkasse. Mit Bewilligung geht sie weiter. -/
theorem frage_hauskrankenpflege_beamte :
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 false = nein ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 true = ja := by decide

end AustrianLawLean.Fragen.Beamtenkrankenleistungen
