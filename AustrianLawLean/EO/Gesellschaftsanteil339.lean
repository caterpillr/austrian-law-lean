import AustrianLawLean.EO.Vermoegensrecht326
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.ZPO.Aufkuendigung560
import AustrianLawLean.GmbHG.Geschaeftsanteile75

/-!
# Kündigung der Gesellschaft und vinkulierte Gesellschaftsanteile (§§ 339–340 EO)

Wann der Verwalter eine Gesellschaft oder die Mitgliedschaft in einer Genossenschaft zum Ende des Geschäftsjahrs kündigen kann und wann ohne Verwalter der betreibende Gläubiger (§ 339); wem bei der Verwertung eines nur mit Zustimmung übertragbaren Anteils an einer Kapitalgesellschaft der Schätzwert bekannt zu geben ist, wann die Schätzung unterbleiben kann, wann nach zwei Monaten die Zustimmung entbehrlich wird, wann der Zustimmungsberechtigte zur Person des Zwangsverwalters einzuvernehmen ist und wie ein Aufgriffsrecht für den Exekutionsfall ausgeübt wird (§ 340).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 339 (`NOR40233859`), § 340 (`NOR40233860`).

Zitierte Normen außerhalb der Fassung: EO § 7 (`NOR40233494`, in `Bewilligung7`, über `Fristart78` als Fristbaustein), § 330 Abs 4 Z 4 (`NOR40233850`) und § 331 Abs 1 und Abs 2 Z 5 (`NOR40233851`, beide in `Vermoegensrecht326`, über `Vermoegensrecht326.Verwertungsart331`, `Vermoegensrecht326.genehmigung331` und `Vermoegensrecht326.bestellpflicht330`); UGB (Gesetzesnummer 10001702) § 132 Abs 1 und § 134 (`NOR40069848`, `NOR40069850`, in `UGB.OGAufloesung`, über `UGB.OGAufloesung.kuendigungRechtzeitig`, `UGB.OGAufloesung.spaetesterKuendigungstag` und `UGB.OGAufloesung.kuendigungZulaessig`); GmbHG (Gesetzesnummer 10001720) § 76 Abs 2 Satz 3 (`NOR40233217`, in `GmbHG.Geschaeftsanteile75`, über `GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76`); ZPO § 560 (`NOR12020706`, in `ZPO.Aufkuendigung560`, über `ZPO.Aufkuendigung560.monateVorTermin560` als Baustein der Rückrechnung); nur zitiert, ohne eigene Rechnung: § 141 Abs 2 UGB (`NOR40233272`, Ausscheiden mit dem Ende des Geschäftsjahrs, in `UGB.AuseinandersetzungAusscheidendenGesellschafter`), § 184 Abs 1 UGB (Verweis der stillen Gesellschaft auf § 339 Abs 1), § 62 Abs 2 AktG (im Normtext des § 340 Abs 1 Satz 1), § 903 ABGB und Art 5 EuFrÜb (über `Fristart78.ende78`).

Zitate:
* **§ 339 EO:**
  * § 339 Abs 1: „Erfasst das gepfändete Vermögensrecht dasjenige, was dem Verpflichteten als Gesellschafter bei der Auseinandersetzung der Gesellschaft zukommt, so kann der Verwalter die Gesellschaft ohne Rücksicht darauf, ob sie für bestimmte Zeit eingegangen ist, sechs Monate vor dem Ende des Geschäftsjahrs für diesen Zeitpunkt kündigen.“
  * § 339 Abs 2: „Erfasst das gepfändete Vermögensrecht dasjenige, was dem Verpflichteten als Genossenschafter für den Fall dessen Ausscheidens aus der Genossenschaft zukommt, so kann der Verwalter die Mitgliedschaft des Genossenschafters ohne Rücksicht darauf, ob die Genossenschaft für bestimmte Zeit eingegangen ist, sechs Monate vor dem Ende des Geschäftsjahrs für diesen Zeitpunkt kündigen.“
  * § 339 Abs 3: „Ist kein Verwalter bestellt, so kann der betreibende Gläubiger nach Abs. 1 oder Abs. 2 nur kündigen, wenn innerhalb der letzten sechs Monate ein Vollzugsversuch bei einer Exekution auf bewegliche Sachen des Gesellschafters ergebnislos gewesen ist.“
* **§ 340 EO:**
  * § 340 Abs 1 Satz 1: „Bei Verwertung des Gesellschaftsanteils einer Kapitalgesellschaft, der nur mit Zustimmung der Gesellschaft oder eines Gesellschafters übertragbar ist (§ 76 Abs. 2 GmbHG, § 62 Abs. 2 AktG), ist dem Verpflichteten, dem betreibenden Gläubiger, allen Gläubigern, die bis dahin die Pfändung des Gesellschaftsanteils erwirkt haben, der zustimmungsberechtigten Gesellschaft sowie dem gesellschaftsvertraglich zustimmungsberechtigten Gesellschafter unter gleichzeitiger Verständigung von der Pfändung der Schätzwert bekannt zu geben.“
  * § 340 Abs 1 Satz 2: „Die Schätzung kann unterbleiben, wenn der Gesellschaftsanteil einen Börsenpreis hat oder zwischen dem betreibenden Gläubiger, dem Verpflichteten und der zustimmungsberechtigten Gesellschaft oder dem gesellschaftsvertraglich zustimmungsberechtigten Gesellschafter eine Einigung über den Übernahmspreis zustande kommt.“
  * § 340 Abs 1 Satz 3: „Wird ein Gesellschaftsanteil nicht innerhalb von zwei Monaten nach Benachrichtigung des Zustimmungsberechtigten durch einen von diesem zugelassenen Käufer gegen Bezahlung eines den Schätzwert (Übernahmspreis) erreichenden Kaufpreises übernommen, so bedarf es zur Verwertung nicht der Zustimmung.“
  * § 340 Abs 2 Satz 1: „Der Bekanntgabe des Schätzwertes bedarf es nicht, wenn der Anteil durch Zwangsverwaltung verwertet werden soll.“
  * § 340 Abs 2 Satz 2: „Der Zustimmungsberechtigte ist zur Person des Zwangsverwalters vor dessen Bestellung einzuvernehmen.“
  * § 340 Abs 3 Satz 1: „Ist im Gesellschaftsvertrag für den Exekutionsfall ein Aufgriffsrecht vorgesehen, so hat der Verwalter den Aufgriffsberechtigten vom geplanten Verkauf zu verständigen.“
  * § 340 Abs 3 Satz 2: „Der Aufgriffsberechtigte kann das Aufgriffsrecht binnen zwei Monaten durch Erklärung gegenüber dem Verwalter und Zahlung des Aufgriffspreises ausüben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 339 (0 Treffer), § 340 (9 Treffer, gelesen). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: keine. Alle neun Treffer zu § 340 betreffen die Fassung vor BGBl. I Nr. 86/2021 (`NOR12021290`: Zwangsverpachtung statt Zwangsverwaltung), deren Gegenstand heute § 333 regelt (Teil A); keiner betrifft vinkulierte Anteile. Rechtssätze im Wortlaut:
