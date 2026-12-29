import AustrianLawLean.Grundlagen.Fristende

/-!
# Verwaltungsvollstreckungsgesetz 1991: Zwangsstrafen, Haft, Kosten und Fristen

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des Verwaltungsvollstreckungsgesetzes 1991
(VVG, BGBl. Nr. 53/1991, Gesetzesnummer 10005772) in der Fassung, die am 29. Dezember 2026 gilt. Die Dokumentnummern der
zitierten Bestimmungen: § 5 in der geltenden Fassung `NOR40242646` (ab 1. Jänner 2022) und in der Fassung vom 5. Jänner 2008
bis 31. Dezember 2021 `NOR40095510`; § 10a `NOR40242650`; § 11 `NOR40148246`; § 13 `NOR40242649`. Die Dokumentnummern von § 2
(`NOR40132455`), § 4 (`NOR12063180`), § 7 (`NOR40148240`) und § 10 (`NOR40242648`) sind im RIS geführt.

Zitate (Wortlaut der geltenden Fassung):
* **§ 5 Abs 1:** „Die Verpflichtung zu einer Duldung oder Unterlassung oder zu einer Handlung, die sich wegen ihrer eigentümlichen
  Beschaffenheit nicht durch einen Dritten bewerkstelligen lässt, wird dadurch vollstreckt, dass der Verpflichtete von der
  Vollstreckungsbehörde durch Geldstrafen oder durch Haft bis zur Gesamtdauer von einem Jahr zur Erfüllung seiner Pflicht
  angehalten wird.“
* **§ 5 Abs 3:** „Soweit in den Verwaltungsvorschriften nicht anderes bestimmt ist, dürfen die Zwangsmittel in jedem einzelnen Fall
  an Geld den Betrag von 2 000 Euro, an Haft die Dauer von vier Wochen nicht übersteigen. Das Zwangsmittel der Haft darf überdies
  nur angedroht und verhängt werden, wenn und soweit dies nicht zum Zweck der Haft außer Verhältnis steht.“
* **§ 5 Abs 4:** „Die Vollstreckung durch Geldstrafen als Zwangsmittel ist auch gegen juristische Personen mit Ausnahme der
  Körperschaften des öffentlichen Rechts und eingetragene Personengesellschaften zulässig.“
* **§ 11 Abs 3:** „Dieser darf 10% der bei der Vollstreckung im übrigen anfallenden Barauslagen nicht übersteigen.“ (Gemeint ist der
  angemessene Beitrag zum Personal- und Sachaufwand der Vollstreckungsbehörde bei der Ersatzvornahme.)
* **§ 11 Abs 4:** „Diese Kosten sind jedenfalls angemessen, wenn sie jährlich den jeweils geltenden Basiszinssatz um nicht mehr als 2%
  übersteigen. Maßgebend ist der Zeitpunkt der Erlassung der Vollstreckungsverfügung.“
* **§ 10a Abs 3:** „Die Entscheidung des Verwaltungsgerichtes über die Fortsetzung der Haft hat binnen einer Woche zu ergehen, es sei
  denn, die Anhaltung des Verpflichteten hätte vorher geendet.“
  „Hat das Verwaltungsgericht dem Beschwerdeführer gemäß § 13 Abs. 3 AVG aufgetragen, innerhalb bestimmter Frist einen Mangel der
  Beschwerde zu beheben, wird der Lauf der Entscheidungsfrist bis zur Behebung des Mangels oder bis zum fruchtlosen Ablauf der Frist
  gehemmt.“
* **§ 10a Abs 4:** „Soll ein Verpflichteter länger als vier Monate durchgehend in Haft angehalten werden, so ist die Verhältnismäßigkeit
  der Anhaltung nach dem Tag, an dem das vierte Monat überschritten wurde, und danach alle vier Wochen vom Verwaltungsgericht zu
  überprüfen.“
* **§ 13 Abs 8 (Inkrafttreten):** „§ 5 Abs. 1 und 3, § 6 Abs. 2, § 10 Abs. 1, § 10a und § 14a samt Überschrift in der Fassung des
  Bundesgesetzes BGBl. I Nr. 14/2022 treten mit 1. Jänner 2022 in Kraft.“
* **§ 10 Abs 1:** „Auf das Vollstreckungsverfahren sind, soweit sich aus diesem Bundesgesetz nicht anderes ergibt, der I. Teil, […]
  des AVG sinngemäß anzuwenden.“ Damit gilt § 33 Abs 2 AVG (Verschiebung eines Fristendes auf einen freien Tag) für die Fristen
  dieses Gesetzes, soweit keine andere Regel gilt; das ist eine Lesart, weil der Verweis den I. Teil nennt und § 33 dort steht.

## Geltungsbeginn

* Die Fassung vom 5. Jänner 2008 bis 31. Dezember 2021 (`NOR40095510`) setzt 726 Euro je Fall und vier Wochen Haft; das Modell
  rechnet sie für Tage in diesem Zeitraum. Der Höchstbetrag von 2 000 Euro und die Gesamtdauer der Haft von einem Jahr (§ 5 Abs 1)
  treten nach § 13 Abs 8 (BGBl. I Nr. 14/2022) mit 1. Jänner 2022 in Kraft. Für Tage vor dem 5. Jänner 2008 nennt das Modell keinen
  Betrag (`none`); die dortige Fassung ist nicht gelesen.
