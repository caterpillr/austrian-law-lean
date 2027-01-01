import AustrianLawLean.GebG.Reisedokumente
import AustrianLawLean.Grundlagen.Datum

/-!
# Konsulargebühren (KGG 1992 und Konsulargebührentarif)

Fassung: RIS, abgefragt am 1. Jänner 2027. Konsulargebührengesetz 1992 (Gesetzesnummer 10001162): § 1
(`NOR40269416`), § 2 (`NOR40282584`), § 3 (`NOR12013765`), § 4 (`NOR12013766`), § 7 (`NOR40269418`), § 10 (`NOR12013772`), § 11
(`NOR12013773`) und die Anlage zu § 1, der Konsulargebührentarif (`NOR40282587`, ab 1. Jänner 2027, BGBl. I Nr. 129/2026).
Bis 31. Dezember 2026: § 2 `NOR40269450`, Anlage `NOR40273611`. § 17 Abs 21 KGG: § 2 Abs 1 Z 4, Tarifpost 5 und Tarifpost 7 Abs 1
und Abs 2 Z 3 in der neuen Fassung sind auf alle Vorgänge anzuwenden, für die der Abgabenanspruch ab dem 1. Jänner 2027
entsteht; Tarifpost 14 tritt außer Kraft.

Zitate (Auslassungen mit […]):
* **§ 1 Abs 1 KGG:** „Für Amtshandlungen österreichischer Vertretungsbehörden in konsularischen Angelegenheiten sind Konsulargebühren
  gemäß diesem Bundesgesetz und dem einen Bestandteil dieses Bundesgesetzes bildenden Konsulargebührentarif (Anlage) zu entrichten.“
* **§ 2 Abs 1 KGG (bis 31. Dezember 2026; ab 2027 lautet Z 4 nur ‚Amtshandlungen nach dem Asylgesetz 2005‘):** „Von den Konsulargebühren sind befreit: 1. Amtshandlungen, bei denen im Einzelfall die Erhebung einer Gebühr dem
  österreichischen öffentlichen Interesse erheblich zuwiderliefe; 2. Amtshandlungen, die den Schutz österreichischer Staatsbürger oder
  die Wahrung ihrer Interessen bei völkerrechtswidrigem Verhalten ausländischer Behörden betreffen; dasselbe gilt bei einem
  allgemeinen Ausnahme- oder Notzustand in dem Gebiet, in dem sich der Betroffene aufhält; diese Befreiung gilt nicht, wenn § 1 Abs. 3
  zur Anwendung kommt. 3. Amtshandlungen im Zusammenhang mit den im Krieg 1939 bis 1945 vermissten österreichischen Staatsbürgern oder
  Opfern der politischen oder rassischen Verfolgung bis 1945. 4. Amtshandlungen nach dem Asylgesetz 2005, mit Ausnahme der
  Amtshandlungen gemäß TP 7 Abs. 1 Z 3 und 4 der Anlage. 5. Amtshandlungen, die unmittelbar durch die Geburt eines Kindes veranlasst
  sind (insbesondere die Ausstellung von Staatsbürgerschaftsnachweisen und Reisedokumenten), sofern sie innerhalb von zwei Jahren ab
  der Geburt vorgenommen werden, ausgenommen solche nach Tarifpost 6 Abs. 9. 6. Amtshandlungen im Zusammenhang mit dem Erwerb der
  Staatsbürgerschaft durch Anzeige. 7. Amtshandlungen im Zusammenhang mit der Wahl des Bundespräsidenten, Wahlen zum Nationalrat, zu
  den Landtagen und zum Europäischen Parlament sowie mit Volksabstimmungen und Volksbefragungen. 8. Amtshandlungen, die für die in § 2
  Z 1 und 2 Gebührengesetz 1957 genannten Gebietskörperschaften vorgenommen werden.“
* **§ 2 Abs 2 KGG:** „Personen, denen ein Gericht oder eine Verwaltungsbehörde im In- oder Ausland für eine bestimmte Rechtssache
  Verfahrenshilfe bewilligt hat, sind von den damit zusammenhängenden Konsulargebühren befreit.“
* **§ 3 KGG:** „Der Abgabenanspruch entsteht mit dem Beginn der Amtshandlung. Eine Amtshandlung ist als begonnen anzusehen, sobald die
  Tätigkeit der Vertretungsbehörde tatsächlich einsetzt.“
* **§ 4 KGG:** „(1) Zur Entrichtung der Konsulargebühren sind verpflichtet: 1. Personen, die eine Amtshandlung beantragen; 2. Personen,
  in deren Interesse eine Amtshandlung vorgenommen wird. (2) Sind zur Entrichtung der Konsulargebühren mehrere Personen verpflichtet,
  so sind sie Gesamtschuldner.“
* **§ 7 Abs 1 KGG:** „Für Blätter, die das Ausmaß eines Bogens überschreiten, sind die Konsulargebühren im zweifachen Betrage zu
  entrichten.“
* **§ 11 KGG:** „Die Konsulargebühren werden mit Bekanntgabe des Abgabenbescheides fällig. Davon abweichend tritt in den Fällen des §
  10 Abs. 2 die Fälligkeit mit der Entstehung des Abgabenanspruchs ein.“
* **Konsulargebührentarif (Anlage), Tarifpost 1:** „(1) Anbringen betreffend Dokumentenbeschaffungen, Namensänderungen, Einholung von
  Beglaubigungsvermerken, Nachlassangelegenheiten oder Ausforschung […] 36 Euro (2) Zustellung oder Weiterleitung einer Schrift an
  eine Privatperson 27 Euro (3) Für jede Beilage (Abs. 1 und 2) 9 Euro (4) Werden mit einem Anbringen mehrere Ansuchen gestellt, so ist
  für jedes Ansuchen die Gebühr zu entrichten. (5) Gebührenfrei ist die Entgegennahme von Abschriften oder sonstigen Vervielfältigungen
  einer Eingabe oder Beilage sowie die Zustellung oder Weiterleitung für Zwecke der Verleihung der österreichischen Staatsbürgerschaft.
  (6) Einbringung einer Beschwerde an ein Verwaltungsgericht in konsularischen Angelegenheiten österreichischer Vertretungsbehörden im
  Ausland […] 260 Euro“