* § 340, OGH **RS0124328** (`ECLI:AT:OGH0002:2008:RS0124328`, 3Ob207/08z; 2008-11-19): »Wenn nach Pfändung von Markenrechten (§ 331 Abs 1 EO) noch vor Bewilligung der Verwertungsart der Zwangsverpachtung (§ 340 Abs 1 EO) das Exekutionsgericht die vom Betreibenden vorgelegten Pachtbedingungen genehmigt, steht dem Verpflichteten das Rekursrecht zu. Seine Beschwer ist trotz des Umstands zu bejahen, dass das Exekutionsgericht im fortgesetzten Verfahren eine andere Verwertungsart (Verkauf der Markenrechte gemäß § 332 Abs 1 EO oder die Zwangsverwaltung gemäß § 334 Abs 1 EO) beschließen könnte.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Rekurs gegen die Genehmigung von Pachtbedingungen, heute Verpachtung nach § 331 Abs 1 und § 333 (Teil A); nicht einschlägig für vinkulierte Anteile.
* § 340, OGH **RS0124329** (`ECLI:AT:OGH0002:2008:RS0124329`, 3Ob207/08z; 2008-11-19): »Auf die Zwangsverpachtung finden gemäß § 340 Abs 2 EO die Bestimmungen über die Versteigerung beweglicher Sachen sinngemäß Anwendung, daneben sind aber auch „Anleihen" bei den Bestimmungen über die Liegenschaftsexekution zu machen, insbesondere in Ansehung der Pachtwertschätzung und der Pachtbedingungen. Zur Verfahrensbeschleunigung können schon vor der Verwertungstagsatzung vom betreibenden Gläubiger die Pachtbedingungen vorgelegt werden. Nach Genehmigung der Pachtbedingungen ist die Zwangsverpachtung zu bewilligen und auszusprechen, ob eine Verpachtung durch öffentliche Versteigerung oder eine Freihandverpachtung zu erfolgen hat.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Verfahren der Zwangsverpachtung, heute § 333 (Teil A); nicht einschlägig.
* § 340, OGH **RS0123425** (`ECLI:AT:OGH0002:2008:RS0123425`, 3Ob260/07t; 2008-04-10): »Die Pfändung eines Unternehmens samt damit verbundener Bestand- und Nutzungsrechte wird durch das an den Verpflichteten gerichtete Verfügungsverbot bewirkt. Einem Bestandgeber des Verpflichteten ist kein Leistungsverbot zu erteilen, weil er nicht Dritter iSd §331 Abs1 zweiter Satz EO ist und ein solches Verbot der exekutiven Verwertung des Unternehmens durch Zwangsverwaltung oder Zwangsverpachtung im Wege stünde.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Pfändung eines Unternehmens durch Verfügungsverbot, sachlich bei § 341 (`Unternehmen341`); nicht einschlägig für § 340.
* § 340, OGH **RS0004058** (`ECLI:AT:OGH0002:1926:RS0004058`, 3Ob308/26; 3Ob201/07s; 2007-11-27): »Bei Bewilligung der Exekution nach § 331 EO kann der betreibenden Partei der Auftrag zur Vorlage der Pachtbedingungen erteilt werden.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Vorlage der Pachtbedingungen, heute § 333 (Teil A); nicht einschlägig.
* § 340, OGH **RS0004408** (`ECLI:AT:OGH0002:1988:RS0004408`, 3Ob2/88; 1988-07-13): »Wird das Unternehmen auf Grund der Gewerbeberechtigung eines anderen als des Verpflichteten geführt, kommt sowohl die Zwangsverwaltung als auch die Zwangsverpachtung in Betracht; ist die erforderliche Gewerbeberechtigung überhaupt nicht vorhanden, ist nur die Zwangsverpachtung möglich. In diesem Fall dürfen bei der gemäß § 340 Abs 2 EO durchzuführenden Versteigerung allerdings nur solche Personen als Bieter zugelassen werden und es darf nur solchen Personen der Zuschlag erteilt werden, die Inhaber einer entsprechenden Gewerbeberechtigung sind. Dadurch wird zwar möglicherweise der Kreis der Bieter eingeschränkt. Die Interessen des Verpflichteten bleiben aber gewahrt, weil gemäß § 340 Abs 2 in Verbindung mit § 275 Abs 2 EO der Pachtwert des Unternehmens zu schätzen und in den Pachtbedingungen als Ausrufspreis anzugeben ist.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Gewerbeberechtigung bei Zwangsverwaltung und Zwangsverpachtung eines Unternehmens, sachlich bei §§ 341 und 343 (`Unternehmen341`); nicht einschlägig für § 340.
* § 340, OGH **RS0003747** (`ECLI:AT:OGH0002:1954:RS0003747`, 3Ob229/54; 1954-04-07): »Nichtgenehmigung eines Zuschlages und Anberaumung eines neuerlichen Versteigerungstermins, wenn im Wege einer öffentlichen Versteigerung die Pachtung eines Gewerbebetriebes an den Schätzer zugeschlagen wurde.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Zuschlag bei der Versteigerung einer Pachtung; nicht einschlägig.
* § 340, OGH **RS0004255** (`ECLI:AT:OGH0002:1938:RS0004255`, 2Ob385/38; 1938-07-08): »Trotz Unpfändbarkeit der Lizenz zum Betriebe des Kinounternehmens kann Exekution durch Pfändung und Zwangsverwaltung auf das dem Verpflichteten aus der Verpachtung des Kinobetriebes zustehende Rechte zum Bezuge der Pachtzinse geführt werden.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Zwangsverwaltung des Rechts auf Pachtzinse; nicht einschlägig.
* § 340, OGH **RS0002631** (`ECLI:AT:OGH0002:1938:RS0002631`, 2Ob117/38; 1938-03-08): »Die vom Zwangspächter geschuldeten Lohnabgaben geniessen nicht das Recht auf bevorzugte Befriedigung aus den vom Zwangspächter erlegten Pachtzinsraten iSd § 124 Z 2 EO.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Rang von Lohnabgaben des Zwangspächters; nicht einschlägig.
* § 340, OGH **RS0004406** (`ECLI:AT:OGH0002:1928:RS0004406`, 1Ob950/28; 1928-11-06): »Exekution durch Zwangsverpachtung auf Mietrechte an einem Geschäftsraum.« Einordnung: Zur früheren Fassung des § 340 (`NOR12021290`: Zwangsverpachtung); Zwangsverpachtung von Mietrechten; nicht einschlägig.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung: Zu § 339 gibt es keinen Treffer, die Rechtssätze zu § 340 betreffen dessen frühere Fassung mit anderem Inhalt (siehe Einordnung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚so kann der betreibende Gläubiger nach Abs. 1 oder Abs. 2 nur kündigen, wenn‘ (§ 339 Abs 3):** Ob Abs 3 dem Gläubiger die Befugnis der Abs 1 und 2 überträgt oder nur eine notwendige Bedingung setzt, sagt der Text nicht: `Lesart339`, `glaeubiger339` gibt offen, wo die Lesarten abweichen (`glaeubiger339_beispiele`). Ohne Vollzugsversuch ist die Kündigung durch den Gläubiger in beiden Lesarten ausgeschlossen (`glaeubiger339_ohne_versuch`).
* **‚Ist kein Verwalter bestellt‘ (§ 339 Abs 3) und § 330 Abs 4 Z 4:** Für die Kündigung eines Gesellschaftsverhältnisses ist jedenfalls ein Verwalter zu bestellen (`glaeubiger339_bestellpflicht`); Abs 3 bleibt nur für den Fall, dass trotzdem keiner bestellt ist.
* **‚innerhalb der letzten sechs Monate‘ (§ 339 Abs 3):** Von der Kündigung zurückgerechnet (`beginn339`); am Tag des Beginns selbst offen (ob er mitzählt), ebenso zwischen dem Tag gleicher Zahl und dem Monatsletzten, wenn am letzten Tag eines kürzeren Monats gekündigt wird (`versuchInnerhalb339_monatsende`).
* **‚der zustimmungsberechtigten Gesellschaft oder dem … zustimmungsberechtigten Gesellschafter‘ (§ 340 Abs 1 Satz 2):** Sind beide zustimmungsberechtigt und einigt sich nur einer, sagt das ‚oder‘ nicht, ob das genügt: `einigung340` gibt offen (`schaetzung340_beispiele`). Satz 1 (‚sowie‘) verlangt die Bekanntgabe an beide (`bekanntgabe340_beispiele`).
* **‚sechs Monate vor dem Ende des Geschäftsjahrs‘ (§ 339 Abs 1 und 2):** Dieselbe zurückgerechnete Frist wie in § 132 Abs 1 UGB (`rechtzeitig339`, `termin339_monatsende`), fällt der späteste Tag auf einen Feiertag, offen (`verwalter339_feiertag`); ‚ohne Rücksicht darauf, ob sie für bestimmte Zeit eingegangen ist‘ geht über § 132 Abs 1 UGB hinaus (`verwalter339_bestimmteZeit`).
* **‚innerhalb von zwei Monaten nach Benachrichtigung‘ (§ 340 Abs 1 Satz 3) und ‚binnen zwei Monaten‘ (§ 340 Abs 3 Satz 2):** materielle Monatsfrist (`Fristart78`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt, am Karfreitag bleibt das offen (`ende340`, `zustimmung340_karfreitag`); den Beginn der zwei Monate in Abs 3 Satz 2 nennt der Text nicht, das Modell nimmt die Verständigung nach Satz 1 (Annahme).
* **‚Verkauf‘ (§ 340 Abs 3 Satz 1):** Ob auch die öffentliche Versteigerung erfasst ist, sagt der Text nicht: `Lesart340`, bei Versteigerung offen (`verstaendigung340_beispiele`).

## Befunde

* **§ 339 Abs 1 bis 3 (`kuendigung339_nie_beide`):** Für alle Eingaben und Lesarten haben Verwalter und Gläubiger nie zugleich die Befugnis zur Kündigung.
* **§ 339 Abs 1 gegen § 132 Abs 1 UGB (`verwalter339_bestimmteZeit`):** Bei einer für bestimmte Zeit eingegangenen Gesellschaft sagt § 132 Abs 1 UGB nichts, der Verwalter darf trotzdem kündigen.
* **§ 339 Abs 3 (`glaeubiger339_ohne_versuch`):** Ohne ergebnislosen Vollzugsversuch kann der Gläubiger in keiner Lesart kündigen.
* **§ 340 Abs 1 Satz 3 und § 76 Abs 2 GmbHG (`uebertragbar340_wie76`):** Für alle Eingaben rechnet `uebertragbar340` wie `GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76`, solange § 340 nichts entbehrlich macht; ist die Zustimmung entbehrlich, wirkt ihre Verweigerung wie eine Erteilung.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = ‚besteht‘; ‚nur … wenn‘ = notwendige Bedingung; ‚bedarf es nicht‘ = ausgeschlossen. Bei `verwalter339`, `glaeubigerNach339`, `schaetzung340` und `aufgriff340` heißt ‚besteht‘ Befugnis, bei `bekanntgabe340`, `einvernehmung340` und `verstaendigungNach340` Pflicht; bei `zustimmung340` heißt ‚ausgeschlossen‘, dass die Zustimmung entbehrlich ist.
* Bestellung des Verwalters, was das gepfändete Recht erfasst, Genehmigung, Tage, Ende des Geschäftsjahrs, Vollzugsversuch, Kapitalgesellschaft, Zustimmungsvorbehalt, Art der Verwertung, Pfändung bis dahin, Börsenpreis, Einigung, Benachrichtigung, Übernahme, Zulassung des Käufers, Beträge in Cent, Aufgriffsrecht, Verständigung, Erklärung und Zahlung sind Tatsachen; Zustimmung und weitere vertragliche Voraussetzungen nach § 76 GmbHG sind Wertungen.
* Die Mitgliedschaft in einer Genossenschaft gilt als Gesellschaftsverhältnis im Sinn des § 331 Abs 2 Z 5 (`mitGenehmigung339`).
* Unmögliche Eingaben ergeben none: ein Schätzwert von null Cent.

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf nach dem Review: 108 Mutanten, 97 gültig, 95 getötet, 2 überlebt, 11 ungültig. Die zwei Überlebenden sind vertauschte Argumente von `Zustaendigkeit5b.beide5b` (`verstaendigung340`) und `Wertung.und` (`aufgriff340`): symmetrisch.

`termin339` hat keinen gültigen Werkzeug-Mutanten; ein Handmutant (ein Tag früher, Kopie unter `~/scratch/eo/tmp-B18/`) bricht `termin339_monatsende`. `glaeubiger339_bestellpflicht` prüft nur Definitionen aus `Vermoegensrecht326` (Teil A) und wird hier nicht mutiert.

## Nicht modelliert

* Das Ausscheiden mit dem Ende des Geschäftsjahrs nach § 141 Abs 2 UGB rechnet `UGB.AuseinandersetzungAusscheidendenGesellschafter.ausscheidenszeitpunkt`; hier nur zitiert.
* Wie die Schätzung durchgeführt wird und welche Verwertungsart das Gericht wählt, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 339, 340 EO | `verwalter339_feiertag`, `verwalter339_bestimmteZeit`, `kuendigung339_nie_beide`, `zustimmung340_feiertag`, `uebertragbar340_wie76`

namespace AustrianLawLean.EO.Gesellschaftsanteil339

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b)
open AustrianLawLean.EO.Vermoegensrecht326 (Verwertungsart331 Gegenstand331 genehmigung331 bestellpflicht330)
open AustrianLawLean.UGB.OGAufloesung (Dauer)
open AustrianLawLean.ZPO.Aufkuendigung560 (monateVorTermin560)

/-! ## Kündigung der Gesellschaft (§ 339) -/

/-- Was das gepfändete Vermögensrecht erfasst (§ 339 Abs 1 und 2). -/
inductive Erfasst339 where
  /-- Was dem Verpflichteten als Gesellschafter bei der Auseinandersetzung der Gesellschaft zukommt (Abs 1). -/
  | auseinandersetzung
  /-- Was dem Verpflichteten als Genossenschafter für den Fall seines Ausscheidens zukommt (Abs 2). -/
  | ausscheidenGenossenschaft
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 339 Abs 1 und 2 (Termin):** Der späteste rechnerische Tag, an dem ‚sechs Monate vor dem Ende des Geschäftsjahrs‘ gekündigt werden kann (Tageszahl): derselbe Tag wie für die Kündigung nach § 132 Abs 1 UGB (`UGB.OGAufloesung.spaetesterKuendigungstag`, `Datum.plusMonate` mit Klemmregel am Monatsende).
    * @key p339/abs1
    * @key p339/abs2 -/
def termin339 (gjEnde : KalenderTag) : Nat :=
  UGB.OGAufloesung.spaetesterKuendigungstag gjEnde.val

/-- **§ 339 Abs 1 und 2 (rechtzeitig):** Erfolgt die Kündigung am Tag ‚sechs Monate vor dem Ende des Geschäftsjahrs‘? Zurückgerechnete Frist wie § 132 Abs 1 UGB (`UGB.OGAufloesung.kuendigungRechtzeitig`): bis zum vorangehenden Werktag des spätesten Tags `ja`, nach dem spätesten Tag `nein`, fällt dieser auf einen freien Tag, dazwischen `offen`.
    * @key p339/abs1
    * @key p339/abs2 -/
def rechtzeitig339 (kuendigung gjEnde : KalenderTag) : Wertung :=
  UGB.OGAufloesung.kuendigungRechtzeitig kuendigung.val gjEnde.val

/-- **§ 339 Abs 1 und 2 mit § 331 Abs 2 Z 5:** Die Kündigung bedarf als Kündigung eines Gesellschaftsverhältnisses der Genehmigung des Gerichts (`Vermoegensrecht326.genehmigung331`): ohne Genehmigung `ausgeschlossen`, sonst der Ausgang der Kündigungsregel. Die Mitgliedschaft in einer Genossenschaft gilt als Gesellschaftsverhältnis (Annahme). -/
def mitGenehmigung339 (genehmigt : Bool) (a : Ausgang) : Ausgang :=
  if genehmigung331 .kuendigung .gesellschaftsverhaeltnis genehmigt = .ausgeschlossen then .ausgeschlossen else a

/-- **§ 339 Abs 1 und 2:** Kann der Verwalter die Gesellschaft (Abs 1) oder die Mitgliedschaft (Abs 2) zum Ende des Geschäftsjahrs kündigen (Befugnis)? Ist ein Verwalter bestellt (Tatsache) und erfasst das gepfändete Recht den Anspruch bei der Auseinandersetzung oder beim Ausscheiden: `folgeWenn` aus `rechtzeitig339`, ‚ohne Rücksicht darauf, ob sie für bestimmte Zeit eingegangen ist‘ (die Dauer ist keine Eingabe). Ohne Genehmigung nach § 331 Abs 2 Z 5 `ausgeschlossen` (`mitGenehmigung339`). Sonst sagen Abs 1 und 2 nichts.
    * @key p339/abs1
    * @key p339/abs2 -/
def verwalter339 (bestellt : Bool) (e : Erfasst339) (gjEnde kuendigung : KalenderTag) (genehmigt : Bool) : Ausgang :=
  if bestellt && e ≠ .anderes then mitGenehmigung339 genehmigt (folgeWenn (rechtzeitig339 kuendigung gjEnde))
  else .nichtGeregelt

/-- **§ 339 Abs 3 (Beginn der ‚letzten sechs Monate‘):** Der Tag sechs Monate vor der Kündigung, von ihr zurückgerechnet über `ZPO.Aufkuendigung560.monateVorTermin560`: der Tag gleicher Zahl, fehlt er, der letzte Tag des Monats. Liegt die Kündigung am letzten Tag eines kürzeren Monats, kann auch der letzte Tag des Zielmonats gemeint sein; der Text sagt es nicht, dann offen zwischen beiden (`Ende.aus`). Ein Zeitraum, keine Verschiebung an freien Tagen.
    * @key p339/abs3 -/
def beginn339 (kuendigung : KalenderTag) : Ende :=
  Ende.aus (monateVorTermin560 .zahlgleich kuendigung.val 6).toTag (monateVorTermin560 .monatsende kuendigung.val 6).toTag

/-- **§ 339 Abs 3 (‚innerhalb der letzten sechs Monate‘):** Liegt der ergebnislose Vollzugsversuch bei einer Exekution auf bewegliche Sachen des Gesellschafters (Tag; none: keiner) innerhalb der letzten sechs Monate vor der Kündigung? Nach der Kündigung oder vor dem Beginn (`beginn339`) nein; am Tag des Beginns selbst (ob er mitzählt) und in dessen offenem Rahmen offen; danach bis zum Tag der Kündigung ja.
    * @key p339/abs3 -/
def versuchInnerhalb339 (versuch : Option KalenderTag) (kuendigung : KalenderTag) : Wertung :=
  match versuch with
  | none => .nein
  | some v =>
    if kuendigung.val.toTag < v.val.toTag then .nein
    else if v.val.toTag < (beginn339 kuendigung).frueh then .nein
    else if v.val.toTag ≤ (beginn339 kuendigung).spaet then .offen
    else .ja

/-- Was § 339 Abs 3 dem betreibenden Gläubiger gibt (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart339 where
  /-- Abs 3 überträgt die Befugnis der Abs 1 und 2 an den Gläubiger (‚kann … nach Abs. 1 oder Abs. 2 … kündigen‘); der Vollzugsversuch ist ihre notwendige Bedingung. -/
  | befugnisUebertragen
  /-- Abs 3 setzt nur eine notwendige Bedingung (‚nur … wenn‘); die Befugnis selbst gibt er nicht. -/
  | nurBedingung
  deriving DecidableEq, Repr

/-- **§ 339 Abs 3 (eine Lesart):** Kann der betreibende Gläubiger kündigen? ‚Ist kein Verwalter bestellt‘ (Tatsache) und erfasst das Recht den Anspruch nach Abs 1 oder 2: ‚nur …, wenn innerhalb der letzten sechs Monate ein Vollzugsversuch … ergebnislos gewesen ist‘ (`versuchInnerhalb339`, notwendige Bedingung: fehlt er, `ausgeschlossen`). Ist er erfüllt, gibt die Lesart `Lesart339.befugnisUebertragen` die Befugnis zum Termin der Abs 1 und 2 (`folgeWenn` aus `rechtzeitig339`), die Lesart `Lesart339.nurBedingung` ‚nicht geregelt‘. Genehmigung wie beim Verwalter. Ist ein Verwalter bestellt, sagt Abs 3 nichts.
    * @key p339/abs3 -/
def glaeubigerNach339 (l : Lesart339) (bestellt : Bool) (e : Erfasst339) (versuch : Option KalenderTag)
    (gjEnde kuendigung : KalenderTag) (genehmigt : Bool) : Ausgang :=
  if bestellt || e = .anderes then .nichtGeregelt
  else
    let b := versuchInnerhalb339 versuch kuendigung
    mitGenehmigung339 genehmigt (match l, b with
      | .befugnisUebertragen, .ja => folgeWenn (rechtzeitig339 kuendigung gjEnde)
      | _, _ => notwendigeBedingung b)

/-- **§ 339 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p339/abs3 -/
def glaeubiger339 (bestellt : Bool) (e : Erfasst339) (versuch : Option KalenderTag) (gjEnde kuendigung : KalenderTag) (genehmigt : Bool) : Ausgang :=
  beide5b (glaeubigerNach339 .befugnisUebertragen bestellt e versuch gjEnde kuendigung genehmigt)
    (glaeubigerNach339 .nurBedingung bestellt e versuch gjEnde kuendigung genehmigt)

/-! ## Vinkulierte Gesellschaftsanteile (§ 340) -/

/-- Wessen Zustimmung die Übertragung des Anteils bedarf (§ 340 Abs 1 Satz 1, § 76 Abs 2 GmbHG, § 62 Abs 2 AktG; Tatsachen). Beide können nebeneinander zustimmungsberechtigt sein; keiner von beiden: frei übertragbar. -/
structure Zustimmende340 where
  /-- Die Gesellschaft ist zustimmungsberechtigt. -/
  gesellschaft : Bool
  /-- Ein Gesellschafter ist nach dem Gesellschaftsvertrag zustimmungsberechtigt. -/
  gesellschafter : Bool
  deriving DecidableEq, Repr

/-- **§ 340 Abs 1 Satz 1 (Anwendungsbereich):** Ist der Anteil an einer Kapitalgesellschaft (Tatsache) ‚nur mit Zustimmung der Gesellschaft oder eines Gesellschafters übertragbar‘ (mindestens einer von beiden zustimmungsberechtigt)?
    * @key p340/abs1/satz1 -/
def anwendbar340 (kapitalgesellschaft : Bool) (z : Zustimmende340) : Bool :=
  kapitalgesellschaft && (z.gesellschaft || z.gesellschafter)

/-- Wem der Schätzwert bekannt zu geben ist (§ 340 Abs 1 Satz 1). -/
inductive Person340 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Ein anderer Gläubiger, der die Pfändung des Anteils erwirkt hat (Tatsache: bis zur Bekanntgabe oder erst danach). -/
  | pfandglaeubiger (bisDahin : Bool)
  /-- Die Gesellschaft. -/
  | gesellschaft
  /-- Ein Gesellschafter. -/
  | gesellschafter
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 340 Abs 1 Satz 1 und Abs 2 Satz 1:** Ist der Person der Schätzwert unter Verständigung von der Pfändung bekannt zu geben (Pflicht)? Im Anwendungsbereich (`anwendbar340`) dem Verpflichteten, dem betreibenden Gläubiger, jedem Gläubiger, der ‚bis dahin‘ die Pfändung erwirkt hat, und der zustimmungsberechtigten Gesellschaft ‚sowie‘ dem zustimmungsberechtigten Gesellschafter, sind es beide, beiden: besteht. Soll der Anteil durch Zwangsverwaltung verwertet werden (Art der Verwertung, `Vermoegensrecht326.Verwertungsart331`), ‚bedarf es nicht‘ der Bekanntgabe: ausgeschlossen (Abs 2 Satz 1). Sonst sagt Satz 1 nichts.
    * @key p340/abs1/satz1
    * @key p340/abs2/satz1 -/
def bekanntgabe340 (kapitalgesellschaft : Bool) (z : Zustimmende340) (a : Verwertungsart331) : Person340 → Ausgang
  | p =>
    if !anwendbar340 kapitalgesellschaft z then .nichtGeregelt
    else if a = .zwangsverwaltung then .ausgeschlossen
    else match p with
      | .verpflichteter => .besteht
      | .betreibenderGlaeubiger => .besteht
      | .pfandglaeubiger b => if b then .besteht else .nichtGeregelt
      | .gesellschaft => if z.gesellschaft then .besteht else .nichtGeregelt
      | .gesellschafter => if z.gesellschafter then .besteht else .nichtGeregelt
      | .anderer => .nichtGeregelt

/-- **§ 340 Abs 1 Satz 2 (Einigung der Zustimmungsberechtigten):** Haben sich ‚die zustimmungsberechtigte Gesellschaft oder der … zustimmungsberechtigte Gesellschafter‘ über den Übernahmspreis geeinigt (Beteiligung an der Einigung je eine Tatsache)? Es zählt nur, wer zustimmungsberechtigt ist. Sind es beide und hat sich nur einer geeinigt, sagt das ‚oder‘ nicht, ob das genügt: offen.
    * @key p340/abs1/satz2 -/
def einigung340 (z : Zustimmende340) (gesellschaftEinig gesellschafterEinig : Bool) : Wertung :=
  match z.gesellschaft, z.gesellschafter with
  | true, true => if gesellschaftEinig = gesellschafterEinig then Wertung.ofBool gesellschaftEinig else .offen
  | true, false => Wertung.ofBool gesellschaftEinig
  | false, true => Wertung.ofBool gesellschafterEinig
  | false, false => .nein

/-- **§ 340 Abs 1 Satz 2:** Kann die Schätzung unterbleiben (Befugnis)? Im Anwendungsbereich (`anwendbar340`), wenn der Anteil einen Börsenpreis hat (Tatsache) oder sich der betreibende Gläubiger, der Verpflichtete (je eine Tatsache) und die Zustimmungsberechtigten (`einigung340`) über den Übernahmspreis einigen: besteht. Fehlt einer bei der Einigung und gibt es keinen Börsenpreis, sagt Satz 2 nichts (kein ‚nur‘).
    * @key p340/abs1/satz2 -/
def schaetzung340 (kapitalgesellschaft : Bool) (z : Zustimmende340)
    (boersenpreis glaeubiger verpflichteter gesellschaftEinig gesellschafterEinig : Bool) : Ausgang :=
  if !anwendbar340 kapitalgesellschaft z then .nichtGeregelt
  else if boersenpreis then .besteht
  else if glaeubiger && verpflichteter then folgeWenn (einigung340 z gesellschaftEinig gesellschafterEinig)
  else .nichtGeregelt

/-- **§ 340 Abs 1 Satz 3 (Ende der zwei Monate):** ‚innerhalb von zwei Monaten nach Benachrichtigung des Zustimmungsberechtigten‘: der Tag, der nach seiner Zahl dem Tag der Benachrichtigung entspricht (`Datum.plusMonate`, Klemmregel). Übernahme gegen Bezahlung, keine Handlung gegenüber dem Gericht: materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen.
    * @key p340/abs1/satz3 -/
def ende340 (k : Fristkalender) (benachrichtigung : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k (benachrichtigung.val.plusMonate 2).toTag

/-- Eine Übernahme des Anteils (§ 340 Abs 1 Satz 3). -/
structure Uebernahme340 where
  /-- Tag der Übernahme. -/
  tag : KalenderTag
  /-- Der Käufer ist vom Zustimmungsberechtigten zugelassen. -/
  zugelassen : Bool
  /-- Kaufpreis in Cent. -/
  kaufpreis : Nat
  deriving DecidableEq, Repr

/-- **§ 340 Abs 1 Satz 3:** Wurde der Anteil binnen der zwei Monate von einem zugelassenen Käufer gegen einen den Schätzwert (Übernahmspreis, Cent) erreichenden Kaufpreis übernommen Vor der Benachrichtigung `nein`; sonst `Ende.rechtzeitig` des Übernahmstags. Eine Übernahme, die erst nach dem Tag der Frage liegt, braucht keine eigene Prüfung: Ist sie rechtzeitig, ist an jenem Tag die Frist noch nicht abgelaufen.
    * @key p340/abs1/satz3 -/
def uebernommen340 (k : Fristkalender) (benachrichtigung : KalenderTag) (u : Option Uebernahme340) (schaetzwert : Nat) : Wertung :=
  match u with
  | none => .nein
  | some x =>
    if x.zugelassen && decide (schaetzwert ≤ x.kaufpreis) && decide (benachrichtigung.val.toTag ≤ x.tag.val.toTag) then
      (ende340 k benachrichtigung).rechtzeitig x.tag.val.toTag
    else .nein

/-- **§ 340 Abs 1 Satz 3:** Bedarf die Verwertung am Tag der Zustimmung? Im Anwendungsbereich und nach der Benachrichtigung des Zustimmungsberechtigten (Tag; none: nicht benachrichtigt): Sind die zwei Monate abgelaufen (der Tag liegt nach `ende340`) und wurde der Anteil nicht binnen der Frist übernommen (`uebernommen340`), ‚so bedarf es zur Verwertung nicht der Zustimmung‘: ausgeschlossen (die Zustimmung als Erfordernis). Sonst sagt Satz 3 nichts; am Randtag offen. Sind Gesellschaft und Gesellschafter nebeneinander zustimmungsberechtigt, beantwortet die Funktion die Frage für jeden Zustimmungsberechtigten mit seiner Benachrichtigung und seiner Zulassung des Käufers. Ein Schätzwert von null Cent ist unmöglich (none).
    * @key p340/abs1/satz3 -/
def zustimmung340 (k : Fristkalender) (anwendbar : Bool) (benachrichtigung : Option KalenderTag) (u : Option Uebernahme340)
    (schaetzwert : Nat) (tag : KalenderTag) : Option Ausgang :=
  if schaetzwert = 0 then none
  else if !anwendbar then some .nichtGeregelt
  else match benachrichtigung with
    | none => some .nichtGeregelt
    | some b =>
      let abgelaufen := Wertung.nicht ((ende340 k b).rechtzeitig tag.val.toTag)
      some (ausschlussWenn (Wertung.und abgelaufen (Wertung.nicht (uebernommen340 k b u schaetzwert))))

/-- **§ 340 Abs 1 Satz 3 mit § 76 Abs 2 Satz 3 GmbHG:** Ist der Anteil in der Exekution übertragbar, soweit es auf die vertraglichen Voraussetzungen ankommt? `GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76` mit der Zustimmung, die als erteilt gilt, soweit § 340 Abs 1 Satz 3 sie entbehrlich macht (Ausgang von `zustimmung340`: `ausgeschlossen` = ja, `offen` = offen, sonst die erteilte Zustimmung).
    * @key p340/abs1/satz3 -/
def uebertragbar340 (vorgesehen : Bool) (zustimmung weitere : Wertung) (entbehrlich : Ausgang) : Ausgang :=
  let e : Wertung := match entbehrlich with
    | .ausgeschlossen => .ja
    | .offen => .offen
    | _ => .nein
  GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76 vorgesehen (Wertung.oder zustimmung e) weitere

/-- **§ 340 Abs 2 Satz 2:** Ist der Zustimmungsberechtigte zur Person des Zwangsverwalters einzuvernehmen (Pflicht)? Im Anwendungsbereich, bei Verwertung durch Zwangsverwaltung und solange der Zwangsverwalter nicht bestellt ist (‚vor dessen Bestellung‘): `besteht`; sonst sagt Satz 2 nichts.
    * @key p340/abs2/satz2 -/
def einvernehmung340 (anwendbar : Bool) (a : Verwertungsart331) (bestellt : Bool) : Ausgang :=
  if anwendbar && a = .zwangsverwaltung && !bestellt then .besteht else .nichtGeregelt

/-- Was ‚Verkauf‘ in § 340 Abs 3 Satz 1 umfasst (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart340 where
  /-- Nur den Verkauf im Sinn des § 331 Abs 1 (freihändig). -/
  | nurVerkauf
  /-- Auch die öffentliche Versteigerung, die ebenfalls zu einem Verkauf führt. -/
  | auchVersteigerung
  deriving DecidableEq, Repr

/-- **§ 340 Abs 3 Satz 1 (eine Lesart):** Hat der Verwalter den Aufgriffsberechtigten vom geplanten Verkauf zu verständigen (Pflicht)? Sieht der Gesellschaftsvertrag ein Aufgriffsrecht für den Exekutionsfall vor (Tatsache) und ist ein Verkauf geplant (Art der Verwertung): `besteht`; sonst sagt Satz 1 nichts.
    * @key p340/abs3/satz1 -/
def verstaendigungNach340 (l : Lesart340) (aufgriffsrecht : Bool) (a : Verwertungsart331) : Ausgang :=
  if aufgriffsrecht && (a = .verkauf || (l = .auchVersteigerung && a = .versteigerung)) then .besteht else .nichtGeregelt

/-- **§ 340 Abs 3 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p340/abs3/satz1 -/
def verstaendigung340 (aufgriffsrecht : Bool) (a : Verwertungsart331) : Ausgang :=
  beide5b (verstaendigungNach340 .nurVerkauf aufgriffsrecht a) (verstaendigungNach340 .auchVersteigerung aufgriffsrecht a)

/-- **§ 340 Abs 3 Satz 2 (Frist):** Ist die Handlung am Tag ‚binnen zwei Monaten‘ nach der Verständigung (Tag; Beginn mit der Verständigung, die Satz 1 anordnet)? Vor der Verständigung `nein`, ohne Handlung (`none`) `nein`; sonst `Ende.rechtzeitig` mit demselben Fristende wie `ende340` (zwei Monate, offener Rahmen bei freiem Tag).
    * @key p340/abs3/satz2 -/
def binnen340 (k : Fristkalender) (verstaendigung : KalenderTag) (t : Option KalenderTag) : Wertung :=
  match t with
  | none => .nein
  | some x =>
    if x.val.toTag < verstaendigung.val.toTag then .nein
    else (ende340 k verstaendigung).rechtzeitig x.val.toTag

/-- **§ 340 Abs 3 Satz 2:** Hat der Aufgriffsberechtigte das Aufgriffsrecht wirksam ausgeübt (Befugnis ‚kann … ausüben‘)? Bei vorgesehenem Aufgriffsrecht und erfolgter Verständigung (Tag; `none`: keine, dann sagt Satz 2 nichts): Erklärung gegenüber dem Verwalter (Tatsache) und Zahlung des Aufgriffspreises, beide binnen zwei Monaten (`binnen340`): `folgeWenn`.
    * @key p340/abs3/satz2 -/
def aufgriff340 (k : Fristkalender) (aufgriffsrecht : Bool) (verstaendigung : Option KalenderTag)
    (erklaerung zahlung : Option KalenderTag) (gegenueberVerwalter : Bool) : Ausgang :=
  match aufgriffsrecht, verstaendigung with
  | true, some v =>
    folgeWenn (Wertung.und (Wertung.ofBool gegenueberVerwalter)
      (Wertung.und (binnen340 k v erklaerung) (binnen340 k v zahlung)))
  | _, _ => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 339 Abs 1 (Termine am Monatsende):** Geschäftsjahr bis 31. 12. 2026: spätester Tag 30. 6. 2026; bis 30. 6. 2027: 31. 12. 2026; bis 28. 2. 2027: 31. 8. 2026 (Klemmregel). -/
theorem termin339_monatsende :
    termin339 (kt 2026 12 31) = tagNr 2026 6 30 ∧ termin339 (kt 2027 6 30) = tagNr 2026 12 31 ∧
    termin339 (kt 2027 2 28) = tagNr 2026 8 31 := by decide +kernel

/-- **§ 339 Abs 1 (Feiertag):** Geschäftsjahr bis 8. 6. 2027: spätester Tag 8. 12. 2026 (Feiertag). Kündigung am 7. 12. rechtzeitig, am 8. 12. offen, am 9. 12. zu spät; der Verwalter darf mit Genehmigung am 7. 12. kündigen, ohne Genehmigung nicht. -/
theorem verwalter339_feiertag :
    termin339 (kt 2027 6 8) = tagNr 2026 12 8 ∧
    rechtzeitig339 (kt 2026 12 7) (kt 2027 6 8) = .ja ∧ rechtzeitig339 (kt 2026 12 8) (kt 2027 6 8) = .offen ∧
    rechtzeitig339 (kt 2026 12 9) (kt 2027 6 8) = .nein ∧
    verwalter339 true .auseinandersetzung (kt 2027 6 8) (kt 2026 12 7) true = .besteht ∧
    verwalter339 true .auseinandersetzung (kt 2027 6 8) (kt 2026 12 8) true = .offen ∧
    verwalter339 true .auseinandersetzung (kt 2027 6 8) (kt 2026 12 9) true = .nichtGeregelt ∧
    verwalter339 true .auseinandersetzung (kt 2027 6 8) (kt 2026 12 7) false = .ausgeschlossen ∧
    verwalter339 true .ausscheidenGenossenschaft (kt 2027 6 8) (kt 2026 12 7) true = .besteht ∧
    verwalter339 true .anderes (kt 2027 6 8) (kt 2026 12 7) true = .nichtGeregelt ∧
    verwalter339 false .auseinandersetzung (kt 2027 6 8) (kt 2026 12 7) true = .nichtGeregelt := by decide +kernel

/-- **§ 339 Abs 1 gegen § 132 Abs 1 UGB (bestimmte Zeit):** Eine bis 31. 12. 2030 eingegangene Gesellschaft: § 132 Abs 1 UGB sagt für die Kündigung zum 31. 12. 2026 nichts (`offen`), der Verwalter darf ‚ohne Rücksicht darauf, ob sie für bestimmte Zeit eingegangen ist‘ kündigen. -/
theorem verwalter339_bestimmteZeit :
    UGB.OGAufloesung.kuendigungZulaessig (.bestimmt ⟨2030, 12, 31⟩) true ⟨2026, 6, 1⟩ ⟨2026, 12, 31⟩ = .offen ∧
    verwalter339 true .auseinandersetzung (kt 2026 12 31) (kt 2026 6 1) true = .besteht := by decide +kernel

/-- **§ 339 Abs 1 bis 3 (für alle Eingaben):** Verwalter und Gläubiger haben nie zugleich die Befugnis zur Kündigung: der Verwalter nur, wenn er bestellt ist, der Gläubiger nur, wenn keiner bestellt ist. -/
theorem kuendigung339_nie_beide (b : Bool) (e : Erfasst339) (v : Option KalenderTag) (g k : KalenderTag) (gen : Bool) (l : Lesart339) :
    ¬ (verwalter339 b e g k gen = .besteht ∧ glaeubigerNach339 l b e v g k gen = .besteht) := by
  cases b <;> simp [verwalter339, glaeubigerNach339]

/-- **§ 339 Abs 3 mit § 330 Abs 4 Z 4:** Für die Kündigung eines Gesellschaftsverhältnisses ist jedenfalls ein Verwalter zu bestellen und die Genehmigung nötig; Abs 3 trifft also nur den Fall, dass entgegen § 330 Abs 4 Z 4 keiner bestellt ist. -/
theorem glaeubiger339_bestellpflicht :
    bestellpflicht330 .kuendigung .gesellschaftsverhaeltnis = true ∧
    genehmigung331 .kuendigung .gesellschaftsverhaeltnis false = .ausgeschlossen := by decide

/-- **§ 339 Abs 3 (Randtag, Lesarten, Rolle des Gläubigers):** Ergebnisloser Versuch am 8. 6. 2026; Geschäftsjahr bis 8. 6. 2027. Kündigung am 7. 12. 2026: Versuch innerhalb, Kündigung rechtzeitig; die Lesarten weichen ab (Befugnis oder nicht geregelt). Ohne Versuch und mit einem Versuch vom 7. 6. 2026 bei Kündigung am 8. 12. ausgeschlossen; ist ein Verwalter bestellt, sagt Abs 3 nichts. Versuch am 10. 6. und Kündigung am 9. 12.: Versuch innerhalb, aber zu spät gekündigt, auch in der Lesart der übertragenen Befugnis nicht geregelt. -/
theorem glaeubiger339_beispiele :
    versuchInnerhalb339 (some (kt 2026 6 8)) (kt 2026 12 7) = .ja ∧
    versuchInnerhalb339 (some (kt 2026 6 8)) (kt 2026 12 8) = .offen ∧
    versuchInnerhalb339 (some (kt 2026 6 8)) (kt 2026 12 9) = .nein ∧
    versuchInnerhalb339 (some (kt 2026 12 8)) (kt 2026 12 7) = .nein ∧
    versuchInnerhalb339 (some (kt 2026 12 7)) (kt 2026 12 7) = .ja ∧
    glaeubigerNach339 .befugnisUebertragen false .auseinandersetzung (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 7) true = .besteht ∧
    glaeubigerNach339 .nurBedingung false .auseinandersetzung (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 7) true = .nichtGeregelt ∧
    glaeubiger339 false .auseinandersetzung (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 7) true = .offen ∧
    glaeubiger339 false .auseinandersetzung none (kt 2027 6 8) (kt 2026 12 7) true = .ausgeschlossen ∧
    glaeubiger339 false .auseinandersetzung (some (kt 2026 6 7)) (kt 2027 6 8) (kt 2026 12 8) true = .ausgeschlossen ∧
    glaeubiger339 false .auseinandersetzung (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 8) true = .offen ∧
    glaeubigerNach339 .befugnisUebertragen false .auseinandersetzung (some (kt 2026 6 10)) (kt 2027 6 8) (kt 2026 12 9) true = .nichtGeregelt ∧
    glaeubiger339 false .auseinandersetzung (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 7) false = .ausgeschlossen ∧
    glaeubiger339 true .auseinandersetzung (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 7) true = .nichtGeregelt ∧
    glaeubiger339 false .anderes (some (kt 2026 6 8)) (kt 2027 6 8) (kt 2026 12 7) true = .nichtGeregelt := by decide +kernel

/-- **§ 339 Abs 3 (Monatsende, von der Kündigung zurück):** Kündigung am 31. 8. 2026: Die sechs Monate beginnen am 28. 2. 2026; ein Versuch an diesem Tag ist offen, am 27. 2. zu früh, am 1. 3. innerhalb. Kündigung am 28. 2. 2027 (letzter Tag des Monats): Beginn am 28. 8. oder 31. 8. 2026; ein Versuch am 27. 8. ist zu früh, am 28. und 31. 8. offen, am 1. 9. innerhalb. Auch die Kündigung des Gläubigers liest den Zeitraum: am 31. 8. 2026 zum 28. 2. 2027 mit einem Versuch vom 27. 2. ausgeschlossen, vom 28. 2. offen, vom 1. 3. nach der Lesart der übertragenen Befugnis besteht. -/
theorem versuchInnerhalb339_monatsende :
    beginn339 (kt 2026 8 31) = .am (tagNr 2026 2 28) ∧
    versuchInnerhalb339 (some (kt 2026 2 27)) (kt 2026 8 31) = .nein ∧
    versuchInnerhalb339 (some (kt 2026 2 28)) (kt 2026 8 31) = .offen ∧
    versuchInnerhalb339 (some (kt 2026 3 1)) (kt 2026 8 31) = .ja ∧
    beginn339 (kt 2027 2 28) = .offen (tagNr 2026 8 28) (tagNr 2026 8 31) ∧
    versuchInnerhalb339 (some (kt 2026 8 27)) (kt 2027 2 28) = .nein ∧
    versuchInnerhalb339 (some (kt 2026 8 28)) (kt 2027 2 28) = .offen ∧
    versuchInnerhalb339 (some (kt 2026 8 31)) (kt 2027 2 28) = .offen ∧
    versuchInnerhalb339 (some (kt 2026 9 1)) (kt 2027 2 28) = .ja ∧
    glaeubiger339 false .auseinandersetzung (some (kt 2026 2 27)) (kt 2027 2 28) (kt 2026 8 31) true = .ausgeschlossen ∧
    glaeubigerNach339 .befugnisUebertragen false .auseinandersetzung (some (kt 2026 2 28)) (kt 2027 2 28) (kt 2026 8 31) true = .offen ∧
    glaeubigerNach339 .befugnisUebertragen false .auseinandersetzung (some (kt 2026 3 1)) (kt 2027 2 28) (kt 2026 8 31) true = .besteht := by
  decide +kernel

/-- **§ 339 Abs 3 (für alle Eingaben):** Ohne ergebnislosen Vollzugsversuch kann der Gläubiger in keiner Lesart kündigen, wenn kein Verwalter bestellt ist. -/
theorem glaeubiger339_ohne_versuch (l : Lesart339) (e : Erfasst339) (g k : KalenderTag) (gen : Bool) (he : e ≠ .anderes) :
    glaeubigerNach339 l false e none g k gen = .ausgeschlossen := by
  cases l <;> cases gen <;> simp [glaeubigerNach339, he, versuchInnerhalb339, mitGenehmigung339, genehmigung331,
    Vermoegensrecht326.genehmigungspflichtig331, notwendigeBedingung]

/-- **§ 340 Abs 1 Satz 1 und Abs 2 Satz 1 (Beispiele, Rollen):** GmbH-Anteil mit Zustimmung der Gesellschaft, Verkauf geplant: Verpflichteter, betreibender Gläubiger, Pfandgläubiger bis dahin und die Gesellschaft erhalten den Schätzwert; ein später pfändender Gläubiger, ein Gesellschafter ohne Zustimmungsrecht und andere nicht. Sind Gesellschaft und Gesellschafter zustimmungsberechtigt, erhalten ihn beide. Bei Zwangsverwaltung keine Bekanntgabe; frei übertragbare Anteile oder keine Kapitalgesellschaft: nichts. -/
theorem bekanntgabe340_beispiele :
    bekanntgabe340 true ⟨true, false⟩ .verkauf .verpflichteter = .besteht ∧
    bekanntgabe340 true ⟨true, false⟩ .verkauf .betreibenderGlaeubiger = .besteht ∧
    bekanntgabe340 true ⟨true, false⟩ .verkauf (.pfandglaeubiger true) = .besteht ∧
    bekanntgabe340 true ⟨true, false⟩ .verkauf (.pfandglaeubiger false) = .nichtGeregelt ∧
    bekanntgabe340 true ⟨true, false⟩ .verkauf .gesellschaft = .besteht ∧
    bekanntgabe340 true ⟨true, false⟩ .verkauf .gesellschafter = .nichtGeregelt ∧
    bekanntgabe340 true ⟨false, true⟩ .verkauf .gesellschafter = .besteht ∧
    bekanntgabe340 true ⟨false, true⟩ .verkauf .gesellschaft = .nichtGeregelt ∧
    bekanntgabe340 true ⟨true, true⟩ .verkauf .gesellschaft = .besteht ∧
    bekanntgabe340 true ⟨true, true⟩ .verkauf .gesellschafter = .besteht ∧
    bekanntgabe340 true ⟨true, false⟩ .verkauf .anderer = .nichtGeregelt ∧
    bekanntgabe340 true ⟨true, false⟩ .zwangsverwaltung .verpflichteter = .ausgeschlossen ∧
    bekanntgabe340 true ⟨false, false⟩ .verkauf .verpflichteter = .nichtGeregelt ∧
    bekanntgabe340 false ⟨true, false⟩ .verkauf .verpflichteter = .nichtGeregelt := by decide

/-- **§ 340 Abs 1 Satz 2 (Beispiele, Rollen):** Börsenpreis genügt; sonst entscheiden Gläubiger, Verpflichteter und Zustimmungsberechtigter je für sich: fehlt einer bei der Einigung, sagt Satz 2 nichts. Die Einigung eines nicht zustimmungsberechtigten Gesellschafters ersetzt die der Gesellschaft nicht und umgekehrt. Sind beide zustimmungsberechtigt, genügt die Einigung beider, die nur eines ist offen. Frei übertragbar oder keine Kapitalgesellschaft: nichts. -/
theorem schaetzung340_beispiele :
    schaetzung340 true ⟨true, false⟩ true false false false false = .besteht ∧
    schaetzung340 true ⟨true, false⟩ false true true true false = .besteht ∧
    schaetzung340 true ⟨true, false⟩ false true true false true = .nichtGeregelt ∧
    schaetzung340 true ⟨false, true⟩ false true true false true = .besteht ∧
    schaetzung340 true ⟨false, true⟩ false true true true false = .nichtGeregelt ∧
    schaetzung340 true ⟨true, true⟩ false true true true true = .besteht ∧
    schaetzung340 true ⟨true, true⟩ false true true true false = .offen ∧
    schaetzung340 true ⟨true, true⟩ false true true false true = .offen ∧
    schaetzung340 true ⟨true, true⟩ false true true false false = .nichtGeregelt ∧
    schaetzung340 true ⟨true, false⟩ false false true true true = .nichtGeregelt ∧
    schaetzung340 true ⟨true, false⟩ false true false true true = .nichtGeregelt ∧
    schaetzung340 true ⟨false, false⟩ true true true true true = .nichtGeregelt ∧
    schaetzung340 false ⟨true, false⟩ true true true true true = .nichtGeregelt ∧
    einigung340 ⟨false, false⟩ true true = .nein := by decide

/-- **§ 340 Abs 1 Satz 3 (Feiertag, Rolle des Zustimmungsberechtigten):** Benachrichtigung am 8. 10. 2026, Schätzwert 1 000 000 Cent. Die zwei Monate fallen auf den 8. 12. (Feiertag) und enden am 9. 12. Ohne Übernahme ist die Zustimmung am 10. 12. entbehrlich, am 7. und 9. 12. sagt Satz 3 nichts; eine Übernahme am 9. 12. ist rechtzeitig. Übernimmt ein zugelassener Käufer am 1. 12. (oder schon am Tag der Benachrichtigung) zum Schätzwert, bleibt die Zustimmung nötig (nichts entfällt); ist der Käufer nicht zugelassen oder der Preis zu niedrig, entfällt sie. Ein Schätzwert von null ist unmöglich. -/
theorem zustimmung340_feiertag :
    ende340 kalender2026 (kt 2026 10 8) = .am (tagNr 2026 12 9) ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) none 1000000 (kt 2026 12 10) = some .ausgeschlossen ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) none 1000000 (kt 2026 12 9) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) none 1000000 (kt 2026 12 7) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 12 1, true, 1000000⟩) 1000000 (kt 2026 12 10) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 12 1, false, 1000000⟩) 1000000 (kt 2026 12 10) = some .ausgeschlossen ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 12 1, true, 999999⟩) 1000000 (kt 2026 12 10) = some .ausgeschlossen ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 12 9, true, 1000000⟩) 1000000 (kt 2026 12 10) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 12 11, true, 1000000⟩) 1000000 (kt 2026 12 10) = some .ausgeschlossen ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 10 7, true, 1000000⟩) 1000000 (kt 2026 12 10) = some .ausgeschlossen ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) (some ⟨kt 2026 10 8, true, 1000000⟩) 1000000 (kt 2026 12 10) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) none 1000000 (kt 2026 10 7) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true none none 1000000 (kt 2026 12 10) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 false (some (kt 2026 10 8)) none 1000000 (kt 2026 12 10) = some .nichtGeregelt ∧
    zustimmung340 kalender2026 true (some (kt 2026 10 8)) none 0 (kt 2026 12 10) = none := by decide +kernel

