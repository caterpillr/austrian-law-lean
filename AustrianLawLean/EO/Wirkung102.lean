import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.ABGB.SachenBeweglichkeit
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Zwangsverwaltung97
import AustrianLawLean.EO.Bestellung99

/-!
# Superädifikate, Wirkung der Einleitung, Priorität und Wohnräume des Verpflichteten (§§ 102, 103, 104, 105 EO)

Das Modul erfasst die Zwangsverwaltung eines Superädifikats (Glaubhaftmachung, Erhebungen, pfandweise Beschreibung und Anmerkung im Protokoll, Wirkung gegen spätere Erwerber, § 102), die Wirkung der Anmerkung auf die Exekution auf die Erträgnisse und den Beitritt weiterer Gläubiger (§ 103), die Priorität des Befriedigungsrechts (§ 104) und die Überlassung, Entziehung und Räumung der Wohnräume des Verpflichteten (§ 105). Objekt und Einleitung kommen aus `Zwangsverwaltung97` (`Zwangsverwaltung97.Gegenstand97`, `Zwangsverwaltung97.Einleitung97`, `Zwangsverwaltung97.buecherlich97`); die Wirkung gegen Erwerber bei Objekten im öffentlichen Buch rechnet `Zwangsverwaltung97.wirkung98`, die Ränge `GBG.Rangordnung.geht_vor` und `GBG.Rangordnung.gleicherRang`, die Zuordnung eines Bauwerks `ABGB.SachenBeweglichkeit.zuordnung297`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 102 (`NOR40233674`), § 103 (`NOR40234051`), § 104 (`NOR40234052`), § 105 (`NOR40234053`).

Zitate:
* **§ 102 EO:**
  * § 102 Abs 1 Satz 1: „Bei einem Superädifikat, für das bei Gericht keine Urkunde über den Erwerb des Eigentums durch Hinterlegung aufgenommen wurde, hat der Gläubiger das Eigentum oder den Besitz des Verpflichteten zu behaupten und durch Urkunden glaubhaft zu machen.“
  * § 102 Abs 1 Satz 2: „Fehlt die urkundliche Bescheinigung, so haben der Exekutionsbewilligung Erhebungen des Vollstreckungsorgans und eine Einvernahme des Verpflichteten über die Frage des Eigentums oder des Besitzes voranzugehen.“
  * § 102 Abs 1 Satz 3: „Nach Bewilligung der Exekution hat das Exekutionsgericht von Amts wegen unverzüglich die pfandweise Beschreibung des Superädifikats (§§ 91 ff) zu Gunsten der vollstreckbaren Forderung des betreibenden Gläubigers anzuordnen.“
  * § 102 Abs 2: „Die bewilligte Zwangsverwaltung ist im Protokoll über die Vornahme der pfandweisen Beschreibung anzumerken.“
  * § 102 Abs 3: „Sobald die Bewilligung der Zwangsverwaltung angemerkt wurde, kann die bewilligte Zwangsverwaltung gegen jeden späteren Erwerber des Superädifikats durchgeführt werden.“
* **§ 103 EO:**
  * § 103 Abs 1: „Nach Anmerkung der Zwangsverwaltung kann, solange die Zwangsverwaltung nicht rechtskräftig eingestellt ist, auf die Erträgnisse der Liegenschaft, unbeschadet schon früher daran erworbener Rechte, nur im Wege der Zwangsverwaltung Exekution geführt werden.“
  * § 103 Abs 2 Satz 1: „Sobald im Sinne des ersten Absatzes die Zwangsverwaltung einer Liegenschaft eingeleitet wurde, kann, solange sie nicht rechtskräftig eingestellt ist, zu Gunsten weiterer vollstreckbarer Forderungen eine besondere Zwangsverwaltung derselben Liegenschaft nicht mehr eingeleitet werden.“
  * § 103 Abs 2 Satz 2: „Alle Gläubiger, welchen während dieser Zeit die Zwangsverwaltung der Liegenschaft bewilligt wird, treten damit der bereits eingeleiteten Zwangsverwaltung bei; sie müssen diese in der Lage annehmen, in der sie sich zur Zeit ihres Beitrittes befindet.“
  * § 103 Abs 2 Satz 3: „Von da an haben die beitretenden Gläubiger dieselben Rechte, als wenn die Zwangsverwaltung auf ihren Antrag eingeleitet worden wäre.“
* **§ 104 EO:**
  * § 104 Abs 1 Satz 1: „Für die Priorität des Befriedigungsrechts des betreibenden Gläubigers ist der Zeitpunkt maßgebend, in welchem das Ersuchen um den Vollzug der Anmerkung beim Buchgericht eingelangt ist, oder wenn das Buchgericht selbst zur Bewilligung der Zwangsverwaltung berufen war, der Zeitpunkt der Anbringung des Antrags auf Zwangsverwaltung (§ 29 GBG).“
  * § 104 Abs 1 Satz 2: „Der betreibende Gläubiger, zu dessen Gunsten die Anmerkung erfolgt, geht in Bezug auf die Befriedigung seiner vollstreckbaren Forderung samt Nebengebühren aus den Erträgnissen allen Personen vor, die erst nach diesem Zeitpunkte bücherliche Rechte an der Liegenschaft erwerben oder die Zwangsverwaltung erwirken.“
  * § 104 Abs 2: „Bei Superädifikaten bestimmt sich die Priorität nach dem Zeitpunkt der Anmerkung der Bewilligung der Zwangsverwaltung im Protokoll über die pfandweise Beschreibung.“
* **§ 105 EO:**
  * § 105 Abs 1 Satz 1: „Wohnt der Verpflichtete zur Zeit der Bewilligung der Zwangsverwaltung auf dem derselben unterworfenen Grundstück oder in dem zu verwaltenden Haus, so ist ihm während der Dauer der Zwangsverwaltung eine getrennte Wohneinheit zu überlassen, die die unentbehrlichen Wohnräume für ihn und für die im gemeinsamen Haushalt lebenden Personen aufweist.“
  * § 105 Abs 1 Satz 2: „Über den Umfang dieser Räume entscheidet das Exekutionsgericht.“
  * § 105 Abs 1 Satz 3: „Wenn der Verpflichtete die Verwaltung der Liegenschaft gefährdet, können ihm die überlassenen Wohnungsräume vom Exekutionsgericht auf Antrag entzogen werden.“
  * § 105 Abs 2: „Zur Räumung der Wohnung können Personen nicht angehalten werden, solange sie dieselbe ohne Gefährdung ihrer Gesundheit nicht verlassen können.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 102 (0 Treffer), § 103 (7 Treffer, alle gelesen), § 104 (1 Treffer, gelesen), § 105 (14 Treffer, nur die ersten zehn gelesen, die übrigen vier nicht). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 103, OGH **RS0114866** (`ECLI:AT:OGH0002:2001:RS0114866`, 1Ob23/01s; 1Ob182/01y; 3Ob180/01v; 3Ob14/08t; 1Ob21/08g; 2008-05-08): »Der Verpflichtete wird weder durch die Bewilligung der Zwangsverwaltung noch durch die Einführung des Zwangsverwalters geschäftsunfähig oder prozessunfähig. Von anhängigen Zivilverfahren ist der Zwangsverwalter zu verständigen. Es steht ihm frei, in diese an Stelle des Verpflichteten einzutreten.« Einordnung: Prozessfähigkeit des Verpflichteten und Eintritt des Verwalters in Zivilverfahren; nicht modelliert.
