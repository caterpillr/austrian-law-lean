import AustrianLawLean.StmkGVBG.Teilzeit
import AustrianLawLean.StmkGVBG.Bezug
import AustrianLawLean.SbgGVBG.Teilzeit

/-!
# Fragen: Freistellungen, Teilzeit und Bezüge bei Gemeinden in der Steiermark und in Salzburg

Beispielfragen zu den Vertragsbedienstetengesetzen der steirischen und der Salzburger Gemeinden. Die Antworten gelten im
Modell (siehe die Dateiköpfe) und für die genannten Zeitpunkte. Keine Rechtsauskunft. Siehe README.
Die Fragen betreffen Vertragsbedienstete von Gemeinden, die unter das jeweilige Gesetz fallen (nicht die Städte mit eigenem
Statut in der Steiermark und nicht die Landeshauptstadt Salzburg).
-/

namespace AustrianLawLean.Fragen.GemeindedienstZeitTeilzeit

open AustrianLawLean
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind Vertragsbedienstete einer steirischen Gemeinde und arbeiten 40 Stunden je Woche. Ihre Woche
Pflegefreistellung ist 2027 verbraucht, nun ist Ihr 9-jähriges Kind, das bei Ihnen lebt, wieder krank und muss von Ihnen
gepflegt werden. Haben Sie Anspruch auf weitere Zeit?
**Antwort:** Ja. In der Steiermark gibt es für ein krankes Kind bis 12, das bei Ihnen lebt, eine zweite Woche, wenn die erste
verbraucht ist. -/
theorem frage_stmk_zweite_pflegewoche :
    (StmkGVBG.Freistellung.zweiteWocheGrund ⟨2027, 3, 1⟩ true false true true 9 .ja).bind
      (StmkGVBG.Freistellung.anspruchStunden ⟨2027, 3, 1⟩ 40 40 8) = some .ja := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde und wollen Ihr 10-jähriges Kind ins Spital begleiten. Trägt das die
Pflegefreistellung?
**Antwort:** Nein. In der Steiermark gilt die Begleitung nur, solange das Kind das zehnte Lebensjahr nicht vollendet hat (außer bei
einem behinderten Kind mit erhöhter Familienbeihilfe). -/
theorem frage_stmk_spital_zehn :
    StmkGVBG.Freistellung.grundTraegt ⟨2027, 3, 1⟩
      { StmkGVBG.Freistellung.beispielFall with grund := .begleitung, alter := 10 } = some .nein := by decide +kernel

/-- **Frage:** Dieselbe Frage bei einer Salzburger Gemeinde: Ihr 10-jähriges Kind kommt ins Spital, die Begleitung ist ärztlich
geboten. Haben Sie Anspruch auf Pflegefreistellung?
**Antwort:** Ja, solange die eine Woche Pflegefreistellung im Kalenderjahr nicht verbraucht ist: Die Begleitung des eigenen Kindes
gilt in Salzburg bis zum vollendeten 14. Lebensjahr. -/
theorem frage_sbg_spital_zehn :
    SbgGVBG.Freistellung.grundTraegt ⟨2027, 3, 1⟩ .begleitung true true 10 .ja = some .ja := by decide +kernel

/-- **Frage:** Sie pflegen eine Angehörige mit Pflegegeld der Stufe 3 und arbeiten bei einer steirischen Gemeinde. Darf die
Gemeinde eine Pflegeteilzeit wegen wichtiger dienstlicher Interessen ablehnen?
**Antwort:** Ja. In der Steiermark kann die Pflegeteilzeit nur gewährt werden, wenn wichtige dienstliche Interessen nicht
entgegenstehen. -/
theorem frage_stmk_pflegeteilzeit_ablehnung :
    StmkGVBG.Teilzeit.pflegeteilzeit ⟨2027, 3, 1⟩
      { StmkGVBG.Teilzeit.beispielAntrag with interessen := .ja } = some .nein := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde und pflegen eine nahe Angehörige mit Pflegegeld der Stufe 3 zu Hause. Das
