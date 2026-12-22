import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Notstandshilfe: Zeitraum, Einkommen und Umsatz, Mitwirkung und Fortbezug (Art. 2 §§ 35 bis 38 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 35 (`NOR40120686`), Art. 2 § 36a (`NOR40269861`), Art. 2 § 36b (`NOR12114850`), Art. 2 § 36c (`NOR40235906`), Art. 2 § 37 (`NOR40099687`), Art. 2 § 38 (`NOR12098204`).

§ 35 AlVG begrenzt den Gewährungszeitraum der Notstandshilfe auf höchstens 52 Wochen. § 36a bestimmt, wie das Einkommen für die Arbeitslosigkeit (§ 12 Abs 6), den Familienzuschlag und die Anrechnung auf die Notstandshilfe festgestellt wird: Einkommen nach § 2 Abs 2 EStG 1988 mit Ausnahmen, Hinzurechnungen und Pauschalierungsausgleich, Nachweisarten und Monatswerte; § 36b stellt den Umsatz ebenso fest; § 36c regelt Mitwirkung, Fristen für Auskünfte und die Folge fehlender Nachweise. § 37 erlaubt den Fortbezug nach Unterbrechung innerhalb von fünf Jahren, § 38 erklärt die Bestimmungen des Abschnitts 1 sinngemäß für anwendbar. Die Höhe der Notstandshilfe selbst und die Anrechnung stehen in den §§ 33 und 36 (Modul `AlVG.Notstandshilfe`); die Rahmenfristerstreckung nach § 15 (AlVG-Paket 1, hier weder importiert noch verlinkt, nur im Text genannt) verlängert die Frist des § 37.

Zitate:
* **Art. 2 § 35 AlVG:**
  * § 35: „Die Notstandshilfe wird jeweils für einen bestimmten, jedoch 52 Wochen nicht übersteigenden Zeitraum gewährt.“
* **Art. 2 § 36a AlVG:**
  * § 36a Abs 1: „Bei der Feststellung des Einkommens für die Beurteilung des Vorliegens von Arbeitslosigkeit (§ 12 Abs. 6), des Anspruchs auf Familienzuschlag (§ 20 Abs. 2 und 5), und für die Anrechnung auf die Notstandshilfe ist nach den folgenden Absätzen vorzugehen.“
  * § 36a Abs 2 Satz 1: „Einkommen im Sinne dieses Bundesgesetzes ist das Einkommen gemäß § 2 Abs. 2 des Einkommensteuergesetzes 1988 (EStG 1988), BGBl. Nr. 400, in der jeweils geltenden Fassung, zuzüglich den Hinzurechnungen gemäß Abs. 3 und dem Pauschalierungsausgleich gemäß Abs. 4.“
  * § 36a Abs 2 Satz 2: „Einkommensteile, die mit dem festen Satz des § 67 des Einkommensteuergesetzes 1988 zu versteuern sind, bleiben außer Betracht.“
  * § 36a Abs 2 Satz 3: „Die Winterfeiertagsvergütung gemäß § 13j Bauarbeiter-Urlaubs- und Abfertigungsgesetz, BGBl. Nr. 414/1972, in der jeweils geltenden Fassung, bleibt außer Betracht.“
  * § 36a Abs 2 Satz 4: „Bezüge aus einer gesetzlichen Unfallversorgung sowie aus einer Unfallversorgung der Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen sind nur zur Hälfte zu berücksichtigen.“
  * § 36a Abs 3 Satz 1: „Dem Einkommen nach § 2 Abs. 2 EStG 1988 sind die folgenden Beträge hinzuzurechnen:“
  * § 36a Abs 3 Z 1: „Steuerfreie Bezüge gemäß § 3 Abs. 1 Z 4 lit. a und lit. e, Z 5 lit. a bis d, Z 8 bis 12, Z 22 bis 24 und Z 32 sowie § 29 Z 1 zweiter Satz EStG 1988;“
  * § 36a Abs 3 Z 2: „die Beträge nach den §§ 10, 18 Abs. 6 und 7, 24 Abs. 4 und 41 Abs. 3 EStG 1988, soweit sie bei der Ermittlung des Einkommens abgezogen wurden;“
  * § 36a Abs 3 Z 3: „Sonderunterstützungen nach dem Sonderunterstützungsgesetz, BGBl. Nr. 642/1973.“
  * § 36a Abs 4 Satz 1: „Bei der Ermittlung des Einkommens aus einem land(forst)wirtschaftlichen Betrieb gelten 3 vH des Einheitswertes als monatliches Einkommen.“
  * § 36a Abs 4 Satz 2: „Werden bei Einkünften aus einer anderen selbständigen Erwerbstätigkeit Gewinne nicht nach Führung ordnungsgemäßer Bücher oder Aufzeichnungen, sondern nach Durchschnittssätzen (§ 17 EStG 1988) ermittelt, sind diese Einkünfte um 10 vH zu erhöhen.“
  * § 36a Abs 5 Satz 1: „Das Einkommen ist wie folgt nachzuweisen:“
  * § 36a Abs 5 Z 1: „bei Personen, die zur Einkommensteuer veranlagt werden, durch die Vorlage des Einkommensteuerbescheides für das Kalenderjahr, in dem die Leistung nach diesem Bundesgesetz bezogen wird, und bis zum Vorliegen dieses Bescheides auf Grund einer jeweils monatlich im nachhinein abzugebenden Erklärung des selbständig Erwerbstätigen und geeigneter Nachweise;“
  * § 36a Abs 5 Z 2: „bei Einkünften aus nicht selbständiger Arbeit durch die Vorlage einer aktuellen Lohnbestätigung;“
  * § 36a Abs 5 Z 3: „bei Einkünften aus Land- und Forstwirtschaft durch Vorlage des zuletzt ergangenen Einheitswertbescheides;“
  * § 36a Abs 5 Z 4: „bei steuerfreien Bezügen durch eine Bestätigung der bezugsliquidierenden Stelle.“
  * § 36a Abs 6: „Über Sonderausgaben, allfällige steuerfreie Bezüge und Beträge gemäß Abs. 3 Z 2 ist eine Erklärung abzugeben.“
  * § 36a Abs 7 Satz 1: „Als monatliches Einkommen gilt bei durchgehender selbständiger Erwerbstätigkeit ein Zwölftel des sich ergebenden Jahreseinkommens, bei nur vorübergehender selbständiger Erwerbstätigkeit das anteilsmäßige Einkommen in den Monaten, in denen selbständige Erwerbstätigkeit vorlag.“
  * § 36a Abs 7 Satz 2: „Bis zum Vorliegen des Einkommensteuerbescheides für das betreffende Kalenderjahr ist das Einkommen in einem bestimmten Kalendermonat jeweils durch Zusammenrechnung des für diesen Kalendermonat nachgewiesenen Einkommens mit den für frühere Kalendermonate desselben Kalenderjahres nachgewiesenen Einkommen geteilt durch die Anzahl der Monate im Kalenderjahr, für die eine Einkommenserklärung vorliegt, zu ermitteln.“
* **Art. 2 § 36b AlVG:**
  * § 36b Abs 1 Satz 1: „Der Umsatz wird auf Grund des Umsatzsteuerbescheides für das Kalenderjahr, in dem die Leistung nach diesem Bundesgesetz bezogen wird, festgestellt.“
  * § 36b Abs 1 Satz 2: „Bis zum Vorliegen dieses Bescheides ist der Umsatz auf Grund einer jeweils monatlich im nachhinein abzugebenden Erklärung des selbständig Erwerbstätigen und geeigneter Nachweise festzustellen.“
  * § 36b Abs 2 Satz 1: „Als monatlicher Umsatz gilt bei durchgehender selbständiger Erwerbstätigkeit ein Zwölftel des sich ergebenden Jahresumsatzes, bei nur vorübergehender selbständiger Erwerbstätigkeit der anteilsmäßige Umsatz in den Monaten, in denen selbständige Erwerbstätigkeit vorlag.“
  * § 36b Abs 2 Satz 2: „Bis zum Vorliegen des Umsatzsteuerbescheides für das betreffende Kalenderjahr ist der Umsatz in einem bestimmten Kalendermonat jeweils durch Zusammenrechnung des für diesen Kalendermonat nachgewiesenen Umsatzes mit den für frühere Kalendermonate desselben Kalenderjahres nachgewiesenen Umsätzen geteilt durch die Anzahl der Monate im Kalenderjahr, für die eine Umsatzerklärung vorliegt, zu ermitteln.“
* **Art. 2 § 36c AlVG:**
  * § 36c Abs 1: „Personen, deren Einkommen oder Umsatz zur Feststellung des Anspruches auf Leistungen nach diesem Bundesgesetz heranzuziehen ist, haben die erforderlichen Erklärungen und Nachweise auf Verlangen der regionalen Geschäftsstelle abzugeben bzw. vorzulegen.“
  * § 36c Abs 2: „Arbeitgeber, bezugsliquidierende und sonstige Stellen, die Beträge im Sinne des § 36a Abs. 2 und 3 anweisen, haben alle Angaben, die zur Feststellung des Einkommens notwendig sind, binnen vier Wochen ab Aufforderung durch die regionale Geschäftsstelle mitzuteilen.“
  * § 36c Abs 3: „Die gemäß Abs. 1 und 2 bescheidmäßig festgestellten Verpflichtungen können von den Vollstreckungsbehörden nach dem Verwaltungsvollstreckungsgesetz 1991 (VVG), BGBl. Nr. 53, erzwungen werden.“
  * § 36c Abs 4 Satz 1: „Die Abgabenbehörden haben für Personen, deren Einkommen bzw. Umsatz zur Feststellung des Anspruches auf Leistungen nach diesem Bundesgesetz heranzuziehen ist, im Rahmen ihres Wirkungsbereiches im Ermittlungsverfahren festgestellte und für die Abgabenfestsetzung bedeutsame Daten über Anfrage den regionalen Geschäftsstellen bekanntzugeben, wenn die obgenannten Personen ihrer Mitwirkungspflicht im Verfahren nicht oder nicht ausreichend nachgekommen sind oder begründete Zweifel an der Richtigkeit der Angaben bestehen.“
  * § 36c Abs 4 Satz 2: „Die abgabenrechtliche Geheimhaltungspflicht des § 48a der Bundesabgabenordnung, BGBl. Nr. 194/1961, gilt sinngemäß.“
  * § 36c Abs 4 Satz 3: „Die nach diesem Bundesgesetz jeweils zuständigen Stellen sind zur Einstellung, Rückforderung oder Gewährung einer Leistung berechtigt, Transparenzportalabfragen nach § 32 Abs. 5 Transparenzdatenbankgesetz 2012 – TDBG 2012, BGBl. I Nr. 99/2012, durchzuführen.“
  * § 36c Abs 5: „Personen, deren Einkommen oder Umsatz aus selbständiger Erwerbstätigkeit für die Beurteilung des Anspruches auf eine Leistung nach diesem Bundesgesetz herangezogen wurde, sind verpflichtet, den Einkommen- bzw. den Umsatzsteuerbescheid für das Kalenderjahr, in dem die Leistung bezogen wurde, binnen zwei Wochen nach dessen Erlassung der zuständigen regionalen Geschäftsstelle vorzulegen.“
  * § 36c Abs 6: „Wenn der Leistungsbezieher oder dessen Angehöriger (Lebensgefährte) keine Nachweise nach § 36a Abs. 5 und § 36b Abs. 2 vorlegt bzw. keine Erklärung nach § 36a Abs. 6 und § 36b Abs. 2 abgibt, so ist für den Leistungsbezieher kein geringfügiges Einkommen anzunehmen bzw. kein Anspruch des Leistungsbeziehers auf Familienzuschlag und auf Notstandshilfe gegeben.“
* **Art. 2 § 37 AlVG:**
  * § 37 Satz 1: „Wenn der Arbeitslose den Bezug der Notstandshilfe unterbricht, kann ihm innerhalb von fünf Jahren, gerechnet vom Tag des letzten Bezuges der Notstandshilfe, der Fortbezug der Notstandshilfe gewährt werden, sofern er die sonstigen Bedingungen für die Gewährung der Notstandshilfe erfüllt.“
  * § 37 Satz 2: „Die vorstehende Frist verlängert sich darüber hinaus um Zeiträume gemäß § 15 und gemäß § 81 Abs. 10.“
* **Art. 2 § 38 AlVG:**
  * § 38: „Soweit in diesem Abschnitt nichts anderes bestimmt ist, sind auf die Notstandshilfe die Bestimmungen des Abschnittes 1 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §35“, „AlVG §36a“, „AlVG §36b“, „AlVG §36c“, „AlVG §37“ und „AlVG §38“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): je 0 Treffer, das heißt nur: unter dieser Norm ist im RIS (Justiz) nichts verzeichnet. Nicht abgefragt: VwGH und VfGH (zur Einkommensermittlung wäre die VwGH-Rechtsprechung die wichtigere Quelle).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 36a Abs 2 Satz 2 bis 4: Der Text sagt nicht, ob die ausgenommenen Teile (feste Steuersätze nach § 67 EStG, Winterfeiertagsvergütung) und die Unfallversorgungsbezüge im Einkommen nach § 2 Abs 2 EStG oder in den Hinzurechnungen stehen. Das Modell nimmt an, dass sie in der Summe aus Einkommen und Hinzurechnungen enthalten sind und von ihr abzuziehen sind (`NotstandshilfeEinkommen.einkommen_beispiele`).
