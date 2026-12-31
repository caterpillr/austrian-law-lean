import AustrianLawLean.NoeVergNG.Rechtsfolgen
import AustrianLawLean.OoeVergaberechtsschutz.Rechtsfolgen
import AustrianLawLean.TirVergabenachpruefung.Rechtsfolgen
import AustrianLawLean.WienVergaberechtsschutz.Rechtsfolgen

/-!
# Fragen: Was aus dem Vertrag wird, wenn eine Vergabe rechtswidrig war (Wien, OÖ, Tirol, NÖ)

Beispielfragen an die vier Module `Rechtsfolgen` (Fassungen in Kraft am 30. Dezember 2026). Die Antworten gelten nur für die
modellierten Bestimmungen; was nicht modelliert ist, steht im Kopf des jeweiligen Moduls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VergabeRechtsfolgenLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Vertragskern

/-- **Frage (Wien):** Ein Auftrag im Unterschwellenbereich ging in Wien ohne die nötige Bekanntmachung an ein anderes Unternehmen.
Sie haben rechtzeitig die Feststellung beantragt, aber die Vorgangsweise war nicht offenkundig unzulässig. Muss der Auftraggeber
wenigstens eine Geldbuße zahlen?
    **Antwort:** Nein. Der Vertrag wird dann nicht für nichtig erklärt, und eine Geldbuße sieht das Gesetz nur im
    Oberschwellenbereich vor (§ 31 Abs 3 und 8 Wiener Vergaberechtsschutzgesetz 2020). -/
theorem frage_wien_unterschwelle_geldbusse :
    WienVergaberechtsschutz.Rechtsfolgen.vertragsfolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .nein } =
      some .nichtOffenkundig ∧
    WienVergaberechtsschutz.Rechtsfolgen.geldbusseFolge ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .nein } = some .nichtAngeordnet := by
  decide +kernel

/-- **Frage (Wien):** Die Stadt hat ein Vergabeverfahren über einen großen Auftrag rechtswidrig widerrufen, den Widerruf aber
vorher angekündigt. Können Sie erreichen, dass der Widerruf für unwirksam erklärt wird?
    **Antwort:** Nein. Das ist nur nach einem Widerruf möglich, der ohne die vorgeschriebene Mitteilung erklärt wurde
    (§ 33 Wiener Vergaberechtsschutzgesetz 2020). -/
theorem frage_wien_widerruf :
    WienVergaberechtsschutz.Rechtsfolgen.widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufRechtswidrig true false true .ja = some .nein := by
  decide +kernel

/-- **Frage (Oberösterreich):** In Oberösterreich wurde ein großer Auftrag ohne Bekanntmachung vergeben, die Lieferung ist noch
offen. Sie haben den Antrag auf Feststellung rechtzeitig gestellt. Wird der Vertrag für nichtig erklärt?
    **Antwort:** Ja, grundsätzlich. Ausnahmen: Beantragt der Auftraggeber, davon abzusehen, und rechtfertigen zwingende Gründe des
    Allgemeininteresses den Vertrag, bleibt der Vertrag, und es ist eine Geldbuße zu verhängen. Auf seinen Antrag kann das Gericht
    den Vertrag auch erst ab einem späteren Zeitpunkt aufheben, und hatte er die Entscheidung zulässig bekannt gemacht und zehn
    Tage gewartet, gelten diese Regeln nicht. Ob bei einer Aufhebung erst ab einem späteren Zeitpunkt eine Geldbuße zu verhängen
    ist, sagt der Wortlaut nicht (§ 16 Abs 2, 5, 7 und 10 Oö. Vergaberechtsschutzgesetz 2006). -/
theorem frage_oo_nichtig :
    OoeVergaberechtsschutz.Rechtsfolgen.vertragsfolge ⟨2026, 3, 2⟩ musterfall = some .nichtig ∧
    OoeVergaberechtsschutz.Rechtsfolgen.vertragsfolge ⟨2026, 3, 2⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .aufrecht ∧
    OoeVergaberechtsschutz.Rechtsfolgen.geldbusseFolge ⟨2026, 3, 2⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .zuVerhaengen := by
  decide +kernel