* **Anfang 2022:** Der VfGH hat die Haft in § 5 Abs 1 und 3 mit Ablauf des 31. Dezember 2021 aufgehoben (G 164/2020, kundgemacht
  am 16. November 2020, BGBl. I Nr. 118/2020). Die so entstandene Fassung (`NOR40227355`) kennt keine Haft und 726 Euro. BGBl. I
  Nr. 14/2022 ist erst am 28. Februar 2022 kundgemacht worden und tritt rückwirkend mit 1. Jänner 2022 in Kraft. Vom 1. Jänner bis
  28. Februar 2022 nennt das Modell deshalb keinen Höchstbetrag (`none`; nur über 2 000 Euro `nein`, weil beide Fassungen das
  ausschließen), und die Haft ist `offen`.
* Stichtag der Fassung ist im Modell der Tag der Androhung (siehe „Lesarten“).

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Titelsuche ‚VVG‘ bei VwGH, LVwG, VfGH und OGH (gelesen nur die neuesten Rechtssätze zu §§ 4, 5,
10 und 11); nach der Norm beim VwGH §§ 5 und 11 (271 und 187 Treffer, nur die erste Trefferseite durchgesehen, nicht gelesen) und
§ 10a (kein Treffer), beim VfGH §§ 5, 10a und 11. Zum geltenden Höchstbetrag und zu § 5 Abs 4 ist damit keine Entscheidung
gelesen. Zu § 5 Abs 2 Satz 4 sind die 8 Rechtssätze der Suche beim VwGH nach ‚VVG § 5‘ mit den Wörtern ‚entsprochen Zwangsstrafe‘
gelesen, nicht die Volltexte.

* VwGH 20. März 2009, 2009/17/0033 (Rechtssatz 2, ECLI:AT:VWGH:2009:2009170033.X02): Zum Vollzug des angedrohten Zwangsmittels in
  § 5 Abs 2 letzter Satz gehört auch, eine schon verhängte Zwangsstrafe zu vollstrecken; ist die Pflicht erfüllt, wird auch das
  unzulässig. Anders bei den Zwangsstrafen nach § 283 UGB.
* VfGH 7. Oktober 2020, G 164/2020 (ECLI:AT:VFGH:2020:G164.2020): hebt die Haft in § 5 Abs 1 und 3 (und § 6 Abs 2) mit Ablauf
  des 31. Dezember 2021 auf (siehe „Geltungsbeginn“).
* VfGH 7. Oktober 2020, E 76/2019 (nur der Leitsatz gelesen): Verletzung der persönlichen Freiheit, weil über eine Haft nach diesem
  Gesetz nicht binnen einer Woche entschieden wurde.

## Lesarten

* **Anwendbare Fassung:** Das Modell nimmt den Tag der Androhung als Stichtag (`Datum`-Argument), nicht den Tag des Bescheides. Der
  Text und die zitierten Entscheidungen sagen dazu nichts.
* **Kein Vollzug nach Erfüllung** (§ 5 Abs 2 Satz 4): ‚nicht mehr zu vollziehen‘ gilt nach dem Wortlaut für jedes angedrohte
  Zwangsmittel, also auch für die Geldstrafe, nach dem VwGH selbst dann, wenn sie schon verhängt, aber noch nicht eingetrieben ist
  (`vollzugZulaessig`).
* **Vier Wochen** (§ 5 Abs 3) als 28 Tage: `haftDauerZulaessig` zählt Kalendertage ab dem Tag des Beginns.
* **Ein Jahr** der Gesamtdauer (§ 5 Abs 1, seit 2022) als Datum, das bis zum gleichen Tag des Folgejahres reicht (Klemmregel der
  Monatsrechnung, `Datum.plusJahre`). Vor 2022 `offen`. Die Gesamtdauer ist die Summe der Haftzeiten: Die Spanne zwischen Beginn
  und Ende misst sie nur bei ununterbrochener Haft (Eingabe `ununterbrochen`); sonst `offen`.
* **Zinssatz** (§ 11 Abs 4 Satz 2): ‚2%‘ über dem Basiszinssatz sind 2 Prozentpunkte.
* **Betrag vor 2022:** Die Fassung bis 2021 enthält keinen Vorbehalt der Verwaltungsvorschriften. Das Modell fragt ihn trotzdem ab
  und verneint auch für diese Zeit nur bei `nein`.
* **Überschreiten des vierten Monats** (§ 10a Abs 4: ‚nach dem Tag, an dem das vierte Monat überschritten wurde‘): Die vier Monate
  reichen bis zum gleichen Datum; ob der Folgetag der Tag der Überschreitung ist, bleibt `offen`, danach `ja`.
* **Die Frist von einer Woche** (§ 10a Abs 3) beginnt am Tag nach dem Eingang (§ 32 Abs 2 AVG, Lesart) und endet nach
  § 33 Abs 2 AVG am nächsten Werktag, wenn der rechnerische Tag frei ist (`Fristende.rechtzeitigMitOderOhneVerschiebung`).