* § 36a Abs 2 Satz 4 und Abs 3 Z 1: Geldleistungen aus einer gesetzlichen Unfallversorgung sind nach § 3 Abs 1 Z 4 lit c EStG 1988 (Fassung vom 22. Dezember 2026) steuerfrei, und Abs 3 Z 1 nennt von Z 4 nur lit a und lit e. Sie stehen daher weder im Einkommen nach § 2 Abs 2 EStG noch in den genannten Hinzurechnungen. **Lesart:** Weil Abs 2 Satz 4 sie zur Hälfte berücksichtigt, nimmt der Aufrufer sie voll in die Summe (etwa als Teil von `hinzurechnungen`); das Modell zieht dann die Hälfte ab. Ein Bezug, der in keiner Summe steht, darf nicht als `unfallversorgungBezuege` eingegeben werden.
* § 36a Abs 2 Satz 4: „nur zur Hälfte“: Bei ungeradem Cent-Betrag bleibt die kleinere Hälfte (abgerundet) im Einkommen; eine Rundungsregel nennt der Text nicht.
* § 36a Abs 4 Satz 1: 3 vH des Einheitswertes gelten „als monatliches Einkommen“; das Modell rechnet abgerundet auf Cent und lässt offen, wie dieser Monatswert mit dem Jahreseinkommen aus anderen Quellen zusammenwirkt (`NotstandshilfeEinkommen.lfMonatseinkommen_beispiel`).
* § 36a Abs 7 Satz 1: „das anteilsmäßige Einkommen in den Monaten, in denen selbständige Erwerbstätigkeit vorlag“: Das Modell verteilt das Jahreseinkommen gleichmäßig auf diese Monate (`NotstandshilfeEinkommen.monatswert_beispiele`).
* § 36a Abs 7 Satz 2: Zähler („nachgewiesene Einkommen“) und Nenner („Anzahl der Monate im Kalenderjahr, für die eine Einkommenserklärung vorliegt“) knüpfen an verschiedene Merkmale an; das Modell führt beide getrennt als Eingabe (`NotstandshilfeEinkommen.vorlaeufiger_monatswert_beispiele`).
* § 36c Abs 2 und 5: Der Text sagt nicht, ob die Fristen „vier Wochen ab Aufforderung“ und „binnen zwei Wochen nach dessen Erlassung“ nach § 33 Abs 2 AVG (Verschiebung auf den nächsten Werktag) laufen. Das Modell wendet § 33 Abs 2 AVG an, weil die Mitteilungen im Verfahren vor dem Arbeitsmarktservice zu erstatten sind; zur Frist des Abs 5, die an die Erlassung eines Steuerbescheids anknüpft, ist keine Rechtsprechung abgefragt (`NotstandshilfeEinkommen.mitteilungsfrist_beispiele`, `NotstandshilfeEinkommen.vorlagefrist_beispiele`).
* § 36c Abs 4 Satz 3: Für andere Anlässe als Einstellung, Rückforderung oder Gewährung sagt der Text nichts über das Recht zur Abfrage; das Modell gibt „nicht geregelt“, nicht „verboten“ (`NotstandshilfeEinkommen.abfrage_beispiele`).
* § 36c Abs 6: Der Text verbindet „kein geringfügiges Einkommen anzunehmen bzw. kein Anspruch des Leistungsbeziehers auf Familienzuschlag und auf Notstandshilfe gegeben“; das Modell ordnet sie den drei Zwecken des § 36a Abs 1 der Reihe nach zu (`NotstandshilfeEinkommen.folge_beispiele`).
* § 37: „kann ihm innerhalb von fünf Jahren ... der Fortbezug ... gewährt werden“: Das Modell prüft den Stichtag als Tag der Gewährung. Die Gegenlesart bezieht die Frist auf die Antragstellung (eine Parteihandlung, deren Fristende ein freier Tag nach § 33 Abs 2 AVG auf den nächsten Werktag verschieben würde); der Text spricht von „gewährt werden“, das Modell folgt ihm (`NotstandshilfeEinkommen.fortbezug_beispiele`).
* § 37 Satz 2: „verlängert sich darüber hinaus“ legt die Reihenfolge fest: zuerst fünf Jahre, dann die Tage nach § 15 und § 81 Abs 10 (`NotstandshilfeEinkommen.verlaengerung_nach_fuenf_jahren`). Das ältere Modul `AlVG.Notstandshilfe` rechnet die parallele Fünfjahresfrist des § 33 Abs 4 in Monaten (60 Monate plus Verlängerung), dieses Modul in Jahren plus Tagen; die Ergebnisse stimmen ohne Verlängerung überein, die Einheiten sind verschieden.
* § 36a Abs 4 Satz 2: Der Pauschalierungsausgleich gilt nur für eine andere selbständige Erwerbstätigkeit, nicht für die Land- und Forstwirtschaft (Satz 1); das Modell fragt das mit einem eigenen Parameter ab (`NotstandshilfeEinkommen.pauschalierung_beispiele`).
* § 37: Ob die Fünfjahresfrist eine Frist im Verfahren (Verschiebung nach § 33 Abs 2 AVG) oder eine materiell-rechtliche Höchstfrist ist, sagt der Text nicht. Das Modell behandelt sie als Höchstfrist ohne Verschiebung, weil sie von einem vergangenen Ereignis zurückgerechnet wird und keine Handlungsfrist ist; die Verlängerung um Zeiträume nach § 15 und § 81 Abs 10 hängt es nach dem Ende der fünf Jahre an (`NotstandshilfeEinkommen.fortbezug_beispiele`).
* § 37: Was nach Ablauf der Frist gilt, sagt der Text nicht ausdrücklich; das Modell gibt „außerhalb der Frist“, das heißt nur: der Fortbezug nach § 37 ist nicht vorgesehen, nicht „ausgeschlossen“ schlechthin.
* § 35: Der Zeitraum von „52 Wochen“ wird als 364 Tage mit beiden Randtagen gezählt (`NotstandshilfeEinkommen.zeitraum_beispiele`).

