import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.AbgEO.Sachen

/-!
# Exekutionspaket, erweitertes Exekutionspaket, mehrere Gläubiger, Pfändung zugunsten weiterer Gläubiger (§§ 19, 20, 21, 22 EO)

Das Modul erfasst den Umfang der Exekution zur Hereinbringung einer Geldforderung nach den bewilligten Vermögensobjekten und Exekutionsmitteln und den Verzicht des Gläubigers auf einzelne Vermögensobjekte (§ 19 Abs 1), das Exekutionspaket bei einem Antrag ohne Exekutionsmittel (Abs 2); das erweiterte Exekutionspaket mit allen Arten der Exekution auf das bewegliche Vermögen, dem Verwalter, der Voraussetzung eines ergebnislosen Pakets bis 10 000 Euro Kapital, den Pflichten des Verwalters, dem Vermögensverzeichnis ohne die Sperre des § 49 Abs 1 und der Überlassung eines Vermögensobjekts ohne Ertrag über den Kosten (§ 20); den Beitritt eines weiteren Gläubigers mit nachrangigen Pfandrechten, die weitere Ermittlung durch den Verwalter, die Erneuerung des Inventars nach drei Monaten und den Rang der Pfandrechte (§ 21); den Verwalter als Kurator für den Mehrerlös (§ 22). Das Ruhen rechnet `Vollzug16.ruht18`, den Verwalter im Auftrag des Gerichts `Vollzug16.imAuftragDesGerichts16`, den pfändbaren Teil einer beschränkt pfändbaren Forderung `EO.Existenzminimum.pfaendbar`, den Ertrag über den Kosten `AbgEO.Einstellung.ertragNichtUeberKosten`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 19 (`NOR40233533`), § 20 (`NOR40233562`), § 21 (`NOR40233534`), § 22 (`NOR40233563`).

Zitate:
* **§ 19 EO:**
  * § 19 Abs 1 Satz 1: „Die Exekution zur Hereinbringung einer Geldforderung wird auf die Vermögensobjekte und mit den Exekutionsmitteln geführt, die auf Antrag des betreibenden Gläubigers vom Gericht bewilligt wurden.“
  * § 19 Abs 1 Satz 2: „Ist die Exekution auf alle Vermögensobjekte einer oder mehrerer Exekutionsmittel gerichtet, so kann der betreibende Gläubiger auf die Pfändung von im Antrag genannten Vermögensobjekten verzichten, auch auf die Pfändung von Forderungen gegenüber einem von ihm genannten oder sich aus der Auskunft des Dachverbands der Sozialversicherungsträger ergebenden Drittschuldner.“
  * § 19 Abs 2 Satz 1: „Beantragt der Gläubiger Exekution zur Hereinbringung einer Geldforderung, ohne ein Exekutionsmittel zu nennen, so erfasst diese, wenn der Gläubiger nichts anderes beantragt, als Exekutionspaket“
  * § 19 Abs 2 Z 1: „die Exekution auf bewegliche Sachen und Papiere nach § 249,“
  * § 19 Abs 2 Z 2: „die Exekution auf vom betreibenden Gläubiger genannte wiederkehrende beschränkt pfändbare Geldforderungen und auf vom Dachverband der Sozialversicherungsträger nach § 295 ermittelte sowie“
  * § 19 Abs 2 Z 3: „die Aufnahme eines Vermögensverzeichnisses nach § 47.“
* **§ 20 EO:**
  * § 20 Abs 1 Satz 1: „Beantragt der Gläubiger zur Hereinbringung einer Geldforderung das erweiterte Exekutionspaket, so erfasst diese Exekution, wenn der Gläubiger nichts anderes beantragt, alle Arten der Exekution auf das bewegliche Vermögen (§§ 249 bis 345) und die Aufnahme eines Vermögensverzeichnisses nach § 47.“
  * § 20 Abs 1 Satz 2: „Zur Durchführung des erweiterten Exekutionspakets ist ein Verwalter zu bestellen.“
  * § 20 Abs 2: „Übersteigt die hereinzubringende Forderung an Kapital nicht 10.000 Euro, so setzt die Bewilligung der Exekution nach Abs. 1 voraus, dass die Exekution auf bewegliche Sachen im Rahmen eines Exekutionspakets nach § 19 ergebnislos (§ 252e Abs. 3) geblieben ist.“
  * § 20 Abs 3 Satz 1: „Der Verwalter hat, wenn möglich unter Zuziehung des Verpflichteten, unverzüglich pfändbare Vermögensobjekte zu ermitteln und in ein Inventar aufzunehmen sowie jene Vermögensobjekte, die zur Deckung der hereinzubringenden Forderung erforderlich sind, zu pfänden.“
  * § 20 Abs 3 Satz 2: „Er kann den Verpflichteten zur Abgabe eines Vermögensverzeichnisses auffordern; § 49 Abs. 1 ist nicht anzuwenden.“
  * § 20 Abs 3 Satz 3: „Der Verpflichtete hat dieses vor Gericht oder dem Vollstreckungsorgan zu bekräftigen, wenn das Gericht ihn auf Antrag des Verwalters oder des betreibenden Gläubigers hiezu auffordert.“
  * § 20 Abs 4 Satz 1: „Das Gericht kann auf Antrag einer Partei oder des Verwalters ein gepfändetes Vermögensobjekt dem Verpflichteten überlassen und von dessen Verwertung absehen, wenn nicht zu erwarten ist, dass die Fortsetzung oder Durchführung der Exekution auf dieses Vermögensobjekt einen die Kosten übersteigenden Ertrag ergeben wird.“
  * § 20 Abs 4 Satz 2: „Das Pfandrecht erlischt mit Eintritt der Rechtskraft des Beschlusses.“
* **§ 21 EO:**
  * § 21 Abs 1: „Ein Gläubiger, zu dessen Gunsten während der Anhängigkeit eines erweiterten Exekutionspaketes ebenfalls die Exekution durch ein solches Exekutionspaket gegen denselben Verpflichteten bewilligt wird, tritt damit dem bereits bewilligten Verfahren bei; er erwirbt mit der Bewilligung (nachrangige) Pfandrechte an den bereits gepfändeten Vermögensobjekten und muss das Verfahren in der Lage annehmen, in der es sich zur Zeit seines Beitrittes befindet.“
  * § 21 Abs 2 Satz 1: „Reichen die gepfändeten Vermögensobjekte zur Deckung der hereinzubringenden Forderungen nicht aus, so hat der Verwalter weitere Vermögensobjekte zu ermitteln, zu pfänden und zu verwerten.“
  * § 21 Abs 2 Satz 2: „Es ist nach § 20 Abs. 3 vorzugehen, wenn davon auszugehen ist, dass der Verpflichtete seit der Aufnahme des Inventars oder dessen Ergänzung nach § 20 Abs. 3 Vermögen erworben hat oder seither mehr als drei Monate vergangen sind.“
  * § 21 Abs 2 Satz 3: „An den Vermögensobjekten wird zugunsten aller betreibender Gläubiger ein Pfandrecht begründet, soweit die Verfahren nicht ruhen; die zugunsten der Gläubiger begründeten Pfandrechte, deren Exekutionsverfahren bereits anhängig waren, sind vorrangig; der Rang richtet sich nach dem frühesten Zeitpunkt, zu dem zugunsten des betreibenden Gläubigers ein Pfandrecht im Rahmen des erweiterten Exekutionspaketes begründet wurde.“