* **Tarifpost 2:** „(1) Aufnahme eines Protokolls (einer Niederschrift), wenn für die dadurch veranlasste Amtshandlung keine besondere
  Konsulargebühr festgesetzt ist, 1. für den ersten Bogen […] 62 Euro 2. für jeden weiteren Bogen […] 36 Euro […] (3) Gebührenfrei sind
  Protokolle und Niederschriften, die für Zwecke der Verleihung der österreichischen Staatsbürgerschaft ausgestellt werden.“
* **Tarifpost 3:** „(1) Anfertigung einer Abschrift, für jeden Bogen […] 36 Euro (2) Anfertigung einer Vervielfältigung, für jeden Bogen
  […] 12 Euro (3) Gebührenfrei sind Abschriften und Vervielfältigungen, die für Zwecke der Verleihung der österreichischen
  Staatsbürgerschaft angefertigt werden.“
* **Tarifpost 4:** „(1) Beglaubigung oder Überbeglaubigung einer behördlichen Unterschrift, des Amtssiegels oder beides gemeinsam, oder
  der Unterschrift einer Privatperson […] 80 Euro (2) Bestätigung der Richtigkeit einer Abschrift oder einer sonstigen Vervielfältigung
  (Vidimierung) für jeden Bogen […] 40 Euro (3) Bestätigung, dass es sich bei einem auf einer Urkunde angegebenen Übersetzer um einen im
  Amtsbereich der Vertretungsbehörde staatlich anerkannten Übersetzer handelt […] 80 Euro […] (5) Ausstellung einer Apostille […] 40
  Euro“
* **Tarifpost 5 ab 1. Jänner 2027:** „Antrag auf Ausstellung einer Strafregisterbescheinigung gemäß § 10 Abs. 1
  Strafregistergesetz 1968, BGBl. Nr. 277/1968 26 Euro“; die Bescheinigungen „Kinder- und Jugendfürsorge“, „Pflege und Betreuung“ und
  „terroristische und staatsfeindliche Strafsachen sowie Völkermord, Verbrechen gegen die Menschlichkeit, Kriegsverbrechen“ je „29 Euro“;
  „Antrag auf Ausstellung eines neuen Führerscheins (Duplikat) gemäß § 15 FSG 73 Euro“. „Die Gebührenbefreiungen des § 14 Tarifpost
  26 Abs. 7 und 10 GebG sind sinngemäß anzuwenden.“ Staatsbürgerschaftsnachweis 71, sonstige Bestätigung 62, Personenstandsurkunde
  62, Ehefähigkeitszeugnis 193 und Bestätigung in anderen Angelegenheiten 62 Euro bleiben.
* **Tarifpost 7 Abs 1 ab 1. Jänner 2027:** „Aufenthaltsvisum (Visum für den längerfristigen Aufenthalt, Visum D) für Personen ab sechs
  Jahren 195 Euro“ und „für Kinder unter sechs Jahren 97 Euro“; die beiden Einreisetitel für Angehörige von Schutzberechtigten stehen
  nicht mehr darin. Abs 2 Z 3 nennt jetzt auch Familienangehörige österreichischer Staatsbürgerinnen und Staatsbürger.
* **Tarifpost 5 bis 31. Dezember 2026:** „(1) In Staatsbürgerschaftsangelegenheiten 1. Staatsbürgerschaftsnachweis 71 Euro 2. sonstige Bestätigungen 62 Euro
  (2) Personenstandsurkunden und Registerauszüge […] 62 Euro (3) Ehefähigkeitszeugnis und Bestätigung der Fähigkeit eine Partnerschaft
  zu begründen […] 193 Euro (4) In anderen Angelegenheiten […] 62 Euro (5) Gebührenfrei sind Lebensbestätigungen zum Bezug von Ruhe- oder
  Versorgungsgenüssen, Erziehungsbeiträgen, Pensionen oder Renten sowie Bescheinigungen, die für Zwecke der Verleihung der
  österreichischen Staatsbürgerschaft ausgestellt werden.“
* **Tarifpost 6:** „(1) Ausstellung eines Reisepasses, Fremdenpasses, Konventionsreisepasses mit Datenträger oder Reisepasses ohne
  Datenträger gemäß § 4a Passgesetz 1992 (Notpass) 112 Euro (2) Ausstellung eines Reisepasses gemäß § 8 Abs. 5 Passgesetz oder eines
  Reisepasses gemäß § 4a Passgesetz 1992 (Notpass) für Kinder unter 12 Jahren 44 Euro (3) Auf Antrag erfolgte Änderungen in einem
  Reisepass, Fremdenpass, Konventionsreisepass ohne Rücksicht auf die Anzahl der Änderungen 42 Euro (4) 1. Ausstellung eines
  Rückkehrausweises für Staatsangehörige eines Mitgliedstaates der Europäischen Union 112 Euro 2. Ausstellung eines Rückkehrausweises
  für Kinder unter 12 Jahren, die Staatsangehörige eines Mitgliedstaates der Europäischen Union sind 44 Euro (5) Ausstellung eines
  Personalausweises gemäß § 19 Abs. 2 Passgesetz 1992 91 Euro (6) Personalausweis für eine Person, die bei Antragstellung das 16.
  Lebensjahr noch nicht vollendet hat 39 Euro […] (8) Ausstellung eines Ein-Tages-Expresspasses 326 Euro (9) Ausstellung eines
  Ein-Tages-Expresspasses bis zur Vollendung des zwölften Lebensjahres 245 Euro“