* § 103, OGH **RS0123188** (`ECLI:AT:OGH0002:2008:RS0123188`, 3Ob240/07a; 2008-02-27): »Für die Zwangsverwaltung einer Liegenschaft gilt der Grundsatz der Einheit des Verwertungsverfahrens. Ab der Anmerkung der Zwangsverwaltung im Grundbuch sind die Erträgnisse der verwalteten Liegenschaft einer abgesonderten Exekutionsführung entzogen.« Einordnung: Deckt sich mit Abs 1 (Einheit des Verwertungsverfahrens); gerechnet in `ertraegnisse103` (`ertraegnisse103_entzogen`).
* § 103, OGH **RS0121903** (`ECLI:AT:OGH0002:2007:RS0121903`, 5Ob9/07w; 2007-03-20): »§ 103 Abs 2 EO bezieht sich nur auf die Einheitlichkeit des Verwertungsverfahrens. Keinesfalls kann darin die Normierung einer Änderung der bücherlichen Rangordnung des zeitlich und daher in der bücherlichen Rangordnung nachfolgenden betreibenden Gläubigers erblickt werden. Der Beitritt weiterer Gläubiger zu einer Zwangsverwaltung schafft eigene Befriedigungsrechte im Rang der jeweiligen bücherlichen Anmerkungen.« Einordnung: Deckt sich mit Abs 2 und § 104 Abs 1 Satz 2: Der Beitritt ändert den Rang nicht; gerechnet in `vorrang104` (`vorrang104_rang`).
* § 103, OGH **RS0002520** (`ECLI:AT:OGH0002:1987:RS0002520`, 3Ob85/87; 1987-09-02): »Die Vorschriften über den Beitritt sind zwingendes Recht und von Amts wegen zu beachten. Der Beitritt wird nicht "bewilligt".« Einordnung: Deckt sich mit Abs 2 Satz 2 (‚treten damit … bei‘); `weitererGlaeubiger103` rechnet den Beitritt als Folge der Bewilligung, nicht als eigene Bewilligung.
* § 103, OGH **RS0002193** (`ECLI:AT:OGH0002:1950:RS0002193`, 1Ob321/50; 3Ob405/50; 1950-08-30): »Über das Rekursrecht einer betreibenden Partei, die einem anhängigen Exekutionsverfahren beigetreten ist.« Einordnung: Rekursrecht des beigetretenen Gläubigers; nicht modelliert.
* § 103, OGH **RS0002522** (`ECLI:AT:OGH0002:1934:RS0002522`, 1Ob619/34; 1934-08-07): »Die Exekution durch Pfändung der dem Verpflichteten zustehenden Mietzinsforderungen verliert ihre Wirksamkeit mit der Bewilligung der Zwangsverwaltung der betreffenden Liegenschaft und von deren Übergabe an den Zwangsverwalter an (§ 42 MG, § 103 EO) und ist einzustellen.« Einordnung: Rechtssatz zu früherer Rechtslage (§ 42 MG, 1934); nicht modelliert. Nach geltendem Abs 1 knüpft der Ausschluss an die Anmerkung, nicht an die Übergabe (`ertraegnisse103`).
* § 103, OGH **RS0002523** (`ECLI:AT:OGH0002:1934:RS0002523`, 2Ob581/34; 1934-07-03): »Wenn der Verpflichtete eine der Zwangsverwaltung unterliegende Forderung einhebt, so ist über den Bereicherungsanspruch des Zwangsverwalters gegen ihn im Rechtswege zu entscheiden.« Einordnung: Bereicherungsanspruch des Verwalters im Rechtsweg; nicht modelliert.
* § 104, OGH **RS0121903** (`ECLI:AT:OGH0002:2007:RS0121903`, 5Ob9/07w; 2007-03-20): »§ 103 Abs 2 EO bezieht sich nur auf die Einheitlichkeit des Verwertungsverfahrens. Keinesfalls kann darin die Normierung einer Änderung der bücherlichen Rangordnung des zeitlich und daher in der bücherlichen Rangordnung nachfolgenden betreibenden Gläubigers erblickt werden. Der Beitritt weiterer Gläubiger zu einer Zwangsverwaltung schafft eigene Befriedigungsrechte im Rang der jeweiligen bücherlichen Anmerkungen.« Einordnung: Deckt sich mit Abs 1 Satz 2 (eigener Rang je Beitritt); gerechnet in `vorrang104` (`vorrang104_rang`, `vorrang104_nicht_wechselseitig`).
* § 105, OGH **RS0002541** (`ECLI:AT:OGH0002:1971:RS0002541`, 5Ob192/71; 3Ob685/82; 9Ob148/03k; 8Ob104/23m; 2023-11-17): »Anwendung des § 5 Abs 3 KO auch auf Eigentumswohnungen. Die Tatsache der teilweisen Weiterbenützung einer Eigentumswohnung durch den Gemeinschuldner vermag die Verwertung (den Verkauf) der Eigentumswohnung weder zu vereiteln noch zu gefährden.« Einordnung: Betrifft § 5 Abs 3 KO; nicht modelliert.
* § 105, OGH **RS0002528** (`ECLI:AT:OGH0002:1989:RS0002528`, 5Ob645/89; 9Ob148/03k; 8Ob2/21h; 2021-03-25): »Die auch im Konkursverfahren anzuwendende Bestimmung des § 105 EO ist eine Schutzbestimmung eigener Art, über die in sinngemäßer Anwendung dieser Bestimmung analog der Zuständigkeit des Exekutionsgerichtes das Konkursgericht zu entscheiden hat.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `entscheidung105`.
* § 105, OGH **RS0112850** (`ECLI:AT:OGH0002:1999:RS0112850`, 8Ob163/99z; 2Ob88/09v; 2009-09-03): »§ 105 EO und § 5 Abs 3 KO zeichnen sich dadurch aus, dass nicht bestimmte Wohnräume ex lege der Exekution entzogen werden, sondern aus dem an sich tauglichen Exekutionsobjekt unentbehrliche Wohnräume dem Verpflichteten durch Gerichtsbeschluss überlassen werden können.« Einordnung: Deckt sich mit Abs 1 Satz 1 und 2 (Überlassung durch Beschluss); `ueberlassungNach105` rechnet die Pflicht, den Umfang entscheidet das Gericht (Wertung der Unentbehrlichkeit).
* § 105, OGH **RS0002524** (`ECLI:AT:OGH0002:1987:RS0002524`, 3Ob87/87; 9Ob148/03k; 3Ob88/04v; 2004-07-21): »Dem Verpflichteten sind während der Dauer der Zwangsverwaltung die für ihn und für seine im gemeinsamen Haushalt mit ihm lebenden Familienmitglieder unentbehrlichen Wohnräume nur dann zu überlassen, wenn er zur Zeit der Bewilligung der Zwangsverwaltung in dem zu verwaltenden Haus wohnt. Trifft diese Voraussetzung nicht zu, kann die Frau des Verpflichteten ein Recht auf Benützung des Hauses, an welchem dem Verpflichteten das Fruchtgenußrecht zusteht, auf Grund familienrechtlicher Beziehungen zu dem Verpflichteten nicht geltend machen.« Einordnung: Über den Wortlaut hinaus (siehe Spannungen); gerechnet in `ueberlassungNach105`. Der zweite Satz (Benützungsrecht der Ehefrau) ist nicht modelliert.
* § 105, OGH **RS0002526** (`ECLI:AT:OGH0002:1973:RS0002526`, 3Ob205/73; 3Ob87/87; 4Ob214/98v; 1Ob23/01s; 3Ob268/03y; 9Ob148/03k; 2004-05-26): »Dem Verpflichteten muß auch bei der Zwangsverwaltung eines Fruchtgenußrechtes gemäß § 334 Abs 2 EO die Bestimmung des § 105 EO hinsichtlich der betroffenen Wohnräume zugute kommen. Dies ist auch von Amts wegen wahrzunehmen.« Einordnung: Zwangsverwaltung eines Fruchtgenussrechts nach § 334 Abs 2; nicht modelliert.
* § 105, OGH **RS0002530** (`ECLI:AT:OGH0002:1987:RS0002530`, 3Ob87/87; 8Ob101/01p; 9Ob148/03k; 2004-05-26): »Die Räumung einer zwangsverwalteten Liegenschaft von der Ehefrau des (nicht im gemeinsamen Haushalt mit ihr lebenden) Verpflichteten ist auf Antrag des Zwangsverwalters nach § 105 EO im Sinne des § 349 EO zu vollziehen. Der Zwangsverwalter ist nicht genötigt, Klage zu erheben, sondern kann unmittelbar durch Räumungsauftrag vorgehen.« Einordnung: Räumungsvollzug nach § 349 auf Antrag des Verwalters; nicht modelliert (`raeumung105` rechnet nur den Ausschluss nach Abs 2).
* § 105, OGH **RS0002544** (`ECLI:AT:OGH0002:1973:RS0002544`, 3Ob205/73; 1Ob23/01s; 2001-03-27): »Die Zwangsverwaltung der Mietrechte des Verpflichteten an Räumen, die ihm zum Betriebe eines Unternehmens dienen, schließt nicht aus, daß ihm diese Räume zu diesem Zwecke erhalten bleiben. Der Verpflichtete kann diese Räume von Zwangsverwalter in Bestand nehmen. Der Abschluß eines solchen Bestandvertrages zwischen dem Zwangsverwalter und dem Verpflichteten ist nur mit Zustimmung des Exekutionsgerichtes zulässig. Dies gilt auch für die bloße Überlassung von Räumen an den Verpflichteten gegen ein Benützungsentgelt (Heller-Berger-Stix 1004 f; vgl auch JBl 1934,214).« Einordnung: Geschäftsräume und Bestandvertrag mit dem Verwalter; nicht modelliert.
* § 105, OGH **RS0002532** (`ECLI:AT:OGH0002:1952:RS0002532`, 2Ob409/52; 4Ob214/98v; 1998-09-28): »Die Räumung einer zwangsverwalteten Liegenschaft von der Lebensgefährtin des Verpflichteten kann durch den Zwangsverwalter nur dadruch bewirkt werden, daß er einen Räumungsauftrag nch § 105 Abs 1 EO gegen den Verpflichteten erwirkt. Die Räumungsklage gegen die Lebensgefährtin allein könnte nur vom Verpflichteten erhoben werden.« Einordnung: Räumung gegen die Lebensgefährtin über einen Räumungsauftrag gegen den Verpflichteten; nicht modelliert.
* § 105, OGH **RS0002539** (`ECLI:AT:OGH0002:1955:RS0002539`, 7Ob88/55; 3Ob84/84; 3Ob99/86; 1986-10-22): »Der Rekurs gegen Entscheidung über den Umfang der dem Verpflichteten zu überlassenden Wohnräume bei Exekution auf Bestandrecht ist unzulässig (ebenso bereits SZ 15/77).« Einordnung: Rekurs gegen die Entscheidung über den Umfang (Exekution auf Bestandrecht); nicht modelliert.
* § 105, OGH **RS0002536** (`ECLI:AT:OGH0002:1973:RS0002536`, 3Ob205/73; 1973-12-18): »Aus der Exekutionsbeschränkung des § 42 Abs 4 MG hinsichtlich, der Mietrechte über Wohnungen ist der Umkehrschluß gerechtfertigt, daß diese Exekutionsbeschränkungen bzw -befreiungen nach dem klar erkennbaren Willen des Gesetzgebers nicht auch für Geschäftsräume zu gelten haben (vgl Heller-Berger-Stix 983; SZ 35/101).« Einordnung: Geschäftsräume nach früherem Recht (§ 42 Abs 4 MG); nicht modelliert.

## Spannungen