/-- **§ 340 Abs 1 Satz 3 (Karfreitag):** Benachrichtigung am 3. 2. 2026: die zwei Monate enden am Karfreitag, 3. 4. 2026; ob das Ende auf Dienstag, 7. 4. rückt, ist offen. Ohne Übernahme ist die Zustimmung am 7. 4. `offen`, am 8. 4. entbehrlich. -/
theorem zustimmung340_karfreitag :
    ende340 kalender2026 (kt 2026 2 3) = .offen (tagNr 2026 4 3) (tagNr 2026 4 7) ∧
    zustimmung340 kalender2026 true (some (kt 2026 2 3)) none 1000000 (kt 2026 4 7) = some .offen ∧
    zustimmung340 kalender2026 true (some (kt 2026 2 3)) none 1000000 (kt 2026 4 8) = some .ausgeschlossen := by decide +kernel

/-- **§ 340 Abs 1 Satz 3 und § 76 Abs 2 Satz 3 GmbHG (für alle Eingaben):** Macht § 340 Abs 1 Satz 3 nichts entbehrlich, rechnet `uebertragbar340` genau wie `GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76`; ist die Zustimmung entbehrlich, wirkt eine verweigerte Zustimmung wie eine erteilte. -/
theorem uebertragbar340_wie76 (v : Bool) (z w : Wertung) :
    uebertragbar340 v z w .nichtGeregelt = GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76 v z w ∧
    uebertragbar340 v z w .ausgeschlossen = GmbHG.Geschaeftsanteile75.vertraglicheVoraussetzungen76 v .ja w := by
  cases v <;> cases z <;> cases w <;> decide