* **„Nicht anderes bestimmt“** (§ 5 Abs 3, seit 2022): Ob eine Verwaltungsvorschrift anderes bestimmt, ist eine Eingabe; nur bei
  `nein` wendet das Modell die Höchstwerte an.
* **§ 5 Abs 4:** Die Ausnahme ‚mit Ausnahme der Körperschaften des öffentlichen Rechts‘ gehört zu den juristischen Personen.
  ‚und eingetragene Personengesellschaften‘ steht im selben Fall wie ‚juristische Personen‘ nach ‚gegen‘ und ist damit erfasst. Dass
  gegen Körperschaften des öffentlichen Rechts keine Geldstrafe zulässig ist, liest das Modell aus der Ausnahme (Lesart; die
  Gegenlesart: Abs 4 schweigt dann nur über sie).

## Befunde

* **Zwei Höchstbeträge.** 726 Euro vom 5. Jänner 2008 bis 31. Dezember 2021, 2 000 Euro nach dem Text ab 1. Jänner 2022
  (`zwangsgeldHoechstCent`); für Jänner und Februar 2022 und für Tage vor 2008 `none`.
* **Haft.** Die Fassungen von 2008 bis 2021 und ab 2022 nennen die Haft, für eine Duldung, eine Unterlassung oder eine unvertretbare Handlung
  (`haftAlsZwangsmittelVorgesehen`; Jänner und Februar 2022 `offen`), höchstens vier Wochen je Fall, seit 2022 soweit in den Verwaltungsvorschriften nicht anderes
  bestimmt ist.
* **Verhältnismäßigkeit seit 2022.** Seit 2022 verlangt § 5 Abs 3 sie ausdrücklich für die Haft; die Fassung davor enthält den Satz
  nicht (`haftAngedrohtZulaessig`). Eine Haft über vier Monate ist nach § 10a Abs 4 zu prüfen, außer eine Beschwerde ist schon
  eingebracht (`ueberpruefungFaellig`).
* **Erfüllt heißt kein Vollzug.** Sobald der Verpflichtung entsprochen ist, ist ein angedrohtes Zwangsmittel nicht mehr zu vollziehen
  (`vollzugZulaessig`).
* **Juristische Personen und eingetragene Personengesellschaften** können mit Geldstrafen angehalten werden (§ 5 Abs 4), ausgenommen
  Körperschaften des öffentlichen Rechts (Lesart, siehe oben).

## Nicht modelliert

* § 2 Abs 1 (gelindestes Mittel), § 1 (Zuständigkeit der Bezirksverwaltungsbehörde und der Landespolizeidirektionen), § 1a (Einleitung von Amts wegen oder auf Antrag),
  § 3 Abs 1 bis 3 (Eintreibung durch das Gericht nach der EO), § 4 Abs 2 (Vorauszahlung der Kosten), § 6 (Verteilung der Geldstrafen;
  Vollzug der Haft nach dem III. Teil VStG, der Ergebnisse zur Haft ändern kann), § 9 (Organe der Vollstreckung), § 10 Abs 2 (fehlende aufschiebende Wirkung der Beschwerde), § 10a Abs 1 und 2
  (Beschwerde gegen die Haft), § 11 Abs 1, 2 und 4 Satz 1 (Kostentragung), § 12 (besondere Zwangsbefugnisse nach anderen Gesetzen).
* § 5 Abs 2 Satz 1 bis 3 (Androhung, sofortiger Vollzug, Stufung der Zwangsmittel) als Ablauf, nicht als Rechenregel.
* § 10a Abs 3 Satz 2: Die Dauer der Hemmung bei einem Mängelauftrag ist nicht gerechnet; nach der Woche ist das Ergebnis dann `offen`.
* Die Fassungen vor dem 5. Jänner 2008 und, außer § 5, die vor 2022 sowie die Verwaltungsvorschriften, die § 5 Abs 3 abweichend regeln können.

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert 10005772/p2/abs1: das gelindeste Mittel ist eine Wertung und nicht gerechnet.
@nicht-modelliert 10005772/p10a/abs1: das Beschwerderecht gegen die Haft ist nicht modelliert.
@nicht-modelliert 10005772/p10a/abs2: das Beschwerdeverfahren ist nicht modelliert.
@nicht-modelliert 10005772/p11/abs1: die Kostentragung ist nicht modelliert.
@nicht-modelliert 10005772/p11/abs2: die Kosten des Berechtigten sind nicht modelliert.
@nicht-modelliert 10005772/p5/abs2/satz1: Beginn der Vollstreckung mit der Androhung ist ein Ablauf, keine Rechenregel.
@nicht-modelliert 10005772/p5/abs2/satz2: sofortiger Vollzug ist ein Ablauf.
@nicht-modelliert 10005772/p5/abs2/satz3: die schärfere Androhung ist ein Ablauf.
@nicht-modelliert 10005772/p10a/abs3/satz2: die Dauer der Hemmung bei einem Mängelauftrag ist nicht gerechnet.
@nicht-modelliert 10005772/p11/abs4/satz1: Kostentragung ist nicht modelliert.
-/

