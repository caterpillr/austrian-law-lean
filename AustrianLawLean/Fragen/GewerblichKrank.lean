import AustrianLawLean.GSVG.KvAnspruch
import AustrianLawLean.GSVG.KvGeld
import AustrianLawLean.GSVG.Leistungsrecht

/-!
# Fragen: Selbständig und krank

Beispielfragen an die Module zu den §§ 55 bis 107 GSVG. Die Antworten gelten im Modell (siehe Dateikopf der Module; Lesarten
sind dort ausgewiesen), Stand 31.12.2026, die Fragen ab „Kein Geld oder weniger Geld“ Stand 1.1.2027. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichKrank

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Arzt und Krankheit -/

open GSVG.KvAnspruch in
/-- **Frage:** Ich bin in Österreich als Gewerbetreibende bei der SVS krankenversichert. Zahle ich beim Arzt selbst dazu?
    **Antwort:** Ja, bei Sachleistungen meist 20 Prozent der Kosten, mit einem Gesundheitsprogramm 10 oder 5 Prozent. Für
    mitversicherte Kinder fällt in der Regel nichts an. Die Anteile
    für den Arzt, für laufend erneuerte Heilbehelfe und für die Zahnbehandlung sind im Jahr bei fünf Prozent des
    Jahreseinkommens gedeckelt; bestimmter Zahnersatz und manche Zahnregulierungen zählen nicht mit (§ 86 GSVG, Satzung der SVS). -/
theorem frage_gsvg_selbstbehalt :
    prozent .allgemein false false = some 20 ∧ prozent .allgemein true false = some 10 ∧
    prozent .allgemein true true = some 5 ∧ befreit (fun g => ofBool (g == .angehoerigesKind)) nein = ja ∧
    mitObergrenze 6000000 0 300000 20000 = 0 := by decide

open GSVG.KvGeld in
/-- **Frage:** Ich führe in Österreich 2026 allein meinen Betrieb, habe keine Zusatzversicherung und bin seit acht Wochen
    krank. Bekomme ich Geld?
    **Antwort:** Ja, wenn der Betrieb von Ihrer Arbeit abhängt: eine Unterstützungsleistung von 40,04 Euro am Tag, ab dem
    43. Tag, dann rückwirkend ab dem vierten, höchstens 20 Wochen. Melden Sie die Krankheit innerhalb von sechs Wochen nach der
    Feststellung. Krankengeld ab dem vierten Tag gibt es nur mit Zusatzversicherung (§§ 104a und 106 GSVG). -/
theorem frage_gsvg_lange_krank :
    unterstuetzungsberechtigt ja ja ja 0 = ja ∧ unterstuetzungsTage ⟨2026, 3, 1⟩ 56 = some 53 ∧
    unterstuetzungTag 2026 = some 4004 ∧ meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 14⟩ = ja := by decide +kernel

/-! ## Kind -/

open GSVG.KvGeld in
/-- **Frage:** Ich bin in Österreich selbständig und erwarte am 13. August 2027 ein Kind. Bekomme ich Wochengeld?
    **Antwort:** Ja, für acht Wochen vor und nach der Geburt, nach einem Kaiserschnitt zwölf danach, wenn die SVS keine
    Betriebshilfe stellt und eine Hilfe an mindestens vier Tagen oder 20 Stunden in der Woche arbeitet; es gibt auch Ausnahmen
    davon. 2027 sind es 74,63 Euro am Tag. Weil die acht Wochen erst nach dem 30. April 2027 beginnen, wird
    monatlich ausbezahlt. Wer mindestens 40 Wochen davor und während des Bezugs durchgehend versichert ist, bekommt dazu
    einmal 550 Euro (§§ 102a und 102c GSVG). -/
theorem frage_gsvg_wochengeld :
    zeitraum ⟨2027, 8, 13⟩ ⟨2027, 8, 13⟩ true none = (⟨2027, 6, 18⟩, ⟨2027, 11, 5⟩) ∧
    taeglichesWochengeld nein ja 4 0 nein nein nein = ja ∧ wochengeldTag 2027 = some 7463 ∧
    auszahlung ⟨2027, 6, 18⟩ = .monatlich ∧ betriebszuschuss ⟨2027, 6, 18⟩ 2027 ja ja nein = some 55000 := by decide +kernel

/-! ## Nach dem Ende der Versicherung -/

open GSVG.KvAnspruch in
/-- **Frage:** Ich habe in Österreich mein Gewerbe am 30. Juni 2026 aufgegeben und bin nirgends anders versichert. Zahlt die
    SVS noch für die Behandlung einer laufenden Krankheit?
    **Antwort:** Ja, längstens 13 Wochen nach dem Ende, wenn die Krankheit schon vorher begonnen hat. Auch für eine Krankheit,
    die innerhalb von sechs Wochen nach dem Ende neu beginnt, gibt es noch Leistungen; offen ist, ob deren 13 Wochen ab dem
    Ende oder ab dem Krankheitsbeginn zählen (§ 82 GSVG). -/
