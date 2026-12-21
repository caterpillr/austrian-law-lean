import AustrianLawLean.Grundlagen.Lesarten

/-!
# Verhüllungsverbot an öffentlichen Orten: Tatbestand, Begriff des öffentlichen Ortes, Ausnahmen (§§ 1, 2 AGesVG)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, Anti-Gesichtsverhüllungsgesetz (AGesVG, BGBl. I Nr. 68/2017,
Gesetzesnummer `20009892`): § 1 (`NOR40193538`), § 2 (`NOR40193539`). Die Strafe und die Organstrafverfügung (§ 2 Abs 1 Satz 1 zweiter
Teil und Satz 2) stehen im Modul `Strafe`, die Zuständigkeit im Modul `Vollziehung`.

Zitate:
* **§ 1 AGesVG, Satz 1:** „Ziele dieses Bundesgesetzes sind die Förderung von Integration durch die Stärkung der Teilhabe an der Gesellschaft und die Sicherung des friedlichen Zusammenlebens in Österreich.“
* **§ 1 AGesVG, Satz 2:** „Integration ist ein gesamtgesellschaftlicher Prozess, dessen Gelingen von der Mitwirkung aller in Österreich lebenden Menschen abhängt und auf persönlicher Interaktion beruht.“
* **§ 2 Abs 1 Satz 1 AGesVG:** „Wer an öffentlichen Orten oder in öffentlichen Gebäuden seine Gesichtszüge durch Kleidung oder andere Gegenstände in einer Weise verhüllt oder verbirgt, dass sie nicht mehr erkennbar sind, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 150 Euro zu bestrafen.“
* **§ 2 Abs 1 Satz 3 AGesVG:** „Öffentliche Orte oder öffentliche Gebäude sind Orte, die von einem nicht von vornherein beschränkten Personenkreis ständig oder zu bestimmten Zeiten betreten werden können, einschließlich der nicht ortsfesten Einrichtungen des öffentlichen und privaten Bus-, Schienen-, Flug- und Schiffsverkehrs.“
* **§ 2 Abs 2 AGesVG:** „Ein Verstoß gegen das Verhüllungsverbot gemäß Abs. 1 liegt nicht vor, wenn die Verhüllung oder Verbergung der Gesichtszüge durch Bundes- oder Landesgesetz vorgesehen ist, im Rahmen künstlerischer, kultureller oder traditioneller Veranstaltungen oder im Rahmen der Sportausübung erfolgt oder gesundheitliche oder berufliche Gründe hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (VwGH und VfGH, Rechtssätze, `tools/rechtsprechung.py norm "Anti-GesichtsverhüllungsG §…"`; unter dem
Normkürzel „AGesVG §2“ findet das RIS nichts, die Rechtssätze führen die Norm als „Anti-GesichtsverhüllungsG“): VwGH 5 Rechtssätze zu
einer Entscheidung (Ro 2020/01/0006), VfGH 3 Rechtssätze zu drei Erkenntnissen. Das Gesetz hat seit der Stammfassung keine Novelle
(siehe `Gesetzeskopf`); alle Entscheidungen betreffen also dieselbe Fassung. Justiz (OGH) und die Verwaltungsgerichte der Länder wurden
nicht gelesen: Für OGH lieferte die Abfrage zu „AGesVG“ keinen Treffer, zum Suchwort „Anti-Gesichtsverhüllungsgesetz“ nennt das RIS 13 Treffer
bei den Landesverwaltungsgerichten (nur die Trefferzahl gesehen, nicht ausgewertet). Entscheidungen zu COVID-19-Masken als „gesundheitliche
Gründe“ wurden unter den Suchwörtern „AGesVG“, „Verhüllungsverbot“ und „Gesichtsverhüllung“ bei VwGH und VfGH nicht gefunden.
* **Gründe der Verhüllung unerheblich, religiöse Konnotation nicht Voraussetzung.** VwGH 18. 6. 2020, Ro 2020/01/0006
  (ECLI:AT:VWGH:2020:RO2020010006.J04): »Nicht entscheidend ist nach § 2 Abs. 1 AGesVG hingegen, ob und welche Gründe dem Verhüllen bzw. Verbergen der Gesichtszüge zugrunde liegen.« Und: »Insbesondere beruht das Verbot nicht auf der religiösen Konnotation der verhüllenden oder verbergenden Kleidungsstücke.« Das Modell trägt dies als Satz `religioese_konnotation_unerheblich`; die Ausnahmen des Abs 2 sind davon nicht berührt (sie sind gesetzliche Ausnahmen, keine Gründe im Sinn dieses Rechtssatzes).