## Befunde

* **52-Wochen-Grenze mit beidseitigen Grenzfällen (`NotstandshilfeEinkommen.zeitraum_beispiele`).**
* **Einkommen aus Einkommen nach EStG, Ausnahmen, Hinzurechnungen und Pauschalierungsausgleich (`NotstandshilfeEinkommen.einkommen_beispiele`, `NotstandshilfeEinkommen.lfMonatseinkommen_beispiel`, `NotstandshilfeEinkommen.pauschalierung_beispiele`).**
* **Nachweisart je Einkunftsart und Grundlage (Bescheid, Erklärung, keine) für Einkommen und Umsatz (`NotstandshilfeEinkommen.nachweisart_beispiele`, `NotstandshilfeEinkommen.grundlage_beispiele`).**
* **Monatswerte bei durchgehender und vorübergehender Tätigkeit und vorläufiger Monatswert (`NotstandshilfeEinkommen.monatswert_beispiele`, `NotstandshilfeEinkommen.vorlaeufiger_monatswert_beispiele`).**
* **Fristen der Mitteilung und der Vorlage mit Verschiebung auf den nächsten Werktag (`NotstandshilfeEinkommen.mitteilungsfrist_beispiele`, `NotstandshilfeEinkommen.vorlagefrist_beispiele`).**
* **Folge fehlender Nachweise je Zweck (`NotstandshilfeEinkommen.folge_beispiele`).**
* **Fortbezug innerhalb von fünf Jahren mit Verlängerung (`NotstandshilfeEinkommen.fortbezug_beispiele`).**