* **§ 22 EO:**
  * § 22: „Ist ein Verwalter bestellt und wird auf Antrag eines weiteren betreibenden Gläubigers ein Vermögensobjekt gepfändet, das bereits vom Verwalter gepfändet worden ist, so wird der Verwalter hinsichtlich eines Mehrerlöses aus der Verwertung dieses Vermögensobjekts als Kurator für den weiteren betreibenden Gläubiger tätig.“

Verweisziel, nur zitiert (§ 20 Abs 3 Satz 2 erklärt es für nicht anwendbar): § 49 Abs 1 EO (`NOR40233561`) Satz 1: „Wer ein Vermögensverzeichnis abgegeben hat, ist zur neuerlichen Abgabe auch dritten Gläubigern gegenüber nur dann verpflichtet, wenn glaubhaft gemacht wird, dass er später Vermögen erworben habe.“ Satz 3: „Der Glaubhaftmachung bedarf es jedoch in beiden Fällen nicht, wenn seit Vollziehung der Haft oder Abgabe des Vermögensverzeichnisses mehr als ein Jahr vergangen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 19 (1 Treffer, gelesen), § 20 (1 Treffer, derselbe, gelesen), § 21 (4 Treffer, alle gelesen), § 22 (5 Treffer, alle gelesen). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* §§ 19 und 20, LG für ZRS Wien **RWZ0000225** (`ECLI:AT:LG00003:2022:RWZ0000225`, 46R25/22z; 2022-04-20; Gericht zweiter Instanz, nicht bindend): »Wurde das erweiterte Exekutionspaket bewilligt und kein Kostenvorschuss erlegt, ist die Exekution auf das einfache Exekutionspaket einzuschränken.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `umfangNachVorschuss20`.
* § 21, OGH **RS0000656** (`ECLI:AT:OGH0002:1978:RS0000656`, 1Ob537/78; 3Ob53/92 (3Ob54/92); 3Ob50/92; 3Ob134/11v; 3Ob192/12z; 3Ob203/13v; 2013-12-19): »Behauptet der Verpflichtete, dass er nach der Absicht der Parteien weniger oder etwas anderes zu leisten hatte als dies der Formulierung des zwischen ihnen abgeschlossenen gerichtlichen Vergleichs entspricht, so steht ihm nach Einleitung der Exekution bis zu deren Beendigung die Klage nach § 36 Abs 1 Z 1 EO zu.« Einordnung: Impugnationsklage (§ 36 EO); betrifft nicht den geltenden § 21; nicht modelliert.
* § 21, OGH **RS0122189** (`ECLI:AT:OGH0002:2007:RS0122189`, 3Nc13/07b; 3Nc13/07b; 2007-07-19): »§ 31 JN kann im Exekutionsverfahren subsidiär für jene Fälle zur Anwendung gelangen, in denen mangels Vorliegens der Tatbestandsvoraussetzungen der §§ 21 oder 22 EO eine Verbindung nach diesen Vorschriften nicht möglich ist, etwa wenn die betroffenen Exekutionsgerichte nicht im selben Oberlandesgerichtssprengel liegen.« Einordnung: Nennt §§ 21 und 22 einer früheren Gliederung (Verbindung von Exekutionen, heute § 23); eingeordnet in `EO.Verbindung23`.
* § 21, OGH **RS0000657** (`ECLI:AT:OGH0002:1978:RS0000657`, 1Ob537/78; 1978-03-17): »Bei einem gerichtlichen Vergleich als Exekutionstitel kann der Verpflichtete die Herausgabe dessen, was dem betreibenden Gläubiger nach dem Willen der vertragsschließenden Parteien nicht zukommen sollte, mit besonderer Klage begehren. Besteht der Exekutionstitel freilich in einem Urteil, wird einem solchen Begehren regelmäßig die Rechtskraft der gerichtlichen Entscheidung entgegenstehen.« Einordnung: Klage gegen den Titel; betrifft nicht den geltenden § 21; nicht modelliert.
* §§ 21 und 22, OGH **RS0000577** (`ECLI:AT:OGH0002:1976:RS0000577`, 3Ob132/76; 1976-10-29): »Bei Exekutionen, die bei verschiedenen Gerichten zur Hereinbringung derselben vollstreckbaren Forderung gegen denselben Verpflichteten durch Anwendung gleicher oder verschiedenartiger Exekutionsmittel geführt werden, ist es nicht Aufgabe der mit den Exekutionen befaßten Gerichte, gegenseitig Kontakte vor Entscheidungen aufzunehmen. In Fällen, in denen eine solche Bedachtnahme auf die beim anderen Gericht anhängige Exekution geboten ist, ist es vielmehr Sache des Verpflichteten, geeignete Anträge zu stellen.« Einordnung: Abstimmung mehrerer Gerichte (frühere Gliederung, Verbindung); nicht modelliert.
* § 22, OGH **RS0122189**: siehe § 21 (derselbe Rechtssatz, auch unter § 22 verzeichnet).
* § 22, OGH **RS0000660** (`ECLI:AT:OGH0002:1966:RS0000660`, 3Ob129/66; 1966-10-19): »Die Entscheidung des Oberlandesgerichtes über einen Antrag gemäß § 22 Abs 2 und 3 EO ist auch dann unanfechtbar, wenn der Antrag abgewiesen wurde.« Einordnung: Nennt § 22 Abs 2 und 3 einer früheren Gliederung (Verbindung, heute § 23 Abs 2 und 3); gerechnet in `Verbindung23.rekurs23` (siehe die Spannung dort).
* § 22, OGH **RS0000659** (`ECLI:AT:OGH0002:1935:RS0000659`, 4Ob210/35; 3Ob109/66 (3Ob110/66); 1966-09-28): »Die Entscheidung des Oberlandesgerichtes über einen Antrag auf Verbindung von Exekutionen ist auf jeden Fall unanfechtbar, mag sie dem Antrage Folge geben oder ihn abweisen.« Einordnung: Ebenso (frühere Gliederung, heute § 23 Abs 3 Satz 3); gerechnet in `Verbindung23.rekurs23`.
* § 22, OGH **RS0001915** (`ECLI:AT:OGH0002:1950:RS0001915`, 1Ob44/50; 3Ob281/53; 1953-04-30): »Über die Notwendigkeit devisenbehördlicher Genehmigungen im Realexekutionsverfahren.« Einordnung: Devisenrecht; nicht einschlägig, nicht modelliert.

## Spannungen

### Ohne Kostenvorschuss nur das einfache Exekutionspaket
**Art:** Ergänzung

**Wortlaut:** § 20 Abs 1 Satz 1 EO: „Beantragt der Gläubiger zur Hereinbringung einer Geldforderung das erweiterte Exekutionspaket, so erfasst diese Exekution, wenn der Gläubiger nichts anderes beantragt, alle Arten der Exekution auf das bewegliche Vermögen (§§ 249 bis 345) und die Aufnahme eines Vermögensverzeichnisses nach § 47.“ (`NOR40233562`)

**Rechtsprechung:** LG für ZRS Wien RWZ0000225, 46R25/22z, 2022-04-20 (Gericht zweiter Instanz): »Wurde das erweiterte Exekutionspaket bewilligt und kein Kostenvorschuss erlegt, ist die Exekution auf das einfache Exekutionspaket einzuschränken.«