/-- **§ 340 Abs 1 Satz 3 mit § 76 Abs 2 GmbHG (Beispiele):** Verweigert die Gesellschaft die vorgesehene Zustimmung, sperrt § 76 die Übertragung; nach Ablauf der zwei Monate ohne Übernahme nicht mehr; am Randtag offen. -/
theorem uebertragbar340_beispiele :
    uebertragbar340 true .nein .ja .nichtGeregelt = .ausgeschlossen ∧
    uebertragbar340 true .nein .ja .ausgeschlossen = .nichtGeregelt ∧
    uebertragbar340 true .nein .ja .offen = .offen ∧
    uebertragbar340 true .nein .nein .ausgeschlossen = .ausgeschlossen := by decide

/-- **§ 340 Abs 2 Satz 2 (Beispiele):** Vor der Bestellung des Zwangsverwalters ist der Zustimmungsberechtigte einzuvernehmen, danach oder bei Verkauf sagt Satz 2 nichts. -/
theorem einvernehmung340_beispiele :
    einvernehmung340 true .zwangsverwaltung false = .besteht ∧ einvernehmung340 true .zwangsverwaltung true = .nichtGeregelt ∧
    einvernehmung340 true .verkauf false = .nichtGeregelt ∧ einvernehmung340 false .zwangsverwaltung false = .nichtGeregelt := by decide

