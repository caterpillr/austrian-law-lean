import AustrianLawLean.ASVG.Pensionsbonus299a
import AustrianLawLean.ASVG.PensionRehabilitation300

/-!
# Fragen: Ausgleichszulage, Bonus und Rehabilitation

Beispielfragen an die Module `ASVG/AusgleichszulageAnspruch.lean`, `ASVG/AusgleichszulageFeststellung.lean`,
`ASVG/Pensionsbonus299a.lean` und `ASVG/PensionRehabilitation300.lean` (§§ 292 bis 307h ASVG, Stand 2027). Wo der Text
schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ausgleichszulage

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Kleine Pension -/

/-- **Frage:** Ihre österreichische Pension beträgt 1 000 Euro im Monat, sonst haben Sie nichts, und Sie leben 2027 allein in Österreich. Bekommen Sie einen Zuschlag, und müssen Sie ihn beantragen?
    **Antwort:** Ja, die Ausgleichszulage füllt auf 1 351,57 Euro auf, hier 351,57 Euro (§§ 292, 293, 296 ASVG). Beim Pensionsantrag wird sie mitgeprüft. Erfüllen Sie die Voraussetzungen erst später, beantragen Sie sie; sie beginnt frühestens im Monat vor dem Antrag. -/
theorem frage_zuschlag_kleine_pension :
    AusgleichszulageAnspruch.anspruch 100000 0 0 135157 ja .keiner = ja ∧
    AusgleichszulageFeststellung.hoehe 135157 100000 0 0 = 35157 ∧
    AusgleichszulageFeststellung.beginnBeiAntrag ⟨2027, 1, 10⟩ ⟨2027, 3, 15⟩ = ⟨2027, 2, 1⟩ := by decide +kernel

/-- **Frage:** Ihr früherer Mann zahlt Ihnen in Österreich Unterhalt. Zählt das bei der Ausgleichszulage mit?
    **Antwort:** Ja, was er tatsächlich zahlt, zählt als Einkommen (§ 292 ASVG). Die pauschale Anrechnung gibt es nur beim Unterhalt von Eltern, mit denen Sie zusammenleben (§ 294 ASVG). Verzichten Sie missbräuchlich auf Unterhalt, kann er trotzdem angerechnet werden. -/
theorem frage_unterhalt_frueherer_mann :
    AusgleichszulageAnspruch.unterhaltImNettoeinkommen .andere 30000 nein 0 = some 30000 ∧
    AusgleichszulageAnspruch.unterhaltImNettoeinkommen .andere 0 ja 30000 = some 30000 ∧
    AusgleichszulageAnspruch.unterhaltImNettoeinkommen (.elternImHaushalt ja) 30000 nein 0 = some 0 := by decide

/-- **Frage:** Sie bekommen in Österreich eine Ausgleichszulage und wollen länger im Ausland bleiben. Verlieren Sie sie?
    **Antwort:** Das ist offen. Sie steht nur zu, solange Sie Ihren rechtmäßigen, gewöhnlichen Aufenthalt in Österreich haben (§ 292 ASVG); eine feste Zahl an Tagen nennt das Gesetz dort nicht. Bei begründeten Zweifeln müssen Sie den Aufenthalt beweisen. -/
theorem frage_auslandsaufenthalt_ausgleichszulage :
    AusgleichszulageAnspruch.anspruch 100000 0 0 135157 offen .keiner = offen ∧
    AusgleichszulageAnspruch.anspruch 100000 0 0 135157 nein .keiner = nein ∧
    AusgleichszulageAnspruch.aufenthaltsverfahren true = .einleitenBeweisBeimBezieher := by decide

/-- **Frage:** Bis wann können Sie in Österreich einen Jahresausgleich zur Ausgleichszulage beantragen, wenn Ihre Nebeneinkünfte nicht jeden Monat gleich waren?
    **Antwort:** Bis 31. März des folgenden Jahres, beim Versicherungsträger (§ 296 ASVG). Das gilt für Einkünfte, die weniger als 14-mal oder in unterschiedlicher Höhe kamen. Der Träger kann den Ausgleich auch von sich aus machen. -/
theorem frage_jahresausgleich :
    AusgleichszulageFeststellung.jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧
    AusgleichszulageFeststellung.jahresausgleichZulaessig false true = true ∧
    AusgleichszulageFeststellung.jahresausgleichAmtswegig true = offen := by decide +kernel

/-! ## Lange gearbeitet -/

/-- **Frage:** Sie haben 30 oder 40 Jahre gearbeitet und beziehen 2027 in Österreich eine kleine eigene Pension. Bekommen Sie mehr?
    **Antwort:** Ja, zur eigenen Pension kann es einen Bonus geben, ab 360 Beitragsmonaten aus Erwerbsarbeit, ab 480 einen höheren (§ 299a ASVG). Allein lebend sind es höchstens 199,40 Euro bis zu einem Einkommen von 1 465,63 Euro, mit 40 Jahren höchstens 508,56 Euro bis 1 750,93 Euro. Teils zählen Wehrdienst und Kindererziehung mit. -/
theorem frage_bonus_lange_gearbeitet :
    Pensionsbonus299a.bonus Pensionsbonus299a.b2027 ja true false 360 100000 0 = .hoehe 19940 ∧
    Pensionsbonus299a.bonus Pensionsbonus299a.b2027 ja true false 480 100000 0 = .hoehe 50856 ∧
    Pensionsbonus299a.bonus Pensionsbonus299a.b2027 ja true false 480 175093 0 = .keiner ∧
    Pensionsbonus299a.beitragsmonate 340 12 60 = 412 := by decide +kernel

/-! ## Kur und Rehabilitation -/

/-- **Frage:** Haben Sie in Österreich als Versicherter oder Pensionist Anspruch auf eine Kur?
    **Antwort:** Nein, keinen Anspruch. Die Pensionsversicherung kann eine Kur gewähren, nach ihren Möglichkeiten und Richtlinien (§ 307d ASVG). -/
theorem frage_anspruch_auf_kur :
    PensionRehabilitation300.gesundheitsvorsorge .versichertOderPension nein = offen ∧
    (∀ p w, PensionRehabilitation300.gesundheitsvorsorge p w ≠ ja) :=
  ⟨by decide, PensionRehabilitation300.asvg_kur_nie_anspruch.1⟩

/-- **Frage:** Wovon leben Sie in Österreich während einer medizinischen Rehabilitation der Pensionsversicherung?
    **Antwort:** Das hängt ab: Rehabilitations- oder Umschulungsgeld gehen vor. Beziehen Sie keine Pension und steht keines zu, gibt es Übergangsgeld, bei medizinischen Maßnahmen erst ab der 27. Woche der Arbeitsunfähigkeit (§ 306 ASVG). Eine vorher angefallene Pension wegen geminderter Arbeitsfähigkeit läuft weiter (§ 307 ASVG). -/
theorem frage_wovon_waehrend_reha :
    PensionRehabilitation300.uebergangsgeldDemGrunde .medizinisch false false false = ja ∧
    PensionRehabilitation300.uebergangsgeldDemGrunde .medizinisch true false false = nein ∧
    PensionRehabilitation300.uebergangsgeldDemGrunde .medizinisch false false true = nein ∧
    PensionRehabilitation300.abWoche27 ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ = nein ∧
    PensionRehabilitation300.pensionWaehrendReha false true = ja := by decide +kernel

end AustrianLawLean.Fragen.Ausgleichszulage