**Annahmen:** (1) Beträge sind Cent; Teilungen runden ab (Rundung nennt der Text nicht). (2) Die ausgenommenen Teile und die Unfallversorgungsbezüge sind in der Summe aus Einkommen nach § 2 Abs 2 EStG und Hinzurechnungen enthalten. (3) Ob eine Person „selbständig erwerbstätig“ ist und welche Einkunftsart vorliegt, ist feststehende Eingabe. (4) Verluste bei der Erhöhung nach Abs 4 Satz 2 sind nicht modelliert (Einkünfte sind nicht negativ).

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen), nach der Überarbeitung aus der Prüfung: 110 Mutanten, 103 gültig, 102 getötet, 1 überlebt, 7 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Überlebender: `monatswert`, `0 < n` zu `0 ≤ n`: gleichwertig, weil die Ganzzahldivision durch 0 in Lean 0 ergibt und damit dasselbe wie der Zweig „sonst 0“; der Fall „n gleich 1“ ist durch einen eigenen Beispielsatz gebunden. Die Reihenfolge der Fünfjahresfrist und der Verlängerung in § 37 ist durch `verlaengerung_nach_fuenf_jahren` gebunden (der Mutant mit vertauschter Reihenfolge der Rechnung wird dort getötet).

## Nicht modelliert

* @nicht-modelliert art2p36c/abs1: Pflicht zur Abgabe von Erklärungen und Nachweisen auf Verlangen: Mitwirkungspflicht; die Rechtsfolge des Unterlassens steht in Abs 6 und ist modelliert.
* @nicht-modelliert art2p36c/abs3: Erzwingung der bescheidmäßig festgestellten Verpflichtungen nach dem Verwaltungsvollstreckungsgesetz 1991: Vollstreckungsrecht ohne Rechenfolge.
* @nicht-modelliert art2p36c/abs4/satz2: Die abgabenrechtliche Geheimhaltungspflicht des § 48a BAO gilt sinngemäß: Verweis auf eine Vorschrift außerhalb dieses Gesetzes.
* @nicht-modelliert art2p38/t1: Sinngemäße Anwendung der Bestimmungen des Abschnitts 1 auf die Notstandshilfe: Verweisnorm; welche Bestimmungen „sinngemäß“ passen, ist Auslegung, und Abschnitt 1 steht in anderen Modulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35, 36a, 36b, 36c, 37, 38 AlVG | `einkommen_beispiele`, `mitteilungsfrist_beispiele`, `fortbezug_beispiele`

namespace AustrianLawLean.AlVG.NotstandshilfeEinkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen rechtzeitigMitPostlauf tagNr kalender2026)

/-! ## § 35: Gewährungszeitraum -/

/-- § 35: Die Notstandshilfe wird für einen bestimmten Zeitraum gewährt, der 52 Wochen (364 Tage) nicht übersteigt; `beginn` und `ende` sind die
    Randtage und zählen mit. Die Grenze ist eine Höchstdauer, keine Handlungsfrist; ein freier Endtag verschiebt sich nicht (kein § 33 Abs 2 AVG).
    @key art2p35/t1 -/
def gewaehrungszeitraumZulaessig (beginn ende : Datum) : Bool :=
  Datum.le beginn ende && Datum.toTag ende + 1 ≤ Datum.toTag beginn + 52 * 7

theorem zeitraum_beispiele :
    -- 364 Tage (1. 1. bis 30. 12. 2026) sind zulässig, 365 Tage (bis 31. 12. 2026) nicht
    gewaehrungszeitraumZulaessig ⟨2026, 1, 1⟩ ⟨2026, 12, 30⟩ = true ∧
    gewaehrungszeitraumZulaessig ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = false ∧
    -- ein einziger Tag; Ende vor Beginn ist kein Zeitraum
    gewaehrungszeitraumZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    gewaehrungszeitraumZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false := by
  decide +kernel

/-! ## § 36a: Einkommen -/

/-- Die Zwecke des § 36a Abs 1: Feststellung des Einkommens für die Arbeitslosigkeit (§ 12 Abs 6), für den Anspruch auf Familienzuschlag (§ 20 Abs 2
    und 5) und für die Anrechnung auf die Notstandshilfe. Die Absätze 2 bis 7 gelten einheitlich für alle drei Zwecke.
    @key art2p36a/abs1 -/
inductive Zweck where
  | arbeitslosigkeit
  | familienzuschlag
  | notstandshilfe
  deriving DecidableEq, Repr

/-- Abs 3: Dem Einkommen nach § 2 Abs 2 EStG 1988 hinzuzurechnen sind (Z 1) die steuerfreien Bezüge nach den genannten Bestimmungen des EStG 1988,
    (Z 2) die Beträge nach den §§ 10, 18 Abs 6 und 7, 24 Abs 4 und 41 Abs 3 EStG 1988, soweit sie bei der Ermittlung des Einkommens abgezogen
    wurden, und (Z 3) Sonderunterstützungen nach dem Sonderunterstützungsgesetz.
    @key art2p36a/abs3/satz1, art2p36a/abs3/z1, art2p36a/abs3/z2, art2p36a/abs3/z3 -/
def hinzurechnung (steuerfreieBezuege abgezogeneBetraege sonderunterstuetzungen : Nat) : Nat :=
  steuerfreieBezuege + abgezogeneBetraege + sonderunterstuetzungen