**Modell:** `umfangNachVorschuss20` rechnet beide Sichten: Nach dem Wortlaut erfasst das bewilligte erweiterte Paket alle Arten der Exekution auf das bewegliche Vermögen, auch ohne Vorschuss; nach dem Rechtssatz ohne Vorschuss nur das Paket des § 19 Abs 2. `vorschuss20_sichten` zeigt den Unterschied an einer Forderung, die kein wiederkehrender Bezug ist.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Nicht bewilligte Vermögensobjekte (§ 19 Abs 1 Satz 1):** Die Exekution ‚wird auf die … geführt, die … bewilligt wurden‘. Dass sie auf anderes nicht geführt wird, steht nicht ausdrücklich da (kein ‚nur‘): ‚nicht geregelt‘ (`erfasst19`).
* **Gleicher frühester Zeitpunkt (§ 21 Abs 2 Satz 3):** Haben zwei Gläubiger derselben Klasse ihr frühestes Pfandrecht am selben Tag erworben, sagt der Text nichts über ihren Rang (‚nicht geregelt‘, `vorrang21`). Der zweite Halbsatz (‚der Rang richtet sich nach dem frühesten Zeitpunkt‘) gilt im Modell innerhalb jeder Klasse (bereits anhängig oder nicht).
* **Mehrerlös (§ 22):** Was ‚Mehrerlös‘ ist und wie er zu rechnen ist, sagt der Text nicht; das Modell rechnet ihn nicht (siehe Nicht modelliert), `kurator22` nennt nur, ob der Verwalter als Kurator tätig wird.
* **Drei Monate (§ 21 Abs 2 Satz 2):** ‚mehr als drei Monate vergangen‘ ist kein Fristende für eine Handlung; im Modell ohne Verschiebung an freien Tagen, ab dem Tag nach dem Tag gleicher Zahl (`erneuerung21`). Ebenso ‚mehr als ein Jahr‘ in § 49 Abs 1 Satz 3 (`neuerlichesVerzeichnis20`).

## Befunde

Das Modul `Exekutionspaket19` bildet §§ 19 bis 22 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Erweitertes Paket umfasst das einfache (`erweitert20_umfasst_19`):** Für alle Exekutionsarten gilt: Was das Exekutionspaket des § 19 Abs 2 erfasst, erfasst auch das erweiterte Paket des § 20 Abs 1. Umgekehrt nicht: eine nicht wiederkehrende Forderung oder ein Vermögensrecht erfasst nur das erweiterte (`umfang19_20_beispiele`).
* **Pfändbarer Teil im Paket (`pfaendbarImPaket19_beispiele`):** Ein genannter Bezug von 2 000 Euro monatlich mit Sonderzahlungen, ohne Unterhaltspflicht: 484,40 Euro pfändbar (über `EO.Existenzminimum.pfaendbar`); mit anderem Antrag oder für einen Bezug, der weder genannt noch ermittelt ist, nichts im Paket.
* **Grenze 10 000 Euro (`bewilligung20_grenze`):** Bei 10 000 Euro Kapital setzt die Bewilligung ein ergebnisloses Paket voraus (sonst `ausgeschlossen`), bei 10 000,01 Euro nicht.
* **Abgleich mit `AbgEO.Sachen` (`ueberlassung20_wie_abgeo`):** Für alle Beträge darf das Gericht auf Antrag genau dann überlassen, wenn auch der Vollstrecker der Abgabenbehörde bei offenkundig geringem Ertrag nicht pfändet (erwarteter Ertrag nicht über den Kosten).
* **§ 49 Abs 1 im erweiterten Paket nicht anzuwenden (`neuerlichesVerzeichnis20_abweichung`):** Vermögensverzeichnis am 8. 12. 2025 abgegeben: Außerhalb des Pakets ist der Verpflichtete am 8. 12. 2026 ohne Glaubhaftmachung nicht zur neuerlichen Abgabe verpflichtet (`ausgeschlossen`), am 9. 12. 2026 schon nicht mehr gesperrt; im erweiterten Paket kann der Verwalter ihn an beiden Tagen auffordern.
* **Beitretender Gläubiger nachrangig (`beitritt21_nachrangig`):** Für alle Tage geht das Pfandrecht eines Gläubigers, dessen Verfahren bereits anhängig war, dem eines beitretenden vor, auch wenn dieser früher ein Pfandrecht erworben hätte.
* **Drei Monate seit dem Inventar (`erneuerung21_grenze`):** Inventar am 8. 9. 2026: am 8. 12. 2026 (Feiertag) noch nicht mehr als drei Monate, am 9. 12. schon; dann ist nach § 20 Abs 3 vorzugehen.
* **Ruhen (`pfandrecht21_ruht18`):** Ruht das Verfahren eines Gläubigers nach § 18 Abs 2, wird für ihn kein Pfandrecht begründet.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Umfang, Pflicht oder Befugnis = `besteht`; ‚setzt voraus‘, ‚ist nicht anzuwenden‘ und ‚soweit die Verfahren nicht ruhen‘ = `ausgeschlossen`, wo die Voraussetzung fehlt; der Text schweigt = ‚nicht geregelt‘. Bei `vorrang21` heißt `besteht`, dass der erste Gläubiger dem zweiten vorgeht, `ausgeschlossen`, dass der zweite vorgeht.
* Beträge in Cent, Tage als `KalenderTag`. Ob die Fahrnisexekution im Paket ergebnislos (§ 252e Abs 3) geblieben ist, ob ein Ertrag über den Kosten zu erwarten ist (als erwarteter Ertrag und Kosten) und ob der Verpflichtete Vermögen erworben hat, sind Eingaben.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 105 Mutanten, 82 gültig, 81 getötet, 1 überlebt, 23 ungültig. Der Überlebende ist gleichwertig: `erneuerung21` mit vertauschten Argumenten von `Wertung.oder` (das Kleene-‚oder‘ ist kommutativ).

Handmutanten für `verwalter20` und `pfandrecht21`, die keinen gültigen Werkzeug-Mutanten haben (Kopien unter `~/scratch/eo/tmp-Exekutionspaket19/hm/`): 5, alle getötet (Verwalter beim erweiterten Paket ‚nicht geregelt‘ oder bei jedem Antrag `besteht`, `verwalter20_im_auftrag`; Pfandrecht trotz Ruhens, `ausgeschlossen` bei offenem Ruhen, ‚nicht geregelt‘ ohne Ruhen, `pfandrecht21_ruht18`).

Nachlauf nach dem Review (`-j 1 --def pfaendbarImPaket19 --def kurator22`): 13 Mutanten, 8 gültig, 8 getötet, 0 überlebt, 5 ungültig.

## Nicht modelliert

Nicht abgebildet sind die Exekutionsarten selbst (§§ 249 bis 345), die Voraussetzungen des Vermögensverzeichnisses (§ 47), die Ergebnislosigkeit nach § 252e Abs 3 (Eingabe), die Anfrage beim Dachverband (§ 295), die Kosten und der Kostenvorschuss des Verwalters, die Verwertung und Verteilung und die Höhe des Mehrerlöses (§ 22; der Text gibt keine Rechenregel, er setzt den Mehrerlös voraus).

Alle Stellen der §§ 19 bis 22 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20, 21, 22 EO, LG für ZRS Wien RWZ0000225 | `erweitert20_umfasst_19`, `bewilligung20_grenze`, `ueberlassung20_wie_abgeo`, `neuerlichesVerzeichnis20_abweichung`, `beitritt21_nachrangig`

namespace AustrianLawLean.EO.Exekutionspaket19

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Umfang der Exekution (§ 19 Abs 1 und 2, § 20 Abs 1) -/