theorem frage_gsvg_nach_abmeldung :
    nachDemEnde .pflicht .krankheit nein ⟨2026, 6, 30⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 29⟩ = ja ∧
    nachDemEnde .pflicht .krankheit nein ⟨2026, 6, 30⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 30⟩ = nein ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 6, 30⟩ ⟨2026, 8, 11⟩ ⟨2026, 8, 20⟩ = ja ∧
    erkrankungNachEnde .krankheit ja nein ⟨2026, 6, 30⟩ ⟨2026, 8, 12⟩ ⟨2026, 8, 20⟩ = nein := by decide +kernel

/-! ## Geld zurück und Fristen -/

open GSVG.Leistungsrecht in
/-- **Frage:** Die SVS hat mir in Österreich zu viel ausbezahlt. Muss ich es zurückzahlen?
    **Antwort:** Nicht in jedem Fall. Ja, wenn Sie bewusst falsche Angaben gemacht, etwas verschwiegen oder Ihre Meldepflicht
    verletzt haben oder erkennen mussten, dass es Ihnen nicht zusteht, ebenso Geldleistungen, wenn nachträglich ein Anspruch auf
    Weiterbezug Ihrer Bezüge festgestellt wird. Die SVS hat dafür drei Jahre ab ihrer Kenntnis, und sie
    kann bei berücksichtigungswürdigen Umständen verzichten oder Raten erlauben (§ 76 GSVG). -/
theorem frage_gsvg_zurueckzahlen :
    rueckforderungGrund nein nein nein ja nein = nein ∧ rueckforderungGrund nein nein ja ja nein = ja ∧
    rueckforderungDurchsetzbar nein ⟨2023, 3, 6⟩ ⟨2026, 3, 9⟩ = nein ∧ verzichtOderRaten ja = offen := by decide +kernel

open GSVG.Leistungsrecht in
/-- **Frage:** Ich habe in Österreich eine Arztrechnung von vor vier Jahren noch nicht bei der SVS eingereicht. Geht das noch?
    **Antwort:** Nein. Den Kostenersatz müssen Sie binnen 42 Monaten nach der Behandlung verlangen; länger geht es nur, wenn
    die Versicherung erst nachträglich festgestellt wurde (§ 70 GSVG). -/
theorem frage_gsvg_arztrechnung :
    geltendKostenersatz ⟨2022, 12, 1⟩ none ⟨2026, 12, 1⟩ = nein ∧ geltendKostenersatz ⟨2023, 1, 9⟩ none ⟨2026, 7, 9⟩ = ja := by
  decide +kernel

/-! ## Kein Geld oder weniger Geld -/

open GSVG.Leistungsrecht in
/-- **Frage:** Ich habe mich in Österreich bei einer vorsätzlichen Straftat verletzt und beziehe Leistungen der SVS. Bei Abwesenheit
    kann kein Strafurteil gefällt werden. Ist mein Geld damit verwirkt?
    **Antwort:** Nur, wenn die Tat vorsätzlich war, den Versicherungsfall veranlasst hat, nicht im Zustand der
    Zurechnungsunfähigkeit begangen wurde (so zum ASVG entschieden) und zu mehr als einem Jahr Freiheitsstrafe geführt hätte.
    Es entfällt nur das Urteil, nicht die Schwelle (§ 57 GSVG). -/
theorem frage_gsvg_verwirkung_ohne_urteil :
    verwirkt nein nein ja ja nein (.unmoeglich ja) = ja ∧ verwirkt nein nein ja ja nein (.unmoeglich nein) = nein := by decide

open GSVG.Leistungsrecht in
/-- **Frage:** Meine Pension der SVS läuft schon, dann wird mein Krankengeld in Österreich versagt. Ruht die Pension trotzdem?
    **Antwort:** Deswegen nicht. Das Ruhen trotz versagtem oder verwirktem Krankengeld tritt nur ein, wenn die Pension in
    dieser Zeit anfällt oder wieder auflebt (§ 61a GSVG). -/
theorem frage_gsvg_krankengeld_versagt :
    krankengeldGiltAlsBezogen false true false = false ∧ krankengeldGiltAlsBezogen false true true = true := by decide

open GSVG.Leistungsrecht in
/-- **Frage:** Die SVS stimmt in Österreich zu, dass ich über meine Pension zugunsten einer Bank verfüge. Darf ich sie verpfänden?
    **Antwort:** Nein. Mit Zustimmung darf man nur übertragen; verpfänden geht nur zur Deckung bestimmter Vorschüsse oder von
    gesetzlichem Unterhalt (§ 65 GSVG). -/
theorem frage_gsvg_pension_verpfaenden :
    uebertragbar ja nein ja ja true = nein ∧ uebertragbar ja nein ja ja false = ja := by decide

open GSVG.Leistungsrecht in
/-- **Frage:** Ich schulde der SVS in Österreich alte Beiträge, deren Einforderung verjährt ist. Zieht sie die von meiner Pension ab?
    **Antwort:** Nein. Aufrechnen darf sie nur fällige Beiträge, soweit das Recht auf Einforderung nicht verjährt ist (§ 71 GSVG). -/
theorem frage_gsvg_alte_beitraege :
    aufrechnungsbetrag .beitraege true true true 1000 200000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .beitraege true false true 1000 200000 0 100000 false = some 1000 := by decide

end AustrianLawLean.Fragen.GewerblichKrank
