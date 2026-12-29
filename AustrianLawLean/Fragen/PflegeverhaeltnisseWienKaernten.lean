import AustrianLawLean.KKJHG.Pflege
import AustrianLawLean.KKJHG.Einrichtungen
import AustrianLawLean.KKJHG.Strafen
import AustrianLawLean.WKJHG.Pflege
import AustrianLawLean.WKJHG.Strafen
import AustrianLawLean.WKJHG.Adoption

/-!
# Fragen: Pflegekinder, Ferienlager und Adoption in Kärnten und in Wien

Beispielfragen an die Module `KKJHG/Pflege`, `KKJHG/Einrichtungen`, `KKJHG/Strafen`, `WKJHG/Pflege`, `WKJHG/Strafen` und
`WKJHG/Adoption`. Die Antworten gelten im Modell, für die genannten Angaben und für die Fassung vom 28. 12. 2026. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflegeverhaeltnisseWienKaernten

open AustrianLawLean.Grundlagen

/-- **Frage:** Sie wollen in Kärnten das 7-jährige Kind von Bekannten auf Dauer bei sich aufziehen. Die Jugendhilfe hat es Ihnen
nicht anvertraut. Brauchen Sie dafür eine Bewilligung?
**Antwort:** Ja, in Kärnten brauchen Sie eine Bewilligung der Bezirksverwaltungsbehörde, wenn Sie nicht nahe angehörig sind und das
Kind unter 14 Jahren ist (§ 27 Abs 1 K-KJHG). Als nahe Angehörige bräuchten Sie keine. -/
theorem frage_ktn_bewilligung :
    AustrianLawLean.KKJHG.Pflege.bewilligungErforderlich
      ⟨⟨2019, 6, 1⟩, false, .ja, false, false, false⟩ ⟨false, false, true, false, false, false⟩ ⟨2027, 1, 4⟩ = some .ja
    ∧ AustrianLawLean.KKJHG.Pflege.bewilligungErforderlich
      ⟨⟨2019, 6, 1⟩, false, .ja, true, false, false⟩ ⟨false, false, true, false, false, false⟩ ⟨2027, 1, 4⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie nehmen in Kärnten am 16. Dezember 2026 ein Kind vorläufig auf, weil sein Wohl es dringend verlangt. Reicht der
Antrag auf die Pflegebewilligung am 28. Dezember noch?
**Antwort:** Offen. Der Antrag ist ehestmöglich, spätestens acht Tage nach der Übernahme zu stellen (§ 29 Abs 2 K-KJHG). Der
achte Tag ist der 24. Dezember; ob die Frist erst am 28. endet, hängt davon ab, ob sie als Verfahrensfrist gilt. Bis 24.
Dezember ist der Antrag sicher in der Frist, am 29. zu spät (`KKJHG.Pflege.frist_ueber_weihnachten`). Angenommen ist, dass er so früh wie möglich gestellt wurde. -/
theorem frage_ktn_frist :
    AustrianLawLean.KKJHG.Pflege.antragRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 28⟩ .ja = some .offen
    ∧ AustrianLawLean.KKJHG.Pflege.antragRechtzeitig ⟨2026, 12, 16⟩ ⟨2026, 12, 24⟩ .ja = some .ja := by
  decide +kernel

/-- **Frage:** In Kärnten wurde gegen den Partner, mit dem Sie zusammenwohnen, wegen häuslicher Gewalt ein Betretungsverbot
ausgesprochen. Bekommen Sie noch eine Pflegebewilligung?
**Antwort:** Nein. Ein Betretungsverbot gegen Sie oder eine Person in Ihrer Wohngemeinschaft ist in Kärnten ein Versagungsgrund
(§ 27 Abs 4 K-KJHG), auch wenn sonst noch nichts geprüft ist. -/
theorem frage_ktn_betretungsverbot :
    AustrianLawLean.KKJHG.Pflege.bewilligungZuErteilen .offen ⟨.nein, .nein, false, false, true, .nein, .nein⟩ ⟨2027, 1, 4⟩
      = some .nein := by
  decide +kernel

/-- **Frage:** Sie wollen in Kärnten ein Ferienlager durchführen, das am 16. Juli 2027 beginnt. Sie sind kein geeignet erklärter
Träger und keine Schulbehörde und haben nichts nach dem alten Jugendwohlfahrtsgesetz angezeigt. Reicht die Anzeige am 21. Mai 2027?
**Antwort:** Ja. Ferienlager sind in Kärnten acht Wochen vor Beginn anzuzeigen (§ 38 Abs 3 K-KJHG); der 21. Mai 2027 ist genau 56
Tage vorher. Am 22. Mai wäre es zu spät. -/
theorem frage_ktn_lager :
    AustrianLawLean.KKJHG.Einrichtungen.anzeigeRechtzeitig ⟨2027, 7, 16⟩ ⟨2027, 5, 21⟩ = some .ja
    ∧ AustrianLawLean.KKJHG.Einrichtungen.anzeigeRechtzeitig ⟨2027, 7, 16⟩ ⟨2027, 5, 22⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihr fachlicher Lagerleiter in Kärnten ist bei Lagerbeginn 20 Jahre alt. Muss die Behörde das Lager untersagen?