/-- Eine Art der Exekution zur Hereinbringung einer Geldforderung, soweit §§ 19 und 20 sie unterscheiden. -/
inductive Exekutionsart19 where
  /-- Exekution auf bewegliche Sachen und Papiere nach § 249 (§ 19 Abs 2 Z 1). -/
  | fahrnis
  /-- Wiederkehrende beschränkt pfändbare Geldforderung, die der betreibende Gläubiger genannt hat (§ 19 Abs 2 Z 2). -/
  | bezugGenannt
  /-- Wiederkehrende beschränkt pfändbare Geldforderung, die der Dachverband nach § 295 ermittelt hat (§ 19 Abs 2 Z 2). -/
  | bezugErmittelt
  /-- Eine wiederkehrende beschränkt pfändbare Geldforderung, die weder genannt noch ermittelt ist. -/
  | bezugSonst
  /-- Eine andere Geldforderung (etwa ein Kontoguthaben) oder ein anderes Recht des beweglichen Vermögens (§§ 290 bis 345). -/
  | anderesBeweglich
  /-- Aufnahme eines Vermögensverzeichnisses nach § 47 (§ 19 Abs 2 Z 3, § 20 Abs 1). -/
  | vermoegensverzeichnis
  /-- Exekution auf das unbewegliche Vermögen (nicht §§ 249 bis 345). -/
  | unbeweglich
  deriving DecidableEq, Repr

/-- Der Antrag des Gläubigers zur Hereinbringung einer Geldforderung. -/
inductive Antrag19 where
  /-- Mit genannten Exekutionsmitteln, wie bewilligt (§ 19 Abs 1 Satz 1). -/
  | mittel (bewilligt : List Exekutionsart19)
  /-- Ohne ein Exekutionsmittel zu nennen (§ 19 Abs 2); `nichtsAnderes`: der Gläubiger beantragt nichts anderes. -/
  | ohneMittel (nichtsAnderes : Bool)
  /-- Das erweiterte Exekutionspaket (§ 20 Abs 1); `nichtsAnderes` wie oben. -/
  | erweitert (nichtsAnderes : Bool)
  deriving DecidableEq, Repr

/-- **§ 19 Abs 2:** Gehört die Exekutionsart zum Exekutionspaket? Z 1 Fahrnis, Z 2 genannte oder vom Dachverband ermittelte wiederkehrende beschränkt pfändbare Forderungen, Z 3 Vermögensverzeichnis.
    * @key p19/abs2/z1
    * @key p19/abs2/z2
    * @key p19/abs2/z3 -/
def imPaket19 : Exekutionsart19 → Bool
  | .fahrnis | .bezugGenannt | .bezugErmittelt | .vermoegensverzeichnis => true
  | _ => false

/-- **§ 20 Abs 1 Satz 1:** Gehört die Exekutionsart zum erweiterten Paket? Alle Arten der Exekution auf das bewegliche Vermögen (§§ 249 bis 345) und das Vermögensverzeichnis; die Exekution auf das unbewegliche Vermögen nicht.
    * @key p20/abs1/satz1 -/
def imErweitertenPaket20 : Exekutionsart19 → Bool
  | .unbeweglich => false
  | _ => true

/-- **§ 19 Abs 1 Satz 1 und Abs 2, § 20 Abs 1 Satz 1:** Erfasst die Exekution die Exekutionsart? Mit genannten Mitteln die bewilligten (`besteht`); ohne Exekutionsmittel das Paket des § 19 Abs 2, mit erweitertem Paket alle Arten nach § 20 Abs 1, je ‚wenn der Gläubiger nichts anderes beantragt‘ (sonst bestimmt sein Antrag den Umfang: ‚nicht geregelt‘). Was nicht erfasst ist, regeln §§ 19 und 20 nicht (‚nicht geregelt‘, Wortlautfrage im Kopf).
    * @key p19/abs1/satz1
    * @key p19/abs2/satz1
    * @key p20/abs1/satz1 -/
def erfasst19 (a : Antrag19) (art : Exekutionsart19) : Ausgang :=
  match a with
  | .mittel l => if l.contains art then .besteht else .nichtGeregelt
  | .ohneMittel nichtsAnderes => if nichtsAnderes && imPaket19 art then .besteht else .nichtGeregelt
  | .erweitert nichtsAnderes => if nichtsAnderes && imErweitertenPaket20 art then .besteht else .nichtGeregelt

/-- **§ 19 Abs 2 Z 2 mit § 291a (`EO.Existenzminimum`):** Wie viel einer wiederkehrenden beschränkt pfändbaren Forderung die Exekution erfasst: Ist die Forderung erfasst (`erfasst19`), der pfändbare Teil nach `EO.Existenzminimum.pfaendbar` (Zeitraum, Richtsatz, Sonderzahlungen, Unterhaltspflichten, Berechnungsgrundlage); sonst `none`. Für andere Exekutionsarten `none`.
    * @key p19/abs2/z2 -/
def pfaendbarImPaket19 (a : Antrag19) (art : Exekutionsart19) (z : Existenzminimum.Zeitraum) (richtsatz : Nat)
    (sonderzahlungen : Bool) (unterhaltspflichten berechnungsgrundlage : Nat) : Option Nat :=
  match art with
  | .bezugGenannt | .bezugErmittelt =>
    if erfasst19 a art = .besteht then some (Existenzminimum.pfaendbar z richtsatz sonderzahlungen unterhaltspflichten berechnungsgrundlage)
    else none
  | _ => none

/-- Worauf der Gläubiger verzichten will (§ 19 Abs 1 Satz 2). -/
inductive Verzicht19 where
  /-- Ein im Antrag genanntes Vermögensobjekt. -/
  | genanntesObjekt
  /-- Forderungen gegen einen vom Gläubiger genannten Drittschuldner. -/
  | genannterDrittschuldner
  /-- Forderungen gegen einen Drittschuldner aus der Auskunft des Dachverbands. -/
  | drittschuldnerAusAuskunft
  /-- Ein anderes, im Antrag nicht genanntes Vermögensobjekt. -/
  | anderesObjekt
  deriving DecidableEq, Repr

/-- **§ 19 Abs 1 Satz 2:** Kann der Gläubiger auf die Pfändung verzichten? Ist die Exekution auf alle Vermögensobjekte eines oder mehrerer Exekutionsmittel gerichtet: für im Antrag genannte Vermögensobjekte und Forderungen gegen einen genannten oder sich aus der Auskunft des Dachverbands ergebenden Drittschuldner `besteht`. Sonst ‚nicht geregelt‘.
    * @key p19/abs1/satz2 -/
def verzicht19 (aufAlleObjekteGerichtet : Bool) (v : Verzicht19) : Ausgang :=
  if !aufAlleObjekteGerichtet then .nichtGeregelt
  else match v with
    | .anderesObjekt => .nichtGeregelt
    | _ => .besteht

/-! ## Erweitertes Exekutionspaket (§ 20) -/

/-- **§ 20 Abs 1 Satz 2:** Ist ein Verwalter zu bestellen? Beim erweiterten Paket `besteht`, sonst ‚nicht geregelt‘. Der Verwalter handelt im Auftrag und unter Leitung des Gerichts (§ 16 Abs 2, `verwalter20_im_auftrag`).
    * @key p20/abs1/satz2 -/
def verwalter20 : Antrag19 → Ausgang
  | .erweitert _ => .besteht
  | _ => .nichtGeregelt