* **Allgemeines Verbot.** VwGH Ro 2020/01/0006 (ECLI:AT:VWGH:2020:RO2020010006.J05): »Diese Ausnahmetatbestände ergeben nur dann einen Sinn, wenn § 2 Abs. 1 AGesVG als allgemeines Verhüllungsverbot in der Öffentlichkeit verstanden wird.«
* **Zweck des § 1 schränkt das Verbot nicht ein.** VwGH Ro 2020/01/0006 (ECLI:AT:VWGH:2020:RO2020010006.J02): »ist das Verbot in § 2 Abs. 1 AGesVG nach dem Wortsinn und der Systematik eindeutig nicht auf diese Personengruppe oder diesen Zweck eingeschränkt.«
* **Vermummung zur Verhinderung der Identitätsfeststellung (Sturmhaube).** VwGH Ro 2020/01/0006 (ECLI:AT:VWGH:2020:RO2020010006.J03): »Dass es ein legitimes öffentliches Interesse gibt, gerade diese Vorgehensweise des Delinquenten durch das gegenständliche Verhüllungsverbot zu verhindern und sich die Bestrafung insoweit als verhältnismäßig erweist, steht außer Frage.« Der Fall: Sturmhaube bei einer körperlichen Auseinandersetzung mit Anhängern eines anderen Fußballclubs; der Rechtssatz nennt den Tatbestand als erfüllt.
* **Abs 2 ist nicht abschließend (Meinungsäußerung, Stilmittel).** VfGH 26. 2. 2021, E4697/2019 (ECLI:AT:VFGH:2021:E4697.2019, VfSlg 20440): »dass §2 Abs2 AGesVG bzw die darin enthaltene Aufzählung der Ausnahmen nach dem Willen des Gesetzgebers jedenfalls nicht als taxative Aufzählung bzw abschließende Regelung zu bewerten ist.« Verfassungsrechtlich geboten sei es, den Abs 2 so zu verstehen, dass auch »die Verwendung eines Stilmittels (hier: Tiermaske) im Rahmen "der freien Meinungsäußerung" erlaubt sein muss.« Fall: Kuhkostüm samt Kuhmaske bei einer die Milchwirtschaft bewerbenden Veranstaltung.
* **Dasselbe, Maske mit dem Gesicht einer Person des öffentlichen Lebens.** VfGH 10. 3. 2026, E2000/2025 (ECLI:AT:VFGH:2026:E2000.2025): Der Rechtssatz bestätigt VfSlg 20.440/2021 und fügt an, es gehe dem Beschwerdeführer nicht von vornherein bloß um die Vereitelung oder Erschwerung der Feststellung seiner Identität, und: »in solchen Fällen steht Art10 EMRK einer Bestrafung wegen Verstoßes gegen §2 AGesVG nicht entgegen«.
* **Verfassungsmäßigkeit, Kompetenz.** VfGH 3. 10. 2024, E4003/2023 (ECLI:AT:VFGH:2024:E4003.2023): »Der VfGH kann nicht erkennen, dass der Gesetzgeber mit dieser Regelung seinen rechtspolitischen Gestaltungsspielraum überschritten hat.« Und: »Im Übrigen hat der VfGH auch keine kompetenzrechtlichen Bedenken gegen das AGesVG.« Der Rechtssatz stützt sich auf die Rechtsprechung des EGMR zu Art 8 und 9 EMRK (S.A.S. gegen Frankreich); die Entscheidung des EGMR wurde nicht gelesen, nur so, wie der VfGH sie wiedergibt.

## Spannungen

### § 2 Abs 2: Aufzählung der Ausnahmen gegen VfGH E4697/2019 (nicht abschließend)
**Art:** Höchstgericht

**Wortlaut:** § 2 Abs 2: „Ein Verstoß gegen das Verhüllungsverbot gemäß Abs. 1 liegt nicht vor, wenn die Verhüllung oder Verbergung der Gesichtszüge durch Bundes- oder Landesgesetz vorgesehen ist, im Rahmen künstlerischer, kultureller oder traditioneller Veranstaltungen oder im Rahmen der Sportausübung erfolgt oder gesundheitliche oder berufliche Gründe hat.“ (NOR40193539)

**Rechtsprechung:** VfGH E4697/2019 (`ECLI:AT:VFGH:2021:E4697.2019`): »dass §2 Abs2 AGesVG bzw die darin enthaltene Aufzählung der Ausnahmen nach dem Willen des Gesetzgebers jedenfalls nicht als taxative Aufzählung bzw abschließende Regelung zu bewerten ist.« Bestätigt in VfGH E2000/2025 (`ECLI:AT:VFGH:2026:E2000.2025`).

**Modell:** Der Wortlaut nennt sieben Ausnahmegründe und sagt dabei nicht ‚nur‘ oder ‚lediglich‘; er ordnet aus jedem genannten Grund an, dass ein Verstoß nicht vorliegt, und schweigt zu anderen Gründen. Der VfGH fügt als weiteren Ausnahmegrund die freie Meinungsäußerung durch ein Stilmittel (Maske, Kostüm) hinzu. Das Modell führt beide Lesarten getrennt: die Gründe des Wortlauts (`gruendeWortlaut`) und diese sieben zusammen mit der Meinungsäußerung (`gruendeVfgh`). `pruefungLesarten` vergleicht sie; ein Fall, in dem nur die Meinungsäußerung vorliegt, ist abhängig von der Lesart (`tiermaske_lesarten`). Weil der Rechtssatz eine verfassungsrechtlich gebotene Auslegung nennt, sagt das Modell nicht, welche Lesart der Wirklichkeit entspricht; es rechnet beide.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Gründe der Verhüllung‘ (§ 2 Abs 1 Satz 1) neben den Gründen in Abs 2:** Nach VwGH Ro 2020/01/0006 (ECLI:AT:VWGH:2020:RO2020010006.J04) sind die Gründe für den Tatbestand des Abs 1 unerheblich; Abs 2 macht einzelne Gründe (gesundheitlich, beruflich, Sport und andere) zu Ausnahmen vom Verstoß. Das ist kein Widerspruch: Der Tatbestand fragt nicht nach Gründen (`religioese_konnotation_unerheblich`), die Prüfung fragt nach ihnen erst über die Ausnahmen (`pruefung`).
* **‚Einschließlich der nicht ortsfesten Einrichtungen‘ (§ 2 Abs 1 Satz 3):** Ob eine nicht ortsfeste Verkehrseinrichtung stets ein öffentlicher Ort ist (weitere Lesart: zusätzlicher Ort, der Personenkreis wird dort nicht mehr geprüft) oder nur klargestellt wird, dass auch sie ein Ort sein kann, für den der Personenkreis geprüft wird (enge Lesart), sagt der Text nicht. Das Modell rechnet beide (`oeffentlich`, `oeffentlichLesarten`); sie gehen nur bei einer Verkehrseinrichtung mit beschränktem oder unklarem Personenkreis auseinander (`verkehrseinrichtung_lesarten`, `ohne_verkehrseinrichtung_lesarten_einig`).
* **‚Ständig oder zu bestimmten Zeiten betreten werden können‘ (§ 2 Abs 1 Satz 3):** Ob ein Ort, der zu bestimmten Zeiten betretbar ist, auch außerhalb dieser Zeiten ein öffentlicher Ort ist (Geschäft in der Nacht, wenn jemand darin ist), sagt der Text nicht. Das Modell macht den Ort nicht vom Zeitpunkt abhängig: Betretbarkeit ständig oder zu bestimmten Zeiten genügt.
* **‚Von einem nicht von vornherein beschränkten Personenkreis‘ (§ 2 Abs 1 Satz 3):** Wertung (Eingabe), je Ort.
* **‚Nicht mehr erkennbar sind‘ (§ 2 Abs 1 Satz 1):** Der Text nennt keine Schwelle (etwa Schal bis zur Nase, Sonnenbrille mit Kappe); das Modell nimmt die Erkennbarkeit als Wertung (Eingabe).
* **‚Durch Kleidung oder andere Gegenstände‘ (§ 2 Abs 1 Satz 1):** Gesichtsbemalung, Schminke oder Verbände sind weder Kleidung noch eindeutig ‚Gegenstände‘; der Text sagt dazu nichts, das Modell führt sie als Mittel „anderes“ mit offenem Ausgang (`schminke_offen`).
* **‚Durch Bundes- oder Landesgesetz vorgesehen‘ (§ 2 Abs 2):** Eine Verordnung ist kein Gesetz; ob eine Verhüllungspflicht aus einer Verordnung (etwa einer COVID-19-Maßnahmenverordnung) unter diesen Grund fällt, sagt der Text nicht, und es wurde keine Entscheidung gefunden. Das Modell nimmt den Grund als Wertung (Eingabe), die für eine Verordnung offen ist.
* **‚Gesundheitliche oder berufliche Gründe‘, ‚künstlerisch, kulturell, traditionell‘, ‚Sportausübung‘ (§ 2 Abs 2):** unbestimmte Rechtsbegriffe, je Grund eine Wertung (Eingabe).
* **Verhältnis zum Vermummungsverbot bei Versammlungen (§ 9 VersG):** Das Modul `Versammlung` verbindet beide Verbote. Welches Verbot vorgeht, wenn eine Vermummung bei einer Versammlung unter beide fällt, regelt keines der beiden Gesetze.
* **EMRK:** Art 8 und Art 9 EMRK (S.A.S. gegen Frankreich) werden von VwGH und VfGH zur Verhältnismäßigkeit herangezogen (Rechtssätze oben). Das Modell prüft sie nicht: Ob eine Bestrafung im Einzelfall Art 8, 9 oder 10 EMRK verletzt, ist eine Abwägung außerhalb des Textes; der VfGH sieht sie bei bloß verhinderter Identitätsfeststellung nicht verletzt (E2000/2025).