**Antwort:** Ja, wenn die Leitung das 21. Lebensjahr noch nicht vollendet hat, muss die Bezirksverwaltungsbehörde in Kärnten
binnen sechs Wochen untersagen (§ 38 Abs 4 K-KJHG). -/
theorem frage_ktn_lagerleiter :
    AustrianLawLean.KKJHG.Einrichtungen.untersagenWegenAlters ⟨2007, 3, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 7, 12⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben in Kärnten ohne die nötige Bewilligung ein Kind unter 14 in Pflege genommen. Wie hoch kann die Geldstrafe
sein?
**Antwort:** Offen ist die genaue Höhe; höchstens 7500 Euro, sofern die Tat nicht anderswo strenger bedroht ist (§ 66 Abs 2
K-KJHG). -/
theorem frage_ktn_strafe :
    AustrianLawLean.KKJHG.Strafen.hoechststrafe .pflegekindOhneBewilligung false ⟨2027, 1, 4⟩ = some (7500 * 100) := by
  decide

/-- **Frage:** Ihre Schwester kann ihr 6-jähriges Kind auf längere Zeit nicht betreuen; Sie nehmen es in Wien ohne die Jugendhilfe
auf. Brauchen Sie eine Pflegebewilligung?
**Antwort:** Nein. Verwandte bis zum dritten Grad brauchen in Wien für die private Pflege keine Bewilligung (§ 44a Abs 1 WKJHG
2013). Für ein Kind von Bekannten wäre sie nötig. -/
theorem frage_wien_verwandte :
    AustrianLawLean.WKJHG.Pflege.bewilligungErforderlich
      ⟨⟨2020, 6, 1⟩, false, true, .nein, false, .allgemein, false⟩ ⟨2027, 1, 4⟩ = some .nein
    ∧ AustrianLawLean.WKJHG.Pflege.bewilligungErforderlich
      ⟨⟨2020, 6, 1⟩, false, false, .nein, false, .allgemein, false⟩ ⟨2027, 1, 4⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie wollen in Wien im Auftrag der Jugendhilfe als Großmutter ein Enkelkind aufziehen. Müssen Sie vorher eine
Pflegeelternausbildung gemacht haben?
**Antwort:** Nein. Für Verwandtenpflegepersonen verlangt Wien keine Ausbildung (§ 41 Abs 3 WKJHG 2013); die übrige Eignung wird
trotzdem geprüft. -/
theorem frage_wien_ausbildung :
    AustrianLawLean.WKJHG.Pflege.geeignetVolleErziehung .verwandte
      ⟨.ja, false, .ja, .nein, .nein, .nein, .nein, .ja, .nein⟩ ⟨2027, 1, 4⟩ = some .ja
    ∧ AustrianLawLean.WKJHG.Pflege.geeignetVolleErziehung .allgemein
      ⟨.ja, false, .ja, .nein, .nein, .nein, .nein, .ja, .nein⟩ ⟨2027, 1, 4⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie vermitteln in Wien gegen Geld einen Pflegeplatz. Droht eine Strafe über 2100 Euro?
**Antwort:** Ja. Unbefugte oder entgeltliche Vermittlung von Pflegeplätzen kann in Wien mit bis zu 10 000 Euro bestraft werden
(§ 53 Abs 1 WKJHG 2013). -/
theorem frage_wien_vermittlung :
    AustrianLawLean.WKJHG.Strafen.hoechststrafe .vermittlung ⟨2027, 1, 4⟩ = some (10000 * 100) := by
  decide

/-- **Frage:** Sie sind 16 Jahre älter als ein Kind und 30 Jahre alt. Erfüllen Sie in Wien die Altersvoraussetzungen der
Adoptionsvermittlung?
**Antwort:** Ja, wenn Sie mindestens 25 sind und mindestens 16 Jahre älter als das Kind (§ 49 Abs 1 WKJHG 2013). Ob die Adoption
bewilligt wird, entscheidet das Gericht nach dem ABGB; das ist damit nicht gesagt. -/
theorem frage_wien_adoption_alter :
    AustrianLawLean.WKJHG.Adoption.alterErfuellt ⟨1996, 6, 1⟩ ⟨2012, 6, 1⟩ ⟨2027, 1, 4⟩ = some true := by
  decide +kernel

/-- **Frage:** Sie wurden in Wien adoptiert, sind 20 und wollen wissen, wer Ihre leiblichen Eltern sind, ohne einen besonderen Grund
zu nennen. Muss man Ihnen Auskunft geben?
**Antwort:** Ja, soweit nicht überwiegende persönliche Interessen der Eltern oder anderer gefährdet werden: Volljährige erhalten
in Wien auf Verlangen Auskunft über die bekannten Tatsachen ihres Lebens (§ 12 Abs 3 WKJHG 2013). Das gilt bis 30. April 2027;
dann wird die Aufhebung des § 12 durch den VfGH wirksam, was danach gilt, ist offen. -/
theorem frage_wien_herkunft :
    AustrianLawLean.WKJHG.Adoption.auskunft .adoptivkind ⟨2007, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = some .ja
    ∧ AustrianLawLean.WKJHG.Adoption.auskunft .adoptivkind ⟨2007, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .offen = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.PflegeverhaeltnisseWienKaernten
