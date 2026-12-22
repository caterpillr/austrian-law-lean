import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Exekutionspaket19
import AustrianLawLean.EO.Existenzminimum
import AustrianLawLean.EO.Vollstreckungsorgan24
import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.EO.Vermoegensverzeichnis47
import AustrianLawLean.EO.Bewilligungsverfahren54b
import AustrianLawLean.EO.Verwalter79
import AustrianLawLean.EO.Verwahrung258

/-!
# Exekution auf bewegliche Sachen: Umfang, Vorrang der Gehaltsexekution, Verwalter (§§ 249, 249a, 249b EO)

Das Modul erfasst den Eingang der Exekution auf bewegliche Sachen: Pfändung und Verkauf als Mittel, den Umfang (alle Sachen in der Gewahrsame des Verpflichteten und die Papiere des Abs 1 Satz 3, wenn das Gericht nichts anderes bestimmt), den Auftrag zum Vermögensverzeichnis mit dem Vollzugsauftrag, die Wartezeit von 14 Tagen im vereinfachten Bewilligungsverfahren und die Zustellung bei der Pfändung (§ 249); den Vorrang einer anhängigen Gehaltsexekution für dieselbe Forderung und die Ausnahme für den Verwalter des erweiterten Exekutionspakets (§ 249a); die Stellung des Verwalters: die Bestimmungen über das Vollstreckungsorgan gelten für ihn, er darf in Grenzen abweichen, ist von gesetzlichen Fristen und Sperrfristen befreit und verwahrt bei Gericht nur auf Antrag (§ 249b).

`Vollzieher249b` und `regel249b` sind die gemeinsame Schnittstelle der §§ 249 bis 263: Was eine Bestimmung dem Vollstreckungsorgan aufträgt, gilt über `regel249b` für die Person nach § 24 Abs 1 (`Mitwirkung27a.alsOrgan27a`) und für den Verwalter. Den Umfang des Antrags liest das Modul aus `Exekutionspaket19.erfasst19`, die Pflicht zum Vermögensverzeichnis aus `Vermoegensverzeichnis47.pflicht47`, die Einspruchsfrist aus `Bewilligungsverfahren54b.einspruchsfristEnde54c`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 249 (`NOR40233759`), § 249a (`NOR40233808`), § 249b (`NOR40233809`).

Zitate:
* **§ 249 EO:**
  * § 249 Abs 1 Satz 1: „Die Exekution auf bewegliche Sachen erfolgt durch Pfändung und Verkauf derselben.“
  * § 249 Abs 1 Satz 2: „Wenn das Gericht auf Antrag des betreibenden Gläubigers nichts anderes bestimmt, erfasst die Exekution auf bewegliche Sachen alle in der Gewahrsame des Verpflichteten befindlichen beweglichen Sachen.“
  * § 249 Abs 1 Satz 3: „Die Exekutionsbewilligung erfasst auch Forderungen aus indossablen Papieren sowie solche, deren Geltendmachung sonst an den Besitz des über die Forderung errichteten Papiers gebunden ist.“
  * § 249 Abs 2 Satz 1: „Der Vollzugsauftrag umfasst auch den Auftrag zur Aufnahme eines Vermögensverzeichnisses.“
  * § 249 Abs 3 Satz 1: „Im vereinfachten Bewilligungsverfahren dürfen Vollzugshandlungen frühestens 14 Tage nach Zustellung der Bewilligung der Exekution vorgenommen werden.“
  * § 249 Abs 3 Satz 2: „Ist die Exekution nicht im vereinfachten Bewilligungsverfahren bewilligt worden, so ist der Beschluss, durch welchen die Pfändung bewilligt wurde, dem Verpflichteten erst bei Vornahme der Pfändung zuzustellen.“
* **§ 249a EO:**
  * § 249a Abs 1 Satz 1: „Ist eine Exekution auf eine Gehaltsforderung oder andere regelmäßig wiederkehrende Geldleistungen anhängig, so ist zur Hereinbringung derselben Forderung eine Exekution auf bewegliche Sachen erst dann zu vollziehen, wenn“
  * § 249a Abs 1 Z 1: „die Exekution nach § 295 erfolglos geblieben ist, weil der Dachverband der Sozialversicherungsträger die Anfrage des Gerichts nach § 295 nicht positiv beantwortet hat oder einen möglichen Drittschuldner bekanntgegeben hat, gegenüber dem der Gläubiger auf die Pfändung verzichtet hat, oder“
  * § 249a Abs 1 Z 2: „der Drittschuldner in seiner Erklärung die gepfändete Forderung nicht als begründet anerkannt oder trotz Auftrags keine Erklärung abgegeben hat oder“
  * § 249a Abs 1 Z 3: „offenkundig ist, dass die hereinzubringende Forderung nicht innerhalb eines Jahres durch die Einziehung der gepfändeten Forderung getilgt werden kann, oder“
  * § 249a Abs 1 Z 4: „der betreibende Gläubiger den Vollzug der Exekution auf bewegliche Sachen nach Erhalt der Erklärung des Drittschuldners beantragt.“
  * § 249a Abs 2: „Ein im Rahmen eines erweiterten Exekutionspaketes bestellter Verwalter kann die Exekution auf bewegliche Sachen auch dann vollziehen, wenn die Voraussetzungen des Abs. 1 nicht vorliegen.“
* **§ 249b EO:**
  * § 249b Abs 1: „Ist ein Verwalter bestellt, so sind die für das Vollstreckungsorgan geltenden Bestimmungen auch auf den Verwalter anzuwenden, sofern das Gesetz nichts anderes bestimmt.“
  * § 249b Abs 2: „Der Verwalter kann von den Bestimmungen dieser Abteilung abweichen, soweit diese nicht die Pfändung oder öffentliche Versteigerung betreffen oder zur Wahrung der Interessen des Verpflichteten geboten sind.“
  * § 249b Abs 3: „Der Verwalter kann gesetzliche Fristen überschreiten und er hat Sperrfristen nicht einzuhalten, sofern solche Fristen in diesem Bundesgesetz vorgesehen sind.“
  * § 249b Abs 4 Satz 1: „Eine Verwahrung der gepfändeten Sache bei Gericht darf der Verwalter nur auf Antrag des betreibenden Gläubigers vornehmen.“
  * § 249b Abs 4 Satz 2: „Er kann diese wie eine Überstellung der gepfändeten Sache von einem Kostenvorschuss des betreibenden Gläubigers oder dessen Mitwirkung abhängig machen.“
  * § 249b Abs 4 Satz 3: „§ 260 ist anzuwenden.“
* **Frühere Fassung:**
  * § 249 Abs 1 idF zum 23. 7. 2004 (`NOR40041571`): „Die Execution auf bewegliche körperliche Sachen erfolgt durch Pfändung und Verkauf derselben.“ Gleich lautete Abs 1 bis 30. 6. 2021 (`NOR40163867`, in Kraft ab 1. 10. 2014).
  * § 249 Abs 2a idF bis 30. 6. 2021 (`NOR40163867`, in Kraft ab 1. 10. 2014; gleich zum 23. 7. 2004, `NOR40041571`): „Werden Gegenstände außerhalb des Sprengels des Exekutionsgerichts gepfändet oder wird dort ein Vermögensverzeichnis aufgenommen, so hat das Gericht seine Unzuständigkeit auszusprechen und das Verfahren dem zuständigen Exekutionsgericht zu überweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 249 (23 Treffer, nur die ersten zehn gelesen), § 249a (0 Treffer), § 249b (0 Treffer). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Fünf der zehn gelesenen Rechtssätze betreffen das Superädifikat in der früheren Rechtslage. Rechtssätze im Wortlaut:
* § 249, LG Krems/Donau **RKR0000206** (`ECLI:AT:LG00129:2004:RKR0000011`, 1R138/04f; 2004-07-23; Gericht zweiter Instanz, nicht bindend): »Zur Bewilligung der Fahrnisexekution ist dasjenige Gericht zuständig, in dessen Sprengel sich nach den Angaben des betreibenden Gläubigers die Sachen befinden, auf die Exekution geführt wird. Die in § 249 Abs 2 a EO vorgesehene Überweisung des Verfahrens ist gerade dann von Bedeutung, wenn die Exekution von einem Gericht bewilligt wurde, in dessen Sprengel sich keine Fahrnisse des Verpflichteten befanden, es ist nicht anzunehmen, dass der Gesetzgeber die Überweisung des Verfahrens an ein anderes Gericht vorschreibt, obwohl die dem Verfahren zugrunde liegende Exekutionsbewilligung nichtig ist.« Einordnung: Rechtssatz zur früheren Fassung: § 249 Abs 2a (Überweisung bei Pfändung außerhalb des Sprengels, unter „Frühere Fassung“ zitiert) ist durch BGBl. I Nr. 86/2021 aufgehoben; überholt, nicht modelliert.
* § 249, OGH **RS0003403** (`JJR_19300128_OGH0002_000RÄS00370_2900000_001RS0003403`, Präs370/29; 3Ob750/36; 3Ob80/69; 5Ob58/82; 3Ob169/83 (3Ob170/83); 5Ob683/83; 3Ob113/02t; 2003-01-29): »Auf Miteigentumsanteile des Verpflichteten an beweglichen körperlichen Sachen ist die Exekution nach §§ 331 ff EO zu führen.« Einordnung: Rechtssatz zu früheren Fassungen (zuletzt 2003; damals nannte Abs 1 nur ‚bewegliche körperliche Sachen‘, unter „Frühere Fassung“ zitiert); der geltende Abs 1 Satz 2 erfasst alle Sachen in der Gewahrsame, der Rechtssatz schränkt das ein (siehe Spannungen); gerechnet in `umfangNach249`.
* § 249, OGH **RS0105500** (`ECLI:AT:OGH0002:1996:RS0105500`, 3Ob6/96; 3Ob2305/96h; 1997-12-17): »Steht ein Superädifikat, auf das Exekution geführt wird, nicht im Alleineigentum des Verpflichteten, ist der Miteigentümer des Bauwerkes zum Widerspruch, der zur Unzulässigkeit der Fahrnisexekution auf das gesamte Superädifikat führt, berechtigt.« Einordnung: Fahrnisexekution auf ein Superädifikat nach der früheren Rechtslage; heute gelten für Superädifikate die Bestimmungen über Zwangsverwaltung und Zwangsversteigerung (§ 97 Abs 1, § 238; `Zwangsverwaltung97`, `Versteigerung133`); nicht modelliert.
* § 249, OGH **RS0087057** (`ECLI:AT:OGH0002:1995:RS0087057`, 3Ob84/95; 1995-12-21): »Ein vom Kommanditisten gegen den Komplementär erwirkter Titel, er sei schuldig, aus der Gesellschaftskassa der Kommanditgesellschaft einen bestimmten Betrag an den Kommanditisten zu bezahlen, berechtigten den Kommanditisten weder gegen den Komplementär noch gegen die Kommanditgesellschaft zur Fahrnisexekution; zulässig ist nur eine Exekution gegen den Komplementär nach § 354 EO. Stellt sich erst nach der Exekutionsbewilligung heraus, daß die betriebene Leistung deshalb unmöglich ist, weil die hiefür nötigen Geldmittel nicht vorhanden sind, ist die Exekution über Antrag des Verpflichteten einzustellen.« Einordnung: Auslegung eines Exekutionstitels gegen den Komplementär (Exekution nach § 354); betrifft nicht den Umfang des § 249; nicht modelliert.
* § 249, OGH **RS0003400** (`ECLI:AT:OGH0002:1982:RS0003400`, 3Ob120/82; 5Ob73/93; 1993-07-13): »Nur der Publizität dient die Vorschrift des § 14 UHG, wonach bei Pfändung eines Bauwerkes eine Abschrift des Pfändungsprotokolls dem Grundbuchsgericht zu übersenden und von diesem von Amts wegen in die Sammlung der gerichtlich hinterlegten und eingereihten Urkunden einzureihen ist. Auf die Wirksamkeit der Pfandrechtsbegründung hat diese erst später vorgenommene Einreihung keinen Einfluß. Die Pfändung des Bauwerkes wird selbst dadurch nicht gehindert, daß eine Urkundenhinterlegung nach § 435 ABGB und § 1 Abs 1 Z 1 lit a UHG aussteht.« Einordnung: Pfändung von Bauwerken nach § 14 UHG in der früheren Rechtslage (wie RS0105500); nicht modelliert.
* § 249, OGH **RS0000703** (`ECLI:AT:OGH0002:1982:RS0000703`, 3Ob120/82; 5Ob73/93; 1993-07-13): »Ein Rekurs steht dem Dritten, der sich durch die Exekution in seinen Rechten beschwert fühlt, weder gegen die - in seine Rechte nicht gesetzwidrig eingreifende - Exekutionsbewilligung noch gegen die auf Grund dieser Bewilligung im Exekutionsverfahren getroffenen Verfügungen zu. Dazu zählt auch die zur amtswegigen Einreihung führende Übermittlung der Abschrift des Pfändungsprotokolls an das Grundbuch. Wurden Superädifikate gepfändet, obwohl sie sich in der Gewahrsame eines zur Herausgabe nicht bereiten Dritten befanden, kann der Eigentümer auch mit Beschwerde nach § 68 EO Abhilfe suchen, ansonsten aber muß er dagegen mit der Klage nach § 37 EO einschreiten. Daß bei der Realexekution auf den Buchstand Bedacht genommen und mit Abweisung vorgegangen wird, wenn die in Exekution gezogene unbewegliche Sache nicht im Eigentum des Verpflichteten steht, kann nicht gleichermaßen auf die Fahrnispfändung von Superädifikaten übertragen werden.« Einordnung: Rechtsschutz Dritter gegen die Fahrnispfändung von Superädifikaten in der früheren Rechtslage (wie RS0105500); nicht modelliert.
* § 249, OGH **RS0010764** (`ECLI:AT:OGH0002:1993:RS0010764`, 5Ob73/93; 1993-07-13): »Ob die Pfändung des Superädifikates im Zuge des vom Rechtsmittelwerber betriebenen Exekutionsverfahrens wirksam erfolgte, ist völlig unabhängig davon zu beurteilen, ob es zur Urkundeneinreihung kommt oder nicht.« Einordnung: Wirksamkeit der Pfändung eines Superädifikats ohne Urkundeneinreihung in der früheren Rechtslage (wie RS0105500); nicht modelliert.
* § 249, OGH **RS0000599** (`ECLI:AT:OGH0002:1976:RS0000599`, 3Ob74/76; 3Ob143/84 (3Ob144/84-3Ob165/84); 3Ob131/88; 3Ob149/89 (3Ob150/89); 1990-02-28): »Ein neuerlicher Fahrnisexekutionsantrag, dem ein rechtskräftige Exekutionsbewilligungsbeschluss entgegensteht, kann nur dann als Antrag auf neuerlichen Vollzug der Vorexekution behandelt werden, wenn im neuerlichen Exekutionsantrag ausdrücklich auf die Vorexekution Bezug genommen und zum Ausdruck gebracht wird, dass das neuerliche Begehren nur zum Zweck der Fortsetzung (neuerlichen Vollzug) gestellt wird.« Einordnung: Neuerlicher Vollzug statt neuer Bewilligung; gerechnet in `Vollzug16.neuerlicherVollzug16`, hier nicht wiederholt.
* § 249, OGH **RS0002765** (`ECLI:AT:OGH0002:1951:RS0002765`, 3Ob530/51; 2Ob514/52; 6Ob115/64; 5Ob58/82; 3Ob17/88; 1988-07-13): »Auf Superädifikate kann nur nach den §§ 249 ff EO Exekution geführt werden, nicht aber durch Zwangsverwaltung.« Einordnung: Durch § 97 Abs 1 idF ab 1. 3. 2008 (`NOR40096254`, der die Zwangsverwaltung des Superädifikats zulässt; heute `Zwangsverwaltung97.Gegenstand97`) überholt; nicht modelliert.
* § 249, OGH **RS0003405** (`ECLI:AT:OGH0002:1987:RS0003405`, 3Ob154/87; 1987-12-16): »Die Exekution nach § 325 ff EO ist, wenn sie sich auf bewegliche Sachen bezieht, eine sogenannte vorbereitende Exekution, welche den Zweck hat, nach durchgeführter Herausgabe die anschließende Exekution nach §§ 249 ff EO zu ermöglichen. Wenn von vornherein feststeht, daß eine Sache nicht im Eigentum des Verpflichteten steht oder das fehlende Eigentumsrecht auch nicht durch die vollzogene Herausgabe entsteht, und wenn daher eine Farnisexekution nicht in Betracht kommt, weil es sich nicht um eine Sache "des Verpflichteten" handelt, dann ist auch die vorbereitende Exekution auf einen Herausgabeanspruch unzulässig.« Einordnung: Betrifft die vorbereitende Exekution nach §§ 325 ff (Herausgabe), nicht den Vollzug nach § 249; nicht modelliert.

## Spannungen

### Miteigentumsanteil an einer Sache in der Gewahrsame
**Art:** Einschränkung

**Wortlaut:** § 249 Abs 1 Satz 2 EO: „Wenn das Gericht auf Antrag des betreibenden Gläubigers nichts anderes bestimmt, erfasst die Exekution auf bewegliche Sachen alle in der Gewahrsame des Verpflichteten befindlichen beweglichen Sachen.“ (`NOR40233759`)

**Rechtsprechung:** OGH RS0003403, Präs370/29 und weitere, zuletzt 2003-01-29 (frühere Fassung): »Auf Miteigentumsanteile des Verpflichteten an beweglichen körperlichen Sachen ist die Exekution nach §§ 331 ff EO zu führen.«

**Modell:** `umfangNach249` rechnet beide Sichten: Nach dem Wortlaut erfasst die Exekution die Sache in der Gewahrsame ohne Rücksicht auf das Eigentum (über fremdes Eigentum entscheidet die Klage nach § 37); nach der Rechtsprechung ist auf den Anteil nie nach § 249, sondern nach §§ 331 ff zu exekutieren (`ausgeschlossen`); zusammen `offen` (`umfang249_beispiele`). Der Rechtssatz erging zur Fassung vor dem 1. 7. 2021, die weder die Gewahrsame noch den Umfang nannte; ob er für den neuen Satz 2 fortgilt, ist Teil der Spannung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nichts anderes bestimmt‘ und die Papiere (§ 249 Abs 1 Satz 2 und 3):** Satz 3 steht nicht unter dem Vorbehalt des Satzes 2. Ob eine abweichende Bestimmung des Gerichts auch die Papiere begrenzt, sagt der Text nicht: `offen` (`umfangNach249`).
* **‚frühestens 14 Tage nach Zustellung‘ (§ 249 Abs 3 Satz 1):** Entweder ist der Tag Zustellung plus 14 der erste erlaubte, oder die Wartezeit endet erst mit der vierzehntägigen Einspruchsfrist des § 54c Abs 2 samt Verschiebung nach § 126 Abs 2 ZPO. Lesart als Eingabe (`Lesart249`); am Tag Zustellung plus 14 weichen die Lesarten immer ab (`vollzugshandlung249_lesarten`).
* **Wartezeit und Verwalter (§ 249 Abs 3 Satz 1, § 249b Abs 3):** Ob die Wartezeit eine Sperrfrist ist, die der Verwalter ‚nicht einzuhalten‘ hat, sagt der Text nicht (`Sperre249`, `durch249_beispiele`).
* **Zustellung ohne Pfändung (§ 249 Abs 3 Satz 2):** Wann zuzustellen ist, wenn keine Pfändung stattfindet, sagt Satz 2 nicht (`zustellung249`: nach der Pfändung ‚nicht geregelt‘).
* **‚derselben Forderung‘ und die Prognose (§ 249a Abs 1 Z 3):** Wie der Jahreserlös zu schätzen ist, sagt der Text nicht; `jahreserloes249a` rechnet zwölf Monatsbeträge und zwei Sonderzahlungen ohne vorrangige Pfandrechte. § 47 Abs 1 Z 2 misst an der Forderung ‚samt Nebengebühren‘, § 249a an der ‚hereinzubringenden Forderung‘.
* **‚Bestimmungen dieser Abteilung‘ (§ 249b Abs 2):** Welche Paragraphen zur Abteilung gehören, ist Eingabe (`abweichen249b`).