* **Tarifpost 7 Abs 1 bis 4:** „(1) Einbringung eines Antrages auf Erteilung eines Einreisetitels 1. als Aufenthaltsvisum (Visum für den
  längerfristigen Aufenthalt, Visum D) für Personen über sechs Jahren mit Ausnahme von Anträgen gemäß Z 3 195 Euro 2. als
  Aufenthaltsvisum (Visum für den längerfristigen Aufenthalt, Visum D) für Kinder unter sechs Jahren mit Ausnahme von Anträgen gemäß Z 4
  97 Euro 3. für Familienangehörige gemäß § 35 Abs. 5 Asylgesetz 2005 über sechs Jahren eines Fremden, dem der Status des
  Asylberechtigten oder des subsidiär Schutzberechtigten zuerkannt wurde, und die zwecks Stellung eines Antrages auf internationalen
  Schutz gemäß § 34 Abs. 1 iVm § 2 Abs. 1 Z 13 Asylgesetz 2005 einen Einreisetitel beantragen 260 Euro 4. für Kinder unter sechs Jahren
  eines Fremden, dem der Status des Asylberechtigten oder des subsidiär Schutzberechtigten zuerkannt wurde, und die zwecks Stellung
  eines Antrags auf internationalen Schutz gemäß § 34 Abs. 1 in Verbindung mit § 2 Abs. 1 Z 13 Asylgesetz 2005 einen Einreisetitel
  beantragen 130 Euro (2) Gebührenfrei ist der Antrag auf und die Erteilung eines Visum D für: 1. Forscher aus Drittstaaten […] (4)
  Einbringung eines Antrages auf Erteilung einer besonderen Bewilligung zur Wiedereinreise während der Gültigkeitsdauer eines
  Einreiseverbotes oder Aufenthaltsverbots gemäß § 27a Fremdenpolizeigesetz 2005 (Wiedereinreisebewilligung) […] 208 Euro“