## Befunde

* **Das Verbot braucht alle Merkmale (`ohne_oeffentlichen_ort_kein_tatbestand`, `nicht_erkennbar_notwendig`, `ohne_mittel_kein_tatbestand`):**
  Ist der Ort feststehend nicht öffentlich, ist die Erkennbarkeit der Gesichtszüge feststehend nicht aufgehoben oder wird nichts verhüllt,
  scheidet der Tatbestand des Abs 1 aus, auch wenn die anderen Merkmale offen sind (feststehend schlägt offen).
* **Hinreichend ist die Verbindung der Merkmale (`tatbestand_hinreichend`).**
* **Die Gründe sind für den Tatbestand unerheblich (`religioese_konnotation_unerheblich`):** Tatbestand und Prüfung ändern sich nicht, wenn die
  Verhüllung religiös motiviert ist.
* **Abs 2 gibt hinreichende Ausschlussgründe, keinen Umkehrschluss (`ausnahme_hinreichend`, `grund_offen_ergebnis_offen`,
  `kein_grund_verwaltungsuebertretung`):** Liegt einer der Gründe vor, liegt ein Verstoß nicht vor, auch wenn der Tatbestand offen ist; ist der Tatbestand erfüllt und
  fehlt jeder der Gründe, ist die Verwaltungsübertretung des Abs 1 gegeben, aber nicht deshalb, weil Abs 2 es sagt; sind die Gründe offen, ist das Ergebnis offen.
* **Die zwei Lesarten gehen nur bei der Meinungsäußerung auseinander (`tiermaske_lesarten`, `lesarten_einig_ohne_meinungsaeusserung`,
  `wortlautgrund_wirkt_auch_nach_vfgh`):** Jeder Grund des Wortlauts wirkt in beiden Lesarten gleich; nur die freie Meinungsäußerung durch ein Stilmittel
  schließt in der zweiten Lesart den Verstoß aus. Das Beispiel Kuhmaske ist abhängig von der Lesart.
* **Ergebnistyp (`ergebnis_monoton_tatbestand`, `ergebnis_monoton_ausschluss`):** Entscheidet man die offene Wertung des Tatbestands oder die des Ausschlusses, verfeinert sich das Ergebnis.
* **Beispiele:** `sturmhaube_beispiel` (Sturmhaube bei einer körperlichen Auseinandersetzung, kein Grund des Abs 2: Verwaltungsübertretung in beiden Lesarten),
  `beispiele_ort`, `beispiele_merkmale`.