### Die Wohnräume sind nur dem Verpflichteten zu überlassen, der zur Zeit der Bewilligung dort wohnt
**Art:** Ergänzung

**Wortlaut:** § 105 Abs 1 Satz 1 EO: „Wohnt der Verpflichtete zur Zeit der Bewilligung der Zwangsverwaltung auf dem derselben unterworfenen Grundstück oder in dem zu verwaltenden Haus, so ist ihm während der Dauer der Zwangsverwaltung eine getrennte Wohneinheit zu überlassen, die die unentbehrlichen Wohnräume für ihn und für die im gemeinsamen Haushalt lebenden Personen aufweist.“ (`NOR40234053`)

**Rechtsprechung:** OGH RS0002524, 3Ob88/04v, 2004-07-21: »Dem Verpflichteten sind während der Dauer der Zwangsverwaltung die für ihn und für seine im gemeinsamen Haushalt mit ihm lebenden Familienmitglieder unentbehrlichen Wohnräume nur dann zu überlassen, wenn er zur Zeit der Bewilligung der Zwangsverwaltung in dem zu verwaltenden Haus wohnt.«

**Modell:** Der Wortlaut ordnet die Überlassung an, wenn der Verpflichtete dort wohnt, und schweigt sonst (kein ‚nur‘). Der Rechtssatz schließt sie sonst aus, auch für die Personen seines Haushalts. `ueberlassungNach105` rechnet beide Sichten, `ueberlassung105` verbindet sie; `ueberlassung105_spannung` zeigt den Unterschied (wohnt nicht dort: `offen`).

### Das Konkursgericht entscheidet über die Wohnräume im Konkurs
**Art:** Analogie

**Wortlaut:** § 105 Abs 1 Satz 2 EO: „Über den Umfang dieser Räume entscheidet das Exekutionsgericht.“ (`NOR40234053`)

**Rechtsprechung:** OGH RS0002528, 8Ob2/21h, 2021-03-25: »Die auch im Konkursverfahren anzuwendende Bestimmung des § 105 EO ist eine Schutzbestimmung eigener Art, über die in sinngemäßer Anwendung dieser Bestimmung analog der Zuständigkeit des Exekutionsgerichtes das Konkursgericht zu entscheiden hat.«