* **Tarifpost 9 Abs 1 und Tarifpost 15:** „Ausfertigung eines Leichenpasses […] 124 Euro“; „Zuschlag von 50 % auf die jeweils zur Anwendung
  kommende Tarifpost.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "KGG 1992" --gericht Vwgh`, `--gericht Vfgh` und `--gericht Justiz`: je 0 Treffer. Beim Bundesverwaltungsgericht
liefert `--gericht Bvwg` fünf Entscheidungstexte (unter anderem zu § 12 KGG 1992, zu § 15 Abs 5 und zu § 1); das Bundesverwaltungsgericht
ist kein Höchstgericht, die Entscheidungen sind nicht herangezogen (AGENTS.md 4.12). Zu den Tarifposten gibt es also im RIS keine
Entscheidung eines Höchstgerichts; das Modell setzt nur den Wortlaut um.

## Anwendungsdatum

`entstanden` ist der Tag, an dem der Abgabenanspruch entsteht (§ 3: Beginn der Amtshandlung). Ab dem 1. Jänner 2027 rechnet
`gebuehr` die neue Fassung (§ 17 Abs 21), davor die alte; vor dem 1. Juli 2025 gibt es keine Antwort (`nichtGerechnet`). Eine
Amtshandlung, die die Anlage an diesem Tag nicht als eigene Post nennt (Strafregisterbescheinigungen und Führerschein-Duplikat
bis 2026, die beiden Einreisetitel für Angehörige ab 2027), ergibt `nichtImTarif`; ob eine andere Post greift, ist nicht
gerechnet.

Die Tarifposten in der Fassung des Bundesgesetzes BGBl. I Nr. 20/2025 (unter anderem Tarifposten 1, 2 Abs 1, 5, 6, 7 Abs 1 und 4, 9 Abs 1) und § 2 Abs 1 Z 5 gelten ab 1. Juli 2025 und sind auf alle Vorgänge anzuwenden, für die der Abgabenanspruch ab diesem Zeitpunkt entstanden ist (§ 17 Abs 19 KGG; Abs 20 für Tarifpost 1a ab 1. Jänner 2026). 

## Modellannahmen

* Beträge in Cent (Euro mal 100). Die Anlage nennt ganze Euro; nur der Zuschlag nach Tarifpost 15 (50 Prozent) erzeugt halbe Euro, also
  ganze Cent: keine Rundung nötig (`grundbetrag_durch_100_teilbar`).
* Die Gebühr wird mit Beginn der Amtshandlung geschuldet (§ 3); die Fälligkeit der Tarifposten 1 bis 8 fällt nach § 11 und § 10 Abs 2
  mit der Entstehung zusammen. Das Modell rechnet den Betrag, nicht den Zeitpunkt.
* Die Zahl der Bogen, Beilagen und Ansuchen ist gegeben.

## Lesarten

* **Lesart 1 (Tarifpost 5 Abs 5):** Die Gebührenfreiheit für „Bescheinigungen, die für Zwecke der Verleihung der österreichischen
  Staatsbürgerschaft ausgestellt werden“ gilt nach dem Modell für alle Ausstellungen der Tarifpost 5 (`staatsbuergerschaftszweck`). Der
  Wortlaut nennt „Bescheinigungen“, die Überschrift „Bestätigungen und Bescheinigungen“.
* **Lesart 2 (Befreiung nach § 2 Abs 1 Z 5, zwei Jahre ab der Geburt):** Die Frist von zwei Jahren ist als 24 Monate einschließlich des
  letzten Monats gelesen (`Befreiung.geburt`); der Parameter zählt Monate, nicht Tage. Gegenlesart: „innerhalb von zwei Jahren ab der
  Geburt“ endet mit dem Tag vor dem zweiten Geburtstag, dann wäre eine Amtshandlung im 25. Monat nach der Geburt (und je nach Zählung
  schon am Tag des zweiten Geburtstags) nicht mehr befreit. Der Wortlaut sagt es nicht; offen.
* **Lesart 3 (Tarifpost 15):** Der Zuschlag von 50 Prozent liegt auf dem Betrag der jeweils anwendbaren Tarifpost; wo die Gebühr durch
  Befreiung nach § 2 oder durch den Tarif entfällt, entfällt auch der Zuschlag (`gebuehr`).

## Befunde

* **Die Passgebühr steht zweimal, mit denselben Beträgen:** Tarifpost 6 Abs 1, 2, 3, 5, 6, 8, 9 KGG nennen 112, 44, 42, 91, 39, 326 und
  245 Euro, § 14 Tarifpost 9 GebG für Passgebühren im Inland ebenso (`passgebuehr_wie_gebG`, Modul `AustrianLawLean.GebG.Reisedokumente`).
  Der Expresspass nach § 17 Abs 2 erster Satz Passgesetz (148 Euro) hat in der Konsulartarifpost 6 kein Gegenstück.
* **Staatsbürgerschaft ist gebührenfrei in Teilen:** Zustellung, Protokoll, Abschrift und Bescheinigung für Zwecke der Verleihung kosten
  nichts (Tarifposten 1 Abs 5, 2 Abs 3, 3 Abs 3, 5 Abs 5); Anbringen nach Tarifpost 1 Abs 1 nicht.
* **Befreiungen nach § 2 haben Rückausnahmen:** Die Geburtsbefreiung gilt nicht für den Ein-Tages-Expresspass nach Tarifpost 6
  Abs 9 (`express_kind_nicht_geburtsbefreit`). Bis 31. Dezember 2026 waren Asylverfahren befreit, aber nicht die Visa nach Tarifpost 7
  Abs 1 Z 3 und 4 (Familienangehörige von Schutzberechtigten); ab 1. Jänner 2027 hat die Asylbefreiung keine Ausnahme mehr und die
  Posten sind gestrichen (`kgg_asyl_grenztag`).

## Nicht modelliert

* Die Gebührenfreiheit nach Tarifpost 5 Abs 5 für Lebensbestätigungen zum Bezug von Ruhe- oder Versorgungsgenüssen, Erziehungsbeiträgen,
  Pensionen oder Renten (das Modell kennt nur den Teil für Zwecke der Verleihung der Staatsbürgerschaft, `staatsbuergerschaftszweck`),
  die Gebührenfreiheit nach Tarifpost 2 Abs 2 (Quittungen und Verpflichtungserklärungen zu Unterstützungs- und Heimsendungsdarlehen,
  die das Modell nicht als Amtshandlung kennt) und nach Tarifpost 7 Abs 2 (Visum D für Forscher aus Drittstaaten, Vertreter
  gemeinnütziger Organisationen bis 18 Jahre, begünstigte Drittstaatsangehörige und ab 2027 Familienangehörige österreichischer
  Staatsangehöriger): ob eine dieser Gruppen vorliegt, ist Eingabe (`visumGebuehrenfrei`).
* Die Tarifposten 10 bis 14 (Vernehmung, Verwahrnisse, Amtshandlungen außerhalb des Amtes, Depoterrichtungen, Rechtshilfeersuchen;
  Tarifpost 14 ist ab 2027 aufgehoben), die Weiterleitungsregeln der Tarifpost 5 zum GebG, die
  Tarifpost 1a (Aufenthaltstitel), Tarifpost 7 Abs 3 (Abstandnahme im Einzelfall) und die Auslagenersätze (§ 1 Abs 2 bis 5, Tarifpost 4
  Abs 4, Tarifpost 6 Abs 7).
* Die Überschreitung des Bogens nach § 7 Abs 1, die Rechtsgemeinschaft nach § 7 Abs 2, die Abstandnahme nach § 9, die Umrechnung in
  Landeswährung nach § 12, die Dienstleistungsgebühr externer Dienstleister nach § 15a.
* Die Verfahrenshilfe-Voraussetzungen (§ 2 Abs 2) und die Prüfung der Befreiungsgründe; das Modell nimmt sie als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: KGG 1992 und Konsulargebührentarif (Tarifposten 1 bis 7 und 9, Befreiungen nach § 2, Zuschlag von 50 Prozent außerhalb der Dienstzeit, Fassungen vor und ab 2027), keine Rechtsprechung | `gebuehr_beispiele`, `gebuehr_grenzfaelle`, `zuschlag_exakt`, `kgg_asyl_grenztag`, `express_kind_nicht_geburtsbefreit`, `passgebuehr_wie_gebG`, `grundbetrag_durch_100_teilbar`

namespace AustrianLawLean.KGG.Konsulargebuehren

open AustrianLawLean.GebG.Reisedokumente
open AustrianLawLean.Grundlagen (Datum)

/-- § 17 Abs 21 KGG: Ab diesem Tag des Abgabenanspruchs gelten § 2 Abs 1 Z 4, Tarifpost 5 und 7 in der neuen Fassung. -/
def neuAb : Datum := ⟨2027, 1, 1⟩

/-- Ab diesem Tag rechnet das Modul (§ 17 Abs 19 KGG: Tarif in der Fassung BGBl. I Nr. 20/2025). -/
def modellAb : Datum := ⟨2025, 7, 1⟩

/-- Die Amtshandlungen der modellierten Tarifposten 1 bis 7 und 9. -/
inductive Amtshandlung where
  /-- Tarifpost 1 Abs 1 und 3: Anbringen mit `ansuchen` Ansuchen und `beilagen` Beilagen. -/
  | anbringen (ansuchen beilagen : Nat)
  /-- Tarifpost 1 Abs 2 und 3: Zustellung oder Weiterleitung einer Schrift an eine Privatperson mit `beilagen` Beilagen. -/
  | zustellung (beilagen : Nat)
  /-- Tarifpost 1 Abs 6: Einbringung einer Beschwerde an ein Verwaltungsgericht. -/
  | beschwerdeVerwaltungsgericht
  /-- Tarifpost 2 Abs 1: Protokoll mit `bogen` Bogen. -/
  | protokoll (bogen : Nat)
  /-- Tarifpost 3 Abs 1: Abschrift, je Bogen. -/
  | abschrift (bogen : Nat)
  /-- Tarifpost 3 Abs 2: Vervielfältigung, je Bogen. -/
  | vervielfaeltigung (bogen : Nat)
  /-- Tarifpost 4 Abs 1: Beglaubigung oder Überbeglaubigung. -/
  | beglaubigung
  /-- Tarifpost 4 Abs 2: Vidimierung, je Bogen. -/
  | vidimierung (bogen : Nat)
  /-- Tarifpost 4 Abs 3: Bestätigung zum Übersetzer. -/
  | uebersetzerBestaetigung
  /-- Tarifpost 4 Abs 5: Apostille. -/
  | apostille
  /-- Tarifpost 5 Abs 1 Z 1: Staatsbürgerschaftsnachweis. -/
  | staatsbuergerschaftsnachweis
  /-- Tarifpost 5 Abs 1 Z 2: sonstige Bestätigung in Staatsbürgerschaftsangelegenheiten. -/
  | bestaetigungStaatsbuergerschaft
  /-- Tarifpost 5 Abs 2: Personenstandsurkunde oder Registerauszug. -/
  | personenstandsurkunde
  /-- Tarifpost 5 Abs 3: Ehefähigkeitszeugnis. -/
  | ehefaehigkeitszeugnis
  /-- Tarifpost 5 (ab 2027 letzte Ziffer; davor Abs 4): Bestätigung in anderen Angelegenheiten. -/
  | sonstigeBestaetigung
  /-- Tarifpost 5 ab 2027: Strafregisterbescheinigung nach § 10 Abs 1 StRegG. -/
  | strafregisterbescheinigung
  /-- Tarifpost 5 ab 2027: Strafregisterbescheinigung nach § 10 Abs 1a, 1c oder 1e StRegG (Kinder- und Jugendfürsorge, Pflege und
      Betreuung, Terrorismus und Völkermord). -/
  | strafregisterbescheinigungBesondere
  /-- Tarifpost 5 ab 2027: Antrag auf ein Führerschein-Duplikat (§ 15 FSG). -/
  | fuehrerscheinDuplikat
  /-- Tarifpost 6 Abs 1: Reisepass, Fremdenpass, Konventionsreisepass, Notpass. -/
  | reisepass
  /-- Tarifpost 6 Abs 2: Reisepass für Kinder unter 12 Jahren. -/
  | reisepassKind
  /-- Tarifpost 6 Abs 3: Änderungen in einem Reisepass. -/
  | aenderungReisepass
  /-- Tarifpost 6 Abs 4 Z 1: Rückkehrausweis. -/
  | rueckkehrausweis
  /-- Tarifpost 6 Abs 4 Z 2: Rückkehrausweis für Kinder unter 12 Jahren. -/
  | rueckkehrausweisKind
  /-- Tarifpost 6 Abs 5: Personalausweis. -/
  | personalausweis
  /-- Tarifpost 6 Abs 6: Personalausweis für Personen unter 16 Jahren bei der Antragstellung. -/
  | personalausweisUnter16
  /-- Tarifpost 6 Abs 8: Ein-Tages-Expresspass. -/
  | einTagesExpresspass
  /-- Tarifpost 6 Abs 9: Ein-Tages-Expresspass bis zur Vollendung des zwölften Lebensjahres. -/
  | einTagesExpresspassKind
  /-- Tarifpost 7 Abs 1 Z 1: Visum D für Personen über sechs Jahren (ab 2027: ab sechs Jahren). -/
  | visumD
  /-- Tarifpost 7 Abs 1 Z 2: Visum D für Kinder unter sechs Jahren. -/
  | visumDKind
  /-- Tarifpost 7 Abs 1 Z 3 bis 2026: Einreisetitel für Familienangehörige von Schutzberechtigten über sechs Jahren. -/
  | einreisetitelFamilie
  /-- Tarifpost 7 Abs 1 Z 4 bis 2026: Einreisetitel für Kinder unter sechs Jahren von Schutzberechtigten. -/
  | einreisetitelFamilieKind
  /-- Tarifpost 7 Abs 4: Wiedereinreisebewilligung. -/
  | wiedereinreisebewilligung
  /-- Tarifpost 9 Abs 1: Leichenpass. -/
  | leichenpass
  deriving DecidableEq, Repr

/-- Der Betrag der Tarifpost in Cent, ohne Befreiung und ohne Zuschlag. -/
def grundbetrag : Amtshandlung → Nat
  | .anbringen a b => 3600 * a + 900 * b
  | .zustellung b => 2700 + 900 * b
  | .beschwerdeVerwaltungsgericht => 26000
  | .protokoll n => if n = 0 then 0 else 6200 + 3600 * (n - 1)
  | .abschrift n => 3600 * n
  | .vervielfaeltigung n => 1200 * n
  | .beglaubigung => 8000
  | .vidimierung n => 4000 * n
  | .uebersetzerBestaetigung => 8000
  | .apostille => 4000
  | .staatsbuergerschaftsnachweis => 7100
  | .bestaetigungStaatsbuergerschaft => 6200
  | .personenstandsurkunde => 6200
  | .ehefaehigkeitszeugnis => 19300
  | .sonstigeBestaetigung => 6200
  | .strafregisterbescheinigung => 2600
  | .strafregisterbescheinigungBesondere => 2900
  | .fuehrerscheinDuplikat => 7300
  | .reisepass => 11200
  | .reisepassKind => 4400
  | .aenderungReisepass => 4200
  | .rueckkehrausweis => 11200
  | .rueckkehrausweisKind => 4400
  | .personalausweis => 9100
  | .personalausweisUnter16 => 3900
  | .einTagesExpresspass => 32600
  | .einTagesExpresspassKind => 24500
  | .visumD => 19500
  | .visumDKind => 9700
  | .einreisetitelFamilie => 26000
  | .einreisetitelFamilieKind => 13000
  | .wiedereinreisebewilligung => 20800
  | .leichenpass => 12400

/-- Die Befreiungen nach § 2 KGG. -/
inductive Befreiung where
  /-- Abs 1 Z 1: Erhebung liefe dem österreichischen öffentlichen Interesse erheblich zuwider. -/
  | oeffentlichesInteresse
  /-- Abs 1 Z 2: Schutz österreichischer Staatsbürger bei völkerrechtswidrigem Verhalten oder bei Ausnahme- oder Notzustand. -/
  | schutzStaatsbuerger
  /-- Abs 1 Z 3: im Krieg 1939 bis 1945 Vermisste und Opfer der Verfolgung bis 1945. -/
  | kriegsopfer
  /-- Abs 1 Z 4: Amtshandlungen nach dem Asylgesetz 2005. -/
  | asyl
  /-- Abs 1 Z 5: unmittelbar durch die Geburt veranlasst, vorgenommen `monateSeitGeburt` Monate nach der Geburt (Lesart 2). -/
  | geburt (monateSeitGeburt : Nat)
  /-- Abs 1 Z 6: Erwerb der Staatsbürgerschaft durch Anzeige. -/
  | erwerbDurchAnzeige
  /-- Abs 1 Z 7: Wahlen, Volksabstimmungen, Volksbefragungen. -/
  | wahlen
  /-- Abs 1 Z 8: für die in § 2 Z 1 und 2 GebG genannten Gebietskörperschaften. -/
  | gebietskoerperschaft
  /-- Abs 2: bewilligte Verfahrenshilfe für eine bestimmte Rechtssache. -/
  | verfahrenshilfe
  /-- Tarifpost 5 ab 2027: Gebührenbefreiung nach § 14 Tarifpost 26 Abs 7 oder 10 GebG, sinngemäß (nur Strafregisterbescheinigungen). -/
  | strafregisterGebG
  deriving DecidableEq, Repr

/-- Ob die Befreiung für die Amtshandlung wirkt, wenn der Anspruch am Tag `entstanden` entsteht: Asyl bis 2026 nicht für die Visa der
Tarifpost 7 Abs 1 Z 3 und 4; Geburt nur innerhalb von 24 Monaten und nicht für den Ein-Tages-Expresspass der Tarifpost 6 Abs 9;
die GebG-Befreiung nur für Strafregisterbescheinigungen ab 2027. -/
def Befreiung.wirkt : Befreiung → Amtshandlung → Datum → Bool
  | .asyl, .einreisetitelFamilie, d => Datum.le neuAb d
  | .asyl, .einreisetitelFamilieKind, d => Datum.le neuAb d
  | .geburt _, .einTagesExpresspassKind, _ => false
  | .geburt m, _, _ => decide (m ≤ 24)
  | .strafregisterGebG, .strafregisterbescheinigung, d => Datum.le neuAb d
  | .strafregisterGebG, .strafregisterbescheinigungBesondere, d => Datum.le neuAb d
  | .strafregisterGebG, _, _ => false
  | _, _, _ => true

/-- Nennt die Anlage am Tag `d` eine eigene Post für die Amtshandlung? Strafregisterbescheinigungen und Führerschein-Duplikat erst ab
2027, die Einreisetitel für Angehörige nur bis 2026. -/
def imTarif (a : Amtshandlung) (d : Datum) : Bool :=
  match a with
  | .strafregisterbescheinigung | .strafregisterbescheinigungBesondere | .fuehrerscheinDuplikat => Datum.le neuAb d
  | .einreisetitelFamilie | .einreisetitelFamilieKind => Datum.lt d neuAb
  | _ => true

/-- Der Sachverhalt. -/
structure Fall where
  /-- Die Amtshandlung nach dem Tarif. -/
  amtshandlung : Amtshandlung
  /-- Eine Befreiung nach § 2, falls einschlägig. -/
  befreiung : Option Befreiung
  /-- Die Amtshandlung ist für Zwecke der Verleihung der österreichischen Staatsbürgerschaft (Tarifposten 1 Abs 5, 2 Abs 3, 3 Abs 3
  und 5 Abs 5; Lesart 1). -/
  staatsbuergerschaftszweck : Bool
  /-- Tarifpost 7 Abs 2: Der Antrag auf Visum D fällt unter eine der gebührenfreien Gruppen. -/
  visumGebuehrenfrei : Bool
  /-- Tarifpost 15: Die Amtshandlung ist außerhalb der regulären Dienstzeiten erforderlich. -/
  ausserhalbDienstzeit : Bool
  /-- § 3: Tag, an dem die Amtshandlung beginnt und der Abgabenanspruch entsteht. -/
  entstanden : Datum
  deriving DecidableEq, Repr

/-- Nach dem Tarif gebührenfrei (Staatsbürgerschaftszweck, Visum-Gruppen). -/
def tarifFrei (f : Fall) : Bool :=
  (f.staatsbuergerschaftszweck &&
    (match f.amtshandlung with
     | .zustellung _ | .protokoll _ | .abschrift _ | .vervielfaeltigung _ => true
     | .staatsbuergerschaftsnachweis | .bestaetigungStaatsbuergerschaft | .personenstandsurkunde
     | .ehefaehigkeitszeugnis | .sonstigeBestaetigung | .strafregisterbescheinigung
     | .strafregisterbescheinigungBesondere => true
     | _ => false)) ||
  (f.visumGebuehrenfrei && (f.amtshandlung == .visumD || f.amtshandlung == .visumDKind))

/-- Der Ausgang. -/
inductive Ergebnis where
  /-- Nach § 2 befreit. -/
  | befreit (b : Befreiung)
  /-- Nach dem Tarif gebührenfrei. -/
  | gebuehrenfrei
  /-- Gebühr in Cent (mit Zuschlag nach Tarifpost 15, falls einschlägig). -/
  | gebuehr (cent : Nat)
  /-- Die Anlage nennt an diesem Tag keine eigene Post dafür; ob eine andere greift, ist nicht gerechnet. -/
  | nichtImTarif
  /-- Der Anspruch ist vor dem 1. Juli 2025 entstanden: nicht gerechnet. -/
  | nichtGerechnet
  deriving DecidableEq, Repr

/-- Der Zuschlag von 50 Prozent nach Tarifpost 15: auf den Betrag der Tarifpost, in Cent. -/
def mitZuschlag (cent : Nat) (ausserhalb : Bool) : Nat :=
  if ausserhalb then cent + cent / 2 else cent

/-- Die Konsulargebühr: vor dem 1. Juli 2025 nicht gerechnet; sonst zuerst die Befreiung nach § 2 (soweit sie für die Amtshandlung
wirkt), dann die Frage, ob die Anlage die Post nennt, dann die Freiheit nach dem Tarif, sonst der Betrag der Tarifpost, bei
Amtshandlungen außerhalb der Dienstzeit mit Zuschlag. -/
def gebuehr (f : Fall) : Ergebnis :=
  if Datum.lt f.entstanden modellAb then .nichtGerechnet
  else
    match f.befreiung.bind (fun b => if b.wirkt f.amtshandlung f.entstanden then some b else none) with
    | some b => .befreit b
    | none =>
      if !imTarif f.amtshandlung f.entstanden then .nichtImTarif
      else if tarifFrei f then .gebuehrenfrei
      else .gebuehr (mitZuschlag (grundbetrag f.amtshandlung) f.ausserhalbDienstzeit)

/-! ## Beispiele (jeder Ausgang kommt vor) -/

/-- Ein Fall ohne Befreiung, ohne besondere Umstände, Anspruch am Tag `d`. -/
def regulaer (a : Amtshandlung) (d : Datum) : Fall := ⟨a, none, false, false, false, d⟩

/-- Beispiel (Beträge): Ein Reisepass kostet 112 Euro, ein Anbringen mit zwei Ansuchen und einer Beilage 81 Euro (2 mal 36 und 9),
ein Protokoll mit drei Bogen 134 Euro (62 und 2 mal 36), eine Beglaubigung 80 Euro. -/
theorem grundbetrag_beispiele :
    grundbetrag .reisepass = 11200 ∧ grundbetrag (.anbringen 2 1) = 8100 ∧ grundbetrag (.protokoll 3) = 13400 ∧
    grundbetrag .beglaubigung = 8000 := by
  decide

/-- Beispiel (alle drei Ausgänge): Ein Reisepass kostet 112 Euro; mit Befreiung nach § 2 Abs 1 Z 7 (Wahlen) nichts; die Zustellung für die
Staatsbürgerschaftsverleihung ist nach dem Tarif frei. -/
theorem gebuehr_beispiele :
    gebuehr (regulaer .reisepass ⟨2027, 1, 1⟩) = .gebuehr 11200 ∧
    gebuehr ⟨.reisepass, some .wahlen, false, false, false, ⟨2027, 1, 1⟩⟩ = .befreit .wahlen ∧
    gebuehr ⟨.zustellung 0, none, true, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehrenfrei := by
  decide +kernel

/-- Beispiel (Grenzfälle): Die Geburtsbefreiung gilt im 24. Monat noch, im 25. nicht mehr, und nie für den Ein-Tages-Expresspass für
Kinder; außerhalb der Dienstzeit kostet ein Leichenpass 186 Euro (124 und 62). -/
theorem gebuehr_grenzfaelle :
    gebuehr ⟨.reisepassKind, some (.geburt 24), false, false, false, ⟨2027, 1, 1⟩⟩ = .befreit (.geburt 24) ∧
    gebuehr ⟨.reisepassKind, some (.geburt 25), false, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehr 4400 ∧
    gebuehr ⟨.einTagesExpresspassKind, some (.geburt 3), false, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehr 24500 ∧
    gebuehr ⟨.leichenpass, none, false, false, true, ⟨2027, 1, 1⟩⟩ = .gebuehr 18600 ∧
    gebuehr ⟨.visumD, none, false, true, false, ⟨2027, 1, 1⟩⟩ = .gebuehrenfrei := by
  decide +kernel

/-- Asyl und die Einreisetitel für Angehörige: bis 31. Dezember 2026 trotz Asylbefreiung 260 bzw. 130 Euro, ab 1. Jänner 2027 befreit;
ohne Befreiung nennt die Anlage ab 2027 keine Post mehr. -/
theorem kgg_asyl_grenztag :
    gebuehr ⟨.einreisetitelFamilie, some .asyl, false, false, false, ⟨2026, 12, 31⟩⟩ = .gebuehr 26000 ∧
    gebuehr ⟨.einreisetitelFamilie, some .asyl, false, false, false, ⟨2027, 1, 1⟩⟩ = .befreit .asyl ∧
    gebuehr ⟨.einreisetitelFamilieKind, some .asyl, false, false, false, ⟨2026, 12, 31⟩⟩ = .gebuehr 13000 ∧
    gebuehr ⟨.einreisetitelFamilieKind, some .asyl, false, false, false, ⟨2027, 1, 1⟩⟩ = .befreit .asyl ∧
    gebuehr (regulaer .einreisetitelFamilie ⟨2026, 12, 31⟩) = .gebuehr 26000 ∧
    gebuehr (regulaer .einreisetitelFamilie ⟨2027, 1, 1⟩) = .nichtImTarif ∧
    gebuehr ⟨.visumD, some .asyl, false, false, false, ⟨2026, 12, 31⟩⟩ = .befreit .asyl := by
  decide +kernel

/-- Strafregisterbescheinigungen und Führerschein-Duplikat stehen ab 2027 im Tarif (26, 29 und 73 Euro), die GebG-Befreiung wirkt nur
bei den Bescheinigungen; vor dem 1. Juli 2025 gibt es keine Antwort. -/
theorem kgg_strafregister_grenztag :
    gebuehr (regulaer .strafregisterbescheinigung ⟨2026, 12, 31⟩) = .nichtImTarif ∧
    gebuehr (regulaer .strafregisterbescheinigung ⟨2027, 1, 1⟩) = .gebuehr 2600 ∧
    gebuehr (regulaer .strafregisterbescheinigungBesondere ⟨2027, 1, 1⟩) = .gebuehr 2900 ∧
    gebuehr (regulaer .fuehrerscheinDuplikat ⟨2027, 1, 1⟩) = .gebuehr 7300 ∧
    gebuehr (regulaer .fuehrerscheinDuplikat ⟨2026, 12, 31⟩) = .nichtImTarif ∧
    gebuehr ⟨.strafregisterbescheinigung, some .strafregisterGebG, false, false, false, ⟨2027, 1, 1⟩⟩ = .befreit .strafregisterGebG ∧
    gebuehr ⟨.strafregisterbescheinigungBesondere, some .strafregisterGebG, false, false, false, ⟨2027, 1, 1⟩⟩ =
      .befreit .strafregisterGebG ∧
    gebuehr ⟨.fuehrerscheinDuplikat, some .strafregisterGebG, false, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehr 7300 ∧
    gebuehr ⟨.strafregisterbescheinigung, none, true, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehrenfrei ∧
    gebuehr ⟨.strafregisterbescheinigungBesondere, none, true, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehrenfrei ∧
    gebuehr (regulaer .reisepass ⟨2025, 6, 30⟩) = .nichtGerechnet ∧
    gebuehr (regulaer .reisepass ⟨2025, 7, 1⟩) = .gebuehr 11200 := by
  decide +kernel

/-- Grenzfälle der Tarife: Beilage bei der Zustellung, Protokoll ohne Bogen und mit einem, Staatsbürgerschaftszweck und Visumfreiheit
nur für die genannten Posten, GebG-Befreiung erst ab 2027. -/
theorem kgg_tarif_grenzfaelle :
    grundbetrag (.zustellung 1) = 3600 ∧ grundbetrag (.protokoll 0) = 0 ∧ grundbetrag (.protokoll 1) = 6200 ∧
    gebuehr ⟨.reisepass, none, true, false, false, ⟨2027, 1, 1⟩⟩ = .gebuehr 11200 ∧
    gebuehr ⟨.reisepass, none, false, true, false, ⟨2027, 1, 1⟩⟩ = .gebuehr 11200 ∧
    gebuehr (regulaer .visumD ⟨2027, 1, 1⟩) = .gebuehr 19500 ∧
    gebuehr ⟨.visumDKind, none, false, true, false, ⟨2027, 1, 1⟩⟩ = .gebuehrenfrei ∧
    gebuehr ⟨.strafregisterbescheinigung, some .strafregisterGebG, false, false, false, ⟨2026, 12, 31⟩⟩ = .nichtImTarif ∧
    gebuehr ⟨.strafregisterbescheinigungBesondere, some .strafregisterGebG, false, false, false, ⟨2026, 12, 31⟩⟩ = .nichtImTarif := by
  decide +kernel

/-! ## Sätze -/

/-- Jeder Tarifbetrag besteht aus ganzen Euro: Der Zuschlag von 50 Prozent ergibt ganze Cent ohne Rundung. -/
theorem grundbetrag_durch_100_teilbar (a : Amtshandlung) : grundbetrag a % 100 = 0 := by
  cases a <;> simp only [grundbetrag] <;> (try split) <;> omega

/-- Der Zuschlag nach Tarifpost 15 erhöht den Betrag nie, ohne ihn zu verdoppeln (höchstens das Eineinhalbfache), und bleibt ganzzahlig. -/
theorem zuschlag_hoechstens_anderthalb (c : Nat) (b : Bool) : mitZuschlag c b ≤ c + c / 2 := by
  unfold mitZuschlag
  split <;> omega

/-- Der Zuschlag ist 50 Prozent von Euro-Beträgen genau: `2 · Zuschlag = 3 · Betrag` für jeden Tarifbetrag. -/
theorem zuschlag_exakt (a : Amtshandlung) :
    2 * mitZuschlag (grundbetrag a) true = 3 * grundbetrag a := by
  have h := grundbetrag_durch_100_teilbar a
  simp only [mitZuschlag, ↓reduceIte]
  omega

/-- Die Geburtsbefreiung gilt nicht für den Ein-Tages-Expresspass der Tarifpost 6 Abs 9, auch innerhalb der zwei Jahre. -/
theorem express_kind_nicht_geburtsbefreit (m : Nat) (d : Datum) :
    Befreiung.wirkt (.geburt m) .einTagesExpresspassKind d = false := by
  rfl

/-- Ein Fall ohne Befreiung und ohne Tarifbefreiung kostet ab dem 1. Juli 2025 den Betrag der Tarifpost (ohne Zuschlag), wenn die
Anlage die Post an diesem Tag nennt. -/
theorem regulaer_kostet_tarif (a : Amtshandlung) (d : Datum) (hd : Datum.lt d modellAb = false) (ht : imTarif a d = true)
    (h : tarifFrei (regulaer a d) = false) : gebuehr (regulaer a d) = .gebuehr (grundbetrag a) := by
  unfold regulaer at h ⊢
  simp [gebuehr, hd, ht, h, mitZuschlag]

/-- Nicht-Leerheit des Hauptsatzes: Es gibt einen gebührenpflichtigen Fall mit 112 Euro. -/
theorem gebuehr_nicht_leer : ∃ f, gebuehr f = .gebuehr 11200 :=
  ⟨regulaer .reisepass ⟨2027, 1, 1⟩, by decide +kernel⟩

/-- Die Passgebühren des Konsulartarifs stimmen mit denen des § 14 Tarifpost 9 GebG überein. -/
theorem passgebuehr_wie_gebG :
    grundbetrag .reisepass = gebuehrCent (.reisepass .normal false) ∧
    grundbetrag .reisepassKind = gebuehrCent (.reisepass .normal true) ∧
    grundbetrag .aenderungReisepass = gebuehrCent .aenderung ∧
    grundbetrag .personalausweis = gebuehrCent (.personalausweis false) ∧
    grundbetrag .personalausweisUnter16 = gebuehrCent (.personalausweis true) ∧
    grundbetrag .einTagesExpresspass = gebuehrCent (.reisepass .einTagesExpress false) ∧
    grundbetrag .einTagesExpresspassKind = gebuehrCent (.reisepass .einTagesExpress true) := by
  decide

end AustrianLawLean.KGG.Konsulargebuehren