**Annahmen:** (1) Das Modell prüft nur den Tatbestand und die Ausnahmen; Verschulden, Strafmündigkeit, Rechtfertigungsgründe und Verfolgungsverjährung
folgen aus dem VStG und sind nicht Teil des Moduls. Das Ergebnis „Verwaltungsübertretung“ heißt nur: Tatbestand des Abs 1 erfüllt und kein Ausschlussgrund des Abs 2 in der jeweiligen Lesart.
(2) „Öffentliche Gebäude“ im Satz 3 wird wie „öffentliche Orte“ behandelt, denn Satz 3 definiert beide mit demselben Wortlaut als „Orte“.
(3) „Gesichtszüge“ sind die des Täters („seine“); Verhüllung fremder Gesichter ist nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p1/t1/satz1: Zielbestimmung (Programmsatz) ohne Tatbestand und Rechtsfolge; nach dem VwGH schränkt sie das Verbot nicht ein (`religioese_konnotation_unerheblich` zeigt, dass der Zweck des Verbots den Tatbestand nicht verändert)
* @nicht-modelliert p1/t1/satz2: Erläuternder Programmsatz über den Integrationsprozess ohne Voraussetzung und Rechtsfolge
* Der Ausdruck „Verbergen“ gegenüber „Verhüllen“: Das Modell unterscheidet beide nicht (ein Merkmal „verhüllt oder verbirgt“); der Text knüpft die Rechtsfolge an beides gleich.
* Die Beweislast für die Ausnahmegründe und das Verfahren der Feststellung (Identitätsfeststellung nach § 35 Abs 3 SPG, auf die der VfGH in E4697/2019 hinweist): siehe `Vollziehung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2 AGesVG (Verhüllungsverbot, öffentlicher Ort, Ausnahmen), VwGH Ro 2020/01/0006, VfGH E4697/2019, E2000/2025, E4003/2023 | `tatbestand_hinreichend`, `ohne_oeffentlichen_ort_kein_tatbestand`, `religioese_konnotation_unerheblich`, `ausnahme_hinreichend`, `tiermaske_lesarten`, `verkehrseinrichtung_lesarten`, `sturmhaube_beispiel`

namespace AustrianLawLean.AGesVG.Verhuellungsverbot

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Lesarten
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Der öffentliche Ort (§ 2 Abs 1 Satz 3) -/

/-- Wann ein Ort betreten werden kann: „ständig oder zu bestimmten Zeiten“ (Satz 3); `nie` heißt, er kann von dem Personenkreis nicht betreten werden. -/
inductive Betretbarkeit where
  /-- Ständig betretbar. -/
  | staendig
  /-- Zu bestimmten Zeiten betretbar. -/
  | zuBestimmtenZeiten
  /-- Nicht betretbar. -/
  | nie
  deriving DecidableEq, Repr

/-- Ein Ort oder Gebäude mit den Merkmalen des Satzes 3. -/
structure Ort where
  /-- Ständig oder zu bestimmten Zeiten betretbar (nicht `nie`). -/
  betretbarkeit : Betretbarkeit
  /-- Der Personenkreis ist „nicht von vornherein beschränkt“ (Wertung; `ja` heißt: nicht von vornherein beschränkt). -/
  personenkreisNichtVonVornhereinBeschraenkt : Wertung
  /-- Nicht ortsfeste Einrichtung des öffentlichen oder privaten Bus-, Schienen-, Flug- oder Schiffsverkehrs. -/
  nichtOrtsfesteVerkehrseinrichtung : Bool
  deriving Repr

/-- Zwei Lesarten von „einschließlich der nicht ortsfesten Einrichtungen“. -/
inductive LesartEinschliesslich where
  /-- Weite Lesart: Die Verkehrseinrichtung ist stets ein öffentlicher Ort, ohne dass der Personenkreis geprüft wird. -/
  | zusaetzlicherOrt
  /-- Enge Lesart: Auch die Verkehrseinrichtung ist nur öffentlicher Ort, wenn die übrigen Merkmale des Satzes 3 vorliegen. -/
  | nurKlarstellung
  deriving DecidableEq, Repr

/-- Die Merkmale „von einem nicht von vornherein beschränkten Personenkreis ständig oder zu bestimmten Zeiten betreten werden können“:
    nicht betretbar heißt nein, sonst entscheidet der Personenkreis.
    @key p2/abs1/satz3 -/
def zugaenglich (o : Ort) : Wertung :=
  match o.betretbarkeit with
  | .nie => .nein
  | _ => o.personenkreisNichtVonVornhereinBeschraenkt

/-- § 2 Abs 1 Satz 3: öffentlicher Ort oder öffentliches Gebäude in der jeweiligen Lesart von „einschließlich der nicht ortsfesten Einrichtungen“.
    @key p2/abs1/satz3 -/
def oeffentlich : LesartEinschliesslich → Ort → Wertung
  | .zusaetzlicherOrt, o => if o.nichtOrtsfesteVerkehrseinrichtung then .ja else zugaenglich o
  | .nurKlarstellung, o => zugaenglich o

/-- Die beiden Lesarten des öffentlichen Ortes nebeneinander (erste: weit, zweite: eng). -/
def oeffentlichLesarten (o : Ort) : Lesartergebnis Wertung :=
  vergleich (oeffentlich .zusaetzlicherOrt o) (oeffentlich .nurKlarstellung o)

/-- Sicht auf die Frage ‚öffentlicher Ort?‘: `ja` oder `nein`, wenn beide Lesarten dasselbe sagen, sonst `offen`. -/
def oeffentlichW (o : Ort) : Wertung :=
  (oeffentlichLesarten o).sichtVon (fun w => w)

/-! ## Der Tatbestand (§ 2 Abs 1 Satz 1) -/

/-- Womit die Gesichtszüge verhüllt oder verborgen werden. -/
inductive Verhuellungsmittel where
  /-- Die Gesichtszüge sind nicht verhüllt oder verborgen. -/
  | keines
  /-- Durch Kleidung oder einen anderen Gegenstand. -/
  | kleidungOderGegenstand
  /-- Auf andere Weise (etwa Schminke, Bemalung): der Text sagt dazu nichts. -/
  | anderes
  deriving DecidableEq, Repr

/-- Das Mittel als Merkmal des Satzes 1: Kleidung oder Gegenstand ja, nichts verhüllt nein, anderes Mittel offen (Text schweigt). -/
def Verhuellungsmittel.alsMerkmal : Verhuellungsmittel → Wertung
  | .keines => .nein
  | .kleidungOderGegenstand => .ja
  | .anderes => .offen

/-- Ein Sachverhalt für § 2 Abs 1: Ort, Mittel, Erkennbarkeit; dazu die religiöse Konnotation, die nach dem VwGH unerheblich ist. -/
structure Tat where
  /-- Der Ort (Satz 3). -/
  ort : Ort
  /-- Das Mittel der Verhüllung (Satz 1). -/
  mittel : Verhuellungsmittel
  /-- Die Gesichtszüge sind nicht mehr erkennbar (Wertung; `ja` heißt: nicht mehr erkennbar). -/
  nichtMehrErkennbar : Wertung
  /-- Die Verhüllung hat eine religiöse Konnotation (nach VwGH Ro 2020/01/0006 ohne Einfluss auf den Tatbestand). -/
  religioeseKonnotation : Bool
  deriving Repr

/-- § 2 Abs 1 Satz 1, Merkmale vor der Rechtsfolge: öffentlicher Ort, Kleidung oder Gegenstand, nicht mehr erkennbar. Alle drei sind nötig
    (Kleene-‚und‘: ein feststehendes ‚nein‘ entscheidet, sonst `offen`).
    @key p2/abs1/satz1 -/
def tatbestand (t : Tat) : Wertung :=
  Wertung.und (oeffentlichW t.ort) (Wertung.und t.mittel.alsMerkmal t.nichtMehrErkennbar)

/-! ## Die Ausnahmen (§ 2 Abs 2) -/

/-- Die Gründe des Abs 2 (sieben nach dem Wortlaut) und die freie Meinungsäußerung durch ein Stilmittel nach VfGH E4697/2019
    (nicht im Wortlaut). -/
inductive Ausnahmegrund where
  /-- „durch Bundes- oder Landesgesetz vorgesehen“. -/
  | gesetzlichVorgesehen
  /-- „im Rahmen künstlerischer … Veranstaltungen“. -/
  | kuenstlerischeVeranstaltung
  /-- „im Rahmen … kultureller … Veranstaltungen“. -/
  | kulturelleVeranstaltung
  /-- „im Rahmen … traditioneller Veranstaltungen“. -/
  | traditionelleVeranstaltung
  /-- „im Rahmen der Sportausübung“. -/
  | sportausuebung
  /-- „gesundheitliche … Gründe“. -/
  | gesundheitlicheGruende
  /-- „berufliche Gründe“. -/
  | beruflicheGruende
  /-- Freie Meinungsäußerung durch ein Stilmittel (nur in der Lesart des VfGH). Vorbehalt nach VfGH E2000/2025: Geht es von vornherein bloß um die Vereitelung oder
      Erschwerung der Feststellung der Identität, steht Art 10 EMRK einer Bestrafung nach § 2 nicht entgegen; ob dieser Vorbehalt greift, ist eine Wertung und bleibt Eingabe (die Eingabe zu den Gründen). -/
  | freieMeinungsaeusserung
  deriving DecidableEq, Repr

/-- Die Gründe nach dem Wortlaut des Abs 2 (sieben). -/
def gruendeWortlaut : List Ausnahmegrund :=
  [.gesetzlichVorgesehen, .kuenstlerischeVeranstaltung, .kulturelleVeranstaltung, .traditionelleVeranstaltung,
   .sportausuebung, .gesundheitlicheGruende, .beruflicheGruende]

/-- Die Gründe nach der Lesart des VfGH: die sieben des Wortlauts und die freie Meinungsäußerung. -/
def gruendeVfgh : List Ausnahmegrund := gruendeWortlaut ++ [.freieMeinungsaeusserung]

/-- Abs 2: Liegt (mindestens) einer der betrachteten Gründe vor? Die Eingabe lage gibt je Grund die Wertung (‚liegt vor‘ ist ja). Kleene-‚oder‘: ein `ja`
    entscheidet, sonst `nein` nur, wenn alle `nein` sind, sonst `offen`.
    @key p2/abs2 -/
def ausschluss (gruende : List Ausnahmegrund) (lage : Ausnahmegrund → Wertung) : Wertung :=
  gruende.foldl (fun acc g => Wertung.oder acc (lage g)) Wertung.nein

/-- Ausgang der Prüfung des Abs 1 mit Abs 2. -/
inductive Ergebnis where
  /-- Tatbestand des Abs 1 erfüllt, kein betrachteter Ausschlussgrund des Abs 2. -/
  | verwaltungsuebertretung
  /-- Es liegt kein Verstoß vor: Der Tatbestand des Abs 1 scheidet feststehend aus oder ein Ausschlussgrund des Abs 2 liegt vor (welcher der beiden Fälle,
      zeigen `tatbestand` und `ausschluss`; der Ausgang fasst beide zusammen, damit er sich beim Entscheiden offener Wertungen nur verfeinert). -/
  | keinVerstoss
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang aus den Wertungen von Tatbestand und Ausschluss: Scheidet der Tatbestand aus oder liegt ein Grund des Abs 2 vor (auch bei offenem Tatbestand),
    `keinVerstoss`; ist der Tatbestand erfüllt und kein Grund gegeben, `verwaltungsuebertretung`; sonst `offen`.
    @key p2/abs1/satz1, p2/abs2 -/
def ergebnisAus : Wertung → Wertung → Ergebnis
  | .nein, _ => .keinVerstoss
  | _, .ja => .keinVerstoss
  | .ja, .nein => .verwaltungsuebertretung
  | _, _ => .offen

/-- Die Prüfung von Abs 1 und Abs 2 für einen Sachverhalt, mit den Gründen der gewählten Lesart. -/
def pruefung (gruende : List Ausnahmegrund) (t : Tat) (lage : Ausnahmegrund → Wertung) : Ergebnis :=
  ergebnisAus (tatbestand t) (ausschluss gruende lage)

/-- Die Prüfung in beiden Lesarten (erste: Wortlaut, zweite: Wortlaut und Meinungsäußerung nach VfGH). -/
def pruefungLesarten (t : Tat) (lage : Ausnahmegrund → Wertung) : Lesartergebnis Ergebnis :=
  vergleich (pruefung gruendeWortlaut t lage) (pruefung gruendeVfgh t lage)

/-- Sicht auf die Frage ‚Verwaltungsübertretung?‘ über beide Lesarten: `ja`, wenn beide Lesarten sie bejahen, `nein`, wenn beide sie verneinen
    (kein Verstoß), sonst `offen`. -/
def verwaltungsuebertretungW (t : Tat) (lage : Ausnahmegrund → Wertung) : Wertung :=
  (pruefungLesarten t lage).sichtVon fun
    | .verwaltungsuebertretung => .ja
    | .keinVerstoss => .nein
    | .offen => .offen

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Verfeinerbar Ergebnis :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-! ## Sätze zum Ort -/

/-- Nicht betretbar oder feststehend beschränkter Personenkreis: kein öffentlicher Ort nach der engen Lesart; Grenzfälle beidseitig (ständig, zu bestimmten
    Zeiten, nie; Personenkreis ja, nein, offen). -/
theorem beispiele_ort :
    zugaenglich ⟨.staendig, .ja, false⟩ = .ja ∧ zugaenglich ⟨.zuBestimmtenZeiten, .ja, false⟩ = .ja ∧
    zugaenglich ⟨.nie, .ja, false⟩ = .nein ∧ zugaenglich ⟨.staendig, .nein, false⟩ = .nein ∧
    zugaenglich ⟨.staendig, .offen, false⟩ = .offen ∧ zugaenglich ⟨.nie, .offen, false⟩ = .nein := by decide

/-- Eine nicht ortsfeste Verkehrseinrichtung mit feststehend beschränktem Personenkreis (etwa ein gemieteter Reisebus): Die weite Lesart sagt ja, die enge nein;
    die Sicht ist offen und die Lesarten sind abhängig. -/
theorem verkehrseinrichtung_lesarten :
    let o : Ort := ⟨.staendig, .nein, true⟩
    oeffentlich .zusaetzlicherOrt o = .ja ∧ oeffentlich .nurKlarstellung o = .nein ∧
      oeffentlichLesarten o = .abhaengig .ja .nein ∧ oeffentlichW o = .offen := by decide

/-- Ohne Verkehrseinrichtung geht es nicht auf die Lesart an: Beide Lesarten sagen dasselbe, die Sicht ist die enge Lesart. -/
theorem ohne_verkehrseinrichtung_lesarten_einig (o : Ort) (h : o.nichtOrtsfesteVerkehrseinrichtung = false) :
    oeffentlichLesarten o = .einig (zugaenglich o) ∧ oeffentlichW o = zugaenglich o := by
  have hz : oeffentlich .zusaetzlicherOrt o = zugaenglich o := by simp [oeffentlich, h]
  have hn : oeffentlich .nurKlarstellung o = zugaenglich o := rfl
  have hl : oeffentlichLesarten o = .einig (zugaenglich o) := by
    unfold oeffentlichLesarten; rw [hz, hn]; exact vergleich_self _
  exact ⟨hl, by unfold oeffentlichW; rw [hl]; rfl⟩

/-- Eine Verkehrseinrichtung, die auch nach der engen Lesart öffentlich ist (Personenkreis nicht beschränkt, betretbar), ist in beiden Lesarten ein öffentlicher Ort. -/
theorem oeffentliche_verkehrseinrichtung_ja :
    oeffentlichW ⟨.staendig, .ja, true⟩ = .ja := by decide

/-! ## Sätze zum Tatbestand -/

/-- Ein feststehend nicht öffentlicher Ort: kein Tatbestand, auch wenn die übrigen Merkmale offen sind (Satz 1 „an öffentlichen Orten“ ist nötig). -/
theorem ohne_oeffentlichen_ort_kein_tatbestand (t : Tat) (h : oeffentlichW t.ort = .nein) : tatbestand t = .nein := by
  simp [tatbestand, h, Wertung.und]

/-- Sind die Gesichtszüge feststehend noch erkennbar, scheidet der Tatbestand aus (Satz 1 „nicht mehr erkennbar“ ist nötig). -/
theorem nicht_erkennbar_notwendig (t : Tat) (h : t.nichtMehrErkennbar = .nein) : tatbestand t = .nein := by
  cases hm : t.mittel <;> cases ho : oeffentlichW t.ort <;> simp [tatbestand, h, hm, ho, Wertung.und, Verhuellungsmittel.alsMerkmal]

/-- Wird nichts verhüllt oder verborgen, scheidet der Tatbestand aus. -/
theorem ohne_mittel_kein_tatbestand (t : Tat) (h : t.mittel = .keines) : tatbestand t = .nein := by
  cases ho : oeffentlichW t.ort <;> cases hn : t.nichtMehrErkennbar <;>
    simp [tatbestand, h, ho, hn, Wertung.und, Verhuellungsmittel.alsMerkmal]

/-- Hinreichend: öffentlicher Ort (in beiden Lesarten), Kleidung oder Gegenstand, nicht mehr erkennbar gibt den Tatbestand. -/
theorem tatbestand_hinreichend (t : Tat) (ho : oeffentlichW t.ort = .ja) (hm : t.mittel = .kleidungOderGegenstand)
    (he : t.nichtMehrErkennbar = .ja) : tatbestand t = .ja := by
  simp [tatbestand, ho, hm, he, Wertung.und, Verhuellungsmittel.alsMerkmal]

/-- Schminke oder Bemalung (anderes Mittel) bei öffentlichem Ort und nicht mehr erkennbaren Gesichtszügen: der Text schweigt, das Ergebnis ist offen. -/
theorem schminke_offen :
    tatbestand ⟨⟨.staendig, .ja, false⟩, .anderes, .ja, false⟩ = .offen := by decide

/-- **Satz (VwGH Ro 2020/01/0006):** Eine religiöse Konnotation ändert weder den Tatbestand noch die Prüfung in einer der beiden Lesarten. -/
theorem religioese_konnotation_unerheblich (t : Tat) (r : Bool) (gruende : List Ausnahmegrund) (lage : Ausnahmegrund → Wertung) :
    tatbestand { t with religioeseKonnotation := r } = tatbestand t ∧
      pruefung gruende { t with religioeseKonnotation := r } lage = pruefung gruende t lage ∧
      pruefungLesarten { t with religioeseKonnotation := r } lage = pruefungLesarten t lage := ⟨rfl, rfl, rfl⟩

/-- Beispiele zu den Merkmalen: ein erfüllter Tatbestand und je ein Fall, in dem ein Merkmal fehlt oder offen ist. -/
theorem beispiele_merkmale :
    let ort : Ort := ⟨.staendig, .ja, false⟩
    tatbestand ⟨ort, .kleidungOderGegenstand, .ja, false⟩ = .ja ∧
    tatbestand ⟨ort, .kleidungOderGegenstand, .nein, false⟩ = .nein ∧
    tatbestand ⟨ort, .kleidungOderGegenstand, .offen, false⟩ = .offen ∧
    tatbestand ⟨ort, .keines, .ja, false⟩ = .nein ∧
    tatbestand ⟨⟨.nie, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩ = .nein ∧
    tatbestand ⟨⟨.staendig, .offen, false⟩, .kleidungOderGegenstand, .ja, false⟩ = .offen := by decide

/-! ## Sätze zu Abs 2 -/

/-- Allgemeine Eigenschaft von `ausschluss`: Liegt ein Grund der Liste vor, ist der Ausschluss `ja`. -/
theorem ausschluss_ja_von_mitglied (gruende : List Ausnahmegrund) (lage : Ausnahmegrund → Wertung) (g : Ausnahmegrund)
    (hg : g ∈ gruende) (hl : lage g = .ja) : ausschluss gruende lage = .ja := by
  unfold ausschluss
  have key : ∀ (l : List Ausnahmegrund) (acc : Wertung), (acc = .ja ∨ g ∈ l) →
      l.foldl (fun acc g => Wertung.oder acc (lage g)) acc = .ja := by
    intro l
    induction l with
    | nil =>
      intro acc h
      rcases h with h | h
      · simpa using h
      · simp at h
    | cons x xs ih =>
      intro acc h
      simp only [List.foldl_cons]
      apply ih
      rcases h with h | h
      · left; rw [h]; rfl
      · rcases List.mem_cons.mp h with rfl | h'
        · left; rw [hl]; cases acc <;> rfl
        · right; exact h'
  exact key gruende .nein (Or.inr hg)

/-- **Satz (Abs 2 hinreichend):** Liegt einer der Gründe nach dem Wortlaut vor, ist das Ergebnis `keinVerstoss`, auch bei offenem Tatbestand. Dasselbe gilt in der Lesart des VfGH. -/
theorem ausnahme_hinreichend (t : Tat) (lage : Ausnahmegrund → Wertung) (g : Ausnahmegrund) (hg : g ∈ gruendeWortlaut)
    (hl : lage g = .ja) :
    pruefung gruendeWortlaut t lage = .keinVerstoss ∧ pruefung gruendeVfgh t lage = .keinVerstoss := by
  have h1 : ausschluss gruendeWortlaut lage = .ja := ausschluss_ja_von_mitglied _ _ g hg hl
  have h2 : ausschluss gruendeVfgh lage = .ja :=
    ausschluss_ja_von_mitglied _ _ g (List.mem_append_left _ hg) hl
  unfold pruefung
  rw [h1, h2]
  cases h : tatbestand t <;> simp_all [ergebnisAus]

/-- Scheidet der Tatbestand feststehend aus, ist es kein Verstoß, wie auch immer die Gründe des Abs 2 stehen (feststehend schlägt offen). -/
theorem kein_tatbestand_kein_verstoss (g : List Ausnahmegrund) (t : Tat) (lage : Ausnahmegrund → Wertung) (h : tatbestand t = .nein) :
    pruefung g t lage = .keinVerstoss := by
  unfold pruefung; rw [h]; rfl

/-- **Satz (Fehlen der Gründe ist kein Umkehrschluss):** Sind alle Gründe feststehend nicht gegeben und der Tatbestand erfüllt, ist es die Verwaltungsübertretung
    des Abs 1; sind die Gründe offen, bleibt das Ergebnis offen. -/
theorem kein_grund_verwaltungsuebertretung (t : Tat) (ht : tatbestand t = .ja) :
    pruefung gruendeWortlaut t (fun _ => .nein) = .verwaltungsuebertretung := by
  unfold pruefung; rw [ht]; rfl

/-- Offene Gründe bei erfülltem Tatbestand: offen (weder Verstoß noch Ausnahme steht fest). -/
theorem grund_offen_ergebnis_offen (t : Tat) (ht : tatbestand t = .ja) :
    pruefung gruendeWortlaut t (fun _ => .offen) = .offen := by
  unfold pruefung; rw [ht]; rfl

/-- Ein offener Tatbestand mit feststehend fehlenden Gründen: offen. -/
theorem tatbestand_offen_ohne_grund_offen (t : Tat) (ht : tatbestand t = .offen) :
    pruefung gruendeWortlaut t (fun _ => .nein) = .offen := by
  unfold pruefung; rw [ht]; rfl

/-- Der Ausschluss einer Lesart in Terme der anderen: Die Lesart des VfGH hängt die Meinungsäußerung mit „oder“ an die Gründe des Wortlauts an. -/
theorem ausschluss_vfgh (lage : Ausnahmegrund → Wertung) :
    ausschluss gruendeVfgh lage = Wertung.oder (ausschluss gruendeWortlaut lage) (lage .freieMeinungsaeusserung) := by
  simp [ausschluss, gruendeVfgh, List.foldl_append]

/-- **Satz:** Was nach dem Wortlaut kein Verstoß ist, ist es auch in der Lesart des VfGH nicht (die Meinungsäußerung kommt nur hinzu). -/
theorem wortlautgrund_wirkt_auch_nach_vfgh (t : Tat) (lage : Ausnahmegrund → Wertung)
    (h : pruefung gruendeWortlaut t lage = .keinVerstoss) : pruefung gruendeVfgh t lage = .keinVerstoss := by
  unfold pruefung at h ⊢
  rw [ausschluss_vfgh]
  cases ht : tatbestand t <;> cases ha : ausschluss gruendeWortlaut lage <;> cases hm : lage .freieMeinungsaeusserung <;>
    simp_all [ergebnisAus, Wertung.oder]

/-- **Satz:** Liegt die Meinungsäußerung feststehend nicht vor, sind die beiden Lesarten einig. -/
theorem lesarten_einig_ohne_meinungsaeusserung (t : Tat) (lage : Ausnahmegrund → Wertung)
    (h : lage .freieMeinungsaeusserung = .nein) :
    pruefungLesarten t lage = .einig (pruefung gruendeWortlaut t lage) := by
  have : pruefung gruendeVfgh t lage = pruefung gruendeWortlaut t lage := by
    unfold pruefung
    rw [ausschluss_vfgh, h]
    cases ausschluss gruendeWortlaut lage <;> rfl
  unfold pruefungLesarten
  rw [this]
  exact vergleich_self _

/-- **Beispiel Kuhmaske (VfGH E4697/2019):** Öffentlicher Ort, Kleidung oder Gegenstand, nicht mehr erkennbar; als Grund liegt nur die Meinungsäußerung vor. Nach dem Wortlaut
    ist es eine Verwaltungsübertretung, nach der Lesart des VfGH kein Verstoß; die Lesarten sind abhängig und die Sicht ist offen. -/
theorem tiermaske_lesarten :
    let t : Tat := ⟨⟨.staendig, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩
    let lage : Ausnahmegrund → Wertung := fun g => if g = .freieMeinungsaeusserung then .ja else .nein
    pruefungLesarten t lage = .abhaengig .verwaltungsuebertretung .keinVerstoss ∧
      verwaltungsuebertretungW t lage = .offen := by decide

/-- **Beispiel Sturmhaube (VwGH Ro 2020/01/0006):** Bei einer körperlichen Auseinandersetzung getragen, kein Grund des Abs 2 (Meinungsäußerung nein): in beiden Lesarten
    die Verwaltungsübertretung. -/
theorem sturmhaube_beispiel :
    let t : Tat := ⟨⟨.staendig, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩
    pruefungLesarten t (fun _ => .nein) = .einig .verwaltungsuebertretung ∧
      verwaltungsuebertretungW t (fun _ => .nein) = .ja := by decide

/-- Gründe des Abs 2 je einzeln: Jeder der sieben Gründe schließt für sich den Verstoß aus, die Meinungsäußerung nur in der zweiten Lesart. -/
theorem beispiele_gruende :
    let t : Tat := ⟨⟨.staendig, .ja, false⟩, .kleidungOderGegenstand, .ja, false⟩
    (∀ g ∈ gruendeWortlaut, pruefung gruendeWortlaut t (fun x => if x = g then .ja else .nein) = .keinVerstoss) ∧
    pruefung gruendeWortlaut t (fun x => if x = .freieMeinungsaeusserung then .ja else .nein) = .verwaltungsuebertretung ∧
    pruefung gruendeVfgh t (fun x => if x = .freieMeinungsaeusserung then .ja else .nein) = .keinVerstoss := by decide

/-- **Satz (die Gründe des Wortlauts):** Jeder Grund außer der freien Meinungsäußerung gehört zu den sieben Gründen des Wortlauts (und nur diese); die Lesart des VfGH
    fügt die Meinungsäußerung hinzu und lässt keinen Grund des Wortlauts aus. -/
theorem wortlautgruende_vollstaendig (g : Ausnahmegrund) :
    (g ∈ gruendeWortlaut ↔ g ≠ .freieMeinungsaeusserung) ∧ g ∈ gruendeVfgh := by
  cases g <;> simp [gruendeWortlaut, gruendeVfgh]

/-- Beispiele zur Sicht ‚Verwaltungsübertretung?‘ über beide Lesarten: ja (Tatbestand erfüllt, kein Grund), nein (Gesichtszüge noch erkennbar),
    offen (Schminke: Text schweigt), offen (nur die Meinungsäußerung liegt vor: die Lesarten gehen auseinander). -/
theorem sicht_verwaltungsuebertretung_beispiele :
    let ort : Ort := ⟨.staendig, .ja, false⟩
    let keinGrund : Ausnahmegrund → Wertung := fun _ => .nein
    verwaltungsuebertretungW ⟨ort, .kleidungOderGegenstand, .ja, false⟩ keinGrund = .ja ∧
    verwaltungsuebertretungW ⟨ort, .kleidungOderGegenstand, .nein, false⟩ keinGrund = .nein ∧
    verwaltungsuebertretungW ⟨ort, .anderes, .ja, false⟩ keinGrund = .offen ∧
    verwaltungsuebertretungW ⟨ort, .kleidungOderGegenstand, .ja, false⟩
      (fun g => if g = .freieMeinungsaeusserung then .ja else .nein) = .offen := by decide

/-! ## Monotonie des Ergebnisses -/

/-- **Satz (Monotonie im Tatbestand):** Entscheidet man die Wertung des Tatbestands, verfeinert sich das Ergebnis. -/
theorem ergebnis_monoton_tatbestand (a : Wertung) : Monoton (fun w : Wertung => ergebnisAus w a) := by
  intro x y hxy
  show _ = _ ∨ _ = _
  rcases hxy with rfl | rfl
  · cases a <;> cases y <;> simp [ergebnisAus]
  · exact Or.inr rfl

/-- **Satz (Monotonie im Ausschluss):** Entscheidet man die Wertung des Ausschlusses, verfeinert sich das Ergebnis. -/
theorem ergebnis_monoton_ausschluss (a : Wertung) : Monoton (fun w : Wertung => ergebnisAus a w) := by
  intro x y hxy
  show _ = _ ∨ _ = _
  rcases hxy with rfl | rfl
  · cases a <;> cases y <;> simp [ergebnisAus]
  · exact Or.inr rfl

end AustrianLawLean.AGesVG.Verhuellungsverbot