beansprucht Ihre Arbeitskraft ganz. Darf die Gemeinde die Pflegekarenz wegen dienstlicher Interessen ablehnen?
**Antwort:** Nein. In der Steiermark ist die Pflegekarenz dann zu gewähren; dienstliche Interessen nennt das Gesetz dafür nicht. -/
theorem frage_stmk_pflegekarenz_anspruch :
    StmkGVBG.Teilzeit.pflegekarenz ⟨2027, 3, 1⟩ (.angehoeriger 3) true .ja = some .ja := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer Salzburger Gemeinde und haben seit einer Woche einen Nebenjob, mit dem Sie nennenswerte
Einkünfte erzielen wollen. Müssen Sie das melden?
**Antwort:** Ja. Jede erwerbsmäßige Nebenbeschäftigung ist unverzüglich zu melden, ohne Mindestdauer. -/
theorem frage_sbg_nebenjob_meldung :
    SbgGVBG.Teilzeit.meldepflichtig ⟨2027, 3, 1⟩ true false = some true := by decide

/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde und haben einen erwerbsmäßigen Nebenjob, der voraussichtlich vier
Wochen dauert. Müssen Sie ihn nach § 13 Abs 3 melden?
**Antwort:** Nein. Die Meldepflicht setzt voraus, dass er vier Wochen überschreitet (28 Tage genau reichen nicht). Eine
Genehmigung kann trotzdem nötig sein, wenn Ihre Wochendienstzeit nach § 22a herabgesetzt ist oder Sie in Teilzeit nach dem St. MSchKG oder in Karenz nach § 31 sind. -/
theorem frage_stmk_nebenjob_vier_wochen :
    StmkGVBG.Teilzeit.meldepflichtig ⟨2027, 3, 1⟩ ⟨true, 28, false, false⟩ = some false := by decide

/-- **Frage:** Sie haben bei einer Salzburger Gemeinde sechs Wochen ununterbrochen Krankenstand hinter sich und wollen für
drei Monate auf die halbe Arbeitszeit (20 Stunden) zurückkommen. Ist eine Wiedereingliederungsteilzeit im Rahmen möglich?
**Antwort:** Ja, wenn die übrigen Voraussetzungen vorliegen und keine wichtigen dienstlichen Interessen entgegenstehen. -/
theorem frage_sbg_wiedereingliederung :
    SbgGVBG.Teilzeit.vereinbar ⟨2027, 3, 1⟩
      { SbgGVBG.Teilzeit.beispiel with dauerMonate := 3 } = some .ja := by decide +kernel

/-- **Frage:** Sie sind seit 2027 bei einer steirischen Gemeinde und wollen einen Anspruch aus einer Leistung vom 1. März 2027
erst am 2. März 2030 geltend machen. Ist das noch rechtzeitig?
**Antwort:** Nein. In der Steiermark verjähren Ansprüche aus Ihrem Dienstverhältnis bei der Gemeinde nach drei Jahren. Eine
Hemmung ist dabei nicht angenommen. -/
theorem frage_stmk_verjaehrung :
    StmkGVBG.Bezug.anspruchNichtVerjaehrt Fristende.argKalender ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false false = some .nein := by
  decide +kernel

/-- **Frage:** Ihre steirische Gemeinde überweist das Gehalt am 15. Mai 2027, einem Samstag. Darf sie erst am Montag zahlen?
**Antwort:** Nein. Ist der 15. kein Arbeitstag, ist am vorhergehenden Arbeitstag auszuzahlen, also am 14. Mai. -/
theorem frage_stmk_gehaltstag :
    StmkGVBG.Bezug.auszahlungMonat Fristende.argKalender 2027 5 none = some (Datum.toTag ⟨2027, 5, 14⟩) := by decide +kernel

end AustrianLawLean.Fragen.GemeindedienstZeitTeilzeit