/-- Die Eingaben der Einkommensfeststellung (Jahreswerte in Cent). -/
structure Posten where
  /-- Einkommen gemäß § 2 Abs 2 EStG 1988. -/
  einkommenEStG : Int
  /-- Hinzurechnungen nach Abs 3 (Summe der Z 1 bis 3). -/
  hinzurechnungen : Nat
  /-- Pauschalierungsausgleich nach Abs 4. -/
  pauschalierungsausgleich : Nat
  /-- Teile, die mit dem festen Satz des § 67 EStG 1988 zu versteuern sind (in der Summe enthalten). -/
  festerSatzBezuege : Nat
  /-- Winterfeiertagsvergütung nach § 13j BUAG (in der Summe enthalten). -/
  winterfeiertagsverguetung : Nat
  /-- Bezüge aus gesetzlicher Unfallversorgung und aus Unfallversorgung der Versorgungs- und Unterstützungseinrichtungen der Kammern der
      selbständig Erwerbstätigen, voll (in der Summe enthalten). -/
  unfallversorgungBezuege : Nat
  deriving Repr

/-- Abs 2 Satz 4: Unfallversorgungsbezüge sind nur zur Hälfte zu berücksichtigen (abgerundet). -/
def unfallHaelfte (betrag : Nat) : Nat := betrag / 2

/-- Abs 2: Einkommen im Sinn des AlVG ist das Einkommen nach § 2 Abs 2 EStG 1988 zuzüglich der Hinzurechnungen nach Abs 3 und des Pauschalierungsausgleichs
    nach Abs 4; Einkommensteile mit festem Steuersatz nach § 67 EStG und die Winterfeiertagsvergütung bleiben außer Betracht, Unfallversorgungsbezüge
    zählen nur zur Hälfte.
    @key art2p36a/abs2/satz1, art2p36a/abs2/satz2, art2p36a/abs2/satz3, art2p36a/abs2/satz4 -/
def einkommen (p : Posten) : Int :=
  p.einkommenEStG + p.hinzurechnungen + p.pauschalierungsausgleich - p.festerSatzBezuege - p.winterfeiertagsverguetung
    - (p.unfallversorgungBezuege - unfallHaelfte p.unfallversorgungBezuege)

/-- Beispielposten: Einkommen 1 200 000 Cent, sonst nichts. -/
def beispielPosten : Posten :=
  { einkommenEStG := 1200000, hinzurechnungen := 0, pauschalierungsausgleich := 0, festerSatzBezuege := 0, winterfeiertagsverguetung := 0,
    unfallversorgungBezuege := 0 }

theorem einkommen_beispiele :
    einkommen beispielPosten = 1200000 ∧
    -- Hinzurechnung (Z 1 bis 3 zusammen) und Pauschalierungsausgleich erhöhen
    einkommen { beispielPosten with hinzurechnungen := hinzurechnung 10000 20000 30000 } = 1260000 ∧
    einkommen { beispielPosten with pauschalierungsausgleich := 5000 } = 1205000 ∧
    -- feste Sätze und Winterfeiertagsvergütung bleiben außer Betracht
    einkommen { beispielPosten with festerSatzBezuege := 100000 } = 1100000 ∧
    einkommen { beispielPosten with winterfeiertagsverguetung := 7000 } = 1193000 ∧
    -- Unfallversorgung: nur die Hälfte zählt (gerade und ungerade Beträge)
    einkommen { beispielPosten with unfallversorgungBezuege := 10000 } = 1195000 ∧
    einkommen { beispielPosten with unfallversorgungBezuege := 10001 } = 1194999 := by
  decide

/-- Abs 4 Satz 1: Bei Einkommen aus einem land(forst)wirtschaftlichen Betrieb gelten 3 vH des Einheitswertes (in Cent) als monatliches Einkommen
    (abgerundet auf Cent).
    @key art2p36a/abs4/satz1 -/
def lfMonatseinkommen (einheitswert : Nat) : Nat := einheitswert * 3 / 100

theorem lfMonatseinkommen_beispiel :
    lfMonatseinkommen 1000000 = 30000 ∧ lfMonatseinkommen 33 = 0 ∧ lfMonatseinkommen 34 = 1 := by
  decide

/-- Abs 4 Satz 2: Werden bei Einkünften aus einer anderen selbständigen Erwerbstätigkeit die Gewinne nach Durchschnittssätzen (§ 17 EStG 1988) ermittelt,
    sind die Einkünfte um 10 vH zu erhöhen (Pauschalierungsausgleich, abgerundet auf Cent).
    Der Satz gilt nur für eine andere selbständige Erwerbstätigkeit; für Land- und Forstwirtschaft gilt Satz 1 (3 vH des Einheitswertes), daher
    `andereSelbstaendigeErwerbstaetigkeit` (sonst 0).
    @key art2p36a/abs4/satz2 -/
def pauschalierungsausgleich (einkuenfte : Nat) (andereSelbstaendigeErwerbstaetigkeit nachDurchschnittssaetzen : Bool) : Nat :=
  if andereSelbstaendigeErwerbstaetigkeit && nachDurchschnittssaetzen then einkuenfte / 10 else 0

theorem pauschalierung_beispiele :
    pauschalierungsausgleich 500000 true true = 50000 ∧ pauschalierungsausgleich 500000 true false = 0 ∧
    pauschalierungsausgleich 9 true true = 0 ∧ pauschalierungsausgleich 10 true true = 1 ∧
    -- Land- und Forstwirtschaft: kein Pauschalierungsausgleich nach Satz 2
    pauschalierungsausgleich 500000 false true = 0 := by
  decide

/-- Die Einkunftsarten des Abs 5 Z 1 bis 4. -/
inductive Einkunftsart where
  /-- Z 1: Zur Einkommensteuer veranlagte Person. -/
  | veranlagt
  /-- Z 2: Einkünfte aus nichtselbständiger Arbeit. -/
  | nichtSelbstaendig
  /-- Z 3: Einkünfte aus Land- und Forstwirtschaft. -/
  | landForstwirtschaft
  /-- Z 4: Steuerfreie Bezüge. -/
  | steuerfreierBezug
  deriving DecidableEq, Repr

/-- Die Nachweise des Abs 5. -/
inductive Nachweis where
  | einkommensteuerbescheid
  /-- Bis zum Vorliegen des Bescheids: monatliche Erklärung des selbständig Erwerbstätigen und geeignete Nachweise. -/
  | monatlicheErklaerungUndNachweise
  | lohnbestaetigung
  | einheitswertbescheid
  | bestaetigungBezugsliquidierendeStelle
  deriving DecidableEq, Repr

/-- Abs 5: Das Einkommen ist je Einkunftsart so nachzuweisen; bei veranlagten Personen durch den Einkommensteuerbescheid für das Kalenderjahr des
    Leistungsbezugs, bis dahin durch monatliche Erklärung und Nachweise.
    @key art2p36a/abs5/satz1, art2p36a/abs5/z1, art2p36a/abs5/z2, art2p36a/abs5/z3, art2p36a/abs5/z4 -/