## Befunde

* **Verwalter wie Zwangsverwalter (`regel249b_wie_79`):** Für alle Wertungen und Ausgänge rechnet der Vorbehalt des § 249b Abs 1 genau wie § 79 Abs 4 beim Zwangsverwalter (`Verwalter79.fuerArt79`).
* **Umfang und Antrag (`umfang249_wie_19`):** Für alle Anträge erfasst die Exekution ohne abweichende Bestimmung eine Sache in der Gewahrsame genau dann, wenn der Antrag die Fahrnis erfasst (`Exekutionspaket19.erfasst19`).
* **Wartezeit (`vollzugshandlung249_zustelltag`, `vollzugshandlung249_wie_54c`, `vollzugshandlung249_feiertag`, `vollzugshandlung249_grenze`):** Für alle Kalender und Zustellungen ist eine Vollzugshandlung am Zustelltag ausgeschlossen, obwohl der Vollzugsauftrag nach § 25 Abs 2 Satz 3 sofort zu erteilen ist. Nach der Lesart der Einspruchsfrist ist sie genau so lange ausgeschlossen, wie ein Einspruch rechtzeitig wäre. Zustellung am 24. 11. 2026: am 7. 12. ausgeschlossen, am Feiertag 8. 12. und am 9. 12. `offen`, ab 10. 12. erlaubt.
* **Verwalter und Wartezeit (`durch249_beispiele`):** Der Gerichtsvollzieher muss die Wartezeit einhalten; beim Verwalter hängt es davon ab, ob sie eine Sperrfrist ist.
* **§ 249a Abs 1 Z 3 neben § 47 Abs 1 Z 2 (`z3_249a_wie_47`):** Für alle Erlöse, Forderungen und Wertungen ist Z 3 die Rechnung des § 47 Abs 1 Z 2 bei positiver Anfrage, verbunden mit der Wertung ‚offenkundig‘; die Rechnung allein ergibt nur `nein` (Erlös tilgt) oder die Wertung. Grenzen in `z249a_grenzen` und `jahreserloes249a_beispiel`.
* **Verwahrer (`verwahrer249b_verwalter`, `verwahrer249b_beispiele`):** Über § 249b Abs 4 Satz 3 rechnen für den Verwalter alle drei Sätze des § 260 (`Verwahrung258.bestellung260`, `verstaendigung260`, `andererVerwahrer260`) wie beim Vollstreckungsorgan, für alle Wertungen ‚anders bestimmt‘, auch wo der Vorbehalt des Abs 1 sonst ‚nicht geregelt‘ ergäbe. Der Verwalter steht dabei an der Stelle des Vollstreckungsorgans; einen eigenen Fall für ihn in `Verwahrung258.Organ260` gibt es nicht.
* **Verwalter des erweiterten Pakets (`vollzugDurch249a_verwalter`):** Für alle Ausgänge nach Abs 1 darf er vollziehen.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Befugnis = `besteht`; ‚nur‘, ‚erst … wenn‘ und ‚frühestens‘ = notwendige Bedingung (`ausgeschlossen`, wo sie fehlt); das Schweigen des Textes = ‚nicht geregelt‘.
* Tage als `KalenderTag`. Antrag, Zustellung, Gewahrsame, Verzicht, Erklärung, Auftrag und die Zugehörigkeit zu dieser Abteilung sind Tatsachen; besonderer Fall, Eignung, Gebotensein zur Wahrung der Interessen und abweichende Bestimmungen des Gesetzes sind Wertungen. Beträge in Cent.
* Unmögliche Eingaben ergeben `none`: Forderung null (`z3_249a`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Fahrnis249`. Erster Lauf: 78 Mutanten, 64 gültig, 53 getötet, 11 überlebt, 14 ungültig. Acht Überlebende betrafen die Rechnung in `jahreserloes249a` (Zahl der Monate und Sonderzahlungen, Flag der Sonderzahlungen, vertauschte Argumente); getötet mit einem genauen Betrag in `jahreserloes249a_beispiel` (eine Unterhaltspflicht, Sonderzahlung verschieden vom Monatsbezug). Zweiter, voller Lauf: 78 Mutanten, 64 gültig, 61 getötet, 3 überlebt, 14 ungültig. Die drei Überlebenden sind gleichwertig: vertauschte Sichten oder Lesarten in `Zustaendigkeit5b.beide5b` (`umfang249`, `durch249`) und vertauschte Glieder des Kleene-‚oder‘ (`vollzug249a`).

Handmutanten (Kopien unter `~/scratch/eo/tmp-A13/hm/`) für die Definitionen ohne gültigen Werkzeug-Mutanten (`abhaengig249b`, `schritt249`, `z4_249a`) und für Zweige von `vollzugDurch249a` und `fristen249b`: 7 Mutanten, alle getötet; eine unveränderte Kopie übersetzt fehlerfrei. Nachlauf für die Brücke zu § 260 (Option `--def` für `verwahrer249b`, Verzeichnis `~/scratch/mut/eo/Fahrnis249n`): ein Mutant, ungültig; vier Handmutanten (Verwalter über `regel249b` oder mit anderem Organ, Organ ohne `regel249b` oder mit anderem Organ), alle von `verwahrer249b_verwalter` getötet. Die Sätze ohne brechenden Werkzeug-Mutanten (`regel249b_organ`, `erfasst19_zwei249`, `einspruchsfrist249_bis_vierzehn`) gelten für alle Eingaben und hängen an Definitionen anderer Module. Nachlauf nach dem Review zu PR #1223 (Option `--def` für `verwahrer249b`, `regel260` und `z3_249a`, Verzeichnis `~/scratch/mut/eo/Fahrnis249r`): 10 Mutanten, 6 gültig, 6 getötet, 4 ungültig; ein Überlebender des ersten Nachlaufs (vertauschte Argumente von `Verwahrung258.verstaendigung260`) getötet mit einem Beispiel der Lesart ‚alle‘ in `verwahrer249b_beispiele`. Für `verwahrer249b` ohne gültigen Werkzeug-Mutanten drei Handmutanten (Verwalter über `regel249b`, Organ ohne `regel249b`, feste Frage), alle getötet.

## Nicht modelliert

* @nicht-modelliert p249/abs2/satz2: Anmerkung des RIS (Abs 2a aufgehoben durch BGBl. I Nr. 86/2021), kein Normtext.

Nicht abgebildet sind die Rechtssätze zur Fahrnisexekution auf Superädifikate (frühere Rechtslage), zur Titelauslegung (RS0087057) und zur vorbereitenden Exekution (RS0003405). Ob die Fahrnisexekution auf Superädifikate neben §§ 97 und 238 heute noch zulässig ist, prüft das Modul nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 249, 249a, 249b EO, OGH RS0003403 | `regel249b_wie_79`, `verwahrer249b_verwalter`, `umfang249_wie_19`, `vollzugshandlung249_zustelltag`, `vollzugshandlung249_lesarten`, `vollzugshandlung249_wie_54c`, `vollzugshandlung249_feiertag`, `z3_249a_wie_47`, `vollzugDurch249a_verwalter`

namespace AustrianLawLean.EO.Fahrnis249

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24)
open AustrianLawLean.EO.Exekutionspaket19 (Exekutionsart19 Antrag19)
open AustrianLawLean.EO.Vermoegensverzeichnis47 (Vollzug47 Befund47)

/-! ## Vollstreckungsorgan und Verwalter (§ 249b) -/

/-- Wer die Exekution auf bewegliche Sachen vollzieht (§ 249b Abs 1): eine Person, die nach § 24 Abs 1 als Vollstreckungsorgan in Frage kommt (mit den Wertungen, ob ein besonderer Fall vorliegt und ob sie dafür geeignet ist), oder der Verwalter; bei ihm ist Wertung, ob das Gesetz für die jeweilige Bestimmung anderes bestimmt. Gemeinsamer Typ für §§ 249 bis 263. -/
inductive Vollzieher249b where
  /-- Eine Person nach § 24 Abs 1 (Gerichtsvollzieher, anderer Gerichtsbediensteter oder keiner). -/
  | organ (b : Bediensteter24) (besondererFall geeignet : Wertung)
  /-- Der Verwalter; ob das Gesetz für die Bestimmung anderes bestimmt (Wertung). -/
  | verwalter (andersBestimmt : Wertung)
  deriving DecidableEq, Repr

/-- **§ 249b Abs 1:** Gilt eine Bestimmung über das Vollstreckungsorgan (ihr Ausgang beim Vollstreckungsorgan) für den, der vollzieht? Für eine Person nach § 24 Abs 1 über `Mitwirkung27a.alsOrgan27a`. Für den Verwalter ‚sofern das Gesetz nichts anderes bestimmt‘: bestimmt es nichts anderes, dann dieser Ausgang; bestimmt es anderes, sagt Abs 1 nichts (‚nicht geregelt‘); ist das offen, `offen`, außer der Ausgang ist selbst ‚nicht geregelt‘.
    * @key p249b/abs1 -/
def regel249b (v : Vollzieher249b) (x : Ausgang) : Ausgang :=
  match v with
  | .organ b besondererFall geeignet => Mitwirkung27a.alsOrgan27a b besondererFall geeignet x
  | .verwalter w =>
    match w with
    | .nein => x
    | .ja => .nichtGeregelt
    | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen

/-- **§ 249b Abs 2:** Darf der Verwalter von einer Bestimmung abweichen? Nur von Bestimmungen ‚dieser Abteilung‘ (Tatsache; für andere sagt Abs 2 nichts). Betrifft sie die Pfändung oder die öffentliche Versteigerung (Tatsache), `ausgeschlossen`; ist sie zur Wahrung der Interessen des Verpflichteten geboten (Wertung), ebenso; sonst `besteht`.
    * @key p249b/abs2 -/
def abweichen249b (inDieserAbteilung betrifftPfaendungOderVersteigerung : Bool) (zurWahrungGeboten : Wertung) : Ausgang :=
  if !inDieserAbteilung then .nichtGeregelt
  else if betrifftPfaendungOderVersteigerung then .ausgeschlossen
  else match zurWahrungGeboten with
    | .nein => .besteht
    | .ja => .ausgeschlossen
    | .offen => .offen

/-- Welche Frist der Verwalter vor sich hat (§ 249b Abs 3). -/
inductive Frist249b where
  /-- Eine gesetzliche Frist (Abs 3: ‚kann … überschreiten‘). -/
  | gesetzlich
  /-- Eine Sperrfrist (Abs 3: ‚hat … nicht einzuhalten‘). -/
  | sperrfrist
  /-- Eine vom Gericht gesetzte Frist. -/
  | richterlich
  deriving DecidableEq, Repr

/-- **§ 249b Abs 3:** Ist der Verwalter von der Frist befreit (darf er sie überschreiten oder muss er sie nicht einhalten)? Für gesetzliche Fristen und Sperrfristen, ‚sofern solche Fristen in diesem Bundesgesetz vorgesehen sind‘ (Tatsache): `besteht`. Für richterliche Fristen und Fristen anderer Gesetze sagt Abs 3 nichts.
    * @key p249b/abs3 -/
def fristen249b (f : Frist249b) (inDiesemGesetz : Bool) : Ausgang :=
  if !inDiesemGesetz then .nichtGeregelt
  else match f with
    | .gesetzlich => .besteht
    | .sperrfrist => .besteht
    | .richterlich => .nichtGeregelt

/-- Was der Verwalter mit der gepfändeten Sache tut (§ 249b Abs 4). -/
inductive Massnahme249b where
  /-- Verwahrung bei Gericht. -/
  | verwahrungBeiGericht
  /-- Überstellung der gepfändeten Sache. -/
  | ueberstellung
  /-- Eine andere Maßnahme. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 249b Abs 4 Satz 1:** Darf der Verwalter die Maßnahme vornehmen? Die Verwahrung bei Gericht ‚nur auf Antrag des betreibenden Gläubigers‘ (Tatsache, notwendige Bedingung): ohne Antrag `ausgeschlossen`, mit Antrag ‚nicht geregelt‘. Für andere Maßnahmen sagt Satz 1 nichts.
    * @key p249b/abs4/satz1 -/
def massnahme249b (m : Massnahme249b) (antrag : Bool) : Ausgang :=
  match m with
  | .verwahrungBeiGericht => notwendigeBedingung (Wertung.ofBool antrag)
  | _ => .nichtGeregelt

/-- **§ 249b Abs 4 Satz 2:** Darf der Verwalter die Maßnahme von einem Kostenvorschuss des betreibenden Gläubigers oder dessen Mitwirkung abhängig machen? Verwahrung bei Gericht und Überstellung: `besteht` (‚kann‘); für andere Maßnahmen sagt Satz 2 nichts.
    * @key p249b/abs4/satz2 -/
def abhaengig249b : Massnahme249b → Ausgang
  | .verwahrungBeiGericht => .besteht
  | .ueberstellung => .besteht
  | .andere => .nichtGeregelt

/-- Eine Frage des § 260 über den Verwahrer (je Satz, mit den Eingaben des Moduls der §§ 258 bis 263). -/
inductive Frage260 where
  /-- Satz 1: Bestellt der, der vollzieht, den Verwahrer? -/
  | bestellung
  /-- Satz 2: Ist die Partei von der Ernennung zu verständigen (Lesart, ob alle zugestimmt haben, ob die Partei zugestimmt hat)? -/
  | verstaendigung (l : Verwahrung258.Lesart260) (alleZugestimmt parteiZugestimmt : Bool)
  /-- Satz 3: Kann die Partei einen anderen Verwahrer beantragen (Partei, geeignete Gründe)? -/
  | andererVerwahrer (partei : Bool) (geeigneteGruende : Wertung)
  deriving DecidableEq, Repr

/-- **§ 260 beim Vollstreckungsorgan:** Was ergibt § 260 auf die Frage, wenn das Vollstreckungsorgan vollzieht? Über `Verwahrung258.bestellung260` (mit dem Vollstreckungsorgan), `Verwahrung258.verstaendigung260` und `Verwahrung258.andererVerwahrer260`. -/
def regel260 : Frage260 → Ausgang
  | .bestellung => Verwahrung258.bestellung260 .vollstreckungsorgan
  | .verstaendigung l alle partei => Verwahrung258.verstaendigung260 l alle partei
  | .andererVerwahrer partei gruende => Verwahrung258.andererVerwahrer260 partei gruende

/-- **§ 249b Abs 4 Satz 3 mit § 260:** Was ergibt § 260 für den, der vollzieht, auf die Frage? ‚§ 260 ist anzuwenden‘: Für den Verwalter gelten die Sätze des § 260 unmittelbar, der Verwalter an der Stelle des Vollstreckungsorgans (`regel260`), ohne den Vorbehalt des Abs 1: die Wertung ‚anders bestimmt‘ wirkt hier nicht, weil Satz 3 selbst die Bestimmung ist. Für eine Person nach § 24 Abs 1 gilt § 260 nur über `regel249b`.
    * @key p249b/abs4/satz3 -/
def verwahrer249b (v : Vollzieher249b) (f : Frage260) : Ausgang :=
  match v with
  | .verwalter _ => regel260 f
  | .organ .. => regel249b v (regel260 f)

/-! ## Mittel und Umfang (§ 249 Abs 1) -/

/-- Ein Schritt der Exekution (§ 249 Abs 1 Satz 1). -/
inductive Schritt249 where
  /-- Die Pfändung. -/
  | pfaendung
  /-- Der Verkauf. -/
  | verkauf
  /-- Ein anderer Schritt (etwa die Zwangsverwaltung). -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 249 Abs 1 Satz 1:** Ist der Schritt ein Mittel der Exekution auf bewegliche Sachen? Pfändung und Verkauf: `besteht`; über andere Schritte sagt Satz 1 nichts.
    * @key p249/abs1/satz1 -/
def schritt249 : Schritt249 → Ausgang
  | .pfaendung => .besteht
  | .verkauf => .besteht
  | .anderer => .nichtGeregelt

/-- Was beim Verpflichteten vorgefunden wird, soweit § 249 Abs 1 es unterscheidet. -/
inductive Objekt249 where
  /-- Eine bewegliche Sache; ob sie in der Gewahrsame des Verpflichteten ist (Tatsache). -/
  | sache (inGewahrsame : Bool)
  /-- Ein Miteigentumsanteil des Verpflichteten an einer beweglichen Sache; ob die Sache in seiner Gewahrsame ist (Tatsache). -/
  | miteigentum (inGewahrsame : Bool)
  /-- Eine Forderung aus einem indossablen Papier. -/
  | indossablesPapier
  /-- Eine Forderung, deren Geltendmachung sonst an den Besitz des Papiers gebunden ist. -/
  | papiergebunden
  /-- Ein anderes Vermögensrecht. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 249 Abs 1 Satz 2 und 3 (je Sicht):** Erfasst die Exekution auf bewegliche Sachen das Objekt? Vorausgesetzt ist, dass die Exekution die Fahrnis erfasst (`Exekutionspaket19.erfasst19`); sonst sagt Abs 1 nichts. Hat das Gericht auf Antrag des Gläubigers anderes bestimmt (Tatsache), richtet sich der Umfang nach dieser Bestimmung (‚nicht geregelt‘); ob sie auch die Papiere des Satzes 3 begrenzt, sagt der Text nicht (`offen`). Sonst erfasst die Exekution alle Sachen in der Gewahrsame des Verpflichteten und die Papiere. Den Miteigentumsanteil erfasst nach dem **Wortlaut**, was in der Gewahrsame ist; nach der **Rechtsprechung** (OGH RS0003403) ist auf ihn nach §§ 331 ff zu exekutieren: `ausgeschlossen`.
    * @key p249/abs1/satz2
    * @key p249/abs1/satz3 -/
def umfangNach249 (s : Sicht5b) (a : Antrag19) (andereBestimmung : Bool) (o : Objekt249) : Ausgang :=
  if Exekutionspaket19.erfasst19 a .fahrnis ≠ .besteht then .nichtGeregelt
  else match o with
    | .sache g => if andereBestimmung then .nichtGeregelt else if g then .besteht else .nichtGeregelt
    | .miteigentum g =>
      match s with
      | .wortlaut => if andereBestimmung then .nichtGeregelt else if g then .besteht else .nichtGeregelt
      | .rechtsprechung => .ausgeschlossen
    | .indossablesPapier => if andereBestimmung then .offen else .besteht
    | .papiergebunden => if andereBestimmung then .offen else .besteht
    | .anderes => .nichtGeregelt

/-- **§ 249 Abs 1 Satz 2 und 3 (beide Sichten):** Erfasst die Exekution auf bewegliche Sachen das Objekt? Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p249/abs1/satz2
    * @key p249/abs1/satz3 -/
def umfang249 (a : Antrag19) (andereBestimmung : Bool) (o : Objekt249) : Ausgang :=
  beide5b (umfangNach249 .wortlaut a andereBestimmung o) (umfangNach249 .rechtsprechung a andereBestimmung o)

/-! ## Vermögensverzeichnis (§ 249 Abs 2) -/

/-- **§ 249 Abs 2 Satz 1 mit § 47 Abs 1:** Hat das Vollstreckungsorgan beim Vollzug ein Vermögensverzeichnis aufzunehmen? Der Vollzugsauftrag (Tatsache) ‚umfasst auch den Auftrag‘ dazu; ob der Verpflichtete das Verzeichnis abzugeben hat, sagt § 47 Abs 1 (`Vermoegensverzeichnis47.pflicht47` mit Z 1 aus den Vollzügen, Z 2 als Wertung, dem anderen Antrag des Gläubigers und ob Lohnpfändung und Fahrnisexekution beantragt sind). Ohne Vollzugsauftrag sagt Abs 2 nichts.
    * @key p249/abs2/satz1 -/
def verzeichnis249 (vollzugsauftrag andererAntrag : Bool) (vollzuege : List Vollzug47) (z2 : Wertung) (beideBeantragt : Bool) : Ausgang :=
  if !vollzugsauftrag then .nichtGeregelt
  else Vermoegensverzeichnis47.pflicht47 andererAntrag (Vermoegensverzeichnis47.z1_47 vollzuege) z2 beideBeantragt

/-! ## Wartefrist und Zustellung (§ 249 Abs 3) -/

/-- Wie ‚frühestens 14 Tage nach Zustellung‘ zu lesen ist (§ 249 Abs 3 Satz 1). -/
inductive Lesart249 where
  /-- Ab dem 14. Tag nach dem Zustelltag (der Tag Zustellung plus 14 ist erlaubt). -/
  | abVierzehntemTag
  /-- Erst nach dem Ende der vierzehntägigen Einspruchsfrist (§ 54c Abs 2, mit § 126 Abs 2 ZPO). -/
  | nachEinspruchsfrist
  deriving DecidableEq, Repr

/-- **§ 249 Abs 3 Satz 1 (je Lesart):** Darf an dem Tag eine Vollzugshandlung vorgenommen werden? Nur im vereinfachten Bewilligungsverfahren (Tatsache; sonst sagt Satz 1 nichts). ‚frühestens 14 Tage nach Zustellung der Bewilligung‘ ist eine notwendige Bedingung: ohne Zustellung `ausgeschlossen`. Nach der Lesart ab dem 14. Tag ist der Tag Zustellung plus 14 der erste erlaubte; nach der Lesart der Einspruchsfrist erst der Tag nach deren Ende (`Bewilligungsverfahren54b.einspruchsfristEnde54c`, offener Rahmen bei einem freien Tag).
    * @key p249/abs3/satz1 -/
def vollzugshandlungNach249 (l : Lesart249) (k : Fristkalender) (vereinfacht : Bool) (zustellung : Option KalenderTag) (tag : KalenderTag) :
    Ausgang :=
  if !vereinfacht then .nichtGeregelt
  else match zustellung with
    | none => .ausgeschlossen
    | some z =>
      match l with
      | .abVierzehntemTag => if tag.val.toTag < z.val.toTag + 14 then .ausgeschlossen else .nichtGeregelt
      | .nachEinspruchsfrist =>
        notwendigeBedingung (Wertung.nicht ((Bewilligungsverfahren54b.einspruchsfristEnde54c k z).rechtzeitig tag.val.toTag))

/-- **§ 249 Abs 3 Satz 1 (beide Lesarten):** Darf an dem Tag eine Vollzugshandlung vorgenommen werden? Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p249/abs3/satz1 -/
def vollzugshandlung249 (k : Fristkalender) (vereinfacht : Bool) (zustellung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  beide5b (vollzugshandlungNach249 .abVierzehntemTag k vereinfacht zustellung tag)
    (vollzugshandlungNach249 .nachEinspruchsfrist k vereinfacht zustellung tag)

/-- Ob eine Wartezeit (§ 249 Abs 3 Satz 1, auch § 252e Abs 2 Satz 2) eine Sperrfrist im Sinn des § 249b Abs 3 ist. -/
inductive Sperre249 where
  /-- Sie ist eine Sperrfrist: der Verwalter hat sie nicht einzuhalten. -/
  | sperrfrist
  /-- Sie ist keine Frist im Sinn des § 249b Abs 3: sie gilt über § 249b Abs 1. -/
  | keineSperrfrist
  deriving DecidableEq, Repr

/-- **§ 249 Abs 3 Satz 1 mit § 249b Abs 1 und 3 (je Lesart):** Darf der, der vollzieht, an dem Tag eine Vollzugshandlung vornehmen? Für eine Person nach § 24 Abs 1 und für den Verwalter, wenn die Wartezeit keine Sperrfrist ist, gilt `vollzugshandlung249` über `regel249b`. Ist sie eine Sperrfrist, befreit § 249b Abs 3 den Verwalter (`fristen249b`): ‚nicht geregelt‘.
    * @key p249/abs3/satz1
    * @key p249b/abs3 -/
def durchNach249 (l : Sperre249) (v : Vollzieher249b) (k : Fristkalender) (vereinfacht : Bool) (zustellung : Option KalenderTag)
    (tag : KalenderTag) : Ausgang :=
  let x := vollzugshandlung249 k vereinfacht zustellung tag
  match v, l with
  | .verwalter _, .sperrfrist => if fristen249b .sperrfrist true = .besteht then .nichtGeregelt else regel249b v x
  | _, _ => regel249b v x

/-- **§ 249 Abs 3 Satz 1 mit § 249b (beide Lesarten):** Darf der, der vollzieht, an dem Tag eine Vollzugshandlung vornehmen? Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p249/abs3/satz1
    * @key p249b/abs3 -/
def durch249 (v : Vollzieher249b) (k : Fristkalender) (vereinfacht : Bool) (zustellung : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  beide5b (durchNach249 .sperrfrist v k vereinfacht zustellung tag) (durchNach249 .keineSperrfrist v k vereinfacht zustellung tag)

/-- Wann der Bewilligungsbeschluss dem Verpflichteten zugestellt wird, gemessen an der Pfändung (§ 249 Abs 3 Satz 2). -/
inductive Zeitpunkt249 where
  /-- Vor der Vornahme der Pfändung. -/
  | vorPfaendung
  /-- Bei der Vornahme der Pfändung. -/
  | beiPfaendung
  /-- Danach. -/
  | nachPfaendung
  deriving DecidableEq, Repr

/-- **§ 249 Abs 3 Satz 2:** Ist der Beschluss, der die Pfändung bewilligt, dem Verpflichteten zu diesem Zeitpunkt zuzustellen? Ist die Exekution nicht im vereinfachten Bewilligungsverfahren bewilligt (Tatsache): ‚erst bei Vornahme der Pfändung‘, also vorher `ausgeschlossen`, bei der Pfändung `besteht`; danach sagt Satz 2 nichts. Im vereinfachten Verfahren sagt Satz 2 nichts.
    * @key p249/abs3/satz2 -/
def zustellung249 (vereinfacht : Bool) (z : Zeitpunkt249) : Ausgang :=
  if vereinfacht then .nichtGeregelt
  else match z with
    | .vorPfaendung => .ausgeschlossen
    | .beiPfaendung => .besteht
    | .nachPfaendung => .nichtGeregelt

/-! ## Vorrang der Gehaltsexekution (§ 249a) -/

/-- Wie der Dachverband die Anfrage des Gerichts nach § 295 beantwortet hat (§ 249a Abs 1 Z 1). -/
inductive Antwort249a where
  /-- Nicht positiv. -/
  | nichtPositiv
  /-- Er hat einen möglichen Drittschuldner bekanntgegeben; ob der Gläubiger ihm gegenüber auf die Pfändung verzichtet hat (Tatsache) und ob die Exekution auf alle Vermögensobjekte eines Exekutionsmittels gerichtet ist (Tatsache, § 19 Abs 1 Satz 2). -/
  | drittschuldner (verzichtet aufAlleObjekteGerichtet : Bool)
  deriving DecidableEq, Repr

/-- **§ 249a Abs 1 Z 1:** Ist die Exekution nach § 295 erfolglos geblieben, weil der Dachverband nicht positiv geantwortet oder einen Drittschuldner bekanntgegeben hat, gegenüber dem der Gläubiger verzichtet hat? Keine Exekution nach § 295 (keine Antwort): `nein`. Nicht positiv: `ja`. Drittschuldner ohne Verzicht: `nein`; mit Verzicht `ja`, wenn § 19 Abs 1 Satz 2 den Verzicht trägt (`Exekutionspaket19.verzicht19`), sonst `offen`.
    * @key p249a/abs1/z1 -/
def z1_249a : Option Antwort249a → Wertung
  | none => .nein
  | some .nichtPositiv => .ja
  | some (.drittschuldner verzichtet aufAlle) =>
    if !verzichtet then .nein
    else if Exekutionspaket19.verzicht19 aufAlle .drittschuldnerAusAuskunft = .besteht then .ja else .offen

/-- Die Erklärung des Drittschuldners über die gepfändete Forderung (§ 249a Abs 1 Z 2). -/
inductive Erklaerung249a where
  /-- Er hat die Forderung als begründet anerkannt. -/
  | anerkannt
  /-- Er hat sie nicht als begründet anerkannt. -/
  | nichtAnerkannt
  /-- Er hat keine Erklärung abgegeben; ob ihm die Erklärung aufgetragen war (Tatsache). -/
  | keine (trotzAuftrag : Bool)
  deriving DecidableEq, Repr

/-- **§ 249a Abs 1 Z 2:** Hat der Drittschuldner die gepfändete Forderung nicht als begründet anerkannt oder trotz Auftrags keine Erklärung abgegeben?
    * @key p249a/abs1/z2 -/
def z2_249a : Erklaerung249a → Wertung
  | .anerkannt => .nein
  | .nichtAnerkannt => .ja
  | .keine trotzAuftrag => Wertung.ofBool trotzAuftrag

/-- **§ 249a Abs 1 Z 3:** Ist offenkundig, dass die hereinzubringende Forderung (Cent) nicht innerhalb eines Jahres durch die Einziehung der gepfändeten Forderung getilgt werden kann? Eingaben sind der voraussichtliche Erlös eines Jahres (Cent; die Prognose ist Tatfrage, etwa aus `jahreserloes249a`) und die Wertung, ob die fehlende Tilgung offenkundig ist. Erreicht der Erlös die Forderung, `nein`; sonst entscheidet die Wertung ‚offenkundig‘ (die Rechnung allein macht es nicht offenkundig). Forderung null: `none`.
    * @key p249a/abs1/z3 -/
def z3_249a (erloesImJahr forderung : Nat) (offenkundig : Wertung) : Option Wertung :=
  if forderung = 0 then none
  else if forderung ≤ erloesImJahr then some .nein
  else some offenkundig

/-- **§ 249a Abs 1 Z 3 mit § 291a (`Existenzminimum`):** Wie viel Cent bringt die Gehaltsexekution in einem Jahr, wenn die Exekution den Bezug erfasst? Zwölf Monate des pfändbaren Teils (`Exekutionspaket19.pfaendbarImPaket19` mit Sonderzahlungen) und zwei Sonderzahlungen (`Existenzminimum.pfaendbarSonderzahlung`); Richtsatz, Zahl der Unterhaltspflichten, monatliche Berechnungsgrundlage und Sonderzahlung sind Eingaben. Erfasst die Exekution den Bezug nicht: `none`. Keine Stelle verlangt diese Rechnung; sie ist eine Annahme für die Prognose der Z 3. -/
def jahreserloes249a (a : Antrag19) (art : Exekutionsart19) (richtsatz unterhaltspflichten grundlage sonderzahlung : Nat) : Option Nat :=
  match Exekutionspaket19.pfaendbarImPaket19 a art .monat richtsatz true unterhaltspflichten grundlage with
  | none => none
  | some m => some (12 * m + 2 * Existenzminimum.pfaendbarSonderzahlung richtsatz unterhaltspflichten sonderzahlung)

/-- **§ 249a Abs 1 Z 4:** Hat der Gläubiger den Vollzug nach Erhalt der Erklärung des Drittschuldners beantragt? Erhalt und Antrag als Tage (`Mitwirkung27a.zuvor27a`: kein Erhalt `nein`, Erhalt am Tag des Antrags `offen`).
    * @key p249a/abs1/z4 -/
def z4_249a (erhalt : Option KalenderTag) (antrag : KalenderTag) : Wertung :=
  Mitwirkung27a.zuvor27a erhalt antrag

/-- **§ 249a Abs 1 Satz 1:** Darf die Exekution auf bewegliche Sachen vollzogen werden? Ist zur Hereinbringung derselben Forderung eine Exekution auf eine Gehaltsforderung oder andere wiederkehrende Geldleistungen anhängig (Tatsache), ‚erst dann …, wenn‘ eine der Z 1 bis 4 vorliegt: notwendige Bedingung (keine: `ausgeschlossen`). Sonst sagt Abs 1 nichts.
    * @key p249a/abs1/satz1 -/
def vollzug249a (gehaltsexekutionAnhaengig : Bool) (z1 z2 z3 z4 : Wertung) : Ausgang :=
  if !gehaltsexekutionAnhaengig then .nichtGeregelt
  else notwendigeBedingung (Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z3 z4)))

/-- **§ 249a Abs 2:** Darf der, der vollzieht, die Exekution auf bewegliche Sachen vollziehen? Der Verwalter, der im Rahmen eines erweiterten Exekutionspakets bestellt ist (`Exekutionspaket19.verwalter20`), ‚auch dann …, wenn die Voraussetzungen des Abs. 1 nicht vorliegen‘: `besteht`. Sonst gilt der Ausgang nach Abs 1 (`vollzug249a`).
    * @key p249a/abs2 -/
def vollzugDurch249a (v : Vollzieher249b) (a : Antrag19) (nachAbs1 : Ausgang) : Ausgang :=
  match v with
  | .verwalter _ => if Exekutionspaket19.verwalter20 a = .besteht then .besteht else nachAbs1
  | .organ .. => nachAbs1

/-! ## Sätze -/

/-- **§ 249b Abs 1 wie § 79 Abs 4 (für alle Wertungen und Ausgänge):** Für den Verwalter rechnet ‚sofern das Gesetz nichts anderes bestimmt‘ genau wie ‚soweit in diesem Gesetz nichts anderes angeordnet ist‘ beim Zwangsverwalter (`Verwalter79.fuerArt79`). -/
theorem regel249b_wie_79 (w : Wertung) (x : Ausgang) :
    regel249b (.verwalter w) x = Verwalter79.fuerArt79 .zwangsverwalter w x := by
  cases w <;> rfl

/-- **§ 249b Abs 1 (für alle Ausgänge):** Für den Gerichtsvollzieher gilt jede Bestimmung über das Vollstreckungsorgan unverändert, für eine Person, die kein Gerichtsbediensteter ist, keine. -/
theorem regel249b_organ (w g : Wertung) (x : Ausgang) :
    regel249b (.organ .gerichtsvollzieher w g) x = x ∧ regel249b (.organ .keinGerichtsbediensteter w g) x = .nichtGeregelt := by
  constructor <;> rfl

/-- **§ 249b Abs 2 bis 4:** Abweichen von einer Bestimmung über die Pfändung `ausgeschlossen`, von einer anderen `besteht`, wenn sie nicht zum Schutz des Verpflichteten geboten ist; gesetzliche Fristen und Sperrfristen der EO binden den Verwalter nicht; Verwahrung bei Gericht nur auf Antrag. -/
theorem verwalter249b_beispiele :
    abweichen249b true true .nein = .ausgeschlossen ∧ abweichen249b true false .nein = .besteht ∧
    abweichen249b true false .ja = .ausgeschlossen ∧ abweichen249b true false .offen = .offen ∧
    abweichen249b false false .nein = .nichtGeregelt ∧
    fristen249b .gesetzlich true = .besteht ∧ fristen249b .sperrfrist true = .besteht ∧
    fristen249b .richterlich true = .nichtGeregelt ∧ fristen249b .gesetzlich false = .nichtGeregelt ∧
    massnahme249b .verwahrungBeiGericht false = .ausgeschlossen ∧ massnahme249b .verwahrungBeiGericht true = .nichtGeregelt ∧
    massnahme249b .ueberstellung false = .nichtGeregelt ∧
    abhaengig249b .verwahrungBeiGericht = .besteht ∧ abhaengig249b .ueberstellung = .besteht ∧
    abhaengig249b .andere = .nichtGeregelt := by decide

/-- **§ 249b Abs 4 Satz 3 (für alle Wertungen und Fragen):** Gilt § 260 für den Verwalter, auch wenn das Gesetz für ihn sonst anderes bestimmt? Ja: jede Frage des § 260 rechnet für ihn wie beim Vollstreckungsorgan (`regel260`); über den Vorbehalt des Abs 1 allein (`regel249b`) wäre das bei ‚anders bestimmt‘ `ja` ‚nicht geregelt‘, bei `nein` gleich. Für eine Person nach § 24 Abs 1 gilt § 260 nur über `regel249b`. -/
theorem verwahrer249b_verwalter (w : Wertung) (f : Frage260) (b : Bediensteter24) (bf g : Wertung) :
    verwahrer249b (.verwalter w) f = regel260 f ∧
    verwahrer249b (.verwalter .nein) f = regel249b (.verwalter .nein) (regel260 f) ∧
    regel249b (.verwalter .ja) (regel260 f) = .nichtGeregelt ∧
    verwahrer249b (.organ b bf g) f = regel249b (.organ b bf g) (regel260 f) := by
  refine ⟨rfl, rfl, rfl, rfl⟩

/-- **§ 249b Abs 4 Satz 3 mit § 260 (Beispiele):** Der Verwalter bestellt den Verwahrer; ohne Zustimmung aller ist die Partei, die nicht zugestimmt hat, zu verständigen, die zustimmende nur in der Lesart ‚alle‘; einen anderen Verwahrer kann die Partei mit geeigneten Gründen beantragen, ohne nicht. Der Gerichtsvollzieher bestellt den Verwahrer, wer kein Gerichtsbediensteter ist, nicht nach § 260. -/
theorem verwahrer249b_beispiele :
    verwahrer249b (.verwalter .ja) .bestellung = .besteht ∧
    verwahrer249b (.verwalter .offen) (.verstaendigung .nurFehlende false false) = .besteht ∧
    verwahrer249b (.verwalter .nein) (.verstaendigung .nurFehlende false true) = .nichtGeregelt ∧
    verwahrer249b (.verwalter .nein) (.verstaendigung .alle false true) = .besteht ∧
    verwahrer249b (.verwalter .nein) (.andererVerwahrer true .ja) = .besteht ∧
    verwahrer249b (.verwalter .nein) (.andererVerwahrer true .nein) = .nichtGeregelt ∧
    verwahrer249b (.organ .gerichtsvollzieher .nein .nein) .bestellung = .besteht ∧
    verwahrer249b (.organ .keinGerichtsbediensteter .nein .nein) .bestellung = .nichtGeregelt := by decide

/-- Erfasst die Exekution die Exekutionsart, dann `besteht`, sonst ‚nicht geregelt‘: `Exekutionspaket19.erfasst19` hat nur diese zwei Ausgänge. -/
theorem erfasst19_zwei249 (a : Antrag19) (art : Exekutionsart19) :
    Exekutionspaket19.erfasst19 a art = .besteht ∨ Exekutionspaket19.erfasst19 a art = .nichtGeregelt := by
  cases a <;> simp only [Exekutionspaket19.erfasst19] <;> split <;> simp

/-- **§ 249 Abs 1 Satz 2 mit § 19 (für alle Anträge):** Ohne abweichende Bestimmung erfasst die Exekution eine Sache in der Gewahrsame des Verpflichteten in beiden Sichten genau dann, wenn der Antrag die Fahrnis erfasst (`Exekutionspaket19.erfasst19`). -/
theorem umfang249_wie_19 (a : Antrag19) :
    umfang249 a false (.sache true) = Exekutionspaket19.erfasst19 a .fahrnis := by
  rcases erfasst19_zwei249 a .fahrnis with h | h <;> simp [umfang249, umfangNach249, beide5b, h]

/-- **§ 249 Abs 1 Satz 2 und 3 mit RS0003403:** Beim Exekutionspaket ohne andere Bestimmung erfasst die Exekution die Sache in der Gewahrsame und die Papiere; den Miteigentumsanteil nach dem Wortlaut auch, nach der Rechtsprechung nie (zusammen `offen`). Bestimmt das Gericht anderes, sind die Papiere `offen`. Ohne Fahrnis im Antrag sagt Abs 1 nichts. -/
theorem umfang249_beispiele :
    umfang249 (.ohneMittel true) false (.sache true) = .besteht ∧
    umfang249 (.ohneMittel true) false (.sache false) = .nichtGeregelt ∧
    umfang249 (.ohneMittel true) true (.sache true) = .nichtGeregelt ∧
    umfang249 (.ohneMittel true) false .indossablesPapier = .besteht ∧
    umfang249 (.ohneMittel true) false .papiergebunden = .besteht ∧
    umfang249 (.ohneMittel true) true .indossablesPapier = .offen ∧
    umfang249 (.ohneMittel true) true .papiergebunden = .offen ∧
    umfang249 (.ohneMittel true) false .anderes = .nichtGeregelt ∧
    umfangNach249 .wortlaut (.ohneMittel true) false (.miteigentum true) = .besteht ∧
    umfangNach249 .wortlaut (.ohneMittel true) false (.miteigentum false) = .nichtGeregelt ∧
    umfangNach249 .wortlaut (.ohneMittel true) true (.miteigentum true) = .nichtGeregelt ∧
    umfangNach249 .rechtsprechung (.ohneMittel true) false (.miteigentum true) = .ausgeschlossen ∧
    umfang249 (.ohneMittel true) false (.miteigentum true) = .offen ∧
    umfang249 (.mittel [.anderesBeweglich]) false (.sache true) = .nichtGeregelt ∧
    umfang249 (.mittel [.fahrnis]) false .indossablesPapier = .besteht ∧
    schritt249 .pfaendung = .besteht ∧ schritt249 .verkauf = .besteht ∧ schritt249 .anderer = .nichtGeregelt := by decide

/-- **§ 249 Abs 2 mit § 47:** Ein erfolgloser Vollzug am gewöhnlichen Aufenthalt: Verzeichnis aufzunehmen. Ohne Vollzugsauftrag sagt Abs 2 nichts. Sind Lohnpfändung und Fahrnisexekution beantragt und die Forderungsexekution nicht erfolglos, weichen die Sichten des § 47 ab (`offen`); ist der Vollzug nicht erfolglos, sagt Abs 2 nichts. -/
theorem verzeichnis249_beispiele :
    verzeichnis249 true false [⟨true, .keinePfaendbaren⟩] .nein false = .besteht ∧
    verzeichnis249 false false [⟨true, .keinePfaendbaren⟩] .nein false = .nichtGeregelt ∧
    verzeichnis249 true false [⟨true, .keinePfaendbaren⟩] .nein true = .offen ∧
    verzeichnis249 true false [⟨true, .sachen .nein⟩] .nein false = .nichtGeregelt ∧
    verzeichnis249 true true [⟨true, .keinePfaendbaren⟩] .nein false = .nichtGeregelt := by decide

/-- Die Einspruchsfrist ist am Zustelltag und an jedem Tag bis zum Tag Zustellung plus 14 noch offen (für alle Kalender). -/
theorem einspruchsfrist249_bis_vierzehn (k : Fristkalender) (z tag : KalenderTag) (h : tag.val.toTag ≤ z.val.toTag + 14) :
    (Bewilligungsverfahren54b.einspruchsfristEnde54c k z).rechtzeitig tag.val.toTag = .ja := by
  apply Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh
  have h1 := Grundlagen.Fristende.ende_frueh_nie_frueher .keine k (z.val.toTag + 14)
  have h2 := Grundlagen.Fristende.ende_frueh_nie_frueher .zpo126 k (z.val.toTag + 14)
  simp only [Bewilligungsverfahren54b.einspruchsfristEnde54c, Bewilligung7.rahmen7, Grundlagen.Fristende.aus_frueh]
  exact Nat.le_min.mpr ⟨Nat.le_trans h h1, Nat.le_trans h h2⟩

/-- **§ 249 Abs 3 Satz 1 (für alle Kalender und Zustellungen):** Am Zustelltag ist jede Vollzugshandlung ausgeschlossen, obwohl der Vollzugsauftrag auch im vereinfachten Verfahren sofort zu erteilen ist (`Vollstreckungsorgan24.vollzugsauftrag25`). Am Tag Zustellung plus 14 weichen die Lesarten immer ab: ab dem 14. Tag erlaubt, nach der Einspruchsfrist noch `ausgeschlossen` (zusammen `offen`). -/
theorem vollzugshandlung249_zustelltag (k : Fristkalender) (z : KalenderTag) :
    Vollstreckungsorgan24.vollzugsauftrag25 false false = .besteht ∧ vollzugshandlung249 k true (some z) z = .ausgeschlossen := by
  refine ⟨rfl, ?_⟩
  have h := einspruchsfrist249_bis_vierzehn k z z (Nat.le_add_right _ 14)
  have hlt : z.val.toTag < z.val.toTag + 14 := by omega
  simp [vollzugshandlung249, vollzugshandlungNach249, h, hlt, beide5b, notwendigeBedingung, Wertung.nicht]

/-- **§ 249 Abs 3 Satz 1 (für alle Kalender, Zustellungen und Tage):** Am Tag Zustellung plus 14 erlaubt die Lesart ab dem 14. Tag die Vollzugshandlung (‚nicht geregelt‘), die Lesart der Einspruchsfrist schließt sie aus. -/
theorem vollzugshandlung249_lesarten (k : Fristkalender) (z tag : KalenderTag) (h : tag.val.toTag = z.val.toTag + 14) :
    vollzugshandlungNach249 .abVierzehntemTag k true (some z) tag = .nichtGeregelt ∧
    vollzugshandlungNach249 .nachEinspruchsfrist k true (some z) tag = .ausgeschlossen := by
  have hr := einspruchsfrist249_bis_vierzehn k z tag (Nat.le_of_eq h)
  have hn : ¬ tag.val.toTag < z.val.toTag + 14 := by omega
  simp [vollzugshandlungNach249, hr, hn, notwendigeBedingung, Wertung.nicht]

/-- **§ 249 Abs 3 Satz 1 mit § 54c Abs 2 (für alle Kalender, Zustellungen und Tage ab der Zustellung):** Nach der Lesart der Einspruchsfrist ist die Vollzugshandlung genau so lange ausgeschlossen, wie ein Einspruch noch rechtzeitig wäre (`Bewilligungsverfahren54b.rechtzeitig54c`). -/
theorem vollzugshandlung249_wie_54c (k : Fristkalender) (z tag : KalenderTag) (h : z.val.toTag ≤ tag.val.toTag) :
    vollzugshandlungNach249 .nachEinspruchsfrist k true (some z) tag =
      notwendigeBedingung (Wertung.nicht (Bewilligungsverfahren54b.rechtzeitig54c k z tag)) := by
  have hn : ¬ tag.val.toTag < z.val.toTag := by omega
  simp [vollzugshandlungNach249, Bewilligungsverfahren54b.rechtzeitig54c, hn]

/-- **§ 249 Abs 3 Satz 1 (Feiertag):** Zustellung am 24. November 2026; der Tag Zustellung plus 14 ist der Feiertag 8. Dezember, die Einspruchsfrist endet am 8. oder (§ 126 Abs 2 ZPO) am 9. Dezember. Am 7. Dezember ausgeschlossen, am 8. und 9. Dezember `offen`, ab 10. Dezember erlaubt. Ohne vereinfachtes Verfahren sagt Satz 1 nichts, ohne Zustellung ausgeschlossen. -/
theorem vollzugshandlung249_feiertag :
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 7) = .ausgeschlossen ∧
    vollzugshandlungNach249 .abVierzehntemTag (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 8) = .nichtGeregelt ∧
    vollzugshandlungNach249 .nachEinspruchsfrist (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 8) = .ausgeschlossen ∧
    vollzugshandlungNach249 .nachEinspruchsfrist (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 9) = .offen ∧
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 8) = .offen ∧
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 9) = .offen ∧
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 24)) (kt 2026 12 10) = .nichtGeregelt ∧
    vollzugshandlung249 (argKalender .offen) false none (kt 2026 12 7) = .nichtGeregelt ∧
    vollzugshandlung249 (argKalender .offen) true none (kt 2026 12 10) = .ausgeschlossen := by decide +kernel

/-- **§ 249 Abs 3 Satz 1 (Grenze an Werktagen):** Zustellung am Montag, 2. November 2026: am 15. November ausgeschlossen, am Montag, 16. November nach einer Lesart erlaubt, nach der anderen nicht (`offen`), am 17. November erlaubt. -/
theorem vollzugshandlung249_grenze :
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 15) = .ausgeschlossen ∧
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 16) = .offen ∧
    vollzugshandlung249 (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 17) = .nichtGeregelt := by decide +kernel

/-- **§ 249 Abs 3 Satz 1 mit § 249b:** Zustellung am 2. November 2026, Vollzugshandlung am 9. November: der Gerichtsvollzieher darf nicht; der Verwalter, wenn die Wartezeit eine Sperrfrist ist, schon, sonst nicht (zusammen `offen`); ab dem 17. November dürfen beide. -/
theorem durch249_beispiele :
    durch249 (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 9) = .ausgeschlossen ∧
    durchNach249 .sperrfrist (.verwalter .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 9) = .nichtGeregelt ∧
    durchNach249 .keineSperrfrist (.verwalter .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 9) = .ausgeschlossen ∧
    durch249 (.verwalter .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 9) = .offen ∧
    durch249 (.verwalter .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 17) = .nichtGeregelt ∧
    durch249 (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 17) = .nichtGeregelt ∧
    durch249 (.organ .keinGerichtsbediensteter .nein .nein) (argKalender .offen) true (some (kt 2026 11 2)) (kt 2026 11 9) = .nichtGeregelt := by
  decide +kernel

/-- **§ 249 Abs 3 Satz 2:** Ohne vereinfachtes Verfahren erst bei der Pfändung zuzustellen; im vereinfachten Verfahren sagt Satz 2 nichts. -/
theorem zustellung249_beispiele :
    zustellung249 false .vorPfaendung = .ausgeschlossen ∧ zustellung249 false .beiPfaendung = .besteht ∧
    zustellung249 false .nachPfaendung = .nichtGeregelt ∧ zustellung249 true .vorPfaendung = .nichtGeregelt := by decide

/-- **§ 249a Abs 1 Z 3 neben § 47 Abs 1 Z 2 (für alle Erlöse, Forderungen und Wertungen):** Ist Z 3 erfüllt, wenn bei einer Forderungsexekution nach § 295 mit positiver Anfrage der Jahreserlös die Forderung nicht tilgt (`Vermoegensverzeichnis47.z2_47`)? Nur zusammen mit der Wertung ‚offenkundig‘: Z 3 ist die Rechnung des § 47 und (Kleene-‚und‘) diese Wertung; ist sie `ja`, rechnen beide gleich. -/
theorem z3_249a_wie_47 (erloes forderung : Nat) (w : Wertung) :
    z3_249a erloes forderung w = (Vermoegensverzeichnis47.z2_47 true false erloes forderung).map (fun x => Wertung.und x w) ∧
    z3_249a erloes forderung .ja = Vermoegensverzeichnis47.z2_47 true false erloes forderung := by
  by_cases h0 : forderung = 0
  · simp [z3_249a, Vermoegensverzeichnis47.z2_47, h0]
  · by_cases h1 : forderung ≤ erloes
    · have : ¬ erloes < forderung := by omega
      cases w <;> simp [z3_249a, Vermoegensverzeichnis47.z2_47, h0, h1, this, Wertung.und, Wertung.ofBool]
    · have : erloes < forderung := by omega
      cases w <;> simp [z3_249a, Vermoegensverzeichnis47.z2_47, h0, h1, this, Wertung.und, Wertung.ofBool]

/-- **§ 249a Abs 1:** Grenzen der Z 1 bis 4: Verzicht ohne Ausrichtung auf alle Objekte `offen`; Jahreserlös gleich der Forderung tilgt sie, ein Cent weniger nicht, dann entscheidet die Wertung ‚offenkundig‘; Antrag am Tag nach dem Erhalt der Erklärung `ja`, am selben Tag `offen`. -/
theorem z249a_grenzen :
    z1_249a none = .nein ∧ z1_249a (some .nichtPositiv) = .ja ∧
    z1_249a (some (.drittschuldner true true)) = .ja ∧ z1_249a (some (.drittschuldner true false)) = .offen ∧
    z1_249a (some (.drittschuldner false true)) = .nein ∧
    z2_249a .anerkannt = .nein ∧ z2_249a .nichtAnerkannt = .ja ∧ z2_249a (.keine true) = .ja ∧ z2_249a (.keine false) = .nein ∧
    z3_249a 100000 100000 .ja = some .nein ∧ z3_249a 99999 100000 .ja = some .ja ∧
    z3_249a 99999 100000 .offen = some .offen ∧ z3_249a 99999 100000 .nein = some .nein ∧ z3_249a 5 0 .ja = none ∧
    z4_249a (some (kt 2026 12 1)) (kt 2026 12 2) = .ja ∧ z4_249a (some (kt 2026 12 2)) (kt 2026 12 2) = .offen ∧
    z4_249a none (kt 2026 12 2) = .nein := by decide +kernel

/-- **§ 249a Abs 1 Satz 1 und Abs 2:** Läuft eine Gehaltsexekution, ist die Fahrnisexekution ohne einen Grund der Z 1 bis 4 ausgeschlossen, mit einem nicht; ohne Gehaltsexekution sagt § 249a nichts. Der Verwalter des erweiterten Pakets darf auch ohne Grund vollziehen, der Gerichtsvollzieher nicht. -/
theorem vollzug249a_beispiele :
    vollzug249a true .nein .nein .nein .nein = .ausgeschlossen ∧
    vollzug249a true .nein .nein .nein .ja = .nichtGeregelt ∧
    vollzug249a true .nein .offen .nein .nein = .offen ∧
    vollzug249a false .nein .nein .nein .nein = .nichtGeregelt ∧
    vollzugDurch249a (.verwalter .nein) (.erweitert true) (vollzug249a true .nein .nein .nein .nein) = .besteht ∧
    vollzugDurch249a (.organ .gerichtsvollzieher .nein .nein) (.erweitert true) (vollzug249a true .nein .nein .nein .nein) =
      .ausgeschlossen ∧
    vollzugDurch249a (.verwalter .nein) (.ohneMittel true) (vollzug249a true .nein .nein .nein .nein) = .ausgeschlossen := by decide

/-- **§ 249a Abs 2 (für alle Wertungen, Anträge auf das erweiterte Paket und Ausgänge nach Abs 1):** Der Verwalter des erweiterten Pakets darf immer vollziehen. -/
theorem vollzugDurch249a_verwalter (w : Wertung) (b : Bool) (x : Ausgang) :
    vollzugDurch249a (.verwalter w) (.erweitert b) x = .besteht := rfl

/-- **§ 249a Abs 1 Z 3 (Jahreserlös):** Bezug von 2 500 Euro im Monat und Sonderzahlungen von je 2 500 Euro, keine Unterhaltspflichten, Richtsatz 2026, genannter Bezug: Der Jahreserlös tilgt eine Forderung von 5 000 Euro, nicht aber eine von 20 000 Euro. Mit einer Unterhaltspflicht und Sonderzahlungen von je 3 000 Euro: zwölfmal 558,60 und zweimal 858,60 Euro, zusammen 8 420,40 Euro. Ohne erfassten Bezug gibt es keinen Erlös. -/
theorem jahreserloes249a_beispiel :
    (jahreserloes249a (.mittel [.bezugGenannt]) .bezugGenannt Existenzminimum.richtsatz2026 0 250000 250000).bind
        (fun e => z3_249a e 500000 .ja) = some .nein ∧
    (jahreserloes249a (.mittel [.bezugGenannt]) .bezugGenannt Existenzminimum.richtsatz2026 0 250000 250000).bind
        (fun e => z3_249a e 2000000 .ja) = some .ja ∧
    jahreserloes249a (.mittel [.bezugGenannt]) .bezugGenannt Existenzminimum.richtsatz2026 1 250000 300000 = some 842040 ∧
    jahreserloes249a (.mittel [.fahrnis]) .bezugGenannt Existenzminimum.richtsatz2026 0 250000 250000 = none := by decide +kernel

end AustrianLawLean.EO.Fahrnis249