-- Modultabelle: §§ 2, 4, 5, 7, 10, 10a, 11 VVG 1991 | `zwangsgeld_betrag_grenze`, `haft_grenze_2008`, `finanzierung_grenze`, `haft_entscheidung_wochenende`

namespace AustrianLawLean.VVG.Zwangsmittel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ist ein Umstand notwendige Bedingung (`darf nur`, `nur wenn`, `setzt voraus`): fehlt er (`nein`), ist die
    Befugnis ausgeschlossen; ist er erfüllt (`ja`), ist es nicht schon `ja`, sondern nur nicht ausgeschlossen (`offen`).
    Wie in `Grundlagen.Wertung`: `offen` bleibt `offen`. -/
def notwendig (bedingung : Wertung) : Wertung :=
  match bedingung with
  | .nein => .nein
  | _ => .offen

/-- Der Tag, ab dem die Fassung mit 2 000 Euro und Gesamtdauer gilt (§ 13 Abs 8, BGBl. I Nr. 14/2022). -/
def fassungAb2022 : Datum := ⟨2022, 1, 1⟩

/-- Der Tag, ab dem die Fassung mit Haft und 726 Euro gilt (`NOR40095510`, 5. Jänner 2008). -/
def fassungAb2008 : Datum := ⟨2008, 1, 5⟩

/-- Die Zeit, in der BGBl. I Nr. 14/2022 schon gelten soll, aber noch nicht kundgemacht war: 1. Jänner bis 28. Februar 2022
    (Kundmachungstag). -/
def vorKundmachung2022 (tag : Datum) : Bool :=
  Datum.le fassungAb2022 tag && Datum.le tag ⟨2022, 2, 28⟩

/-- § 5 Abs 3 Satz 1: der Höchstbetrag eines Zwangsgeldes je Fall in Cent. Stichtag ist der Tag der Androhung: ab 1. Jänner 2022
    200 000 Cent, vom 5. Jänner 2008 bis 31. Dezember 2021 72 600 Cent (`NOR40095510`), für frühere Tage `none`. Von 1. Jänner bis
    28. Februar 2022 `none`: Die Erhöhung wurde erst am 28. Februar kundgemacht. -/
def zwangsgeldHoechstCent (stichtag : Datum) : Option Nat :=
  if vorKundmachung2022 stichtag then none
  else if Datum.le fassungAb2022 stichtag then some 200000
  else if Datum.le fassungAb2008 stichtag && Datum.le stichtag ⟨2021, 12, 31⟩ then some 72600
  else none

/-- § 5 Abs 3 Satz 1 mit Vorbehalt: Ist ein Betrag `betrag` (Cent) zulässig, wenn `anderesBestimmt` die Verwaltungsvorschrift
    bezeichnet (`anderesBestimmt = ja`: ein anderer Höchstbetrag gilt, Ergebnis `offen`) und ohne solche Vorschrift (`nein`) die
    Obergrenze gilt? Bis zur Obergrenze `offen` (notwendige Bedingung: § 2 Abs 1, § 5 Abs 2 bleiben), darüber `nein`. Für Tage ohne
    bekannten Betrag `offen`; von 1. Jänner bis 28. Februar 2022 über 2 000 Euro `nein`, weil beide Fassungen das ausschließen.
    * @key 10005772/p5/abs3/satz1 -/
def zwangsgeldBetragZulaessig (tag : Datum) (betrag : Nat) (anderesBestimmt : Wertung) : Wertung :=
  match zwangsgeldHoechstCent tag with
  | none =>
    if vorKundmachung2022 tag && anderesBestimmt = .nein && decide (200000 < betrag) then .nein else .offen
  | some hoechst =>
    match anderesBestimmt with
    | .nein => if betrag ≤ hoechst then .offen else .nein
    | _ => .offen

/-- § 5 Abs 1: die Arten der Verpflichtung. Vertretbare Handlungen und Geldleistungen erzwingt § 5 nicht (§§ 3 und 4). -/
inductive Verpflichtungsart where
  | duldung
  | unterlassung
  | unvertretbareHandlung
  | vertretbareHandlung
  | geldleistung
  deriving DecidableEq, Repr

/-- § 5 Abs 1: Ist die Haft für diese Verpflichtung als Zwangsmittel vorgesehen? Ab 5. Jänner 2008 `ja` für Duldung, Unterlassung und
    unvertretbare Handlung, sonst `nein`; davor `offen` (nicht gelesen). Vom 1. Jänner bis 28. Februar 2022 statt `ja` `offen`
    (Rückwirkung, siehe Kopf). `ja` heißt nicht, dass die Haft im Einzelfall zulässig ist.
    * @key 10005772/p5/abs1 -/
def haftAlsZwangsmittelVorgesehen (stichtag : Datum) (art : Verpflichtungsart) : Wertung :=
  if Datum.le fassungAb2008 stichtag then
    match art with
    | .duldung | .unterlassung | .unvertretbareHandlung =>
      if vorKundmachung2022 stichtag then .offen else .ja
    | .vertretbareHandlung | .geldleistung => .nein
  else .offen