def nachweisart (a : Einkunftsart) (bescheidVorliegt : Bool) : Nachweis :=
  match a with
  | .veranlagt => if bescheidVorliegt then .einkommensteuerbescheid else .monatlicheErklaerungUndNachweise
  | .nichtSelbstaendig => .lohnbestaetigung
  | .landForstwirtschaft => .einheitswertbescheid
  | .steuerfreierBezug => .bestaetigungBezugsliquidierendeStelle

theorem nachweisart_beispiele :
    nachweisart .veranlagt true = .einkommensteuerbescheid ∧
    nachweisart .veranlagt false = .monatlicheErklaerungUndNachweise ∧
    nachweisart .nichtSelbstaendig true = .lohnbestaetigung ∧
    nachweisart .landForstwirtschaft false = .einheitswertbescheid ∧
    nachweisart .steuerfreierBezug false = .bestaetigungBezugsliquidierendeStelle := by
  decide

/-- Abs 6: Die Erklärung über Sonderausgaben, allfällige steuerfreie Bezüge und Beträge nach Abs 3 Z 2. `none` bei den steuerfreien Bezügen heißt:
    es gibt keine. -/
structure Erklaerung where
  sonderausgaben : Bool
  steuerfreieBezuege : Option Bool
  betraegeAbs3Z2 : Bool
  deriving Repr

/-- Abs 6: Die Erklärung ist vollständig, wenn alle drei Gegenstände erklärt sind (steuerfreie Bezüge nur, soweit es welche gibt).
    @key art2p36a/abs6 -/
def erklaerungVollstaendig (e : Erklaerung) : Bool :=
  e.sonderausgaben && e.betraegeAbs3Z2 && e.steuerfreieBezuege.getD true

theorem erklaerung_beispiele :
    erklaerungVollstaendig ⟨true, some true, true⟩ = true ∧
    erklaerungVollstaendig ⟨true, none, true⟩ = true ∧
    erklaerungVollstaendig ⟨true, some false, true⟩ = false ∧
    erklaerungVollstaendig ⟨false, none, true⟩ = false ∧
    erklaerungVollstaendig ⟨true, none, false⟩ = false := by
  decide

/-- Die Grundlage, auf der Einkommen (§ 36a Abs 5 Z 1) oder Umsatz (§ 36b Abs 1) festgestellt wird. -/
inductive Grundlage where
  /-- Der Steuerbescheid für das Kalenderjahr des Leistungsbezugs. -/
  | bescheid
  /-- Bis zum Vorliegen des Bescheids die monatlich im Nachhinein abgegebene Erklärung samt Nachweisen. -/
  | erklaerung
  /-- Weder Bescheid noch Erklärung: § 36c Abs 6 regelt die Folge. -/
  | keine
  deriving DecidableEq, Repr

/-- § 36b Abs 1: Der Umsatz wird auf Grund des Umsatzsteuerbescheids für das Kalenderjahr des Leistungsbezugs festgestellt, bis dahin auf Grund der
    monatlichen Erklärung und geeigneter Nachweise; ebenso das Einkommen nach § 36a Abs 5 Z 1.
    @key art2p36b/abs1/satz1, art2p36b/abs1/satz2 -/
def grundlage (bescheidVorliegt erklaerungVorliegt : Bool) : Grundlage :=
  if bescheidVorliegt then .bescheid else if erklaerungVorliegt then .erklaerung else .keine

theorem grundlage_beispiele :
    grundlage true true = .bescheid ∧ grundlage true false = .bescheid ∧
    grundlage false true = .erklaerung ∧ grundlage false false = .keine := by
  decide

/-- Wie lange die selbständige Erwerbstätigkeit im Kalenderjahr bestand. -/
inductive Taetigkeit where
  /-- Durchgehend. -/
  | durchgehend
  /-- Nur vorübergehend, in dieser Zahl von Monaten. -/
  | voruebergehend (monate : Nat)
  deriving DecidableEq, Repr

/-- § 36a Abs 7 Satz 1 und § 36b Abs 2 Satz 1: Als monatliches Einkommen (Umsatz) gilt bei durchgehender selbständiger Erwerbstätigkeit ein Zwölftel
    des Jahreswerts, bei nur vorübergehender das anteilsmäßige Einkommen in den Monaten mit Tätigkeit (Lesart: der Jahreswert gleichmäßig auf diese
    Monate verteilt, abgerundet). In einem Monat ohne Tätigkeit gibt es keinen Wert aus dieser Tätigkeit.
    @key art2p36a/abs7/satz1, art2p36b/abs2/satz1 -/
def monatswert (jahreswert : Int) (t : Taetigkeit) (imMonatTaetig : Bool) : Int :=
  match t with
  | .durchgehend => jahreswert / 12
  | .voruebergehend n => if imMonatTaetig && 0 < n then jahreswert / n else 0

theorem monatswert_beispiele :
    monatswert 1200000 .durchgehend true = 100000 ∧
    monatswert 1200000 (.voruebergehend 4) true = 300000 ∧
    monatswert 1200000 (.voruebergehend 4) false = 0 ∧
    monatswert 1200000 (.voruebergehend 1) true = 1200000 ∧
    monatswert 1200000 (.voruebergehend 12) true = monatswert 1200000 .durchgehend true := by
  decide

/-- § 36a Abs 7 Satz 2 und § 36b Abs 2 Satz 2: Bis zum Vorliegen des Steuerbescheids ist der Wert eines Kalendermonats die Summe des für diesen und die
    früheren Monate desselben Kalenderjahres nachgewiesenen Einkommens (Umsatzes), geteilt durch die Zahl der Monate, für die eine Erklärung vorliegt
    (abgerundet). Liegt für keinen Monat eine Erklärung vor, gibt es keinen Wert (`none`).
    @key art2p36a/abs7/satz2, art2p36b/abs2/satz2 -/
def vorlaeufigerMonatswert (nachgewiesenSumme : Int) (monateMitErklaerung : Nat) : Option Int :=
  if monateMitErklaerung = 0 then none else some (nachgewiesenSumme / monateMitErklaerung)

theorem vorlaeufiger_monatswert_beispiele :
    vorlaeufigerMonatswert 300000 3 = some 100000 ∧
    vorlaeufigerMonatswert 300000 1 = some 300000 ∧
    vorlaeufigerMonatswert 300000 0 = none ∧
    vorlaeufigerMonatswert 0 2 = some 0 := by
  decide

/-! ## § 36c: Mitwirkung, Fristen, Datenweitergabe -/

