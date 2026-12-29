import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Arbeitslosigkeit (Art. 2 § 12 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 12 (`NOR40273685`).

§ 12 AlVG bestimmt, wer „arbeitslos“ ist: Beendigung der Erwerbstätigkeit ohne neue (Abs 1), geringfügige Erwerbstätigkeit in fünf Konstellationen (Abs 2), die Ausschlüsse (Abs 3), die Ausnahme für kurze Ausbildungen (Abs 4), Maßnahmen des Arbeitsmarktservice (Abs 5), die Grenzen der Geringfügigkeit (Abs 6) und Sonderfälle (Abs 7 bis 10). Das Modul rechnet die Schwellen (26 und 52 Wochen, 365 Tage, 62 Tage, 25 Stunden, 3 vH, 11,1 vH) mit beidseitigen Grenzfällen; die Frage, ob jemand in einem Dienstverhältnis „steht“ oder selbständig erwerbstätig ist, kommt als Tatsache herein. Die Geringfügigkeitsgrenze des § 5 Abs 2 ASVG ist ein Parameter (`ASVG.Pflichtversicherung`). Das Dienstverhältnis aus der Sicht der Versicherung (§ 1) steht in `AlVG.Versicherungspflicht`.

Zitate:
* **Art. 2 § 12 AlVG:**
  * § 12 Abs 1 Satz 1: „Arbeitslos ist, wer“
  * § 12 Abs 1 Z 1: „eine der Arbeitslosenversicherung unterliegende (unselbständige oder selbständige) Erwerbstätigkeit (Beschäftigung), bei einer Arbeitslosenversicherung gemäß § 1a sämtliche dieser Erwerbstätigkeiten (Beschäftigungen) beendet hat,“
  * § 12 Abs 1 Z 2: „nicht mehr der Pflichtversicherung in der Pensionsversicherung unterliegt oder dieser ausschließlich auf Grund eines Einheitswertes, der kein Einkommen über der Geringfügigkeitsgrenze erwarten lässt, unterliegt oder auf Grund des Weiterbestehens der Pflichtversicherung für den Zeitraum, für den Kündigungsentschädigung gebührt oder eine Ersatzleistung für Urlaubsentgelt oder eine Urlaubsabfindung gewährt wird (§ 16 Abs. 1 lit. k und l), unterliegt und“
  * § 12 Abs 1 Z 3: „keine neue oder weitere (unselbständige oder selbständige) Erwerbstätigkeit (Beschäftigung) ausübt.“
  * § 12 Abs 2 Satz 1: „Arbeitslos sind auch Personen, die eine geringfügige Erwerbstätigkeit (Beschäftigung)“
  * § 12 Abs 2 Z 1: „bereits ununterbrochen mindestens 26 Wochen neben einer vollversicherten Erwerbstätigkeit (Beschäftigung) gemäß Abs. 1 ausgeübt haben und diese nach Beendigung der vollversicherten Erwerbstätigkeit fortführen,“
  * § 12 Abs 2 Z 2: „nach einer Bezugsdauer von Arbeitslosengeld (Notstandshilfe) von 365 Tagen, wobei Unterbrechungen bis 62 Tage unbeachtlich sind, aufnehmen und die geringfügige Erwerbstätigkeit (Beschäftigung) innerhalb eines Zeitraumes von längstens 26 Wochen ausüben,“
  * § 12 Abs 2 Z 3: „nach einer Bezugsdauer von Arbeitslosengeld (Notstandshilfe) von 365 Tagen, wobei Unterbrechungen bis 62 Tage unbeachtlich sind, aufnehmen und das 50. Lebensjahr vollendet haben oder die Voraussetzungen gemäß § 2 Behinderteneinstellungsgesetz (BEinstG) oder gleichartiger landesgesetzlicher Regelungen erfüllen oder einen Behindertenpass gemäß § 40 Bundesbehindertengesetz (BBG) besitzen,“
  * § 12 Abs 2 Z 4: „nach einer mindestens 52 Wochen dauernden Erkrankung, während der Kranken-, Rehabilitations- oder Umschulungsgeld bezogen wurde, aufnehmen und die geringfügige Erwerbstätigkeit (Beschäftigung) innerhalb eines Zeitraumes von längstens 26 Wochen ausüben oder“
  * § 12 Abs 2 Z 5: „während der Teilnahme an Maßnahmen der Nach- und Umschulung ausüben, die im Auftrag des Arbeitsmarktservice erfolgen, mindestens vier Monate dauern und ein Ausmaß von mindestens 25 Wochenstunden aufweisen.“
  * § 12 Abs 2 Satz 1: „…“
  * § 12 Abs 3 Satz 1: „Als arbeitslos im Sinne der Abs. 1 und 2 gilt insbesondere nicht:“
  * § 12 Abs 3 lit a: „wer in einem Dienstverhältnis steht;“
  * § 12 Abs 3 lit b: „wer selbständig erwerbstätig ist;“
  * § 12 Abs 3 lit c: „wer ein Urlaubsentgelt nach dem Bauarbeiter-Urlaubsgesetz 1972, BGBl. Nr. 414, in der jeweils geltenden Fassung bezieht, in der Zeit, für die das Urlaubsentgelt gebührt;“
  * § 12 Abs 3 lit d: „wer, ohne in einem Dienstverhältnis zu stehen, im Betrieb des Ehegatten, der Ehegattin, des eingetragenen Partners, der eingetragenen Partnerin, des Lebensgefährten, der Lebensgefährtin, eines Elternteils oder eines Kindes tätig ist;“
  * § 12 Abs 3 lit e: „wer eine Freiheitsstrafe verbüßt oder auf behördliche Anordnung in anderer Weise angehalten wird;“
  * § 12 Abs 3 lit f: „wer in einer Schule oder einem geregelten Lehrgang – so als ordentlicher Hörer einer Hochschule, als Schüler einer Fachschule oder einer mittleren Lehranstalt – ausgebildet wird oder, ohne daß ein Dienstverhältnis vorliegt, sich einer praktischen Ausbildung unterzieht;“
  * § 12 Abs 3 lit g Satz 1: „ein Lehrbeauftragter in den Semester- und Sommerferien.“
  * § 12 Abs 3 lit g Satz 2: „…“
  * § 12 Abs 4 Satz 1: „Abweichend von Abs. 3 lit. f gilt während einer Ausbildung als arbeitslos, wer eine die Gesamtdauer von drei Monaten innerhalb eines Zeitraumes von zwölf Monaten nicht überschreitende Ausbildung macht oder die Voraussetzungen des § 14 Abs. 1 erster Satz mit der Maßgabe erfüllt, dass diese ohne Rahmenfristerstreckung durch die Heranziehung von Ausbildungszeiten gemäß § 15 Abs. 1 Z 4 erfüllt werden und für die erstmalige Inanspruchnahme des Arbeitslosengeldes während der Ausbildung gelten.“
  * § 12 Abs 4 Satz 2: „Bei wiederholter Inanspruchnahme während einer Ausbildung genügt die Erfüllung der Voraussetzungen des § 14.“
  * § 12 Abs 5: „Die Teilnahme an Maßnahmen der Nach- und Umschulung sowie zur Wiedereingliederung in den Arbeitsmarkt, die im Auftrag des Arbeitsmarktservice erfolgt, gilt nicht als Beschäftigung im Sinne des Abs. 1.“
  * § 12 Abs 6 Satz 1: „Als geringfügig erwerbstätig (beschäftigt) gilt,“
  * § 12 Abs 6 lit a: „wer aus einer oder mehreren Beschäftigungen ein Entgelt erzielt, das die im § 5 Abs. 2 ASVG angeführten Beträge nicht übersteigt, wobei bei einer Beschäftigung als Hausbesorger im Sinne des Hausbesorgergesetzes, BGBl. Nr. 16/1970, der Entgeltwert für die Dienstwohnung und der pauschalierte Ersatz für Materialkosten unberücksichtigt bleiben;“
  * § 12 Abs 6 lit b: „wer einen land- oder forstwirtschaftlichen Betrieb auf eigene Rechnung und Gefahr führt, wenn 3 vH des Einheitswertes die jeweils für einen Kalendermonat geltende Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG nicht übersteigen;“
  * § 12 Abs 6 lit c: „wer auf andere Art selbständig erwerbstätig ist bzw. selbständig arbeitet und daraus ein Einkommen gemäß § 36a erzielt oder im Zeitraum der selbständigen Erwerbstätigkeit bzw. der selbständigen Arbeit einen Umsatz gemäß § 36b erzielt, wenn weder das Einkommen zuzüglich Sozialversicherungsbeiträge, die als Werbungskosten geltend gemacht wurden, noch 11,1 vH des Umsatzes die im § 5 Abs. 2 ASVG angeführten Beträge übersteigt;“
  * § 12 Abs 6 lit d: „wer, ohne in einem Dienstverhältnis zu stehen, im Betrieb des Ehegatten, der Ehegattin, des eingetragenen Partners, der eingetragenen Partnerin, des Lebensgefährten, der Lebensgefährtin, eines Elternteils oder eines Kindes tätig ist, sofern das Entgelt aus dieser Tätigkeit, würde sie von einem Dienstnehmer ausgeübt, die im § 5 Abs. 2 ASVG angeführten Beträge nicht übersteigen würde;“
  * § 12 Abs 6 lit e Satz 1: „wer als geschäftsführender Gesellschafter aus dieser Tätigkeit ein Einkommen gemäß § 36a oder einen Umsatz gemäß § 36b erzielt, wenn weder das Einkommen zuzüglich Sozialversicherungsbeiträge, die als Werbungskosten geltend gemacht wurden, noch 11,1 vH des auf Grund seiner Anteile aliquotierten Umsatzes der Gesellschaft die im § 5 Abs. 2 ASVG angeführten Beträge übersteigt.“
  * § 12 Abs 6 lit e Satz 2: „…“
  * § 12 Abs 6 Schlussteil: „Für die Beurteilung der Geringfügigkeit dürfen Einkommen (Umsätze) der in lit. a bis e angeführten Einkunftsarten weder einzeln noch in Summe die Geringfügigkeitsgrenze gemäß § 5 Abs. 2 ASVG übersteigen.“
  * § 12 Abs 7: „Unbeschadet des Abs. 3 lit. a gilt als arbeitslos auch eine Frau während einer Karenz nach dem Mutterschutzgesetz 1979, BGBl. Nr. 221, oder vergleichbaren Vorschriften und ein Mann während einer Karenz nach dem Väter-Karenzgesetz, BGBl. Nr. 651/1989, oder vergleichbaren Vorschriften, wenn das Kind, das Anlass für die Gewährung der Karenz war, gestorben ist oder nicht mehr im gemeinsamen Haushalt lebt und der Dienstgeber einer vorzeitigen Beendigung der Karenz nicht zugestimmt hat, und zwar so lange, als während der restlichen Dauer der Karenz kein Dienstverhältnis mit einem anderen Dienstgeber besteht.“
  * § 12 Abs 8: „Ebenso gilt als arbeitslos, wer auf Grund eines allenfalls auch ungerechtfertigten Ausspruches über die Lösung seines einen Kündigungs- oder Entlassungsschutz genießenden Dienstverhältnisses nicht beschäftigt wird, und zwar bis zu dem Zeitpunkt, in dem durch die zuständige Behörde das allfällige Weiterbestehen des Beschäftigungsverhältnisses rechtskräftig entschieden oder vor der zuständigen Behörde ein Vergleich geschlossen wurde.“
  * § 12 Abs 9: „Als arbeitslos gilt, wer auf Grund einer öffentlichen Funktion eine Aufwandsentschädigung erhält, deren Höhe den Richtsatz gemäß § 293 Abs. 1 lit. a sublit. bb ASVG zuzüglich der jeweils zu entrichtenden Kranken- und Pensionsversicherungsbeiträge nicht übersteigt, und auch keine geringfügige Beschäftigung gemäß Abs. 2 ausübt.“
  * § 12 Abs 10 Satz 1: „Als arbeitslos gilt weiters, wer im Rahmen des Vollzuges einer Strafe durch Anhaltung im elektronisch überwachten Hausarrest gemäß § 156b Abs. 1 des Strafvollzugsgesetzes oder im Rahmen einer Untersuchungshaft durch Hausarrest nach § 173a der Strafprozessordnung 1975 an einer Maßnahme gemäß Abs. 5 teilnimmt.“
  * § 12 Abs 10 Satz 2: „…“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Norm „AlVG §12“ (der Vorschlag des Vorbereitungswerkzeugs, „AlVG Art12“, fand nichts und wurde ersetzt): 10 Treffer, alle gelesen; eine Prüfung auf weitere Treffer (mehr als zehn) ist nicht erfolgt. Nicht abgefragt: VwGH und VfGH (dort läge der Schwerpunkt der Rechtsprechung zu § 12).
* **RS0109051** (`ECLI:AT:OGH0002:1997:RS0109051`, 10ObS189/97k; 1997-12-02): »Arbeitslosigkeit im Sinn des § 12 Abs 1 AlVG ist gegeben, wenn das bisherige Beschäftigungsverhältnis im sozialversicherungsrechtlichen Sinn beendet wurde und der Arbeitslose keine neue Erwerbsbeschäftigung gefunden hat, die die Arbeitslosenversicherungspflicht nach sich zieht beziehungsweise bestimmte Einkommensgrenzen übersteigt. Bei unselbständiger Erwerbstätigkeit ist das in der Regel mit der vertragsrechtlichen Beendigung des Arbeitsverhältnisses der Fall; dies läßt sich nunmehr auch aus § 12 Abs 3 lit i AlVG ableiten.« Das entspricht Abs 1 mit dem Eingabefeld `Fall.erwerbstaetigkeitBeendet`; die Verweisung auf „Abs 3 lit i“ meint eine inzwischen aufgehobene Litera.
* **RS0109050** (`ECLI:AT:OGH0002:1997:RS0109050`, 10ObS189/97k; 9ObA216/97y; 9ObA271/98p; 1999-02-10): »Arbeitslosigkeit setzt voraus, daß das Beschäftigungsverhältnis beendet wurde. Die Beendigung des Arbeitsverhältnisses beziehungsweise die Auflösung des Arbeitsvertrages ist für die Erfüllung des Tatbestandes Arbeitslosigkeit nicht wesentlich. Es ist von einem eigenständigen Begriff des Beschäftigungsverhältnisses im AlVG auszugehen, wobei zwischen vertragsrechtlicher und versicherungsrechtlicher Beendigung des Beschäftigungsverhältnisses unterschieden werden muß.« Die Beendigung ist daher eine Tatsache im versicherungsrechtlichen Sinn und kommt als Eingabe herein.
* **RS0109052** (`ECLI:AT:OGH0002:1997:RS0109052`, 10ObS189/97k; 1997-12-02): »Arbeitslosigkeit von Geschäftsführern und Vorstandsmitgliedern ist jedenfalls dann zu bejahen, wenn zusätzlich zur Auflösung des arbeitsrechtlichen Dienstverhältnisses auch das körperschaftsrechtliche Organverhältnis beendet wurde. Sollte das Organverhältnis aufrecht sein, deutet dies darauf hin, daß eine Beendigung des Beschäftigungsverhältnisses nicht erfolgte; diesfalls sind aber weitere Indizien, welche für die Nichtbeendigung des Dienstverhältnisses sprechen, zu erheben.« Betrifft Geschäftsführer; die Beendigung des Organverhältnisses ist hier Teil der Eingabe `Fall.erwerbstaetigkeitBeendet`.
* **RS0111501** (`ECLI:AT:OGH0002:1999:RS0111501`, 9ObA271/98p; 8ObS14/07b; 9ObA13/09s; 2010-01-26): »Bei bloßer Aussetzung - also Karenzierung - ohne echte Beendigung des Arbeitsverhältnisses ist der Tatbestand der Arbeitslosigkeit nicht erfüllt, weil der Arbeitnehmer der Arbeitsmarktverwaltung nicht wirklich zur Verfügung steht. In diesem Fall fehlt der Anspruch auf Arbeitslosengeld.« Das entspricht Abs 3 lit a (`Fall.dienstverhaeltnis`).
* **RS0086757** (`ECLI:AT:OGH0002:1995:RS0086757`, 10ObS169/95; 1995-10-17): »Unter einer Beschäftigung im Sinne des § 12 Abs 1 ALVG ist jede mit einem Erwerbseinkommen verbundene Tätigkeit zu verstehen. Gemeinsames Merkmal sowohl der selbständig als auch der unselbständig Erwerbstätigen ist, daß sie eine nachhaltige Tätigkeit entfalten, die die Schaffung von Einkünften in Geldform oder Güterform bezweckt. Dabei setzt die Nachhaltigkeit dieser Tätigkeit voraus, daß bei den Erwerbstätigen die Absicht besteht, die Tätigkeit bei sich bietender Gelegenheit zu wiederholen und aus der ständigen Wiederholung eine Erwerbsquelle zu machen (VwGH 30.9.1994, Zahl 93/08/0125 mwN).« Auslegung des Begriffs der Beschäftigung; im Modell die Tatsache `Fall.keineNeueErwerbstaetigkeit`.
* **RS0050701** (`ECLI:AT:OGH0002:1993:RS0050701`, 10ObS89/93; 1993-06-15): »Nur ein aus einer Beschäftigung resultierender, über der Geringfügigkeitsgrenze liegender Einkommensbezug schließt Arbeitslosigkeit aus, wobei rechtlich völlig bedeutungslos ist, ob und auf welche Weise eine solche Beschäftigung vertraglich fundiert ist.« Aus der Zeit vor Abs 2 und Abs 6 in der geltenden Fassung; siehe Spannungen.
* **RS0086758** (`ECLI:AT:OGH0002:1995:RS0086758`, 10ObS169/95; 10ObS75/98x; 10ObS136/22f; 2023-08-22): »Aufwandsentschädigungen von Gemeinderatsmandataren, die ein Ehrenamt ausüben, stellen kein Einkommen aus einer unselbständigen oder selbständigen Erwerbstätigkeit im Sinne des § 12 ALVG dar und stehen daher dem Anspruch auf Sonderunterstützung nach § 1 Z 2 SUG nicht entgegen.« Zum Sonderunterstützungsgesetz; für Abs 9 (öffentliche Funktion) ist der Maßstab heute die Grenze des Richtsatzes zuzüglich der Beiträge (`Fall.oeffentlicheFunktionKleinesEntgelt`).
* **RS0050693** (`ECLI:AT:OGH0002:1993:RS0050693`, 10ObS89/93; 10ObS169/95; 10ObS75/98x; 10ObS136/22f; 2023-08-22): »Aufwandsentschädigungen von nö Gemeinderatsmandataren stellen jedenfalls dann kein Einkommen aus einer unselbständigen oder selbständigen Erwerbstätigkeit im Sinne des § 12 ALVG dar und stehen daher dem Anspruch auf Sonderunterstützung nach § 1 Z 2 SUG nicht entgegen, wenn sie höchstens 30 v.H. des Amtsbezuges des Bürgermeisters betragen.« Landesrechtliche Besonderheit (Amtsbezug), nicht modelliert.
* **RS0086759** (`ECLI:AT:OGH0002:1995:RS0086759`, 10ObS169/95; 1995-10-17): »Das Amt eines Mitgliedes des Organes der Gemeinde ist nach § 35 Abs 1 stmk GdO ein Ehrenamt. Die Aufwandsentschädigung dafür stellt kein Entgelt für diese Funktion dar.« Landesrechtlicher Hintergrund; nicht modelliert.
* **RS0127974** (`ECLI:AT:OGH0002:2012:RS0127974`, 10ObS89/12d; 10ObS97/16m; 10ObS147/14m; 10ObS140/25y; 2026-01-13): »Faktische Arbeitslosigkeit und ein Jahr dauernder Bezug von Krankengeld können das zwingende Erfordernis einer Arbeitslosmeldung iSd § 12 AlVG (§ 255 Abs 3a Z 2 ASVG) nicht ersetzen. Es liegt diesbezüglich auch keine Gesetzeslücke vor, die durch Analogie zu schließen wäre.« Es geht um eine Voraussetzung des § 255 ASVG, nicht um die Rechenregeln des § 12 (gelesen, nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 12 Abs 3 lit a und b: Nach Abs 3 gilt im Sinne der Abs 1 und 2 insbesondere nicht als arbeitslos, wer in einem Dienstverhältnis steht (lit a) oder selbständig erwerbstätig ist (lit b). Wörtlich genommen würde das den Abs 2 leer laufen lassen, denn die geringfügige Erwerbstätigkeit nach Abs 2 ist ein Dienstverhältnis oder eine selbständige Tätigkeit. Das Modell liest lit a und b als Ausschluss eines weiteren Dienstverhältnisses oder einer weiteren selbständigen Tätigkeit neben der von Abs 2 gedeckten geringfügigen; die Eingabe des Abs 2 macht dann arbeitslos, auch ohne dass die Voraussetzungen des Abs 1 vorliegen (`Arbeitslosigkeit.abs2_fall_beispiele`). Ob lit a und b darüber hinaus in Abs 2 etwas ausschließen, sagt der Text nicht.
* § 12 Abs 2, 3 und 6 gegen RS0050701 (OGH 10ObS89/93, 15. 6. 1993): »Nur ein aus einer Beschäftigung resultierender, über der Geringfügigkeitsgrenze liegender Einkommensbezug schließt Arbeitslosigkeit aus, […]«. Der Rechtssatz stammt aus einer Fassung vor den heutigen Absätzen 2 und 6; der geltende Text schließt in Abs 3 lit a und b unabhängig von der Höhe aus und nimmt in Abs 2 bestimmte geringfügige Tätigkeiten aus. Das Modell folgt dem geltenden Wortlaut (`Arbeitslosigkeit.arbeitslos_beispiele`, `Arbeitslosigkeit.geringfuegig_vereinbar_grenzen`); ein neuerer Rechtssatz liegt im Zwischenspeicher nicht vor.
* § 12 Abs 8 und 9: „Ebenso gilt als arbeitslos“, „Als arbeitslos gilt“: Das Modell stellt beide neben Abs 1 (positiver Tatbestand) und nicht unter die Ausschlüsse des Abs 3; Abs 3 lit e wird durch Abs 10 (Hausarrest mit Maßnahme) „weiters“ überwunden. Das Gesetz sagt das nicht ausdrücklich (`Arbeitslosigkeit.ausnahmen_beispiele`).
* § 12 Abs 2 Z 2 und 3: „Unterbrechungen bis 62 Tage unbeachtlich“: Das Modell erwartet die Bezugstage bereits zusammengezählt; die Zählung steht nicht darin.
* § 12 Abs 4: „innerhalb eines Zeitraumes von zwölf Monaten“: Die Messung der Gesamtdauer ist Eingabe.

## Befunde

* **Jede Erwerbstätigkeit und jeder Ausschluss des Abs 3 zählt einzeln (`Arbeitslosigkeit.arbeitslos_beispiele`).**
* **Die Ausnahmen kehren die Ausschlüsse nur im Rahmen ihrer Absätze um (`Arbeitslosigkeit.ausnahmen_beispiele`, `Arbeitslosigkeit.abs2_fall_beispiele`).**
* **Die Schwellen des Abs 2 gelten mit dem Wert selbst (`Arbeitslosigkeit.geringfuegig_vereinbar_grenzen`).**
* **Geringfügigkeit: Summe der Einkunftsarten, Aufrundung bei 3 vH und 11,1 vH (`Arbeitslosigkeit.geringfuegig_grenzen`, `Arbeitslosigkeit.geringfuegig_summe_deckt_einzeln`).**
* **Ausbildung (`Arbeitslosigkeit.ausbildung_ausnahme_beispiele`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben (Bool); `arbeitslos` liefert `true` nur, wenn die Tatsachen die Arbeitslosigkeit tragen, `false` heißt nur: nach den Eingaben nicht arbeitslos. (2) Beträge in Cent; die Geringfügigkeitsgrenze ist Parameter. (3) Bezugstage und Wochen sind vom Aufrufer berechnet. (4) 3 vH des Einheitswertes und 11,1 vH des Umsatzes werden auf einen ganzen Cent aufgerundet, damit „übersteigt nicht“ gleich „höchstens“ ist.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 84 Mutanten, 83 gültig, 83 getötet, 0 überlebt, 1 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Nicht mutiert: das Muster musterArbeitslos (Beispieldaten).

## Nicht modelliert

* @nicht-modelliert art2p12/abs10/satz2: Anmerkung des RIS (aufgehobener Absatz), kein Normtext.
* @nicht-modelliert art2p12/abs3/litg/satz2: Anmerkung des RIS (aufgehobene Litera), kein Normtext.
* @nicht-modelliert art2p12/abs6/lite/satz2: Anmerkung des RIS (aufgehobene Literae), kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 AlVG | `arbeitslos_beispiele`, `ausnahmen_beispiele`, `geringfuegig_vereinbar_grenzen`, `aufnahme_vor_365_nicht`, `geringfuegig_grenzen`, `geringfuegig_summe_deckt_einzeln`, `ausbildung_ausnahme_beispiele`

namespace AustrianLawLean.AlVG.Arbeitslosigkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abs 6: Geringfügigkeit -/

/-- Abs 6 lit b: Wer einen land- oder forstwirtschaftlichen Betrieb auf eigene Rechnung und Gefahr führt, ist geringfügig erwerbstätig,
    wenn 3 vH des Einheitswertes die monatliche Geringfügigkeitsgrenze nicht übersteigen. Hier der Betrag „3 vH des Einheitswertes“ in
    Cent, aufgerundet auf einen ganzen Cent (so dass `≤ Grenze` genau dem Text entspricht).
    @key art2p12/abs6/litb -/
def landForstBetrag (einheitswertCent : Nat) : Nat := (einheitswertCent * 3 + 99) / 100

/-- Abs 6 lit c und e: Bei selbständiger Erwerbstätigkeit (und bei geschäftsführenden Gesellschaftern) ist geringfügig, wenn weder das
    Einkommen zuzüglich der als Werbungskosten geltend gemachten Sozialversicherungsbeiträge noch 11,1 vH des Umsatzes die
    Geringfügigkeitsgrenze übersteigen. Hier der maßgebliche Betrag in Cent: das Größere von beidem (11,1 vH des Umsatzes aufgerundet).
    @key art2p12/abs6/litc, art2p12/abs6/lite/satz1 -/
def selbstaendigBetrag (einkommenPlusSv umsatz : Nat) : Nat := max einkommenPlusSv ((umsatz * 111 + 999) / 1000)

/-- Abs 6 Schlussteil: Für die Beurteilung der Geringfügigkeit dürfen die Einkommen (Umsätze) der in lit a bis e angeführten
    Einkunftsarten weder einzeln noch in Summe die Geringfügigkeitsgrenze des § 5 Abs 2 ASVG übersteigen. Die Beträge der Einkunftsarten
    (lit a: Entgelt, lit b: `landForstBetrag`, lit c und e: `selbstaendigBetrag`, lit d: das Entgelt, das ein Dienstnehmer erzielen würde)
    sind in Cent.
    @key art2p12/abs6/satz1, art2p12/abs6/lita, art2p12/abs6/litd, art2p12/abs6/s1 -/
def geringfuegig (grenze : Nat) (betraege : List Nat) : Bool := decide (betraege.foldl (· + ·) 0 ≤ grenze)

/-! ## Abs 2: geringfügig Erwerbstätige als arbeitslos -/

/-- Die Konstellationen des Abs 2 Z 1 bis 5, in denen eine geringfügige Erwerbstätigkeit der Arbeitslosigkeit nicht schadet. -/
inductive Geringfuegigkeitsfall where
  /-- Z 1: seit mindestens `wochen` Wochen ununterbrochen neben einer vollversicherten Erwerbstätigkeit ausgeübt und nach deren Ende fortgeführt. -/
  | nebenVollversicherung (wochen : Nat)
  /-- Z 2: erst nach einer Bezugsdauer aufgenommen: `bezugstageBeiAufnahme` sind die Tage Arbeitslosengeld (Notstandshilfe), die beim Beginn der Tätigkeit
      bereits bezogen waren (Unterbrechungen bis 62 Tage unbeachtlich, vom Aufrufer zusammengezählt); seit `ausuebungsWochen` Wochen ausgeübt. Eine Tätigkeit, die vor
      dem 365. Tag begonnen hat, fällt nicht darunter, auch wenn inzwischen mehr Tage vorbei sind. -/
  | nachBezug (bezugstageBeiAufnahme ausuebungsWochen : Nat)
  /-- Z 3: erst nach 365 Bezugstagen (gezählt beim Beginn der Tätigkeit) aufgenommen und das 50. Lebensjahr vollendet oder begünstigt behindert (§ 2 BEinstG) oder im Besitz
      eines Behindertenpasses (§ 40 BBG). -/
  | nachBezugBesonders (bezugstageBeiAufnahme alter : Nat) (beguenstigtOderPass : Bool)
  /-- Z 4: nach einer mindestens 52 Wochen dauernden Erkrankung (Kranken-, Rehabilitations- oder Umschulungsgeld) aufgenommen und
      seit `ausuebungsWochen` Wochen ausgeübt. -/
  | nachErkrankung (krankheitswochen ausuebungsWochen : Nat)
  /-- Z 5: während einer Nach- oder Umschulung im Auftrag des Arbeitsmarktservice von `monate` Monaten und `wochenstunden`
      Wochenstunden ausgeübt. -/
  | waehrendSchulung (monate wochenstunden : Nat)
  deriving DecidableEq, Repr

/-- Abs 2: Gilt die geringfügige Erwerbstätigkeit in dieser Konstellation als vereinbar mit der Arbeitslosigkeit?
    Z 1: 26 Wochen; Z 2 und Z 4: Ausübung höchstens 26 Wochen; Z 2 und Z 3: 365 Bezugstage; Z 3: Alter mindestens 50 oder Begünstigung;
    Z 4: 52 Wochen Erkrankung; Z 5: mindestens vier Monate und 25 Wochenstunden.
    @key art2p12/abs2/satz1, art2p12/abs2/z1, art2p12/abs2/z2, art2p12/abs2/z3, art2p12/abs2/z4, art2p12/abs2/z5 -/
def geringfuegigVereinbar (f : Geringfuegigkeitsfall) : Bool :=
  match f with
  | .nebenVollversicherung wochen => decide (26 ≤ wochen)
  | .nachBezug bezugstage wochen => decide (365 ≤ bezugstage) && decide (wochen ≤ 26)
  | .nachBezugBesonders bezugstage alter beguenstigt => decide (365 ≤ bezugstage) && (decide (50 ≤ alter) || beguenstigt)
  | .nachErkrankung krankheitswochen wochen => decide (52 ≤ krankheitswochen) && decide (wochen ≤ 26)
  | .waehrendSchulung monate stunden => decide (4 ≤ monate) && decide (25 ≤ stunden)

/-! ## Abs 1, 3 bis 5, 7 bis 10: Arbeitslosigkeit -/

/-- Tatsachen zur Arbeitslosigkeit nach § 12. Pflichtfelder, keine stillen Voreinstellungen. -/
structure Fall where
  /-- Abs 1 Z 1: Die der Arbeitslosenversicherung unterliegende Erwerbstätigkeit (bei § 1a sämtliche) ist beendet. -/
  erwerbstaetigkeitBeendet : Bool
  /-- Abs 1 Z 2: Keine Pflichtversicherung in der Pensionsversicherung mehr (oder nur wegen eines Einheitswertes ohne Einkommen über
      der Geringfügigkeitsgrenze, oder wegen Weiterbestehens für den Zeitraum einer Kündigungsentschädigung oder Urlaubsersatzleistung). -/
  keinePensionsversicherung : Bool
  /-- Abs 1 Z 3: Keine neue oder weitere Erwerbstätigkeit; Abs 5: die Teilnahme an einer Maßnahme der Nach- und Umschulung oder
      Wiedereingliederung im Auftrag des Arbeitsmarktservice ist keine Beschäftigung (hier: es bleibt bei dieser Teilnahme). -/
  keineNeueErwerbstaetigkeit : Bool
  /-- Abs 2: Es gilt eine der Konstellationen des Abs 2 (Ergebnis von `geringfuegigVereinbar`). -/
  geringfuegigAlsArbeitslos : Bool
  /-- Abs 3 lit a: steht in einem Dienstverhältnis, das nicht die geringfügige Beschäftigung ist, die Abs 2 gerade als vereinbar mit der Arbeitslosigkeit ansieht. -/
  dienstverhaeltnis : Bool
  /-- Abs 3 lit b: ist selbständig erwerbstätig, ausgenommen eine geringfügige selbständige Tätigkeit, die Abs 2 abdeckt. -/
  selbstaendig : Bool
  /-- Abs 3 lit c: bezieht Urlaubsentgelt nach dem BUAG in der Zeit, für die es gebührt. -/
  urlaubsentgeltBuag : Bool
  /-- Abs 3 lit d: ist ohne Dienstverhältnis im Betrieb eines nahen Angehörigen (Ehegatte, Partner, Lebensgefährte, Elternteil, Kind) tätig. -/
  familienbetrieb : Bool
  /-- Abs 3 lit e: verbüßt eine Freiheitsstrafe oder wird auf behördliche Anordnung angehalten. -/
  haft : Bool
  /-- Abs 3 lit f: wird in einer Schule oder einem geregelten Lehrgang ausgebildet oder unterzieht sich ohne Dienstverhältnis einer praktischen Ausbildung. -/
  ausbildung : Bool
  /-- Abs 3 lit g: Lehrbeauftragter in den Semester- und Sommerferien. -/
  lehrbeauftragter : Bool
  /-- Abs 4: Ausnahme für die Ausbildung (Ergebnis von `ausbildungAusnahme`). -/
  ausbildungSchadetNicht : Bool
  /-- Abs 7: Karenz, nachdem das Kind gestorben ist oder nicht mehr im gemeinsamen Haushalt lebt, ohne Zustimmung zur vorzeitigen Beendigung
      und ohne Dienstverhältnis mit einem anderen Dienstgeber. -/
  karenzNachKindWegfall : Bool
  /-- Abs 8: nicht beschäftigt auf Grund eines (auch ungerechtfertigten) Ausspruchs über die Lösung des Dienstverhältnisses mit Kündigungs- oder
      Entlassungsschutz, bis zur rechtskräftigen Entscheidung oder zum Vergleich. -/
  nichtBeschaeftigtBeiKuendigungsschutz : Bool
  /-- Abs 9: öffentliche Funktion mit Aufwandsentschädigung bis zum Richtsatz zuzüglich Beiträge, ohne geringfügige Beschäftigung nach Abs 2. -/
  oeffentlicheFunktionKleinesEntgelt : Bool
  /-- Abs 10: elektronisch überwachter Hausarrest oder Hausarrest in Untersuchungshaft mit Teilnahme an einer Maßnahme nach Abs 5. -/
  hausarrestMitMassnahme : Bool

/-- Abs 4: Abweichend von Abs 3 lit f gilt während einer Ausbildung als arbeitslos, wer eine Ausbildung macht, die drei Monate innerhalb
    von zwölf Monaten nicht überschreitet, oder wer bei der erstmaligen Inanspruchnahme während der Ausbildung die Anwartschaft nach § 14
    Abs 1 erster Satz ohne Rahmenfristerstreckung durch Ausbildungszeiten erfüllt (Satz 1); bei wiederholter Inanspruchnahme genügt die
    Anwartschaft nach § 14 (Satz 2).
    @key art2p12/abs4/satz1, art2p12/abs4/satz2 -/
def ausbildungAusnahme (hoechstensDreiMonateIn12 erstmaligeInanspruchnahme anwartschaftOhneErstreckung anwartschaft14 : Bool) : Bool :=
  if erstmaligeInanspruchnahme then hoechstensDreiMonateIn12 || anwartschaftOhneErstreckung
  else hoechstensDreiMonateIn12 || anwartschaft14

/-- Abs 1 bis 10: arbeitslos? Zuerst die positiven Tatbestände (Abs 1, 2, 7 bis 10), dann die Ausschlüsse des Abs 3 (lit a gilt unbeschadet
    der Abs 7 und 8, lit e unbeschadet des Abs 10, lit f unbeschadet des Abs 4). Wortlautgemäß: Abs 8 und 9 stehen „ebenso“ und
    „weiters“ neben Abs 1, nicht unter dem Ausschluss.
    @key art2p12/abs1/satz1, art2p12/abs1/z1, art2p12/abs1/z2, art2p12/abs1/z3, art2p12/abs3/satz1, art2p12/abs3/lita, art2p12/abs3/litb, art2p12/abs3/litc, art2p12/abs3/litd, art2p12/abs3/lite, art2p12/abs3/litf, art2p12/abs3/litg/satz1, art2p12/abs5, art2p12/abs7, art2p12/abs8, art2p12/abs9, art2p12/abs10/satz1 -/
def arbeitslos (f : Fall) : Bool :=
  let positiv : Bool :=
    (f.erwerbstaetigkeitBeendet && f.keinePensionsversicherung && f.keineNeueErwerbstaetigkeit) || f.geringfuegigAlsArbeitslos
  let ausgeschlossen : Bool :=
    (f.dienstverhaeltnis && !(f.karenzNachKindWegfall || f.nichtBeschaeftigtBeiKuendigungsschutz)) || f.selbstaendig ||
    f.urlaubsentgeltBuag || f.familienbetrieb || (f.haft && !f.hausarrestMitMassnahme) ||
    (f.ausbildung && !f.ausbildungSchadetNicht) || f.lehrbeauftragter
  (positiv || f.karenzNachKindWegfall || f.nichtBeschaeftigtBeiKuendigungsschutz || f.oeffentlicheFunktionKleinesEntgelt ||
    f.hausarrestMitMassnahme) && !ausgeschlossen

/-! ## Muster und Sätze -/

/-- Muster: Dienstverhältnis beendet, keine neue Erwerbstätigkeit (Nicht-Leerheit). -/
def musterArbeitslos : Fall :=
  { erwerbstaetigkeitBeendet := true, keinePensionsversicherung := true, keineNeueErwerbstaetigkeit := true,
    geringfuegigAlsArbeitslos := false, dienstverhaeltnis := false, selbstaendig := false, urlaubsentgeltBuag := false,
    familienbetrieb := false, haft := false, ausbildung := false, lehrbeauftragter := false, ausbildungSchadetNicht := false,
    karenzNachKindWegfall := false, nichtBeschaeftigtBeiKuendigungsschutz := false, oeffentlicheFunktionKleinesEntgelt := false,
    hausarrestMitMassnahme := false }

/-- Befund (Abs 1, 3): Ohne Ende der Erwerbstätigkeit, mit weiterer Pensionsversicherung, neuer Erwerbstätigkeit oder in einem der Fälle des
    Abs 3 ist man nicht arbeitslos. -/
theorem arbeitslos_beispiele :
    arbeitslos musterArbeitslos = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false } = false ∧
    arbeitslos { musterArbeitslos with keinePensionsversicherung := false } = false ∧
    arbeitslos { musterArbeitslos with keineNeueErwerbstaetigkeit := false } = false ∧
    arbeitslos { musterArbeitslos with dienstverhaeltnis := true } = false ∧
    arbeitslos { musterArbeitslos with selbstaendig := true } = false ∧
    arbeitslos { musterArbeitslos with urlaubsentgeltBuag := true } = false ∧
    arbeitslos { musterArbeitslos with familienbetrieb := true } = false ∧
    arbeitslos { musterArbeitslos with haft := true } = false ∧
    arbeitslos { musterArbeitslos with ausbildung := true } = false ∧
    arbeitslos { musterArbeitslos with lehrbeauftragter := true } = false := by
  decide

/-- Befund (Abs 2 und 3): Trifft einer der Fälle des Abs 2 zu, ist man arbeitslos, auch wenn die Voraussetzungen des Abs 1 nicht vorliegen (die geringfügige Beschäftigung ist ja noch
    nicht beendet). Ein darüber hinausgehendes Dienstverhältnis oder eine weitere selbständige Tätigkeit schließt auch dann aus (Abs 3 lit a und b). -/
theorem abs2_fall_beispiele :
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, geringfuegigAlsArbeitslos := true } = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, geringfuegigAlsArbeitslos := false } = false ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, geringfuegigAlsArbeitslos := true, dienstverhaeltnis := true } = false ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, geringfuegigAlsArbeitslos := true, selbstaendig := true } = false := by
  decide