/-- **§ 340 Abs 3 Satz 1 (Beispiele, Lesarten):** Beim Freihandverkauf ist zu verständigen, bei der Versteigerung weichen die Lesarten ab, bei Zwangsverwaltung oder ohne Aufgriffsrecht sagt Satz 1 nichts. -/
theorem verstaendigung340_beispiele :
    verstaendigung340 true .verkauf = .besteht ∧ verstaendigung340 true .versteigerung = .offen ∧
    verstaendigungNach340 .nurVerkauf true .versteigerung = .nichtGeregelt ∧
    verstaendigungNach340 .auchVersteigerung true .versteigerung = .besteht ∧
    verstaendigung340 true .zwangsverwaltung = .nichtGeregelt ∧ verstaendigung340 false .verkauf = .nichtGeregelt := by decide

/-- **§ 340 Abs 3 Satz 2 (Feiertag, Rolle des Aufgriffsberechtigten):** Verständigung am 8. 10. 2026. Die zwei Monate fallen auf den 8. 12. (Feiertag) und enden am 9. 12. Erklärung und Zahlung am Tag der Verständigung, am 7. 12. oder Zahlung am 8. oder 9. 12.: ausgeübt; am 10. 12.: Satz 2 sagt nichts. Ohne Erklärung gegenüber dem Verwalter, ohne Zahlung, vor der Verständigung oder ohne Verständigung: nichts. -/
theorem aufgriff340_feiertag :
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 7)) (some (kt 2026 12 7)) true = .besteht ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 10 8)) (some (kt 2026 10 8)) true = .besteht ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 7)) (some (kt 2026 12 8)) true = .besteht ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 7)) (some (kt 2026 12 9)) true = .besteht ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 7)) (some (kt 2026 12 10)) true = .nichtGeregelt ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 10)) (some (kt 2026 12 7)) true = .nichtGeregelt ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 7)) (some (kt 2026 12 7)) false = .nichtGeregelt ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 12 7)) none true = .nichtGeregelt ∧
    aufgriff340 kalender2026 true (some (kt 2026 10 8)) (some (kt 2026 10 7)) (some (kt 2026 12 7)) true = .nichtGeregelt ∧
    aufgriff340 kalender2026 true none (some (kt 2026 12 7)) (some (kt 2026 12 7)) true = .nichtGeregelt ∧
    aufgriff340 kalender2026 false (some (kt 2026 10 8)) (some (kt 2026 12 7)) (some (kt 2026 12 7)) true = .nichtGeregelt := by decide +kernel

end AustrianLawLean.EO.Gesellschaftsanteil339