/-- § 5 Abs 3: Die Haft darf je Fall vier Wochen nicht übersteigen (in beiden Fassungen), seit 2022 ‚soweit in den
    Verwaltungsvorschriften nicht anderes bestimmt ist‘ (Eingabe `anderesBestimmt`; nur bei `nein` wird die Grenze angewandt, auch für
    die Zeit davor, Lesart). Lesart: vier Wochen sind 28 Kalendertage ab dem Beginn. Über der Grenze `nein`, sonst `offen`
    (notwendige Bedingung). Beginnt die Haft vor dem 5. Jänner 2008: `offen`.
    * @key 10005772/p5/abs3/satz1 -/
def haftDauerZulaessig (beginn ende : Datum) (anderesBestimmt : Wertung) : Wertung :=
  if Datum.lt beginn fassungAb2008 then .offen
  else match anderesBestimmt with
    | .nein => if Datum.le ende (beginn.plusTage 28) then .offen else .nein
    | _ => .offen

/-- § 5 Abs 1 (Fassung ab 1. 1. 2022): Die Gesamtdauer der Haft ist höchstens ein Jahr. Die Gesamtdauer ist die Summe der Haftzeiten; nur bei
    ununterbrochener Haft (`ununterbrochen`) ist das die Spanne von `beginn` bis `ende`. Lesart: Das Ende liegt nicht nach dem
    gleichen Tag des Folgejahres (Klemmregel der Monatsrechnung). Über der Grenze `nein`, sonst `offen`. Bei unterbrochener Haft und
    vor 2022 `offen`: Die Fassung 2008 bis 2021 nennt keine Gesamtdauer. -/
def haftGesamtZulaessig (stichtag beginn ende : Datum) (ununterbrochen : Bool) : Wertung :=
  if Datum.le fassungAb2022 stichtag && ununterbrochen then
    (if Datum.le ende (beginn.plusJahre 1) then .offen else .nein)
  else .offen

/-- § 5 Abs 3 Satz 2 (seit 2022, „wenn und soweit“): Die Haft ist nur zulässig, wenn sie nicht außer Verhältnis zum Zweck steht.
    Notwendige Bedingung; die Verhältnismäßigkeit ist eine Eingabe. Vor 2022 `offen`: Die Fassung davor enthält den Satz nicht.
    * @key 10005772/p5/abs3/satz2 -/
def haftAngedrohtZulaessig (stichtag : Datum) (verhaeltnismaessig : Wertung) : Wertung :=
  if Datum.le fassungAb2022 stichtag then notwendig verhaeltnismaessig else .offen

/-- § 10a Abs 4: Eine Haft, die länger als vier Monate durchgehend dauert, ist ‚nach dem Tag, an dem das vierte Monat
    überschritten wurde‘, zu überprüfen. `nein` bis zum Ende des vierten Monats; am Folgetag `offen` (Lesart, siehe Kopf), danach `ja`. Ist
    schon eine Beschwerde nach Abs 1 eingebracht (`beschwerde`, letzter Satz von Abs 4: „soweit“), bleibt es danach `offen`. Die
    Wiederholung alle vier Wochen ist nicht gerechnet. § 10a gilt ab
    1. Jänner 2022 (§ 13 Abs 8); für eine früher begonnene Haft `offen`. Lesart: Die Haft dauert ununterbrochen seit `beginn`.
    * @key 10005772/p10a/abs4/satz2 -/
def ueberpruefungFaellig (beginn tag : Datum) (beschwerde : Bool) : Wertung :=
  let frist := beginn.plusMonate 4
  if Datum.lt beginn fassungAb2022 then .offen
  else if Datum.le tag frist then .nein
  else if beschwerde || tag = frist.folgetag then .offen
  else .ja

/-- § 5 Abs 1 und 4: die Art des Verpflichteten. Juristische Personen des öffentlichen Rechts, die keine Körperschaften sind,
    haben keinen eigenen Fall. -/
inductive Akteur where
  | natuerlichePerson
  | juristischePersonPrivatrecht
  | koerperschaftOeffentlichRecht
  | eingetragenePersonengesellschaft
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 4: Ist die Geldstrafe als Zwangsmittel gegen diese Art von Verpflichteten vorgesehen? `ja` heißt nicht, dass sie
    im Einzelfall zulässig ist: Art der Verpflichtung, Androhung (§ 5 Abs 2) und gelindestes Mittel (§ 2 Abs 1) sind nicht geprüft. Natürliche Personen (Abs 1),
    juristische Personen des Privatrechts und eingetragene Personengesellschaften (Abs 4): `ja`; Körperschaften des öffentlichen
    Rechts: `nein` (Lesart der Ausnahme, siehe Kopf). Abs 4 lautet in beiden Fassungen ab 2008 gleich.
    * @key 10005772/p5/abs4 -/
def geldstrafeVorgesehen : Akteur → Wertung
  | .natuerlichePerson => .ja
  | .juristischePersonPrivatrecht => .ja
  | .koerperschaftOeffentlichRecht => .nein
  | .eingetragenePersonengesellschaft => .ja