/-- Befund (Abs 4, 7 bis 10): Die Ausnahmen kehren die Ausschlüsse um: Ausbildung mit Ausnahme, Karenz nach dem Wegfall des Kindes
    trotz Dienstverhältnis, Nichtbeschäftigung bei Kündigungsschutz, öffentliche Funktion und Hausarrest mit Maßnahme. -/
theorem ausnahmen_beispiele :
    arbeitslos { musterArbeitslos with ausbildung := true, ausbildungSchadetNicht := true } = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, dienstverhaeltnis := true,
                                       karenzNachKindWegfall := true } = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, dienstverhaeltnis := true,
                                       nichtBeschaeftigtBeiKuendigungsschutz := true } = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, oeffentlicheFunktionKleinesEntgelt := true } = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, haft := true, hausarrestMitMassnahme := true } = true ∧
    arbeitslos { musterArbeitslos with erwerbstaetigkeitBeendet := false, haft := true } = false := by
  decide

/-- Befund (Abs 2, beidseitig): Die Schwellen 26 Wochen, 365 Tage, 52 Wochen, vier Monate und 25 Wochenstunden gelten jeweils mit dem
    Wert selbst und nicht mit dem Vorgänger. -/
theorem geringfuegig_vereinbar_grenzen :
    geringfuegigVereinbar (.nebenVollversicherung 26) = true ∧ geringfuegigVereinbar (.nebenVollversicherung 25) = false ∧
    geringfuegigVereinbar (.nachBezug 365 26) = true ∧ geringfuegigVereinbar (.nachBezug 364 26) = false ∧
    geringfuegigVereinbar (.nachBezug 365 27) = false ∧
    geringfuegigVereinbar (.nachBezugBesonders 365 50 false) = true ∧ geringfuegigVereinbar (.nachBezugBesonders 365 49 false) = false ∧
    geringfuegigVereinbar (.nachBezugBesonders 365 40 true) = true ∧ geringfuegigVereinbar (.nachBezugBesonders 364 60 true) = false ∧
    geringfuegigVereinbar (.nachErkrankung 52 26) = true ∧ geringfuegigVereinbar (.nachErkrankung 51 26) = false ∧
    geringfuegigVereinbar (.nachErkrankung 52 27) = false ∧
    geringfuegigVereinbar (.waehrendSchulung 4 25) = true ∧ geringfuegigVereinbar (.waehrendSchulung 3 25) = false ∧
    geringfuegigVereinbar (.waehrendSchulung 4 24) = false := by
  decide