**Modell:** `entscheidung105` rechnet je Sicht: im Konkurs nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung entscheidet das Konkursgericht (`entscheidung105_lesarten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beschreibung bei hinterlegter Urkunde (§ 102 Abs 1 Satz 3):** Satz 3 sagt nicht, ob die pfandweise Beschreibung nur für das Superädifikat des Satzes 1 (ohne hinterlegte Urkunde) oder für jedes Superädifikat anzuordnen ist; Abs 2, Abs 3 und § 104 Abs 2 setzen die Anmerkung im Protokoll für jedes Superädifikat voraus. Lesart als Eingabe (`Lesart102`, `beschreibung102_lesarten`).
* **‚nur im Wege der Zwangsverwaltung‘ (§ 103 Abs 1):** Das ‚nur‘ trägt den Ausschluss der anderen Wege (`ertraegnisse103`). Ob eine Exekution im selben Zeitpunkt wie die Anmerkung früher ist, sagt der Text nicht (`offen`).
* **‚Liegenschaft‘ und § 131 (§ 98 Abs 2 über `gegenErwerber102`, § 104 Abs 1):** Ob die Bestimmungen mit dem Wort ‚Liegenschaft‘ beim Anteil und beim Baurecht anderes bestimmen, sagt der Text nicht; die Frage ist Eingabe (Wertung) und rechnet über `Zwangsverwaltung97.liegenschaft131` wie `Einstellung128.verweis131`. Das Superädifikat regeln § 102 Abs 3 und § 104 Abs 2 selbst.
* **Gleicher Zeitpunkt (§ 104 Abs 1 Satz 2):** ‚erst nach diesem Zeitpunkte‘ erfasst den gleichen Zeitpunkt nicht; dazu § 29 Abs 2 GBG (`vorrang104`: ‚nicht geregelt‘).
* **‚zur Zeit der Bewilligung‘ (§ 105 Abs 1 Satz 1):** Gerechnet wird nach Tagen; Einzug oder Auszug am Tag der Bewilligung bleibt `offen` (`wohnt105`).
* **Räumung (§ 105 Abs 2):** Abs 2 schließt die Räumung aus, solange die Gesundheit gefährdet ist; die Befugnis zur Räumung selbst (Entziehung nach Abs 1 Satz 3) ist Eingabe (`raeumung105`).

## Befunde

Das Modul `Wirkung102` bildet §§ 102 bis 105 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Superädifikat und § 297 ABGB (`gegenstand297_superaedifikat`, `gegenstand297_teil`, `anmerkungZeitpunkt102_superaedifikat`):** Für alle Lesarten und Bauwerke, die § 297 ABGB nicht dem Grundstück zuordnet, gilt § 102 (pfandweise Beschreibung, Anmerkung im Protokoll) und nicht § 98 (bücherliche Anmerkung); für die übrigen umgekehrt.
* **§ 102 und § 98 (`anmerkung102_ergaenzt_98`):** Für alle Objekte ordnet nach der Bewilligung genau eine der beiden Bestimmungen die Anmerkung an.
* **Erwerber (`gegenErwerber102_wie_98`, `gegenErwerber102_beispiele`):** Für alle Einleitungen einer Liegenschaft oder eines Superädifikats wirkt die Zwangsverwaltung gegen jeden späteren Erwerber, gleich ob im Grundbuch oder im Protokoll angemerkt. Beim Baurecht und beim Liegenschaftsanteil rechnet die Wirkung nach § 98 Abs 2 über § 131 mit der Wertung als Eingabe (ohne andere Bestimmung wie bei der Liegenschaft, offen `offen`, anders bestimmt ‚nicht geregelt‘; Wortlautfrage in `EO.Zwangsverwaltung97`).
* **Erträgnisse (`ertraegnisse103_entzogen`, `ertraegnisse103_beispiele`):** Für alle Einleitungen ist nach der Anmerkung die Exekution auf die Erträgnisse auf anderem Weg ausgeschlossen (RS0123188), früher erworbene Rechte bleiben unberührt.
* **Beitritt (`weitererGlaeubiger103_keine_besondere`, `weitererGlaeubiger103_beispiele`):** Für alle Eingaben gibt es keine besondere Zwangsverwaltung; weitere Gläubiger treten bei.
* **Priorität (`zeitpunkt104_wie_anmerkung`, `vorrang104_rang`, `vorrang104_nicht_wechselseitig`):** Für alle Einleitungen ohne Bewilligung durch das Buchgericht ist der Zeitpunkt der Priorität der der Anmerkung; beitretende Gläubiger haben je eigenen Rang (RS0121903); zwei Gläubiger gehen einander für alle Wertungen und Gegenstände nie wechselseitig vor. Beim Anteil und beim Baurecht rechnet der Vorrang über § 131 (`vorrang104_beispiele`).
* **Wohnräume (`wohnt105_beispiele`, `ueberlassung105_spannung`, `ueberlassung105_wohnt`, `entscheidung105_lesarten`):** Bewilligt am 1. 12. 2026: eingezogen 2020 und geblieben `ja`, am 30. 11. ausgezogen `nein`, am Tag der Bewilligung `offen`. Für alle Sichten sind die unentbehrlichen Räume zu überlassen, wenn er dort wohnt.
* **Räumung (`raeumung105_beispiele`):** Bei Gefährdung der Gesundheit ist die Räumung ausgeschlossen, auch nach einer Entziehung auf Antrag wegen Gefährdung der Verwaltung; ohne Gefährdung bleibt die Befugnis, bei ungewisser Gefährdung `offen`.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; ‚kann‘ = Befugnis (`besteht`, sonst ‚nicht geregelt‘); ‚nur‘, ‚nicht mehr‘, ‚können … nicht angehalten werden‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘.
* Zeitpunkte der Anmerkung, des Erwerbs, der Exekution und der Bewilligung des Beitritts sind Zeitpunkte im Maß von `GBG.Rangordnung.rang` (Nat); Tage als `KalenderTag`. Die Anmerkung im Protokoll über die pfandweise Beschreibung ist Eingabe, weil `Zwangsverwaltung97.Einleitung97` sie nicht führt.
* Hinterlegte Urkunde, Bewilligung, rechtskräftige Einstellung, Bewilligung durch das Buchgericht und Antrag sind Tatsachen; urkundliche Bescheinigung, Unentbehrlichkeit, Gefährdung der Verwaltung und der Gesundheit sind Wertungen.
* Unmögliche Eingaben ergeben `none`: Auszug vor dem Einzug (`wohnt105`).

## Mutationstest

Nachlauf nach dem Review (20. Dezember 2026): Keine Definition dieses Moduls geändert. `gegenErwerber102` erbt von `Zwangsverwaltung97.wirkung98` die Wirkung `offen` beim Baurecht und beim Anteil; `gegenErwerber102_wie_98` rechnet seitdem über alle Gegenstände, `gegenErwerber102_beispiele` hat zwei Glieder zum Baurecht. Der Satz über die Gesundheit in § 105 Abs 2 (bloße Entfaltung) ist entfallen; die Räumung prüft `raeumung105_beispiele`. Die Mutanten von `wirkung98` stehen in `EO.Zwangsverwaltung97`.

Werkzeug `tools/mutiere.py` mit `-j 1`. Erster Lauf: 98 Mutanten, 79 gültig, 54 getötet, 25 überlebt, 19 ungültig; 18 Überlebende lagen in den Beispiel-Einleitungen (unbenutzte Felder), zwei in `wohnt105` (Ein- und Auszug am selben Tag, Einzug am Tag der Bewilligung mit Auszug danach) und zwei in `ueberlassungNach105` (Wortlaut, Wohnen offen). Daraufhin: Beispiel-Einleitungen aus `Zwangsverwaltung97.musterEinleitung97`, neue Beispiele in `wohnt105_beispiele` und `ueberlassung105_spannung`, neue Sätze `anmerkungZeitpunkt102_superaedifikat` und `gegenstand297_teil`. Letzter voller Lauf: 69 Mutanten, 56 gültig, 51 getötet, 5 überlebt, 13 ungültig. Alle fünf Überlebenden sind gleichwertig:

* `beschreibung102` mit verneinter hinterlegter Urkunde in der zweiten Lesart: `Lesart102.jedesSuperaedifikat` liest sie nach der Bewilligung nicht.
* `beschreibung102` und `ueberlassung105` mit vertauschten Lesarten oder Sichten: `beide5b` ist symmetrisch.
* `ertraegnisse103` und `weitererGlaeubiger103` mit vertauschten Argumenten von `GBG.Rangordnung.gleicherRang`: die Gleichheit ist symmetrisch.

Handmutanten (Definitionen ohne gültigen Mutanten und Sätze ohne brechenden Mutanten): `gegenstand297` in beide Richtungen, `entscheidung105` dreifach, `raeumung105` (Gesundheit gefährdet auf `offen`), `ueberlassungNach105` (Unentbehrlichkeit übergangen): alle sieben getötet.

Nachlauf in Paket 9 (`vorrang104` und `gegenErwerber102` mit der Wertung nach § 131 über `Zwangsverwaltung97.liegenschaft131`; das Superädifikat bleibt bei § 104 Abs 2 und § 102), `--def` für beide, `-j 1`: 8 Mutanten, 5 gültig, 5 getötet, 0 überlebt, 3 ungültig (Fehler in einer Definition).

## Nicht modelliert

Alle Stellen der §§ 102 bis 105 sind mit `@key` abgebildet; es gibt keine `@nicht-modelliert`-Stelle. Nicht abgebildet sind die Prozessfähigkeit des Verpflichteten (RS0114866), das Rekursrecht beigetretener Gläubiger (RS0002193), der Bereicherungsanspruch des Zwangsverwalters (RS0002523), die Wirkung auf eine Mietzinspfändung nach früherem Recht (RS0002522), § 5 Abs 3 KO (RS0002541, RS0112850), die Zwangsverwaltung eines Fruchtgenussrechts (RS0002526), der Räumungsvollzug nach § 349 (RS0002530, RS0002532), Geschäftsräume (RS0002544, RS0002536) und der Rekurs gegen die Entscheidung über den Umfang (RS0002539).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102, 103, 104, 105 EO, OGH RS0002524, RS0002528, RS0121903, RS0123188 | `anmerkung102_ergaenzt_98`, `gegenErwerber102_wie_98`, `ertraegnisse103_entzogen`, `vorrang104_rang`, `vorrang104_nicht_wechselseitig`, `ueberlassung105_spannung`, `wohnt105_beispiele`, `raeumung105_beispiele`

namespace AustrianLawLean.EO.Wirkung102

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97 Einleitung97 buecherlich97)

/-! ## Superädifikate (§ 102) -/

/-- **§ 297 ABGB mit § 102:** Das Exekutionsobjekt eines Bauwerks nach seiner Zuordnung (`ABGB.SachenBeweglichkeit.zuordnung297`): ein Teil des Grundstücks gehört zur Liegenschaft, sonst ist es ein Superädifikat.
    * Keine Stelle des Gesetzes; Baustein für § 102. -/
def gegenstand297 : ABGB.SachenBeweglichkeit.Zuordnung297 → Gegenstand97
  | .teilDesGrundstuecks => .liegenschaft
  | .superaedifikat => .superaedifikat

/-- Wer vor der Bewilligung bei einem Superädifikat ohne hinterlegte Urkunde etwas zu tun hat (§ 102 Abs 1 Satz 1 und 2). -/
inductive Schritt102 where
  /-- Der Gläubiger behauptet Eigentum oder Besitz des Verpflichteten und macht sie durch Urkunden glaubhaft (Satz 1). -/
  | behauptungDesGlaeubigers
  /-- Erhebungen des Vollstreckungsorgans und Einvernahme des Verpflichteten über Eigentum oder Besitz (Satz 2). -/
  | erhebungen
  deriving DecidableEq, Repr

/-- **§ 102 Abs 1 Satz 1 und 2:** Ist der Schritt vor der Bewilligung der Zwangsverwaltung geboten? Nur beim Superädifikat, für das keine Urkunde über den Erwerb des Eigentums durch Hinterlegung aufgenommen wurde (Tatsache). Satz 1: der Gläubiger hat Eigentum oder Besitz zu behaupten und durch Urkunden glaubhaft zu machen (`besteht`). Satz 2: fehlt die urkundliche Bescheinigung (Wertung: bescheinigt), haben Erhebungen und Einvernahme der Bewilligung voranzugehen (`besteht`); ist sie da, sagt Satz 2 nichts. Andere Objekte oder hinterlegte Urkunde: ‚nicht geregelt‘.
    * @key p102/abs1/satz1
    * @key p102/abs1/satz2 -/
def vorBewilligung102 (g : Gegenstand97) (urkundeHinterlegt : Bool) (urkundlichBescheinigt : Wertung) : Schritt102 → Ausgang
  | .behauptungDesGlaeubigers =>
    if g = .superaedifikat && !urkundeHinterlegt then .besteht else .nichtGeregelt
  | .erhebungen =>
    if g = .superaedifikat && !urkundeHinterlegt then folgeWenn (Wertung.nicht urkundlichBescheinigt) else .nichtGeregelt

/-- Für welche Superädifikate § 102 Abs 1 Satz 3 die pfandweise Beschreibung anordnet (Lesart, keine Voreinstellung): Satz 1 nennt nur das Superädifikat ohne hinterlegte Urkunde. -/
inductive Lesart102 where
  /-- Nur für das Superädifikat des Satzes 1 (ohne hinterlegte Urkunde). -/
  | nurOhneUrkunde
  /-- Für jedes Superädifikat (Abs 2 und § 104 Abs 2 knüpfen an das Protokoll an). -/
  | jedesSuperaedifikat
  deriving DecidableEq, Repr

/-- **§ 102 Abs 1 Satz 3 und Abs 2 (je Lesart):** Hat das Exekutionsgericht nach der Bewilligung (Tatsache) von Amts wegen die pfandweise Beschreibung des Superädifikats anzuordnen und die bewilligte Zwangsverwaltung im Protokoll anzumerken? Beim Superädifikat ohne hinterlegte Urkunde `besteht`; mit hinterlegter Urkunde nach `Lesart102.jedesSuperaedifikat` `besteht`, nach `Lesart102.nurOhneUrkunde` ‚nicht geregelt‘. Vor der Bewilligung und bei anderen Objekten (Anmerkung im Grundbuch nach `Zwangsverwaltung97.anmerkung98`) sagt § 102 nichts.
    * @key p102/abs1/satz3
    * @key p102/abs2 -/
def beschreibungNach102 (l : Lesart102) (g : Gegenstand97) (urkundeHinterlegt bewilligt : Bool) : Ausgang :=
  if !bewilligt || g != .superaedifikat then .nichtGeregelt
  else if !urkundeHinterlegt then .besteht
  else match l with
    | .nurOhneUrkunde => .nichtGeregelt
    | .jedesSuperaedifikat => .besteht

/-- **§ 102 Abs 1 Satz 3 und Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p102/abs1/satz3
    * @key p102/abs2 -/
def beschreibung102 (g : Gegenstand97) (urkundeHinterlegt bewilligt : Bool) : Ausgang :=
  beide5b (beschreibungNach102 .nurOhneUrkunde g urkundeHinterlegt bewilligt) (beschreibungNach102 .jedesSuperaedifikat g urkundeHinterlegt bewilligt)

/-- **§ 98 Abs 1 und § 102 Abs 2:** Zeitpunkt der Anmerkung der Zwangsverwaltung: beim Objekt im öffentlichen Buch die bücherliche Anmerkung der Einleitung (`Einleitung97`), beim Superädifikat die Anmerkung im Protokoll über die pfandweise Beschreibung (Eingabe; `Einleitung97` führt sie nicht). Noch nicht angemerkt: `none`.
    * Keine Stelle des Gesetzes; Baustein für § 102 Abs 3, §§ 103 und 104. -/
def anmerkungZeitpunkt102 (e : Einleitung97) (protokoll : Option Nat) : Option Nat :=
  if buecherlich97 e.gegenstand then e.anmerkung else protokoll

/-- **§ 102 Abs 3 mit § 98 Abs 2:** Kann die bewilligte Zwangsverwaltung gegen den Erwerber durchgeführt werden? Beim Superädifikat ‚sobald die Bewilligung der Zwangsverwaltung angemerkt wurde … gegen jeden späteren Erwerber‘: angemerkt im Protokoll und der Erwerb (Zeitpunkt, im selben Maß wie die Anmerkung) später (`GBG.Rangordnung.geht_vor`; gleicher Zeitpunkt ist nicht später): `besteht`; sonst sagt Abs 3 nichts. Beim Objekt im öffentlichen Buch rechnet § 98 Abs 2 (`Zwangsverwaltung97.wirkung98`, ohne angemerkte Rangordnung; beim Baurecht und beim Anteil über § 131, ob das Gesetz anderes bestimmt, ist Eingabe).
    * @key p102/abs3 -/
def gegenErwerber102 (andersBestimmt : Wertung) (e : Einleitung97) (protokoll : Option Nat) (erwerb : Nat) : Ausgang :=
  if buecherlich97 e.gegenstand then Zwangsverwaltung97.wirkung98 andersBestimmt e none erwerb
  else match protokoll with
    | some p => if GBG.Rangordnung.geht_vor p erwerb then .besteht else .nichtGeregelt
    | none => .nichtGeregelt

/-! ## Wirkung der Einleitung (§ 103) -/

/-- Wie auf die Erträgnisse der Liegenschaft Exekution geführt wird (§ 103 Abs 1). -/
inductive Weg103 where
  /-- Im Weg der Zwangsverwaltung (auch durch Beitritt). -/
  | zwangsverwaltung
  /-- Auf anderem Weg, etwa durch Pfändung der Mietzinsforderungen. -/
  | andererWeg
  deriving DecidableEq, Repr

/-- **§ 103 Abs 1:** Ist die Exekution auf die Erträgnisse auf dem Weg ausgeschlossen? ‚Nach Anmerkung der Zwangsverwaltung‘ (`anmerkungZeitpunkt102`; Zeitpunkt der anderen Exekution im selben Maß), ‚solange die Zwangsverwaltung nicht rechtskräftig eingestellt ist‘ (Tatsache), ‚nur im Wege der Zwangsverwaltung‘: auf anderem Weg `ausgeschlossen`, im Weg der Zwangsverwaltung ‚nicht geregelt‘ (die Bedingung ist erfüllt). ‚unbeschadet schon früher daran erworbener Rechte‘: Wer sein Recht an den Erträgnissen vor der Anmerkung erworben hat (Zeitpunkt; keines: `none`), ist nicht betroffen (‚nicht geregelt‘). Zur Exekution im selben Zeitpunkt wie die Anmerkung ist die Reihenfolge nicht bekannt (`offen`). Vor der Anmerkung und nach der rechtskräftigen Einstellung sagt Abs 1 nichts.
    * @key p103/abs1 -/
def ertraegnisse103 (e : Einleitung97) (protokoll : Option Nat) (rechtskraeftigEingestellt : Bool) (rechtErworben : Option Nat)
    (zeitpunkt : Nat) (w : Weg103) : Ausgang :=
  match anmerkungZeitpunkt102 e protokoll, w with
  | none, _ => .nichtGeregelt
  | some _, .zwangsverwaltung => .nichtGeregelt
  | some a, .andererWeg =>
    let frueher : Bool := match rechtErworben with
      | some r => GBG.Rangordnung.geht_vor r a
      | none => false
    if rechtskraeftigEingestellt || frueher then .nichtGeregelt
    else if GBG.Rangordnung.geht_vor a zeitpunkt then .ausgeschlossen
    else if GBG.Rangordnung.gleicherRang a zeitpunkt then .offen
    else .nichtGeregelt

/-- Was aus einer weiteren Bewilligung der Zwangsverwaltung derselben Liegenschaft folgt (§ 103 Abs 2). -/
inductive Folge103 where
  /-- Eine besondere Zwangsverwaltung zugunsten der weiteren Forderung (Satz 1). -/
  | besondereZwangsverwaltung
  /-- Der Gläubiger tritt der eingeleiteten Zwangsverwaltung bei (Satz 2). -/
  | beitritt
  /-- Er muss die Zwangsverwaltung in der Lage zur Zeit seines Beitritts annehmen (Satz 2). -/
  | lageAnnehmen
  /-- Er hat dieselben Rechte, als wäre sie auf seinen Antrag eingeleitet worden (Satz 3). -/
  | dieselbenRechte
  deriving DecidableEq, Repr

/-- **§ 103 Abs 2 Satz 1 bis 3:** Was folgt, wenn einem weiteren Gläubiger die Zwangsverwaltung derselben Liegenschaft bewilligt wird (Zeitpunkt der Bewilligung im Maß der Anmerkung)? ‚Sobald im Sinne des ersten Absatzes die Zwangsverwaltung … eingeleitet wurde‘ (nach der Anmerkung, `anmerkungZeitpunkt102`), solange sie nicht rechtskräftig eingestellt ist: eine besondere Zwangsverwaltung ‚nicht mehr‘ (`ausgeschlossen`); der Gläubiger tritt bei, nimmt die Lage an und hat dieselben Rechte (`besteht`; der Beitritt wird nicht bewilligt, er folgt aus dem Gesetz: OGH RS0002520). Im selben Zeitpunkt wie die Anmerkung `offen`; vorher und nach der rechtskräftigen Einstellung sagt Abs 2 nichts.
    * @key p103/abs2/satz1
    * @key p103/abs2/satz2
    * @key p103/abs2/satz3 -/
def weitererGlaeubiger103 (e : Einleitung97) (protokoll : Option Nat) (rechtskraeftigEingestellt : Bool) (bewilligung : Nat)
    (f : Folge103) : Ausgang :=
  let r : Ausgang := match f with
    | .besondereZwangsverwaltung => .ausgeschlossen
    | _ => .besteht
  match anmerkungZeitpunkt102 e protokoll with
  | none => .nichtGeregelt
  | some a =>
    if rechtskraeftigEingestellt then .nichtGeregelt
    else if GBG.Rangordnung.geht_vor a bewilligung then r
    else if GBG.Rangordnung.gleicherRang a bewilligung then .offen
    else .nichtGeregelt

/-! ## Priorität (§ 104) -/

/-- **§ 104 Abs 1 Satz 1 und Abs 2:** Der für die Priorität des Befriedigungsrechts maßgebende Zeitpunkt. Beim Superädifikat der Zeitpunkt der Anmerkung im Protokoll (Abs 2). Sonst, wenn das Buchgericht selbst zur Bewilligung berufen war (Tatsache), der Zeitpunkt der Anbringung des Antrags (§ 29 GBG); sonst der Zeitpunkt, in dem das Ersuchen um den Vollzug der Anmerkung beim Buchgericht eingelangt ist (die Anmerkung der Einleitung). Fehlt der Zeitpunkt: `none`.
    * @key p104/abs1/satz1
    * @key p104/abs2 -/
def zeitpunkt104 (e : Einleitung97) (protokoll : Option Nat) (buchgerichtBewilligt : Bool) (antragAngebracht : Nat) : Option Nat :=
  if !buecherlich97 e.gegenstand then protokoll
  else if buchgerichtBewilligt then some antragAngebracht
  else e.anmerkung

/-- Wem gegenüber der betreibende Gläubiger vorgehen kann (§ 104 Abs 1 Satz 2). -/
inductive Person104 where
  /-- Wer bücherliche Rechte an der Liegenschaft erwirbt. -/
  | buecherlichesRecht
  /-- Wer die Zwangsverwaltung erwirkt (auch durch Beitritt). -/
  | zwangsverwaltung
  /-- Jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 104 Abs 1 Satz 2:** Geht der betreibende Gläubiger mit seiner Forderung samt Nebengebühren aus den Erträgnissen der Person vor? Ist sein Zeitpunkt (`zeitpunkt104`) früher als der, in dem die Person ‚erst nach diesem Zeitpunkte‘ bücherliche Rechte erwirbt oder die Zwangsverwaltung erwirkt (`GBG.Rangordnung.geht_vor`): `besteht`; sonst und für andere Personen sagt Satz 2 nichts (gleicher Zeitpunkt: § 29 Abs 2 GBG, `GBG.Rangordnung.gleicherRang`). ‚an der Liegenschaft‘: beim Superädifikat setzt Abs 2 den Vorrang voraus (wie bei der Liegenschaft); beim Anteil und beim Baurecht über § 131 (`Zwangsverwaltung97.liegenschaft131`, ob das Gesetz anderes bestimmt, ist Eingabe).
    * @key p104/abs1/satz2 -/
def vorrang104 (andersBestimmt : Wertung) (g : Gegenstand97) (eigen : Option Nat) (p : Person104) (anderer : Nat) : Ausgang :=
  let x : Ausgang := match eigen, p with
    | _, .sonstige => .nichtGeregelt
    | none, _ => .nichtGeregelt
    | some z, _ => if GBG.Rangordnung.geht_vor z anderer then .besteht else .nichtGeregelt
  if g = .superaedifikat then x else Zwangsverwaltung97.liegenschaft131 andersBestimmt g x

/-! ## Wohnungsräume des Verpflichteten (§ 105) -/

/-- **§ 105 Abs 1 Satz 1 (‚zur Zeit der Bewilligung‘):** Wohnt der Verpflichtete am Tag der Bewilligung (`Einleitung97`) auf dem Grundstück oder im Haus? Eingezogen vor dem Tag und noch nicht oder erst danach ausgezogen: `ja`; Einzug oder Auszug am Tag der Bewilligung: `offen` (die Stunde ist nicht bekannt); sonst `nein`. Auszug vor dem Einzug: `none`.
    * @key p105/abs1/satz1 -/
def wohnt105 (e : Einleitung97) (einzug : KalenderTag) (auszug : Option KalenderTag) : Option Wertung :=
  let b := e.bewilligung.val.toTag
  let i := einzug.val.toTag
  match auszug with
  | some a =>
    if a.val.toTag < i then none
    else if i < b ∧ b < a.val.toTag then some .ja
    else if i = b ∨ a.val.toTag = b then some .offen
    else some .nein
  | none =>
    if i < b then some .ja
    else if i = b then some .offen
    else some .nein

/-- Für wen die Wohnräume zu überlassen sein könnten (§ 105 Abs 1 Satz 1). -/
inductive Person105 where
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Eine Person, die im gemeinsamen Haushalt mit ihm lebt. -/
  | haushalt
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 105 Abs 1 Satz 1 und 2 (je Sicht):** Ist dem Verpflichteten während der Dauer der Zwangsverwaltung eine getrennte Wohneinheit mit dem Raum für die Person zu überlassen? Der Raum muss unentbehrlich sein (Wertung; über den Umfang entscheidet das Exekutionsgericht, Satz 2). Für ihn und die Personen im gemeinsamen Haushalt, wenn er zur Zeit der Bewilligung dort wohnt (`wohnt105`): `besteht`. Nach dem **Wortlaut** sagt § 105 sonst nichts (‚Wohnt …, so‘, kein ‚nur‘). Nach der **Rechtsprechung** ‚nur dann …, wenn er zur Zeit der Bewilligung … wohnt‘ (OGH RS0002524): wohnt er nicht dort, `ausgeschlossen`, auch für die Personen seines Haushalts. Für andere Personen sagt § 105 nichts.
    * @key p105/abs1/satz1
    * @key p105/abs1/satz2 -/
def ueberlassungNach105 (s : Sicht5b) (wohnt : Wertung) (p : Person105) (unentbehrlich : Wertung) : Ausgang :=
  match p with
  | .andere => .nichtGeregelt
  | _ =>
    match s, wohnt with
    | _, .ja => folgeWenn unentbehrlich
    | .wortlaut, .nein => .nichtGeregelt
    | .rechtsprechung, .nein => .ausgeschlossen
    | .wortlaut, .offen => if unentbehrlich = .nein then .nichtGeregelt else .offen
    | .rechtsprechung, .offen => .offen

/-- **§ 105 Abs 1 Satz 1 und 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p105/abs1/satz1
    * @key p105/abs1/satz2 -/
def ueberlassung105 (wohnt : Wertung) (p : Person105) (unentbehrlich : Wertung) : Ausgang :=
  beide5b (ueberlassungNach105 .wortlaut wohnt p unentbehrlich) (ueberlassungNach105 .rechtsprechung wohnt p unentbehrlich)

/-- In welchem Verfahren über die Wohnräume entschieden wird (§ 105 Abs 1 Satz 2, OGH RS0002528). -/
inductive Verfahren105 where
  /-- Zwangsverwaltung. -/
  | zwangsverwaltung
  /-- Konkursverfahren (Insolvenzverfahren). -/
  | konkurs
  deriving DecidableEq, Repr

/-- Welches Gericht über den Umfang entscheidet (§ 105 Abs 1 Satz 2). -/
inductive Gericht105 where
  /-- Das Exekutionsgericht. -/
  | exekutionsgericht
  /-- Das Konkursgericht. -/
  | konkursgericht
  deriving DecidableEq, Repr

/-- **§ 105 Abs 1 Satz 2 (je Sicht):** Entscheidet das Gericht über den Umfang der Räume? In der Zwangsverwaltung ‚entscheidet das Exekutionsgericht‘ (`besteht`; für das Konkursgericht sagt der Satz nichts). Den Konkurs regelt der **Wortlaut** nicht. Nach der **Rechtsprechung** ist § 105 auch im Konkursverfahren anzuwenden; ‚analog der Zuständigkeit des Exekutionsgerichtes‘ entscheidet das Konkursgericht (OGH RS0002528: `besteht`; für das Exekutionsgericht sagt er nichts).
    * @key p105/abs1/satz2 -/
def entscheidung105 (s : Sicht5b) (v : Verfahren105) (g : Gericht105) : Ausgang :=
  match v, g, s with
  | .zwangsverwaltung, .exekutionsgericht, _ => .besteht
  | .konkurs, .konkursgericht, .rechtsprechung => .besteht
  | _, _, _ => .nichtGeregelt

/-- **§ 105 Abs 1 Satz 3:** Kann das Exekutionsgericht dem Verpflichteten die überlassenen Wohnräume entziehen? Auf Antrag (Tatsache), wenn er die Verwaltung der Liegenschaft gefährdet (Wertung): Befugnis (`besteht`, ‚können‘); sonst sagt Satz 3 nichts.
    * @key p105/abs1/satz3 -/
def entziehung105 (antrag : Bool) (gefaehrdetVerwaltung : Wertung) : Ausgang :=
  if antrag then folgeWenn gefaehrdetVerwaltung else .nichtGeregelt

/-- **§ 105 Abs 2 mit Abs 1 Satz 3:** Kann die Person zur Räumung der Wohnung angehalten werden? ‚können … nicht angehalten werden, solange sie dieselbe ohne Gefährdung ihrer Gesundheit nicht verlassen können‘ (Wertung: Verlassen gefährdet die Gesundheit): dann `ausgeschlossen`, für jede Person und vor jeder Befugnis zur Räumung (Ausgang, etwa `entziehung105`); verneint, diese Befugnis; offen, `offen`, außer die Befugnis sagt nichts.
    * @key p105/abs2 -/
def raeumung105 (befugnis : Ausgang) (gesundheitGefaehrdet : Wertung) : Ausgang :=
  match gesundheitGefaehrdet with
  | .ja => .ausgeschlossen
  | .nein => befugnis
  | .offen => if befugnis = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Sätze -/

/-- Beispiel-Einleitung: der Musterfall aus `Zwangsverwaltung97` (Liegenschaft, bewilligt am 1. 12. 2026, Anmerkung im Rang 100). -/
abbrev liegenschaft102 : Einleitung97 := Zwangsverwaltung97.musterEinleitung97

/-- Beispiel-Einleitung: derselbe Fall für ein Superädifikat (keine bücherliche Anmerkung). -/
def superaedifikat102 : Einleitung97 := { Zwangsverwaltung97.musterEinleitung97 with gegenstand := .superaedifikat, anmerkung := none }

/-- **§ 102 Abs 2 und § 104 Abs 2:** Für alle Einleitungen eines Superädifikats zählt nur die Anmerkung im Protokoll, ein bücherlicher Rang nie. -/
theorem anmerkungZeitpunkt102_superaedifikat (e : Einleitung97) (h : e.gegenstand = .superaedifikat) (p : Option Nat) :
    anmerkungZeitpunkt102 e p = p := by
  simp [anmerkungZeitpunkt102, h, buecherlich97]

/-- **§ 297 ABGB und § 102:** Für alle Lesarten und Bauwerke ist das Bauwerk, das § 297 ABGB nicht dem Grundstück zuordnet, ein Objekt außerhalb des öffentlichen Buchs, für das nach der Bewilligung § 102 die pfandweise Beschreibung und die Anmerkung im Protokoll anordnet, nicht § 98 die bücherliche Anmerkung. -/
theorem gegenstand297_superaedifikat (l : ABGB.SachenBeweglichkeit.LesartAbsicht297) (b : ABGB.SachenBeweglichkeit.Bauwerk297)
    (h : ABGB.SachenBeweglichkeit.zuordnung297 l b = .superaedifikat) (u : Bool) :
    buecherlich97 (gegenstand297 (ABGB.SachenBeweglichkeit.zuordnung297 l b)) = false ∧
    Zwangsverwaltung97.anmerkung98 .nein (gegenstand297 (ABGB.SachenBeweglichkeit.zuordnung297 l b)) = .nichtGeregelt ∧
    beschreibungNach102 .jedesSuperaedifikat (gegenstand297 (ABGB.SachenBeweglichkeit.zuordnung297 l b)) u true = .besteht := by
  rw [h]; cases u <;> decide

/-- **§ 297 ABGB und § 98:** Für alle Lesarten und Bauwerke, die § 297 ABGB dem Grundstück zuordnet, gilt die bücherliche Anmerkung nach § 98 und nicht § 102. -/
theorem gegenstand297_teil (l : ABGB.SachenBeweglichkeit.LesartAbsicht297) (b : ABGB.SachenBeweglichkeit.Bauwerk297)
    (h : ABGB.SachenBeweglichkeit.zuordnung297 l b = .teilDesGrundstuecks) (u : Bool) (w : Wertung) :
    Zwangsverwaltung97.anmerkung98 w (gegenstand297 (ABGB.SachenBeweglichkeit.zuordnung297 l b)) = .besteht ∧
    beschreibung102 (gegenstand297 (ABGB.SachenBeweglichkeit.zuordnung297 l b)) u true = .nichtGeregelt := by
  rw [h]; cases u <;> cases w <;> decide

/-- **§ 102 Abs 2 und § 98 Abs 1:** Für alle Objekte ordnet nach der Bewilligung genau eine der beiden Bestimmungen die Anmerkung an: das Buchgericht bei Objekten im öffentlichen Buch (§ 98), das Protokoll beim Superädifikat ohne hinterlegte Urkunde (§ 102, nach beiden Lesarten), wenn das Gesetz für Anteil und Baurecht nichts anderes bestimmt (§ 131). -/
theorem anmerkung102_ergaenzt_98 (g : Gegenstand97) :
    (Zwangsverwaltung97.anmerkung98 .nein g = .besteht) ≠ (beschreibung102 g false true = .besteht) := by
  cases g with
  | anteil w => cases w <;> decide
  | _ => decide

/-- **§ 102 Abs 1:** Superädifikat ohne hinterlegte Urkunde: der Gläubiger hat zu behaupten; ohne urkundliche Bescheinigung gehen Erhebungen voran, mit ihr sagt Satz 2 nichts, offen bleibt offen. Mit hinterlegter Urkunde und bei einer Liegenschaft sagt Abs 1 nichts. -/
theorem vorBewilligung102_beispiele :
    vorBewilligung102 .superaedifikat false .offen .behauptungDesGlaeubigers = .besteht ∧
    vorBewilligung102 .superaedifikat false .nein .erhebungen = .besteht ∧
    vorBewilligung102 .superaedifikat false .ja .erhebungen = .nichtGeregelt ∧
    vorBewilligung102 .superaedifikat false .offen .erhebungen = .offen ∧
    vorBewilligung102 .superaedifikat true .nein .erhebungen = .nichtGeregelt ∧
    vorBewilligung102 .superaedifikat true .nein .behauptungDesGlaeubigers = .nichtGeregelt ∧
    vorBewilligung102 .liegenschaft false .nein .erhebungen = .nichtGeregelt := by
  decide

/-- **§ 102 Abs 1 Satz 3 (Lesarten):** Ohne hinterlegte Urkunde ordnet das Gericht nach der Bewilligung die Beschreibung an; mit hinterlegter Urkunde weichen die Lesarten ab (`offen`); vor der Bewilligung und bei Baurecht sagt § 102 nichts. -/
theorem beschreibung102_lesarten :
    beschreibung102 .superaedifikat false true = .besteht ∧
    beschreibung102 .superaedifikat true true = .offen ∧
    beschreibung102 .superaedifikat false false = .nichtGeregelt ∧
    beschreibung102 .baurecht false true = .nichtGeregelt := by
  decide

/-- **§ 102 Abs 3 und § 98 Abs 2:** Für alle Einleitungen und Zeitpunkte: Ist die Zwangsverwaltung im Zeitpunkt der Anmerkung angemerkt und erwirbt jemand danach, kann sie bei einer Liegenschaft (§ 98 Abs 2, Grundbuch) und einem Superädifikat (§ 102 Abs 3, Protokoll) gegen ihn durchgeführt werden; beim Baurecht und beim Anteil nach § 98 Abs 2 mit § 131 (`Zwangsverwaltung97.liegenschaft131`). -/
theorem gegenErwerber102_wie_98 (w : Wertung) (e : Einleitung97) (protokoll : Option Nat) (a erwerb : Nat)
    (h : anmerkungZeitpunkt102 e protokoll = some a) (hl : a < erwerb) :
    gegenErwerber102 w e protokoll erwerb =
      (if e.gegenstand = .superaedifikat then .besteht else Zwangsverwaltung97.liegenschaft131 w e.gegenstand .besteht) := by
  obtain ⟨g, b, z, an⟩ := e
  cases g <;>
    simp_all [anmerkungZeitpunkt102, gegenErwerber102, Zwangsverwaltung97.wirkung98, Zwangsverwaltung97.spaetererErwerber97,
      buecherlich97, GBG.Rangordnung.geht_vor, GBG.Rangordnung.rang]

/-- **§ 102 Abs 3:** Superädifikat, im Protokoll im Zeitpunkt 50 angemerkt: gegen einen Erwerber im Zeitpunkt 60 `besteht`, im selben Zeitpunkt und davor sagt Abs 3 nichts; ohne Anmerkung auch nicht. Liegenschaft (Rang 100): Erwerb im Rang 120 `besteht`, ein Protokoll zählt nicht. Baurecht mit demselben Rang: Erwerb im Rang 120 `offen`, wenn offen ist, ob das Gesetz anderes bestimmt (§ 98 Abs 2 nennt nur die Liegenschaft, § 131), bestimmt es nichts anderes, `besteht`, beim Anteil mit anderer Bestimmung ‚nicht geregelt‘; im gleichen Rang ‚nicht geregelt‘. -/
theorem gegenErwerber102_beispiele :
    gegenErwerber102 .offen superaedifikat102 (some 50) 60 = .besteht ∧
    gegenErwerber102 .offen superaedifikat102 (some 50) 50 = .nichtGeregelt ∧
    gegenErwerber102 .offen superaedifikat102 (some 50) 40 = .nichtGeregelt ∧
    gegenErwerber102 .offen superaedifikat102 none 60 = .nichtGeregelt ∧
    gegenErwerber102 .offen liegenschaft102 none 120 = .besteht ∧
    gegenErwerber102 .offen liegenschaft102 (some 200) 120 = .besteht ∧
    gegenErwerber102 .offen liegenschaft102 (some 50) 60 = .nichtGeregelt ∧
    gegenErwerber102 .offen { liegenschaft102 with gegenstand := .baurecht } none 120 = .offen ∧
    gegenErwerber102 .offen { liegenschaft102 with gegenstand := .baurecht } none 100 = .nichtGeregelt ∧
    gegenErwerber102 .nein { liegenschaft102 with gegenstand := .baurecht } none 120 = .besteht ∧
    gegenErwerber102 .ja { liegenschaft102 with gegenstand := .anteil true } none 120 = .nichtGeregelt := by
  decide

/-- **§ 103 Abs 1 (OGH RS0123188):** Für alle Einleitungen, angemerkt im Zeitpunkt a, nicht rechtskräftig eingestellt, ohne früher erworbenes Recht: Eine spätere Exekution auf die Erträgnisse auf anderem Weg ist ausgeschlossen, ‚Ab der Anmerkung … einer abgesonderten Exekutionsführung entzogen‘. -/
theorem ertraegnisse103_entzogen (e : Einleitung97) (protokoll : Option Nat) (a z : Nat)
    (h : anmerkungZeitpunkt102 e protokoll = some a) (hz : a < z) :
    ertraegnisse103 e protokoll false none z .andererWeg = .ausgeschlossen := by
  simp [ertraegnisse103, h, GBG.Rangordnung.geht_vor, hz]

/-- **§ 103 Abs 1:** Liegenschaft, angemerkt im Rang 100: Pfändung der Mietzinse im Zeitpunkt 120 `ausgeschlossen`; im Weg der Zwangsverwaltung sagt Abs 1 nichts; mit einem im Zeitpunkt 90 erworbenen Recht nicht betroffen; im selben Zeitpunkt `offen`; früher und nach rechtskräftiger Einstellung sagt Abs 1 nichts. Superädifikat: maßgebend ist das Protokoll. -/
theorem ertraegnisse103_beispiele :
    ertraegnisse103 liegenschaft102 none false none 120 .andererWeg = .ausgeschlossen ∧
    ertraegnisse103 liegenschaft102 none false none 120 .zwangsverwaltung = .nichtGeregelt ∧
    ertraegnisse103 liegenschaft102 none false (some 90) 120 .andererWeg = .nichtGeregelt ∧
    ertraegnisse103 liegenschaft102 none false (some 110) 120 .andererWeg = .ausgeschlossen ∧
    ertraegnisse103 liegenschaft102 none false none 100 .andererWeg = .offen ∧
    ertraegnisse103 liegenschaft102 none false none 90 .andererWeg = .nichtGeregelt ∧
    ertraegnisse103 liegenschaft102 none true none 120 .andererWeg = .nichtGeregelt ∧
    ertraegnisse103 superaedifikat102 (some 50) false none 60 .andererWeg = .ausgeschlossen ∧
    ertraegnisse103 superaedifikat102 none false none 60 .andererWeg = .nichtGeregelt := by
  decide

/-- **§ 103 Abs 2:** Für alle Eingaben wird nie eine besondere Zwangsverwaltung zugunsten eines weiteren Gläubigers eingeleitet. -/
theorem weitererGlaeubiger103_keine_besondere (e : Einleitung97) (protokoll : Option Nat) (r : Bool) (b : Nat) :
    weitererGlaeubiger103 e protokoll r b .besondereZwangsverwaltung ≠ .besteht := by
  simp only [weitererGlaeubiger103]
  cases anmerkungZeitpunkt102 e protokoll with
  | none => simp
  | some a =>
    simp only
    cases r <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> (try split) <;> (try split) <;> simp

/-- **§ 103 Abs 2:** Liegenschaft, angemerkt im Rang 100, weiterer Gläubiger bewilligt im Zeitpunkt 130: keine besondere Zwangsverwaltung, Beitritt, Lage, dieselben Rechte; im selben Zeitpunkt `offen`; nach rechtskräftiger Einstellung sagt Abs 2 nichts. -/
theorem weitererGlaeubiger103_beispiele :
    weitererGlaeubiger103 liegenschaft102 none false 130 .besondereZwangsverwaltung = .ausgeschlossen ∧
    weitererGlaeubiger103 liegenschaft102 none false 130 .beitritt = .besteht ∧
    weitererGlaeubiger103 liegenschaft102 none false 130 .lageAnnehmen = .besteht ∧
    weitererGlaeubiger103 liegenschaft102 none false 130 .dieselbenRechte = .besteht ∧
    weitererGlaeubiger103 liegenschaft102 none false 100 .beitritt = .offen ∧
    weitererGlaeubiger103 liegenschaft102 none false 80 .beitritt = .nichtGeregelt ∧
    weitererGlaeubiger103 liegenschaft102 none true 130 .beitritt = .nichtGeregelt := by
  decide

/-- **§ 104 Abs 1 und § 103:** Für alle Einleitungen, die das Buchgericht nicht selbst bewilligt hat, ist der Zeitpunkt der Priorität der Zeitpunkt der Anmerkung, an den § 102 Abs 3 und § 103 anknüpfen. -/
theorem zeitpunkt104_wie_anmerkung (e : Einleitung97) (protokoll : Option Nat) (x : Nat) :
    zeitpunkt104 e protokoll false x = anmerkungZeitpunkt102 e protokoll := by
  unfold zeitpunkt104 anmerkungZeitpunkt102
  cases buecherlich97 e.gegenstand <;> rfl

/-- **§ 104 Abs 1 Satz 1 und Abs 2:** Liegenschaft: das Einlangen des Ersuchens (Rang 100), beim Buchgericht als Exekutionsgericht die Anbringung (Rang 95). Superädifikat: das Protokoll (50), auch wenn das Buchgericht bewilligt; ohne Protokoll kein Zeitpunkt. -/
theorem zeitpunkt104_beispiele :
    zeitpunkt104 liegenschaft102 none false 95 = some 100 ∧
    zeitpunkt104 liegenschaft102 none true 95 = some 95 ∧
    zeitpunkt104 superaedifikat102 (some 50) true 95 = some 50 ∧
    zeitpunkt104 superaedifikat102 none false 95 = none := by
  decide

/-- **§ 104 Abs 1 Satz 2 (OGH RS0121903):** Für alle Zeitpunkte geht der betreibende Gläubiger einem beitretenden genau dann vor, wenn sein Zeitpunkt nach `GBG.Rangordnung.geht_vor` früher ist; jeder Beitritt hat ‚eigene Befriedigungsrechte im Rang der jeweiligen bücherlichen Anmerkungen‘. -/
theorem vorrang104_rang (w : Wertung) (x y : Nat) :
    vorrang104 w .liegenschaft (some x) .zwangsverwaltung y = .besteht ↔ GBG.Rangordnung.geht_vor x y = true := by
  by_cases h : GBG.Rangordnung.geht_vor x y = true <;> simp [vorrang104, Zwangsverwaltung97.liegenschaft131, h]

/-- **§ 104 Abs 1 Satz 2 (OGH RS0121903):** Für alle Zeitpunkte, Gegenstände und Wertungen gehen zwei Gläubiger einander nie wechselseitig vor. -/
theorem vorrang104_nicht_wechselseitig (w : Wertung) (g : Gegenstand97) (x y : Nat) (p q : Person104) :
    ¬ (vorrang104 w g (some x) p y = .besteht ∧ vorrang104 w g (some y) q x = .besteht) := by
  intro ⟨h1, h2⟩
  have k : ∀ a : Ausgang, Zwangsverwaltung97.liegenschaft131 w g a = .besteht → a = .besteht := by
    intro a ha
    cases g <;> cases w <;> cases a <;> simp_all [Zwangsverwaltung97.liegenschaft131]
  simp only [vorrang104] at h1 h2
  split at h1 <;> split at h2 <;>
    (first | (have h1 := k _ h1) | skip) <;> (first | (have h2 := k _ h2) | skip) <;>
    cases p <;> cases q <;> simp_all [GBG.Rangordnung.geht_vor] <;> omega

/-- **§ 104 Abs 1 Satz 2:** Zeitpunkt 100: vor einer Hypothek im Rang 120 und einem Beitritt im Zeitpunkt 130; vor einem Recht im selben Rang oder früher nicht; für andere Personen und ohne Zeitpunkt sagt Satz 2 nichts. Baurecht und Anteil nach § 131 (offen `offen`, nichts anderes bestimmt wie die Liegenschaft, anderes bestimmt nicht geregelt); das Superädifikat wie die Liegenschaft (§ 104 Abs 2). -/
theorem vorrang104_beispiele :
    vorrang104 .offen .liegenschaft (some 100) .buecherlichesRecht 120 = .besteht ∧
    vorrang104 .offen .liegenschaft (some 100) .zwangsverwaltung 130 = .besteht ∧
    vorrang104 .offen .liegenschaft (some 100) .buecherlichesRecht 100 = .nichtGeregelt ∧
    vorrang104 .offen .liegenschaft (some 100) .zwangsverwaltung 90 = .nichtGeregelt ∧
    vorrang104 .offen .liegenschaft (some 100) .sonstige 120 = .nichtGeregelt ∧
    vorrang104 .offen .liegenschaft none .buecherlichesRecht 120 = .nichtGeregelt ∧
    vorrang104 .offen .baurecht (some 100) .buecherlichesRecht 120 = .offen ∧
    vorrang104 .nein (.anteil false) (some 100) .zwangsverwaltung 130 = .besteht ∧
    vorrang104 .ja .baurecht (some 100) .buecherlichesRecht 120 = .nichtGeregelt ∧
    vorrang104 .ja .superaedifikat (some 100) .buecherlichesRecht 120 = .besteht ∧
    vorrang104 .offen .baurecht (some 100) .buecherlichesRecht 100 = .nichtGeregelt := by
  decide

/-- **§ 105 Abs 1 Satz 1:** Bewilligt am 1. 12. 2026: eingezogen am 1. 3. 2020 und noch dort `ja`; ausgezogen am 30. 11. `nein`; eingezogen oder ausgezogen am Tag der Bewilligung `offen`; eingezogen am 2. 12. `nein`; am selben Tag 2020 ein- und ausgezogen `nein`; Auszug vor Einzug `none`. -/
theorem wohnt105_beispiele :
    wohnt105 liegenschaft102 (kt 2020 3 1) none = some .ja ∧
    wohnt105 liegenschaft102 (kt 2020 3 1) (some (kt 2027 1 31)) = some .ja ∧
    wohnt105 liegenschaft102 (kt 2020 3 1) (some (kt 2026 11 30)) = some .nein ∧
    wohnt105 liegenschaft102 (kt 2020 3 1) (some (kt 2026 12 1)) = some .offen ∧
    wohnt105 liegenschaft102 (kt 2026 12 1) none = some .offen ∧
    wohnt105 liegenschaft102 (kt 2026 12 2) none = some .nein ∧
    wohnt105 liegenschaft102 (kt 2026 12 1) (some (kt 2027 1 31)) = some .offen ∧
    wohnt105 liegenschaft102 (kt 2020 3 1) (some (kt 2020 3 1)) = some .nein ∧
    wohnt105 liegenschaft102 (kt 2020 3 1) (some (kt 2019 1 1)) = none := by
  decide +kernel

/-- **§ 105 Abs 1 Satz 1 (Spannung RS0002524):** Wohnt der Verpflichtete nicht dort, schweigt der Wortlaut, nach der Rechtsprechung ist die Überlassung ausgeschlossen (beide: `offen`); wohnt er dort, sind die unentbehrlichen Räume nach beiden Sichten zu überlassen, auch für die Personen im Haushalt; ob er dort wohnt, offen und die Räume nicht unentbehrlich: nach dem Wortlaut nichts, nach der Rechtsprechung `offen`; sind sie unentbehrlich oder ist das offen, nach dem Wortlaut `offen`. -/
theorem ueberlassung105_spannung :
    ueberlassungNach105 .wortlaut .nein .haushalt .ja = .nichtGeregelt ∧
    ueberlassungNach105 .rechtsprechung .nein .haushalt .ja = .ausgeschlossen ∧
    ueberlassung105 .nein .verpflichteter .ja = .offen ∧
    ueberlassung105 .ja .haushalt .ja = .besteht ∧
    ueberlassung105 .ja .verpflichteter .nein = .nichtGeregelt ∧
    ueberlassung105 .offen .verpflichteter .nein = .offen ∧
    ueberlassung105 .ja .andere .ja = .nichtGeregelt ∧
    ueberlassungNach105 .wortlaut .offen .verpflichteter .nein = .nichtGeregelt ∧
    ueberlassungNach105 .wortlaut .offen .verpflichteter .ja = .offen ∧
    ueberlassungNach105 .wortlaut .offen .haushalt .offen = .offen := by
  decide

/-- **§ 105 Abs 1 Satz 1:** Für alle Wertungen und Personen des Haushalts sind die Räume nach beiden Sichten zu überlassen, wenn er dort wohnt und sie unentbehrlich sind. -/
theorem ueberlassung105_wohnt (s : Sicht5b) (p : Person105) (hp : p ≠ .andere) :
    ueberlassungNach105 s .ja p .ja = .besteht := by
  cases p <;> cases s <;> simp_all [ueberlassungNach105, folgeWenn]

/-- **§ 105 Abs 1 Satz 2 (RS0002528):** In der Zwangsverwaltung entscheidet nach beiden Sichten das Exekutionsgericht; im Konkurs nach der Rechtsprechung das Konkursgericht, der Wortlaut schweigt. -/
theorem entscheidung105_lesarten :
    entscheidung105 .wortlaut .zwangsverwaltung .exekutionsgericht = .besteht ∧
    entscheidung105 .rechtsprechung .zwangsverwaltung .exekutionsgericht = .besteht ∧
    entscheidung105 .rechtsprechung .zwangsverwaltung .konkursgericht = .nichtGeregelt ∧
    entscheidung105 .wortlaut .konkurs .konkursgericht = .nichtGeregelt ∧
    entscheidung105 .rechtsprechung .konkurs .konkursgericht = .besteht ∧
    entscheidung105 .rechtsprechung .konkurs .exekutionsgericht = .nichtGeregelt := by
  decide

/-- **§ 105 Abs 1 Satz 3 und Abs 2:** Auf Antrag bei Gefährdung der Verwaltung entzogen: Räumung ohne Gesundheitsgefahr `besteht`, mit ihr `ausgeschlossen`, ungewiss `offen`; ohne Antrag sagt Satz 3 nichts. -/
theorem raeumung105_beispiele :
    entziehung105 true .ja = .besteht ∧
    entziehung105 true .nein = .nichtGeregelt ∧
    entziehung105 false .ja = .nichtGeregelt ∧
    raeumung105 (entziehung105 true .ja) .nein = .besteht ∧
    raeumung105 (entziehung105 true .ja) .ja = .ausgeschlossen ∧
    raeumung105 (entziehung105 true .ja) .offen = .offen ∧
    raeumung105 (entziehung105 false .ja) .offen = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Wirkung102