/-- **LG für ZRS Wien RWZ0000225 (zu § 20, Gericht zweiter Instanz):** Umfang des bewilligten erweiterten Pakets je Sicht. Nach dem **Wortlaut** wie `erfasst19` mit dem erweiterten Paket; nach der **Rechtsprechung** ohne erlegten Kostenvorschuss eingeschränkt auf das einfache Paket des § 19 Abs 2. -/
def umfangNachVorschuss20 (s : Zustaendigkeit5b.Sicht5b) (vorschussErlegt : Bool) (art : Exekutionsart19) : Ausgang :=
  match s with
  | .wortlaut => erfasst19 (.erweitert true) art
  | .rechtsprechung => if vorschussErlegt then erfasst19 (.erweitert true) art else erfasst19 (.ohneMittel true) art

/-- 10 000 Euro in Cent (§ 20 Abs 2). -/
def grenze20 : Nat := 1000000

/-- **§ 20 Abs 2:** Setzt die Bewilligung des erweiterten Pakets ein ergebnisloses Paket voraus? Übersteigt das Kapital der hereinzubringenden Forderung (Cent) 10 000 Euro nicht, ist die Ergebnislosigkeit der Fahrnisexekution im Paket nach § 19 (§ 252e Abs 3, Wertung) notwendige Bedingung (fehlt sie: `ausgeschlossen`); darüber ‚nicht geregelt‘. Kapital null: `none`.
    * @key p20/abs2 -/
def bewilligung20 (kapital : Nat) (fahrnisImPaketErgebnislos : Wertung) : Option Ausgang :=
  if kapital = 0 then none
  else if kapital ≤ grenze20 then some (notwendigeBedingung fahrnisImPaketErgebnislos)
  else some .nichtGeregelt

/-- Die Pflichten des Verwalters nach § 20 Abs 3 Satz 1. -/
inductive Pflicht20 where
  /-- Pfändbare Vermögensobjekte unverzüglich ermitteln und in ein Inventar aufnehmen. -/
  | ermittelnUndInventar
  /-- Den Verpflichteten dabei zuziehen, wenn möglich. -/
  | zuziehung
  /-- Die zur Deckung der Forderung erforderlichen Vermögensobjekte pfänden. -/
  | pfaenden
  deriving DecidableEq, Repr

/-- **§ 20 Abs 3 Satz 1:** Hat der Verwalter die Pflicht? Ermitteln und Inventar: `besteht`; Zuziehung des Verpflichteten ‚wenn möglich‘ (Wertung); Pfänden, solange die gepfändeten Vermögensobjekte (Wert in Cent) die hereinzubringende Forderung nicht decken (`besteht`), danach ‚nicht geregelt‘. Forderung null: `none`.
    * @key p20/abs3/satz1 -/
def verwalterpflicht20 (p : Pflicht20) (zuziehungMoeglich : Wertung) (forderung gedeckt : Nat) : Option Ausgang :=
  if forderung = 0 then none
  else some (match p with
    | .ermittelnUndInventar => .besteht
    | .zuziehung => folgeWenn zuziehungMoeglich
    | .pfaenden => if gedeckt < forderung then .besteht else .nichtGeregelt)

/-- Wann eine Bestimmung des § 49 Abs 1 ohne Glaubhaftmachung gilt: mehr als ein Jahr seit der Abgabe (`Datum.plusJahre`, ohne Verschiebung).
    * Keine Stelle dieses Moduls; Baustein für das Verweisziel § 49 Abs 1 Satz 3. -/
def mehrAlsEinJahr49 (abgabe tag : KalenderTag) : Bool :=
  decide ((Datum.plusJahre abgabe.val 1).toTag < tag.val.toTag)

/-- **§ 20 Abs 3 Satz 2 mit § 49 Abs 1 (Verweisziel):** Ist der Verpflichtete, der schon ein Vermögensverzeichnis abgegeben hat, zur neuerlichen Abgabe verpflichtet? Im erweiterten Paket kann der Verwalter ihn auffordern (`besteht`), § 49 Abs 1 ist nicht anzuwenden. Sonst gilt § 49 Abs 1: nur bei glaubhaft gemachtem späterem Vermögenserwerb (notwendige Bedingung), außer seit der Abgabe ist mehr als ein Jahr vergangen (dann ‚nicht geregelt‘). Tag vor der Abgabe: `none`.
    * @key p20/abs3/satz2 -/