/-- **Satz:** Wird der geringfügige Job schon vor dem 365. Bezugstag aufgenommen, hilft die Ausnahme für Langzeitbezug nicht (Z 2 und Z 3: „nach einer Bezugsdauer … von
365 Tagen … aufnehmen“). -/
theorem aufnahme_vor_365_nicht (bt alter wochen : Nat) (b : Bool) (h : bt < 365) :
    geringfuegigVereinbar (.nachBezug bt wochen) = false ∧ geringfuegigVereinbar (.nachBezugBesonders bt alter b) = false := by
  have : ¬ 365 ≤ bt := by omega
  simp [geringfuegigVereinbar, this]

/-- Befund (Abs 6, beidseitig): Geringfügig ist bis einschließlich der Grenze (hier beispielhaft 551,10 Euro), die Summe
    der Einkunftsarten ist maßgeblich; 3 vH des Einheitswertes und 11,1 vH des Umsatzes werden aufgerundet verglichen. -/
theorem geringfuegig_grenzen :
    geringfuegig 55110 [55110] = true ∧ geringfuegig 55110 [55111] = false ∧ geringfuegig 55110 [30000, 25110] = true ∧
    geringfuegig 55110 [30000, 25111] = false ∧ geringfuegig 55110 [] = true ∧
    landForstBetrag 1837000 = 55110 ∧ landForstBetrag 1837001 = 55111 ∧
    selbstaendigBetrag 10000 496486 = 55110 ∧ selbstaendigBetrag 10000 496487 = 55111 ∧
    selbstaendigBetrag 60000 100000 = 60000 ∧ selbstaendigBetrag 0 1000 = 111 ∧ selbstaendigBetrag 0 991 = 111 ∧
    selbstaendigBetrag 0 992 = 111 ∧ landForstBetrag 67 = 3 ∧ landForstBetrag 66 = 2 ∧ landForstBetrag 0 = 0 := by
  decide

/-- Befund: Einzeln darf keine Einkunftsart die Grenze übersteigen, wenn die Summe sie nicht übersteigt. -/
theorem geringfuegig_summe_deckt_einzeln (g a b : Nat) (h : geringfuegig g [a, b] = true) : a ≤ g ∧ b ≤ g := by
  simp [geringfuegig] at h
  omega

/-- Befund (Abs 4): Eine kurze Ausbildung genügt immer; sonst bei der erstmaligen Inanspruchnahme die Anwartschaft ohne Erstreckung
    durch Ausbildungszeiten, bei wiederholter die Anwartschaft nach § 14. -/
theorem ausbildung_ausnahme_beispiele :
    ausbildungAusnahme true true false false = true ∧ ausbildungAusnahme true false false false = true ∧
    ausbildungAusnahme false true true false = true ∧ ausbildungAusnahme false true false true = false ∧
    ausbildungAusnahme false false false true = true ∧ ausbildungAusnahme false false true false = false := by
  decide

end AustrianLawLean.AlVG.Arbeitslosigkeit