/-- **Frage (Oberösterreich):** Sie haben den Antrag auf Feststellung in Oberösterreich zu spät für die Folgen beim Vertrag
gestellt. Kommt es wenigstens zu einer Geldbuße gegen den Auftraggeber?
    **Antwort:** Nach dem Wortlaut nein: Die Bestimmungen über Vertrag und Geldbuße gelten nur bei rechtzeitigem Antrag. Ob das
    Unionsrecht trotzdem eine Buße verlangt, ist nicht geklärt: Der Verwaltungsgerichtshof hat das für eine vergleichbare Regel
    offengelassen (§ 16 Abs 9 Oö. Vergaberechtsschutzgesetz 2006; VwGH Ra 2017/04/0005). -/
theorem frage_oo_verspaetet :
    OoeVergaberechtsschutz.Rechtsfolgen.geldbusseFolge ⟨2026, 3, 2⟩ { musterfall with rechtzeitig := .nein } =
      some .nichtAngeordnet := by
  decide +kernel

/-- **Frage (Tirol):** Ein Tiroler Auftraggeber hat im Unterschwellenbereich einen Auftrag direkt an ein Unternehmen vergeben, ohne
andere zu beteiligen, obwohl er ausschreiben hätte müssen. Bleibt dieser Vertrag gültig?
    **Antwort:** Für nichtig erklärt wird er nicht, aufgehoben werden kann er aber ganz oder teilweise. Stellt das
    Landesverwaltungsgericht den Verstoß auf rechtzeitigen Antrag fest, ist eine Geldbuße zu verhängen. Ist ein Teil der Leistung schon nicht mehr rückgabefähig, ist der noch offene Teil aufzuheben; auf
    Antrag des Auftraggebers kann der Vertrag außerdem für die Zukunft aufgehoben werden (§ 21 Abs 3 bis 5 und 9 Tiroler
    Vergabenachprüfungsgesetz 2018). -/
theorem frage_ti_direkt :
    TirVergabenachpruefung.Rechtsfolgen.vertragsfolge ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, direktOhneAndere := true } = some .direktErteilt ∧
    TirVergabenachpruefung.Rechtsfolgen.geldbusseFolge ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, direktOhneAndere := true } = some .zuVerhaengen := by
  decide +kernel

/-- **Frage (Niederösterreich):** Ein großer Auftrag (Oberschwellenbereich) ging in Niederösterreich ohne vorherige Mitteilung an ein anderes Unternehmen. Ein Teil
der Leistung kann nicht mehr zurückgegeben werden, der Rest ist noch offen. Wird der ganze Vertrag nichtig?
    **Antwort:** Nein. Wurde die Feststellung rechtzeitig beantragt und hat der Verstoß den Ausgang des Verfahrens wesentlich
    beeinflusst, ist der Vertrag grundsätzlich nur so weit aufzuheben, als
    Leistungen noch ausständig oder zurückgebbar sind, und es ist eine Geldbuße zu verhängen (§ 17 Abs 4 und 9 NÖ Vergabe-Nachprüfungsgesetz). -/
theorem frage_noe_teilweise :
    NoeVergNG.Rechtsfolgen.vertragsfolge ⟨2026, 3, 2⟩
      { musterfall with art := .ohneMitteilung, nichtRueckstellbar := .ja } = some .teilweise ∧
    NoeVergNG.Rechtsfolgen.geldbusseFolge ⟨2026, 3, 2⟩
      { musterfall with art := .ohneMitteilung, nichtRueckstellbar := .ja } = some .zuVerhaengen := by
  decide +kernel

/-- **Frage (Niederösterreich):** Bei einem Auftrag von 200.000 Euro im Unterschwellenbereich soll der Auftraggeber eine Geldbuße
von 30.000 Euro zahlen. Geht das?
    **Antwort:** Nein. Höchstens zehn Prozent der Auftragssumme sind zulässig, hier 20.000 Euro
    (§ 17 Abs 9 NÖ Vergabe-Nachprüfungsgesetz). -/
theorem frage_noe_hoechstmass :
    NoeVergNG.Rechtsfolgen.geldbusseImHoechstmass ⟨2026, 3, 2⟩ false 20000000 20000000 false 2000000 = some true ∧
    NoeVergNG.Rechtsfolgen.geldbusseImHoechstmass ⟨2026, 3, 2⟩ false 20000000 20000000 false 2000001 = some false := by
  decide +kernel

end AustrianLawLean.Fragen.VergabeRechtsfolgenLaender