def neuerlichesVerzeichnis20 (imErweitertenPaket : Bool) (spaeterErworbenGlaubhaft : Wertung) (abgabe tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < abgabe.val.toTag then none
  else if imErweitertenPaket then some .besteht
  else if mehrAlsEinJahr49 abgabe tag then some .nichtGeregelt
  else some (notwendigeBedingung spaeterErworbenGlaubhaft)

/-- Wer einen Antrag stellt (§ 20 Abs 3 Satz 3 und Abs 4). -/
inductive Antragsteller20 where
  | verwalter
  | betreibenderGlaeubiger
  | verpflichteter
  | keiner
  deriving DecidableEq, Repr

/-- **§ 20 Abs 3 Satz 3:** Hat der Verpflichtete das Vermögensverzeichnis zu bekräftigen? Wenn das Gericht ihn auf Antrag des Verwalters oder des betreibenden Gläubigers dazu auffordert: `besteht`; sonst ‚nicht geregelt‘. Ob vor Gericht oder dem Vollstreckungsorgan, ist unerheblich (kein Parameter).
    * @key p20/abs3/satz3 -/
def bekraeftigung20 (gerichtFordertAuf : Bool) (antrag : Antragsteller20) : Ausgang :=
  if gerichtFordertAuf && (antrag = .verwalter || antrag = .betreibenderGlaeubiger) then .besteht else .nichtGeregelt

/-- **§ 20 Abs 4 Satz 1:** Kann das Gericht ein gepfändetes Vermögensobjekt dem Verpflichteten überlassen und von der Verwertung absehen? Auf Antrag einer Partei (Gläubiger oder Verpflichteter) oder des Verwalters, wenn nicht zu erwarten ist, dass die Exekution einen die Kosten übersteigenden Ertrag ergibt (erwarteter Ertrag und Kosten in Cent, `AbgEO.Einstellung.ertragNichtUeberKosten`): `besteht` (‚kann‘). Sonst ‚nicht geregelt‘.
    * @key p20/abs4/satz1 -/
def ueberlassung20 (antrag : Antragsteller20) (erwarteterErtrag kosten : Nat) : Ausgang :=
  if antrag != .keiner && AbgEO.Einstellung.ertragNichtUeberKosten erwarteterErtrag kosten then .besteht else .nichtGeregelt

/-- **§ 20 Abs 4 Satz 2:** Ist das Pfandrecht am Tag `tag` erloschen? Mit Eintritt der Rechtskraft des Beschlusses über die Überlassung (`besteht` ab diesem Tag); vorher ‚nicht geregelt‘.
    * @key p20/abs4/satz2 -/
def pfandrechtErloschen20 (rechtskraft tag : KalenderTag) : Ausgang :=
  if rechtskraft.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt

/-! ## Mehrere Gläubiger (§ 21) -/

/-- **§ 21 Abs 1:** Tritt der Gläubiger dem bereits bewilligten Verfahren bei? Wird während der Anhängigkeit eines erweiterten Pakets zu seinen Gunsten ein solches Paket gegen denselben Verpflichteten bewilligt: `besteht`; er erwirbt damit nachrangige Pfandrechte an den bereits gepfändeten Vermögensobjekten (`beitritt21_nachrangig`) und muss das Verfahren in der Lage annehmen, in der es sich befindet. Sonst ‚nicht geregelt‘.
    * @key p21/abs1 -/
def beitritt21 (waehrendAnhaengigkeit derselbeVerpflichtete : Bool) (antrag : Antrag19) : Ausgang :=
  if waehrendAnhaengigkeit && derselbeVerpflichtete && verwalter20 antrag = .besteht then .besteht else .nichtGeregelt

/-- **§ 21 Abs 2 Satz 1:** Hat der Verwalter weitere Vermögensobjekte zu ermitteln, zu pfänden und zu verwerten? Wenn die gepfändeten Vermögensobjekte (Wert in Cent) die hereinzubringenden Forderungen aller Gläubiger nicht decken: `besteht`; sonst ‚nicht geregelt‘. Keine Forderung oder eine Forderung null: `none`.
    * @key p21/abs2/satz1 -/
def weitereObjekte21 (forderungen : List Nat) (gedeckt : Nat) : Option Ausgang :=
  if forderungen.isEmpty || forderungen.contains 0 then none
  else some (if gedeckt < forderungen.sum then .besteht else .nichtGeregelt)

/-- **§ 21 Abs 2 Satz 2:** Ist seit der Aufnahme des Inventars (oder seiner Ergänzung) am Tag `inventar` am Tag `tag` mehr als drei Monate vergangen? Ab dem Tag nach dem Tag gleicher Zahl (`Datum.plusMonate`), ohne Verschiebung. Tag vor dem Inventar: `none`.
    * @key p21/abs2/satz2 -/
def mehrAlsDreiMonate21 (inventar tag : KalenderTag) : Option Bool :=
  if tag.val.toTag < inventar.val.toTag then none
  else some (decide ((Datum.plusMonate inventar.val 3).toTag < tag.val.toTag))

/-- **§ 21 Abs 2 Satz 2:** Ist nach § 20 Abs 3 vorzugehen (für die Pflicht `p`, `verwalterpflicht20`)? Wenn davon auszugehen ist, dass der Verpflichtete seither Vermögen erworben hat (Wertung), oder seither mehr als drei Monate vergangen sind (`mehrAlsDreiMonate21`): die Pflicht nach § 20 Abs 3; sonst ‚nicht geregelt‘. Unmögliche Eingaben: `none`.
    * @key p21/abs2/satz2 -/
def erneuerung21 (vermoegenErworben : Wertung) (inventar tag : KalenderTag) (p : Pflicht20) (zuziehungMoeglich : Wertung)
    (forderung gedeckt : Nat) : Option Ausgang :=
  match mehrAlsDreiMonate21 inventar tag, verwalterpflicht20 p zuziehungMoeglich forderung gedeckt with
  | some drei, some pflicht => some (Vollzug16.unter18 (Wertung.oder vermoegenErworben (Wertung.ofBool drei)) pflicht)
  | _, _ => none

/-- **§ 21 Abs 2 Satz 3, erster Halbsatz:** Wird zugunsten des betreibenden Gläubigers ein Pfandrecht an den Vermögensobjekten begründet? ‚soweit die Verfahren nicht ruhen‘: ruht sein Verfahren (`ruht`, etwa aus `Vollzug16.ruht18`), `ausgeschlossen`; ruht es nicht, `besteht`; offen bleibt offen.
    * @key p21/abs2/satz3 -/
def pfandrecht21 (ruht : Ausgang) : Ausgang :=
  match ruht with
  | .besteht => .ausgeschlossen
  | .offen => .offen
  | _ => .besteht

/-- Ein betreibender Gläubiger im erweiterten Paket (§ 21 Abs 2 Satz 3). -/
structure Glaeubiger21 where
  /-- Sein Exekutionsverfahren war bereits anhängig. -/
  bereitsAnhaengig : Bool
  /-- Der früheste Tag, an dem zu seinen Gunsten ein Pfandrecht im Rahmen des erweiterten Pakets begründet wurde. -/
  fruehestesPfandrecht : KalenderTag

/-- **§ 21 Abs 2 Satz 3, zweiter und dritter Halbsatz:** Geht das Pfandrecht des Gläubigers `a` dem des Gläubigers `b` vor? Die Pfandrechte der Gläubiger, deren Verfahren bereits anhängig waren, sind vorrangig; sonst richtet sich der Rang nach dem frühesten Zeitpunkt eines Pfandrechts im erweiterten Paket. `besteht`: `a` geht vor; `ausgeschlossen`: `b` geht vor; gleicher Tag in derselben Klasse: ‚nicht geregelt‘.
    * @key p21/abs2/satz3 -/
def vorrang21 (a b : Glaeubiger21) : Ausgang :=
  if a.bereitsAnhaengig && !b.bereitsAnhaengig then .besteht
  else if b.bereitsAnhaengig && !a.bereitsAnhaengig then .ausgeschlossen
  else if a.fruehestesPfandrecht.val.toTag < b.fruehestesPfandrecht.val.toTag then .besteht
  else if b.fruehestesPfandrecht.val.toTag < a.fruehestesPfandrecht.val.toTag then .ausgeschlossen
  else .nichtGeregelt

/-! ## Verwalter als Kurator (§ 22) -/

/-- **§ 22:** Wird der Verwalter als Kurator für den weiteren betreibenden Gläubiger tätig? Ist ein Verwalter bestellt und wird auf Antrag eines weiteren Gläubigers ein Vermögensobjekt gepfändet, das der Verwalter bereits gepfändet hat: `besteht` (hinsichtlich des Mehrerlöses; dessen Höhe rechnet das Modell nicht); sonst ‚nicht geregelt‘.
    * @key p22/t1 -/
def kurator22 (verwalterBestellt aufAntragEinesWeiterenGlaeubigers bereitsVomVerwalterGepfaendet : Bool) : Ausgang :=
  if verwalterBestellt && aufAntragEinesWeiterenGlaeubigers && bereitsVomVerwalterGepfaendet then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **Satz (§§ 19 und 20, für alle Exekutionsarten):** Was das Exekutionspaket des § 19 Abs 2 erfasst, erfasst auch das erweiterte Paket. -/
theorem erweitert20_umfasst_19 (art : Exekutionsart19) :
    erfasst19 (.ohneMittel true) art = .besteht → erfasst19 (.erweitert true) art = .besteht := by
  cases art <;> decide

/-- **§§ 19 und 20:** Fahrnis, genannte und ermittelte Bezüge und Vermögensverzeichnis im Paket; eine andere Forderung nur im erweiterten Paket; unbewegliches Vermögen in keinem; mit anderem Antrag ‚nicht geregelt‘; mit genannten Mitteln die bewilligten. -/
theorem umfang19_20_beispiele :
    erfasst19 (.ohneMittel true) .fahrnis = .besteht ∧ erfasst19 (.ohneMittel true) .bezugGenannt = .besteht ∧
    erfasst19 (.ohneMittel true) .bezugErmittelt = .besteht ∧ erfasst19 (.ohneMittel true) .vermoegensverzeichnis = .besteht ∧
    erfasst19 (.ohneMittel true) .bezugSonst = .nichtGeregelt ∧ erfasst19 (.ohneMittel true) .anderesBeweglich = .nichtGeregelt ∧
    erfasst19 (.erweitert true) .anderesBeweglich = .besteht ∧ erfasst19 (.erweitert true) .bezugSonst = .besteht ∧
    erfasst19 (.erweitert true) .unbeweglich = .nichtGeregelt ∧ erfasst19 (.ohneMittel true) .unbeweglich = .nichtGeregelt ∧
    erfasst19 (.ohneMittel false) .fahrnis = .nichtGeregelt ∧ erfasst19 (.erweitert false) .fahrnis = .nichtGeregelt ∧
    erfasst19 (.mittel [.unbeweglich]) .unbeweglich = .besteht ∧ erfasst19 (.mittel [.unbeweglich]) .fahrnis = .nichtGeregelt := by
  decide

/-- **§ 19 Abs 2 Z 2 mit § 291a, Beispiele:** 2 000 Euro monatlich, Richtsatz 2026, mit Sonderzahlungen, ohne Unterhaltspflicht: genannter oder ermittelter Bezug im Paket 484,40 Euro pfändbar, mit einer Unterhaltspflicht 258,60 Euro; mit anderem Antrag, für einen weder genannten noch ermittelten Bezug und für die Fahrnis nichts (`none`). -/
theorem pfaendbarImPaket19_beispiele :
    pfaendbarImPaket19 (.ohneMittel true) .bezugGenannt .monat Existenzminimum.richtsatz2026 true 0 200000 = some 48440 ∧
    pfaendbarImPaket19 (.ohneMittel true) .bezugErmittelt .monat Existenzminimum.richtsatz2026 true 0 200000 = some 48440 ∧
    pfaendbarImPaket19 (.ohneMittel true) .bezugErmittelt .monat Existenzminimum.richtsatz2026 true 1 200000 = some 25860 ∧
    pfaendbarImPaket19 (.ohneMittel false) .bezugGenannt .monat Existenzminimum.richtsatz2026 true 0 200000 = none ∧
    pfaendbarImPaket19 (.ohneMittel true) .bezugSonst .monat Existenzminimum.richtsatz2026 true 0 200000 = none ∧
    pfaendbarImPaket19 (.ohneMittel true) .fahrnis .monat Existenzminimum.richtsatz2026 true 0 200000 = none := by
  decide

/-- **§ 19 Abs 1 Satz 2:** Auf alle Vermögensobjekte gerichtet: Verzicht auf genannte Objekte und Drittschuldner möglich; sonst ‚nicht geregelt‘. -/
theorem verzicht19_beispiele :
    verzicht19 true .genanntesObjekt = .besteht ∧ verzicht19 true .genannterDrittschuldner = .besteht ∧
    verzicht19 true .drittschuldnerAusAuskunft = .besteht ∧ verzicht19 true .anderesObjekt = .nichtGeregelt ∧
    verzicht19 false .genanntesObjekt = .nichtGeregelt := by decide

/-- **§ 20 Abs 1 Satz 2 mit § 16 Abs 2:** Beim erweiterten Paket ist ein Verwalter zu bestellen, der im Auftrag des Gerichts handelt; beim einfachen Paket nicht geregelt. -/
theorem verwalter20_im_auftrag :
    verwalter20 (.erweitert true) = .besteht ∧ verwalter20 (.erweitert false) = .besteht ∧
    verwalter20 (.ohneMittel true) = .nichtGeregelt ∧ verwalter20 (.mittel []) = .nichtGeregelt ∧
    Vollzug16.imAuftragDesGerichts16 .verwalter = .besteht := by decide

/-- **Spannung (RWZ0000225):** Bewilligtes erweitertes Paket ohne Kostenvorschuss: Ein Kontoguthaben ist nach dem Wortlaut erfasst, nach dem Rechtssatz nicht mehr; die Fahrnis bleibt in beiden Sichten erfasst; mit Vorschuss gleich. -/
theorem vorschuss20_sichten :
    umfangNachVorschuss20 .wortlaut false .anderesBeweglich = .besteht ∧
    umfangNachVorschuss20 .rechtsprechung false .anderesBeweglich = .nichtGeregelt ∧
    umfangNachVorschuss20 .rechtsprechung false .fahrnis = .besteht ∧
    umfangNachVorschuss20 .rechtsprechung true .anderesBeweglich = .besteht := by decide

/-- **Grenze (§ 20 Abs 2):** 10 000 Euro Kapital: ohne ergebnisloses Paket ausgeschlossen, mit ‚nicht geregelt‘, offen `offen`; 10 000,01 Euro: keine Voraussetzung; Kapital null `none`. -/
theorem bewilligung20_grenze :
    bewilligung20 1000000 .nein = some .ausgeschlossen ∧ bewilligung20 1000000 .ja = some .nichtGeregelt ∧
    bewilligung20 1000000 .offen = some .offen ∧ bewilligung20 1000001 .nein = some .nichtGeregelt ∧
    bewilligung20 0 .ja = none := by decide

/-- **§ 20 Abs 3:** Forderung 5 000 Euro: Pfändung bis 4 999,99 Euro gedeckt geschuldet, ab 5 000 Euro nicht mehr; Ermitteln und Inventar; Zuziehung ‚wenn möglich‘; Forderung null `none`. Bekräftigung auf Antrag des Verwalters oder Gläubigers. -/
theorem verwalterpflicht20_beispiele :
    verwalterpflicht20 .pfaenden .ja 500000 499999 = some .besteht ∧ verwalterpflicht20 .pfaenden .ja 500000 500000 = some .nichtGeregelt ∧
    verwalterpflicht20 .ermittelnUndInventar .nein 500000 500000 = some .besteht ∧
    verwalterpflicht20 .zuziehung .nein 500000 0 = some .nichtGeregelt ∧ verwalterpflicht20 .zuziehung .ja 500000 0 = some .besteht ∧
    verwalterpflicht20 .pfaenden .ja 0 0 = none ∧
    bekraeftigung20 true .verwalter = .besteht ∧ bekraeftigung20 true .betreibenderGlaeubiger = .besteht ∧
    bekraeftigung20 true .verpflichteter = .nichtGeregelt ∧ bekraeftigung20 true .keiner = .nichtGeregelt ∧
    bekraeftigung20 false .verwalter = .nichtGeregelt := by decide

/-- **Abweichung (§ 20 Abs 3 Satz 2 und § 49 Abs 1):** Vermögensverzeichnis am Montag, 8. 12. 2025, abgegeben. Außerhalb des erweiterten Pakets am 8. 12. 2026 (genau ein Jahr) ohne Glaubhaftmachung keine Pflicht zur neuerlichen Abgabe (`ausgeschlossen`), mit Glaubhaftmachung ‚nicht geregelt‘; am 9. 12. 2026 mehr als ein Jahr (‚nicht geregelt‘). Im erweiterten Paket kann der Verwalter an beiden Tagen auffordern. Tag vor der Abgabe `none`. -/
theorem neuerlichesVerzeichnis20_abweichung :
    neuerlichesVerzeichnis20 false .nein (kt 2025 12 8) (kt 2026 12 8) = some .ausgeschlossen ∧
    neuerlichesVerzeichnis20 false .ja (kt 2025 12 8) (kt 2026 12 8) = some .nichtGeregelt ∧
    neuerlichesVerzeichnis20 false .nein (kt 2025 12 8) (kt 2026 12 9) = some .nichtGeregelt ∧
    neuerlichesVerzeichnis20 true .nein (kt 2025 12 8) (kt 2026 12 8) = some .besteht ∧
    neuerlichesVerzeichnis20 true .nein (kt 2025 12 8) (kt 2025 12 8) = some .besteht ∧
    neuerlichesVerzeichnis20 true .nein (kt 2025 12 8) (kt 2025 12 7) = none := by
  decide +kernel

/-- **Abgleich mit `AbgEO.Sachen` (§ 20 Abs 4 und § 29 Abs 2 AbgEO, für alle Beträge):** Auf Antrag darf das Gericht genau dann überlassen, wenn der Vollstrecker nach der AbgEO bei offenkundigem Ergebnis nicht pfänden würde. -/
theorem ueberlassung20_wie_abgeo (e k : Nat) :
    (ueberlassung20 .betreibenderGlaeubiger e k = .besteht ↔ AbgEO.Sachen.pfaendungUnterbleibt true e k = true) := by
  unfold ueberlassung20 AbgEO.Sachen.pfaendungUnterbleibt
  cases AbgEO.Einstellung.ertragNichtUeberKosten e k <;> decide

/-- **Grenze (§ 20 Abs 4):** Kosten 150 Euro: bei erwartetem Ertrag von 150 Euro kann das Gericht überlassen, bei 150,01 Euro nicht; ohne Antrag ‚nicht geregelt‘. Das Pfandrecht erlischt am Tag der Rechtskraft (10. 12. 2026), am Tag davor nicht. -/
theorem ueberlassung20_grenze :
    ueberlassung20 .verwalter 15000 15000 = .besteht ∧ ueberlassung20 .verpflichteter 15000 15000 = .besteht ∧
    ueberlassung20 .verwalter 15001 15000 = .nichtGeregelt ∧ ueberlassung20 .keiner 0 15000 = .nichtGeregelt ∧
    pfandrechtErloschen20 (kt 2026 12 10) (kt 2026 12 10) = .besteht ∧
    pfandrechtErloschen20 (kt 2026 12 10) (kt 2026 12 9) = .nichtGeregelt := by decide

/-- **§ 21 Abs 1:** Beitritt bei einem erweiterten Paket während der Anhängigkeit gegen denselben Verpflichteten; sonst ‚nicht geregelt‘. -/
theorem beitritt21_beispiele :
    beitritt21 true true (.erweitert true) = .besteht ∧ beitritt21 false true (.erweitert true) = .nichtGeregelt ∧
    beitritt21 true false (.erweitert true) = .nichtGeregelt ∧ beitritt21 true true (.ohneMittel true) = .nichtGeregelt := by
  decide

/-- **Satz (§ 21 Abs 1 und Abs 2 Satz 3, für alle Tage):** Das Pfandrecht eines beitretenden Gläubigers ist dem eines Gläubigers mit bereits anhängigem Verfahren nachrangig, auch wenn sein frühestes Pfandrecht früher läge. -/
theorem beitritt21_nachrangig (a b : Glaeubiger21) (ha : a.bereitsAnhaengig = false) (hb : b.bereitsAnhaengig = true) :
    vorrang21 a b = .ausgeschlossen ∧ vorrang21 b a = .besteht := by
  simp [vorrang21, ha, hb]

/-- **§ 21 Abs 2 Satz 3:** In derselben Klasse entscheidet der früheste Tag (9. vor 10. 12. 2026); gleicher Tag ‚nicht geregelt‘. -/
theorem vorrang21_beispiele :
    vorrang21 ⟨true, kt 2026 12 9⟩ ⟨true, kt 2026 12 10⟩ = .besteht ∧
    vorrang21 ⟨true, kt 2026 12 10⟩ ⟨true, kt 2026 12 9⟩ = .ausgeschlossen ∧
    vorrang21 ⟨false, kt 2026 12 9⟩ ⟨false, kt 2026 12 10⟩ = .besteht ∧
    vorrang21 ⟨true, kt 2026 12 10⟩ ⟨true, kt 2026 12 10⟩ = .nichtGeregelt ∧
    vorrang21 ⟨true, kt 2026 12 10⟩ ⟨false, kt 2026 12 9⟩ = .besteht := by decide

/-- **Grenze (§ 21 Abs 2 Satz 1):** Forderungen 3 000 und 2 000 Euro: bei gepfändeten Objekten im Wert von 4 999,99 Euro weitere zu ermitteln, bei 5 000 Euro nicht; keine Forderung oder eine Forderung null `none`. -/
theorem weitereObjekte21_grenze :
    weitereObjekte21 [300000, 200000] 499999 = some .besteht ∧ weitereObjekte21 [300000, 200000] 500000 = some .nichtGeregelt ∧
    weitereObjekte21 [] 0 = none ∧ weitereObjekte21 [300000, 0] 0 = none := by decide

/-- **Abgleich (§ 21 Abs 2 Satz 1 und § 20 Abs 3 Satz 1, für alle Beträge):** Mit einem einzigen Gläubiger rechnet die Pflicht zu weiteren Pfändungen wie die Pfändungspflicht des § 20 Abs 3. -/
theorem weitereObjekte21_wie_20 (f g : Nat) (w : Wertung) :
    weitereObjekte21 [f] g = verwalterpflicht20 .pfaenden w f g := by
  by_cases h : f = 0
  · subst h; rfl
  · have h0 : ¬ (0 = f) := fun e => h e.symm
    by_cases hg : g < f <;> simp [weitereObjekte21, verwalterpflicht20, h, h0, hg]

/-- **Grenze (§ 21 Abs 2 Satz 2):** Inventar am 8. 9. 2026: am 8. 12. 2026 (Feiertag, genau drei Monate) noch nicht mehr als drei Monate, Erneuerung nur bei Vermögenserwerb; am 9. 12. 2026 nach § 20 Abs 3 vorzugehen. Am Tag des Inventars mit Vermögenserwerb schon; Tag davor `none`. -/
theorem erneuerung21_grenze :
    mehrAlsDreiMonate21 (kt 2026 9 8) (kt 2026 12 8) = some false ∧ mehrAlsDreiMonate21 (kt 2026 9 8) (kt 2026 12 9) = some true ∧
    erneuerung21 .nein (kt 2026 9 8) (kt 2026 12 8) .ermittelnUndInventar .ja 500000 0 = some .nichtGeregelt ∧
    erneuerung21 .nein (kt 2026 9 8) (kt 2026 12 9) .ermittelnUndInventar .ja 500000 0 = some .besteht ∧
    erneuerung21 .offen (kt 2026 9 8) (kt 2026 12 8) .ermittelnUndInventar .ja 500000 0 = some .offen ∧
    erneuerung21 .ja (kt 2026 9 8) (kt 2026 9 8) .ermittelnUndInventar .ja 500000 0 = some .besteht ∧
    erneuerung21 .ja (kt 2026 9 8) (kt 2026 9 8) .pfaenden .ja 500000 500000 = some .nichtGeregelt ∧
    erneuerung21 .ja (kt 2026 9 8) (kt 2026 9 7) .ermittelnUndInventar .ja 500000 0 = none := by
  decide +kernel

/-- **Abgleich mit `Vollzug16` (§ 21 Abs 2 Satz 3 und § 18 Abs 2):** Ruht das Verfahren, weil keine Vermögensobjekte vorgefunden wurden, wird kein Pfandrecht begründet; ruht es nicht, wird es begründet; offen bleibt offen. -/
theorem pfandrecht21_ruht18 :
    pfandrecht21 (Vollzug16.ruht18 false true false false) = .ausgeschlossen ∧
    pfandrecht21 (Vollzug16.ruht18 false false false false) = .besteht ∧
    pfandrecht21 (Vollzug16.ruht18 true true false false) = .offen ∧ pfandrecht21 .ausgeschlossen = .besteht := by decide

/-- **§ 22:** Verwalter bestellt, weiterer Gläubiger pfändet ein schon gepfändetes Objekt: Kurator; fehlt eine Voraussetzung, ‚nicht geregelt‘. -/
theorem kurator22_beispiele :
    kurator22 true true true = .besteht ∧ kurator22 false true true = .nichtGeregelt ∧
    kurator22 true false true = .nichtGeregelt ∧ kurator22 true true false = .nichtGeregelt := by decide

end AustrianLawLean.EO.Exekutionspaket19