/-- § 5 Abs 2 Satz 4: Darf ein angedrohtes Zwangsmittel noch vollzogen werden? Ist der Verpflichtung entsprochen (`entsprochen = ja`),
    `nein`; sonst `offen` (andere Hindernisse sind nicht geprüft). Das gilt auch für eine schon verhängte, noch nicht eingetriebene
    Geldstrafe (VwGH 2009/17/0033).
    * @key 10005772/p5/abs2/satz4 -/
def vollzugZulaessig (entsprochen : Wertung) : Wertung :=
  if entsprochen = .ja then .nein else .offen

/-- § 2 Abs 2: Geldleistungen dürfen nur insoweit zwangsweise eingebracht werden, als der notwendige Unterhalt nicht gefährdet
    wird. Notwendige Bedingung: `unterhaltNichtGefaehrdet` (Eingabe).
    * @key 10005772/p2/abs2 -/
def geldZwangZulaessig (unterhaltNichtGefaehrdet : Wertung) : Wertung :=
  notwendig unterhaltNichtGefaehrdet

/-- § 7 Satz 1: ‚Sofern die Gesetze nicht anderes bestimmen‘, unmittelbarer Zwang, wenn der Zustand auf andere Weise nicht oder
    nicht rechtzeitig herstellbar ist. Eingaben: `andereWegRechtzeitigMoeglich` (`ja` heißt: ein anderer Weg führt noch rechtzeitig
    zum Ziel) und `gesetzeAndersBestimmt`. Ausgeschlossen (`nein`) nur, wenn ein anderer Weg rechtzeitig möglich ist und die Gesetze
    nichts anderes bestimmen; sonst `offen`. -/
def unmittelbarerZwangZulaessig (andereWegRechtzeitigMoeglich gesetzeAndersBestimmt : Wertung) : Wertung :=
  match andereWegRechtzeitigMoeglich, gesetzeAndersBestimmt with
  | .ja, .nein => .nein
  | _, _ => .offen

/-- § 4 Abs 1: Ersatzvornahme nach vorheriger Androhung. Notwendige Bedingung: `angedroht` (Eingabe). -/
def ersatzvornahmeZulaessig (angedroht : Wertung) : Wertung :=
  notwendig angedroht

/-- § 11 Abs 3: Der Beitrag zum Personal- und Sachaufwand darf 10 % der Barauslagen nicht übersteigen. Beträge in Cent;
    `beitrag * 10 ≤ barauslagen` ist die Kreuzmultiplikation. Nur eine Obergrenze: über 10 % `nein`, bis 10 % `offen` (nicht
    ausgeschlossen).
    * @key 10005772/p11/abs3/satz2 -/
def ersatzBeitragZulaessig (beitrag barauslagen : Nat) : Wertung :=
  if beitrag * 10 ≤ barauslagen then .offen else .nein

/-- § 11 Abs 4 Satz 2: Die Finanzierungskosten sind „jedenfalls angemessen“, wenn sie den Basiszinssatz um höchstens 2 Prozentpunkte
    übersteigen. Zinssätze in 1/100 Prozent (`basis`, `zins`); der Basiszinssatz kann negativ sein. Das ist eine hinreichende Bedingung: `ja`, wenn sie gilt; sonst
    `offen`, weil der Satz die Kosten nicht als unangemessen erklärt. Maßgebend ist der Basiszinssatz am Tag der Erlassung.
    * @key 10005772/p11/abs4/satz2 -/
def finanzierungskostenJedenfallsAngemessen (basis : Int) (zins : Nat) : Wertung :=
  if (zins : Int) ≤ basis + 200 then .ja else .offen

/-- § 10a Abs 3: Ist die Entscheidung des Verwaltungsgerichts am Tag `tag` rechtzeitig (eine Woche ab `eingang`, § 33 Abs 2 AVG über
    § 10 Abs 1, Lesart)? `offen`, wenn die Anhaltung vorher geendet hat, wenn § 10a noch nicht kundgemacht war (Eingang vor dem
    1. März 2022), und nach Ablauf
    der Woche, wenn ein Mängelauftrag die Frist gehemmt hat (Abs 3 Satz 2; die Dauer der Hemmung ist nicht gerechnet).
    * @key 10005772/p10a/abs3/satz1 -/
def entscheidungRechtzeitig (eingang tag : Datum) (anhaltungEndeVorher maengelauftrag : Bool) : Wertung :=
  let w := Fristende.rechtzeitigMitOderOhneVerschiebung (eingang.plusTage 7) tag
  if Datum.lt eingang fassungAb2022 || vorKundmachung2022 eingang || anhaltungEndeVorher then .offen
  else if maengelauftrag && w = .nein then .offen else w

/-! ## Beispiele und Sätze -/

/-- § 10a Abs 3: Für einen Eingang am 28. Februar 2022 verneint das Modell nichts, für einen am 1. März 2022 schon. -/
theorem entscheidung_kundmachung :
    entscheidungRechtzeitig ⟨2022, 2, 28⟩ ⟨2022, 4, 1⟩ false false = .offen ∧
    entscheidungRechtzeitig ⟨2022, 3, 1⟩ ⟨2022, 4, 1⟩ false false = .nein := by decide