/-- Abs 2: Die Mitteilung der Arbeitgeber und sonstigen Stellen ist binnen vier Wochen ab Aufforderung zu erstatten. Die Frist läuft im Verfahren vor dem
    Arbeitsmarktservice; ein freier Endtag verschiebt sich auf den nächsten Werktag (§ 33 Abs 2 AVG).
    @key art2p36c/abs2 -/
def mitteilungsfristEnde (k : Kalender) (aufforderung : Tag) : Tag := fristEndeWochen k aufforderung 4

/-- Abs 2: Die Mitteilung ist rechtzeitig, wenn sie spätestens am Endtag zur Post gegeben wird (§ 33 Abs 3 AVG). -/
def mitteilungRechtzeitig (k : Kalender) (aufforderung uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (mitteilungsfristEnde k aufforderung) uebergabe

theorem mitteilungsfrist_beispiele :
    -- Montag 5. 1. 2026 plus vier Wochen: Montag 2. 2. 2026, Werktag, keine Verschiebung
    mitteilungsfristEnde kalender2026 (tagNr 2026 1 5) = tagNr 2026 2 2 ∧
    -- Samstag 5. 12. 2026 plus vier Wochen: Samstag 2. 1. 2027, verschoben auf Montag 4. 1. 2027
    mitteilungsfristEnde kalender2026 (tagNr 2026 12 5) = tagNr 2027 1 4 ∧
    -- Dienstag 10. 11. 2026 plus vier Wochen: Feiertag Dienstag 8. 12. 2026, verschoben auf 9. 12. 2026
    mitteilungsfristEnde kalender2026 (tagNr 2026 11 10) = tagNr 2026 12 9 ∧
    mitteilungRechtzeitig kalender2026 (tagNr 2026 11 10) (tagNr 2026 12 9) = true ∧
    mitteilungRechtzeitig kalender2026 (tagNr 2026 11 10) (tagNr 2026 12 10) = false := by
  decide +kernel

/-- Abs 5: Der Einkommen- bzw. Umsatzsteuerbescheid ist binnen zwei Wochen nach seiner Erlassung vorzulegen; Verschiebung nach § 33 Abs 2 AVG wie bei
    Abs 2.
    @key art2p36c/abs5 -/
def vorlagefristEnde (k : Kalender) (erlassung : Tag) : Tag := fristEndeWochen k erlassung 2

theorem vorlagefrist_beispiele :
    -- Dienstag 24. 11. 2026 plus zwei Wochen: Feiertag Dienstag 8. 12. 2026, verschoben auf 9. 12. 2026
    vorlagefristEnde kalender2026 (tagNr 2026 11 24) = tagNr 2026 12 9 ∧
    -- Mittwoch 4. 3. 2026 plus zwei Wochen: Mittwoch 18. 3. 2026
    vorlagefristEnde kalender2026 (tagNr 2026 3 4) = tagNr 2026 3 18 := by
  decide +kernel

/-- Das Ergebnis der Prüfung der Pflicht zur Datenweitergabe (Abs 4 Satz 1). -/
inductive Weitergabe where
  /-- Die Abgabenbehörde hat die Daten bekannt zu geben. -/
  | pflichtig
  /-- Satz 1 begründet keine Pflicht (keine Anfrage, oder die Voraussetzungen fehlen feststehend). -/
  | keinePflichtNachSatz1
  /-- Offen, weil der begründete Zweifel an den Angaben offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 4 Satz 1: Die Abgabenbehörden haben über Anfrage die festgestellten Daten bekannt zu geben, wenn die Person ihrer Mitwirkungspflicht nicht oder
    nicht ausreichend nachgekommen ist oder begründete Zweifel an der Richtigkeit der Angaben bestehen. Ohne Anfrage und bei feststehend fehlenden
    Voraussetzungen besteht keine Pflicht nach diesem Satz; ein feststehender Mitwirkungsmangel schlägt einen offenen Zweifel.
    @key art2p36c/abs4/satz1 -/
def weitergabe (anfrage mitwirkungMangelhaft : Bool) (begruendeterZweifel : Wertung) : Weitergabe :=
  if anfrage = false then .keinePflichtNachSatz1
  else if mitwirkungMangelhaft then .pflichtig
  else
    match begruendeterZweifel with
    | .ja => .pflichtig
    | .nein => .keinePflichtNachSatz1
    | .offen => .offen

theorem weitergabe_beispiele :
    weitergabe true true .nein = .pflichtig ∧ weitergabe true true .offen = .pflichtig ∧
    weitergabe true false .ja = .pflichtig ∧ weitergabe true false .nein = .keinePflichtNachSatz1 ∧
    weitergabe true false .offen = .offen ∧ weitergabe false true .ja = .keinePflichtNachSatz1 := by
  decide

/-- Die Anlässe, zu denen Transparenzportalabfragen erlaubt sind (Abs 4 Satz 3), und sonstige. -/
inductive AbfrageAnlass where
  | einstellung
  | rueckforderung
  | gewaehrung
  /-- Jeder andere Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Die Berechtigung zur Transparenzportalabfrage. -/
inductive Berechtigung where
  | berechtigt
  /-- Der Text regelt den Anlass nicht (weder erlaubt noch verboten). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Abs 4 Satz 3: Die zuständigen Stellen sind zur Einstellung, Rückforderung oder Gewährung einer Leistung berechtigt, Transparenzportalabfragen nach
    § 32 Abs 5 TDBG 2012 durchzuführen.
    @key art2p36c/abs4/satz3 -/
def abfrageBerechtigt : AbfrageAnlass → Berechtigung
  | .sonstiger => .nichtGeregelt
  | _ => .berechtigt

theorem abfrage_beispiele :
    abfrageBerechtigt .einstellung = .berechtigt ∧ abfrageBerechtigt .rueckforderung = .berechtigt ∧
    abfrageBerechtigt .gewaehrung = .berechtigt ∧ abfrageBerechtigt .sonstiger = .nichtGeregelt := by
  decide

/-- Ob eine Person ihre Nachweise oder Erklärung vorgelegt hat. -/
inductive Vorlage where
  | nichtErforderlich
  | vorgelegt
  | nichtVorgelegt
  deriving DecidableEq, Repr

/-- Die Mitwirkung einer Person (des Leistungsbeziehers oder seines Angehörigen, Lebensgefährten). -/
structure Mitwirkung where
  /-- Nachweise nach § 36a Abs 5 und § 36b Abs 2. -/
  nachweise : Vorlage
  /-- Erklärung nach § 36a Abs 6 und § 36b Abs 2. -/
  erklaerung : Vorlage
  deriving Repr

/-- Die Folge fehlender Nachweise. -/
inductive Folge where
  /-- Alle erforderlichen Nachweise und Erklärungen liegen vor: Abs 6 greift nicht. -/
  | unberuehrt
  /-- Für den Leistungsbezieher ist kein geringfügiges Einkommen anzunehmen (Zweck Arbeitslosigkeit). -/
  | keinGeringfuegigesEinkommen
  /-- Kein Anspruch auf Familienzuschlag oder auf Notstandshilfe. -/
  | keinAnspruch
  deriving DecidableEq, Repr

/-- Abs 6: Legen der Leistungsbezieher oder sein Angehöriger (Lebensgefährte) keine Nachweise vor oder geben sie keine Erklärung ab, so ist kein
    geringfügiges Einkommen anzunehmen (Arbeitslosigkeit) bzw. besteht kein Anspruch auf Familienzuschlag und auf Notstandshilfe.
    @key art2p36c/abs6 -/
def folgeFehlenderNachweise (z : Zweck) (bezieher angehoeriger : Mitwirkung) : Folge :=
  let fehlt := bezieher.nachweise = .nichtVorgelegt || bezieher.erklaerung = .nichtVorgelegt ||
    angehoeriger.nachweise = .nichtVorgelegt || angehoeriger.erklaerung = .nichtVorgelegt
  if fehlt then
    match z with
    | .arbeitslosigkeit => .keinGeringfuegigesEinkommen
    | .familienzuschlag => .keinAnspruch
    | .notstandshilfe => .keinAnspruch
  else .unberuehrt

/-- Beispiel: alles vorgelegt. -/
def vollstaendig : Mitwirkung := ⟨.vorgelegt, .vorgelegt⟩

theorem folge_beispiele :
    folgeFehlenderNachweise .notstandshilfe vollstaendig vollstaendig = .unberuehrt ∧
    folgeFehlenderNachweise .notstandshilfe ⟨.nichtVorgelegt, .vorgelegt⟩ vollstaendig = .keinAnspruch ∧
    folgeFehlenderNachweise .familienzuschlag vollstaendig ⟨.vorgelegt, .nichtVorgelegt⟩ = .keinAnspruch ∧
    folgeFehlenderNachweise .arbeitslosigkeit ⟨.vorgelegt, .nichtVorgelegt⟩ vollstaendig = .keinGeringfuegigesEinkommen ∧
    -- nicht erforderliche Nachweise (etwa kein Angehöriger) schaden nicht
    folgeFehlenderNachweise .notstandshilfe vollstaendig ⟨.nichtErforderlich, .nichtErforderlich⟩ = .unberuehrt := by
  decide

/-! ## § 37: Fortbezug -/

/-- Das Ergebnis der Prüfung des Fortbezugs. -/
inductive Fortbezug where
  /-- Innerhalb der Frist und mit erfüllten Bedingungen kann der Fortbezug gewährt werden (Ermessen: „kann“). -/
  | imErmessen
  /-- Die Frist ist abgelaufen: § 37 sieht den Fortbezug nicht vor. -/
  | ausserhalbDerFrist
  /-- Die sonstigen Bedingungen der Notstandshilfe fehlen feststehend. -/
  | bedingungenFehlen
  /-- Offen, weil die sonstigen Bedingungen offen sind. -/
  | offen
  deriving DecidableEq, Repr

/-- Satz 1 und 2: Das Ende der Frist: fünf Jahre vom Tag des letzten Bezugs, verlängert um die Tage der Zeiträume nach § 15 und § 81 Abs 10 (Eingabe).
    Eine Höchstfrist, die von einem vergangenen Ereignis zurückgerechnet wird; kein freier Endtag wird verschoben.
    @key art2p37/t1/satz2 -/
def fristEndeFortbezug (letzterBezug : Datum) (verlaengerungTage : Nat) : Datum :=
  Datum.plusTage (Datum.plusJahre letzterBezug 5) verlaengerungTage

/-- Satz 1: Unterbricht der Arbeitslose den Bezug der Notstandshilfe, kann ihm innerhalb von fünf Jahren, gerechnet vom Tag des letzten Bezugs, der
    Fortbezug gewährt werden, sofern er die sonstigen Bedingungen erfüllt. Die Fristüberschreitung ist feststehend und geht den offenen Bedingungen vor.
    @key art2p37/t1/satz1 -/
def fortbezug (letzterBezug stichtag : Datum) (verlaengerungTage : Nat) (bedingungen : Wertung) : Fortbezug :=
  if Datum.lt (fristEndeFortbezug letzterBezug verlaengerungTage) stichtag then .ausserhalbDerFrist
  else
    match bedingungen with
    | .ja => .imErmessen
    | .nein => .bedingungenFehlen
    | .offen => .offen

theorem fortbezug_beispiele :
    -- letzter Bezug 10. 3. 2024: die Frist endet am 10. 3. 2029
    fristEndeFortbezug ⟨2024, 3, 10⟩ 0 = ⟨2029, 3, 10⟩ ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2029, 3, 10⟩ 0 .ja = .imErmessen ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2029, 3, 11⟩ 0 .ja = .ausserhalbDerFrist ∧
    -- Verlängerung um 100 Tage (Zeiträume nach § 15): Ende 18. 6. 2029
    fristEndeFortbezug ⟨2024, 3, 10⟩ 100 = ⟨2029, 6, 18⟩ ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2029, 6, 18⟩ 100 .ja = .imErmessen ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2029, 6, 19⟩ 100 .ja = .ausserhalbDerFrist ∧
    -- Bedingungen: nein, offen; die Fristüberschreitung geht vor
    fortbezug ⟨2024, 3, 10⟩ ⟨2026, 1, 1⟩ 0 .nein = .bedingungenFehlen ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2026, 1, 1⟩ 0 .offen = .offen ∧
    fortbezug ⟨2024, 3, 10⟩ ⟨2030, 1, 1⟩ 0 .offen = .ausserhalbDerFrist ∧
    -- Klemmregel: letzter Bezug 29. 2. 2024, fünf Jahre später gibt es keinen 29. 2.
    fristEndeFortbezug ⟨2024, 2, 29⟩ 0 = ⟨2029, 2, 28⟩ := by
  decide +kernel

/-- Satz 2 („darüber hinaus“): Die Verlängerung kommt nach den fünf Jahren dazu, nicht vor ihnen. Beim letzten Bezug am 28. 2. 2024 und einem
    Verlängerungstag liegt das Ende am 1. 3. 2029, nicht am 28. 2. 2029 (fünf Jahre nach dem verlängerten 29. 2. 2024). -/
theorem verlaengerung_nach_fuenf_jahren :
    fristEndeFortbezug ⟨2024, 2, 28⟩ 1 = ⟨2029, 3, 1⟩ ∧ fristEndeFortbezug ⟨2024, 2, 28⟩ 1 ≠ ⟨2029, 2, 28⟩ := by
  decide +kernel

end AustrianLawLean.AlVG.NotstandshilfeEinkommen