/-- § 5 Abs 3: Am 31. Dezember 2021 galten 726 Euro, vor dem 5. Jänner 2008 nennt das Modell keinen Betrag. -/
theorem zwangsgeld_vor_2022 : zwangsgeldHoechstCent ⟨2021, 12, 31⟩ = some 72600 ∧ zwangsgeldHoechstCent ⟨2008, 1, 4⟩ = none := by decide

/-- Am 31. Dezember 2021 726 Euro, bis zur Kundmachung am 28. Februar 2022 kein Betrag, ab 1. März 2 000 Euro. -/
theorem zwangsgeld_grenze_2022 :
    zwangsgeldHoechstCent ⟨2021, 12, 31⟩ = some 72600 ∧ zwangsgeldHoechstCent ⟨2022, 1, 1⟩ = none ∧
    zwangsgeldHoechstCent ⟨2022, 2, 28⟩ = none ∧ zwangsgeldHoechstCent ⟨2022, 3, 1⟩ = some 200000 := by decide

/-- Vor der Kundmachung: 1 000 Euro sind `offen`, 2 000,01 Euro `nein`. -/
theorem zwangsgeld_vor_kundmachung :
    zwangsgeldBetragZulaessig ⟨2022, 1, 15⟩ 100000 .nein = .offen ∧
    zwangsgeldBetragZulaessig ⟨2022, 1, 15⟩ 200001 .nein = .nein ∧
    zwangsgeldBetragZulaessig ⟨2022, 1, 15⟩ 200001 .offen = .offen := by decide

/-- Nicht-Leerheit: 2 000 Euro je Fall sind ab 1. Jänner 2022 nicht ausgeschlossen (`offen`), 2 000,01 Euro `nein`. -/
theorem zwangsgeld_betrag_grenze :
    zwangsgeldBetragZulaessig ⟨2022, 3, 1⟩ 200000 .nein = .offen ∧
    zwangsgeldBetragZulaessig ⟨2022, 3, 1⟩ 200001 .nein = .nein := by decide

/-- Eine Verwaltungsvorschrift kann den Betrag anders bestimmen: dann ist ein Betrag über 2 000 Euro nicht `nein`, sondern `offen`. -/
theorem zwangsgeld_vorschrift_offen :
    zwangsgeldBetragZulaessig ⟨2022, 3, 1⟩ 300000 .ja = .offen := by decide

/-- Vor 2008 ist kein Betrag bekannt: `offen`, nicht `nein`. Ab 2008 gilt 726 Euro: 100 000 Cent sind nicht zulässig. -/
theorem zwangsgeld_vor_2022_offen :
    zwangsgeldBetragZulaessig ⟨2007, 6, 1⟩ 100000 .nein = .offen ∧ zwangsgeldBetragZulaessig ⟨2021, 6, 1⟩ 100000 .nein = .nein := by decide

/-- Die Haft ist ab dem 5. Jänner 2008 für eine Unterlassung vorgesehen (davor `offen`), für eine vertretbare Handlung nicht. -/
theorem haft_grenze_2008 :
    haftAlsZwangsmittelVorgesehen ⟨2008, 1, 4⟩ .unterlassung = .offen ∧
    haftAlsZwangsmittelVorgesehen ⟨2008, 1, 5⟩ .unterlassung = .ja ∧
    haftAlsZwangsmittelVorgesehen ⟨2026, 3, 1⟩ .vertretbareHandlung = .nein ∧
    haftAlsZwangsmittelVorgesehen ⟨2022, 1, 15⟩ .unterlassung = .offen ∧
    haftAlsZwangsmittelVorgesehen ⟨2022, 2, 28⟩ .unterlassung = .offen ∧
    haftAlsZwangsmittelVorgesehen ⟨2022, 3, 1⟩ .unterlassung = .ja := by decide

/-- Vier Wochen ab 1. März 2026: ein Ende am 29. März (28 Tage nach dem Beginn) ist nicht ausgeschlossen, am 30. März `nein`; bestimmt eine Verwaltungsvorschrift anderes, `offen`. -/
theorem haft_vier_wochen_grenze :
    haftDauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ .nein = .offen ∧ haftDauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ .nein = .nein ∧
    haftDauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ .ja = .offen ∧
    haftDauerZulaessig ⟨2007, 3, 1⟩ ⟨2007, 6, 1⟩ .nein = .offen := by decide

/-- Ein Jahr Gesamtdauer bei ununterbrochener Haft: Ende einen Tag nach dem Jahrestag `nein`; dieselbe Spanne mit
    Unterbrechungen ist `offen`, weil nur die Summe der Haftzeiten zählt. -/
theorem haft_jahr_grenze :
    haftGesamtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true = .offen ∧
    haftGesamtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ true = .nein ∧
    haftGesamtZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ false = .offen ∧
    haftGesamtZulaessig ⟨2019, 3, 1⟩ ⟨2019, 3, 1⟩ ⟨2027, 3, 2⟩ true = .offen := by decide

/-- Unverhältnismäßige Haft: seit 2022 `nein`, für Tage davor `offen`. -/
theorem haft_verhaeltnis_stichtag :
    haftAngedrohtZulaessig ⟨2022, 1, 1⟩ .nein = .nein ∧ haftAngedrohtZulaessig ⟨2021, 12, 31⟩ .nein = .offen := by decide

/-- § 10a Abs 4, Haft seit 1. März 2026: am 1. Juli noch nicht zu prüfen, am 2. Juli `offen`, ab 3. Juli schon; mit Beschwerde
    danach `offen`; für eine 2021 begonnene Haft `offen`. -/
theorem haft_ueberpruefung_grenze :
    ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ false = .nein ∧ ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 2⟩ false = .offen ∧
    ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 3⟩ false = .ja ∧ ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 3⟩ true = .offen ∧
    ueberpruefungFaellig ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true = .nein ∧
    ueberpruefungFaellig ⟨2021, 12, 31⟩ ⟨2022, 7, 2⟩ false = .offen := by
  decide

/-- § 5 Abs 4: eingetragene Personengesellschaften sind erfasst, Körperschaften des öffentlichen Rechts ausgenommen. -/
theorem geldstrafe_akteure :
    geldstrafeVorgesehen .natuerlichePerson = .ja ∧ geldstrafeVorgesehen .juristischePersonPrivatrecht = .ja ∧ geldstrafeVorgesehen .eingetragenePersonengesellschaft = .ja ∧
    geldstrafeVorgesehen .koerperschaftOeffentlichRecht = .nein := by decide

/-- § 5 Abs 2 Satz 4: Nach Erfüllung kein Vollzug mehr; solange nicht erfüllt, `offen`. -/
theorem vollzug_nach_erfuellung :
    vollzugZulaessig .ja = .nein ∧ vollzugZulaessig .nein = .offen ∧ vollzugZulaessig .offen = .offen := by decide

/-- § 2 Abs 2: Ist der Unterhalt gefährdet (`nein` bei „nicht gefährdet“), ist die Zwangseintreibung nicht zulässig; sonst bleibt sie `offen`. -/
theorem unterhalt_gefaehrdet : geldZwangZulaessig .nein = .nein ∧ geldZwangZulaessig .ja = .offen := by decide

/-- § 7: Ist ein anderer Weg rechtzeitig möglich, ist unmittelbarer Zwang nur dann ausgeschlossen, wenn die Gesetze nichts
    anderes bestimmen. -/
theorem unmittelbar_nur_ohne_anderen_weg :
    unmittelbarerZwangZulaessig .ja .nein = .nein ∧ unmittelbarerZwangZulaessig .ja .ja = .offen ∧
    unmittelbarerZwangZulaessig .ja .offen = .offen ∧ unmittelbarerZwangZulaessig .nein .nein = .offen := by decide

/-- § 11 Abs 3 an der Grenze: 10 % der Barauslagen (100 Cent von 1 000) nicht ausgeschlossen, 101 Cent nicht zulässig. -/
theorem ersatzbeitrag_grenze : ersatzBeitragZulaessig 100 1000 = .offen ∧ ersatzBeitragZulaessig 101 1000 = .nein := by decide

/-- § 11 Abs 4 Satz 2: Basiszins 1,25 %, Finanzierungskosten 3,25 % sind jedenfalls angemessen; 3,26 % nicht mehr „jedenfalls“. -/
theorem finanzierung_grenze :
    finanzierungskostenJedenfallsAngemessen 125 325 = .ja ∧ finanzierungskostenJedenfallsAngemessen 125 326 = .offen ∧
    finanzierungskostenJedenfallsAngemessen (-62) 138 = .ja ∧ finanzierungskostenJedenfallsAngemessen (-62) 200 = .offen := by decide

/-- Der Satz nennt nur eine hinreichende Bedingung: über der Grenze folgt daraus nichts Negatives (`offen`, nie `nein`). -/
theorem finanzierung_nie_nein (basis : Int) (zins : Nat) : finanzierungskostenJedenfallsAngemessen basis zins ≠ .nein := by
  unfold finanzierungskostenJedenfallsAngemessen
  split <;> simp

/-- Eine Woche ab Eingang: am siebten Tag noch rechtzeitig (wenn kein freier Tag das Ende verschiebt). Der 4. Juli 2026 ist ein Samstag,
    der 5. Juli ein Sonntag; ein Eingang am 27. Juni 2026 endet rechnerisch am 4. Juli und wird nach § 33 Abs 2 AVG auf den Montag
    verschoben: `offen` zwischen beiden Tagen. -/
theorem haft_entscheidung_wochenende :
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 3⟩ false false = .ja ∧
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 6⟩ false false = .offen ∧
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 7⟩ false false = .nein := by decide

/-- § 10a Abs 3 Satz 2 und § 13 Abs 8: Mit Mängelauftrag oder bei einem Eingang vor 2022 wird nach der Woche nichts verneint. -/
theorem entscheidung_hemmung_alt :
    entscheidungRechtzeitig ⟨2026, 6, 27⟩ ⟨2026, 7, 7⟩ false true = .offen ∧
    entscheidungRechtzeitig ⟨2021, 6, 1⟩ ⟨2021, 7, 1⟩ false false = .offen := by decide

end AustrianLawLean.VVG.Zwangsmittel
