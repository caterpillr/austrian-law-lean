import AustrianLawLean.Grundlagen.Wertung
/-!
# Tilgungsfristen (§§ 1 bis 5 TilgG 1972)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (eine spätere Fassung zum 1. Juni 2027 ist im RIS
nicht kundgemacht; `--datum 2027-06-01` liefert denselben Wortlaut). Tilgungsgesetz 1972,
Gesetzesnummer 10002226: § 1 (`NOR40270719`), § 2 (`NOR12029049`), § 3 (`NOR40270720`), § 4
(`NOR40270721`), § 4a (`NOR40270718`), § 5 (`NOR40105172`), § 7 (`NOR40270723`); am 30. Dezember 2026 geprüft:
derselbe Wortlaut zum 1. Jänner und 1. Juni 2027.

Zitate:
* **§ 1 Abs 1 TilgG:** „Die Tilgung gerichtlicher Verurteilungen tritt, sofern sie nicht
  ausgeschlossen ist (§ 5), mit Ablauf der Tilgungsfrist kraft Gesetzes ein.“
* **§ 2 Abs 1 und 2 TilgG:** „(1) Die Tilgungsfrist beginnt, sobald alle Freiheits- oder Geldstrafen
  und die mit Freiheitsentzug verbundenen vorbeugenden Maßnahmen vollzogen sind, als vollzogen gelten,
  nachgesehen worden sind oder nicht mehr vollzogen werden dürfen. (2) Ist keine Freiheits- oder
  Geldstrafe verhängt worden oder sind die verhängten Freiheits- oder Geldstrafen durch Anrechnung
  einer Vorhaft zur Gänze verbüßt und ist auch keine mit Freiheitsentziehung verbundene vorbeugende
  Maßnahme angeordnet worden, so beginnt die Frist mit Rechtskraft der Verurteilung.“
* **§ 3 Abs 1 TilgG:** „Ist jemand nur einmal verurteilt worden, so beträgt die Tilgungsfrist 1. drei
  Jahre, wenn er wegen Jugendstraftaten nach den §§ 12 oder 13 des Jugendgerichtsgesetzes 1988
  verurteilt worden ist, […] 2. fünf Jahre, wenn er zu einer höchstens einjährigen Freiheitsstrafe oder
  nur zu einer Geldstrafe oder weder zu einer Freiheitsstrafe noch zu einer Geldstrafe verurteilt
  worden ist […]; 3. zehn Jahre, wenn er zu einer Freiheitsstrafe von mehr als einem Jahr und höchstens
  drei Jahren verurteilt worden ist; 4. fünfzehn Jahre, wenn er zu einer mehr als dreijährigen
  Freiheitsstrafe verurteilt oder seine strafrechtliche Unterbringung in einem forensisch-therapeutischen
  Zentrum nach § 21 Abs. 1 des Strafgesetzbuches angeordnet worden ist.“
* **§ 3 Abs 2 und 3 TilgG:** „(2) Sind eine Freiheitsstrafe und eine Geldstrafe nebeneinander
  verhängt worden, so ist zur Berechnung der Tilgungsfrist die Ersatzfreiheitsstrafe zur
  Freiheitsstrafe hinzuzurechnen. (3) Bei Strafen die nicht auf ganze Monate lauten, ist der Monat mit
  dreißig Tagen zu berechnen.“
* **§ 4 Abs 1 bis 3 TilgG:** „(1) Wird jemand rechtskräftig verurteilt, bevor eine oder mehrere frühere
  Verurteilungen getilgt sind, so tritt die Tilgung aller Verurteilungen nur gemeinsam ein. (2) Die
  Tilgungsfrist ist im Falle des Abs. 1 unter Zugrundelegung der Summe der in allen noch nicht getilgten
  Verurteilungen verhängten Strafen nach § 3 zu bestimmen, sie muß aber mindestens die nach § 3
  bestimmte Einzelfrist, die am spätesten enden würde, um so viele Jahre übersteigen, als
  rechtskräftige und noch nicht getilgte Verurteilungen vorliegen. Die zuletzt rechtskräftig gewordene
  Verurteilung ist mitzuzählen. (3) Verurteilungen, bei denen die verhängte Freiheits- oder
  Ersatzfreiheitsstrafe oder deren Summe einen Monat nicht übersteigt, bewirken keine Verlängerung der
  Tilgungsfrist nach Abs. 2; ebensowenig werden ihre Tilgungsfristen durch andere Verurteilungen
  verlängert. Die Tilgung aller Verurteilungen tritt jedoch auch in diesem Fall nur gemeinsam ein
  (Abs. 1).“
* **§ 4 Abs 4 und 4a TilgG:** „(4) Die Tilgung der Anordnung der strafrechtlichen Unterbringung in einem
  forensisch-therapeutischen Zentrum nach § 21 Abs. 1 des Strafgesetzbuches tritt unabhängig davon ein,
  ob andere Verurteilungen vorliegen. Eine solche Anordnung hindert weder die Tilgung anderer
  Verurteilungen, noch bewirkt sie eine Verlängerung der Tilgungsfrist nach Abs. 2; ebensowenig wird die
  Tilgungsfrist einer solchen Anordnung durch andere Verurteilungen verlängert. (4a) Eine Verlängerung
  der Tilgungsfrist gemäß § 4a hindert weder die Tilgung anderer Verurteilungen, noch bewirkt sie eine
  Verlängerung der Tilgungsfrist anderer noch nicht getilgter Verurteilungen nach Abs. 2.“
* **§ 4a Abs 1 bis 3 TilgG:** „(1) Im Fall einer Verurteilung wegen einer strafbaren Handlung nach den
  §§ 201, 202, 205, 205a, 206, 207, 207a oder 207b StGB zu einer unbedingten Freiheitsstrafe oder im
  Fall einer Anordnung einer strafrechtlichen Unterbringung gemäß § 21 Abs. 1 StGB wegen einer solchen
  Tat verlängert sich die Tilgungsfrist (§ 3) um das Einfache. (2) Im Fall einer Verurteilung wegen
  einer sonstigen im 10. Abschnitt des Besonderen Teils des StGB bezeichneten strafbaren Handlung zu
  einer unbedingten Freiheitsstrafe oder im Fall einer Anordnung einer strafrechtlichen Unterbringung
  gemäß § 21 Abs. 1 StGB wegen einer solchen Tat verlängert sich die Tilgungsfrist (§ 3) um die
  Hälfte. (3) Das erkennende Gericht hat auf Antrag des Verurteilten zu prüfen, ob unter
  Berücksichtigung der gesamten Umstände, insbesondere der Persönlichkeit des Täters und seiner
  Entwicklung die Verlängerung der Tilgung gemäß Abs. 1 oder 2 zu beenden ist. […]“
* **§ 5 Abs 1 und 2 TilgG:** „(1) Verurteilungen zu lebenslanger Freiheitsstrafe werden nicht getilgt
  und schließen auch die Tilgung aller anderen Verurteilungen aus. (2) Verurteilungen wegen einer im
  10. Abschnitt des Besonderen Teils des StGB bezeichneten strafbaren Handlung zu einer Freiheitsstrafe
  von mehr als fünf Jahren werden nicht getilgt. Das erkennende Gericht hat auf Antrag des Verurteilten
  zu prüfen, ob unter Berücksichtigung der gesamten Umstände, insbesondere der Persönlichkeit des
  Täters und seiner Entwicklung die Tilgbarkeit auszusprechen ist. […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TilgG §3"` und `"TilgG 1972 §3"`, `"TilgG 1972 §4"` bei `Justiz`
sowie `"TilgG 1972 §4"` bei `Vwgh` (11 Treffer, Staatsbürgerschaft und Fremdenrecht; im Review vom
5. Dezember 2026 nachgetragen). Beim OGH gibt es zu §§ 3 und 4 TilgG 1972 keine Rechtssätze; die
gefundenen (RS0075942, RS0075944, RS0075946 u. a.) betreffen das Tilgungsgesetz 1951 und werden hier
nicht verwendet. Beim VwGH steht im Wortlaut des Rechtssatzes (VwGH 19. 2. 2004, 2000/20/0396,
ECLI:AT:VWGH:2004:2000200396.X03, Waffenpass, mehrere Verurteilungen): »die gemeinsame Tilgung all dieser Verurteilungen zufolge § 4 Abs. 2 Tilgungsgesetz jedenfalls nicht vor dem Ablauf jener Einzelfrist eintritt, die am spätesten enden würde«; maßgeblich sei der Ablauf der Tilgungsfrist der jüngsten Verurteilung, die »mit dem Vollzug dieser Verurteilung […] begann«. Das stützt
`fristLange_ueber_einzel` und die Annahme 4 (Anwendung auf einen Einzelfall; keine Aussage zum
Beginn, wenn eine frühere Verurteilung später vollzogen ist). Zum Beginn bei mehreren Verurteilungen
steht im Rechtssatz RS0126445 (OGH 10. 11. 2010, 15 Os 105/10w, Verurteilungen im Verhältnis des § 31 StGB, § 4 Abs 5 TilgG): Das Gesetz »setzt […] den Beginn der Tilgungsfrist einheitlich mit dem
Zeitpunkt fest, zu dem alle Freiheits- oder Geldstrafen und die mit Freiheitsentzug verbundenen
vorbeugenden Maßnahmen vollzogen sind, als vollzogen gelten, nachgesehen worden sind oder nicht mehr
vollzogen werden dürfen (§ 2 Abs 1 TilgG)«. Das ist eine **Analogie** für Annahme 4: Die Entscheidung
betrifft eine Zusatzstrafe nach § 31 StGB (spätere Verurteilung auch später vollzogen), nicht den Fall
des § 4 Abs 1, dass die frühere Verurteilung später vollzogen wird (Issue 74, offen).
Abgefragt (Issue #74, Stand 10. 12. 2026): RIS-OGD Judikatur bei Vwgh zu „TilgG 1972 §2“ (9 Treffer) und
„TilgG 1972 §4“ (11 Treffer, Rechtssätze mit Text gelesen) sowie Volltextsuche ‚Tilgungsgesetz‘ (Vwgh 13,
Justiz 1 Treffer) und ‚Tilgungsfrist‘ (Vwgh 34, Justiz 18 Rechtssätze); kein Rechtssatz betrifft den Fall,
dass die frühere Verurteilung später vollzogen wird. In VwGH 2000/20/0396 (RS X03) beginnt die
Frist mit dem Vollzug der jüngsten Verurteilung (7. 3. 1997), die älteste stammt von 1988; die Entscheidung
sagt aber nicht, dass der Beginn der späteste ist, wenn die ältere später endet. Das Beispiel
`spaeterer_vollzug_der_fruehen_beispiel` zeigt die Lesart an Monat 50 und Monat 41. Zu § 5 Abs 2
und anderen Verurteilungen (Issue 73) gibt es keine Entscheidung: `ris.py judikatur` zu `TilgG §5`
und `TilgG 1972 §5` liefert bei Justiz, VwGH und VfGH nur drei Rechtssätze zum Tilgungsgesetz 1951
(RS0075956, RS0075962, RS0075965). VwGH 18. 3. 1992, 91/01/0189 (RS 1) nennt § 4 Abs 1 TilgG „den
für alle Verurteilungen ohne jede Ausnahme geltenden Grundsatz“ der gemeinsamen Tilgung (zur
Geringfügigkeit nach Abs 3, vor den späteren Abs 4 und 4a); § 5 Abs 2 kommt dort nicht vor.
Zu § 1 (Folgen der Tilgung) siehe `TilgG/Anschluss.lean`.

## Befunde

* **Gemeinsame Tilgung (`zweite_verurteilung_verschiebt_tilgung`):** Eine zweite Verurteilung, die
  rechtskräftig wird, bevor die erste getilgt ist, verschiebt die Tilgung beider: Im Beispiel (nach dem
  Muster von Anton, Fall 6.11, aber mit 50 statt 30 Tagen Ersatzfreiheitsstrafe, also nicht
  geringfügig) wäre die erste Verurteilung allein nach 60 Monaten getilgt, durch die zweite erst nach
  125 Monaten, gerechnet ab der Rechtskraft der ersten.
* **Mindestens so viele Jahre mehr (`fristLange_ueber_einzel`):** Bei mindestens zwei nicht
  geringfügigen Verurteilungen übersteigt die gemeinsame Frist die späteste Einzelfrist stets um
  mindestens so viele Jahre, wie Verurteilungen vorliegen (§ 4 Abs 2).
* **Ein Monat ist die Grenze (`kurze_verlaengern_nicht`):** Verurteilungen mit höchstens 30 Tagen
  Freiheits- oder Ersatzfreiheitsstrafe verlängern die Frist der übrigen nicht (§ 4 Abs 3); sie
  werden aber gemeinsam getilgt.
* **Untilgbares blockiert die Gruppe (`untilgbar_blockiert_gruppe`):** Eine lebenslange Freiheitsstrafe
  schließt die Tilgung aller anderen Verurteilungen aus (§ 5 Abs 1). Dasselbe gilt im Modell für eine
  untilgbare Verurteilung nach § 5 Abs 2, weil alle Verurteilungen „nur gemeinsam“ getilgt werden
  (**Lesart**, Anwendung von § 4 Abs 1; Issue 73). Für diese Lesart spricht: § 4 Abs 1 gilt nach
  VwGH 91/01/0189 ohne Ausnahme, und die Novelle BGBl. I Nr. 40/2009, die § 5 Abs 2 einfügte, schuf
  zugleich § 4 Abs 4a (Verlängerung nach § 4a hindert die Tilgung anderer Verurteilungen nicht),
  aber keine solche Ausnahme für § 5 Abs 2 (AB 106 BlgNR XXIV. GP, Gesetzestext Art VIII Z 1 und 3;
  die Erläuterungen zu § 5 sagen nur, die Tilgung solle bei Sexualdelikten ausgeschlossen werden, „bei
  denen das Gericht schon in der Strafbemessung ein besonders schweres Unwerturteil zum Ausdruck
  gebracht hat“). Dagegen kann sprechen, dass nur § 5 Abs 1 ausdrücklich auch „die Tilgung aller
  anderen Verurteilungen“ ausschließt; Abs 2 sagt dazu nichts. Entschieden ist die Frage nicht.
  Abgefragt (Issue #73, Stand 9. 12. 2026): RIS-OGD Judikatur bei Justiz, Vwgh, Vfgh, Bvwg und Lvwg mit
  der Norm „TilgG 1972 §5 Abs2“ (0 Treffer) und Volltextsuche „Tilgungsgesetz untilgbar“ und
  „Tilgungsgesetz § 5“ bei Justiz und Vwgh (kein Treffer zu § 5 Abs 2; VwGH Ra 2023/03/0150 vom
  13. 12. 2024 betrifft § 5 Abs 2 Z 1 GütbefG, nicht das TilgG); Normfassung vom 1. 6. 2009
  (BGBl. I Nr. 40/2009) wortgleich mit der geltenden.
  Das gilt auch, wenn die untilgbare Verurteilung zugleich unbedingt und nach § 4a verlängert ist
  (dann ist sie nicht „eigenständig“ im Sinn von § 4a Abs 4a).
* **Verlängerte Verurteilung läuft für sich (`eigenstaendig`, Lesart):** § 4 Abs 4a nimmt nach dem Wortlaut nur die
  „Verlängerung der Tilgungsfrist gemäß § 4a“ aus, nicht wie Abs 4 die Verurteilung selbst. Das Modell stellt beide gleich.
  Dafür spricht AB 106 BlgNR XXIV. GP zu Art VIII Z 1 (Klarstellung „in Anlehnung an die tilgungsrechtlichen Vorschriften“ zu
  § 21 Abs 1 StGB); dagegen der Wortlaut und § 4 Abs 1 („nur gemeinsam“). Nach der Gegenlesart werden die anderen
  Verurteilungen später getilgt, als das Modell sagt. Entschieden ist die Frage nach unserer Suche nicht.
* **Zeit tilgt nur vorwärts (`getilgt_monoton`):** Was getilgt ist, bleibt es.
* **Unbescholten erst, wenn alles getilgt ist (`ungetilgte_verhindert_unbescholtenheit`):** § 1 Abs 4.

**Annahmen:** (1) Zeitpunkte sind ganze Monate seit einem beliebigen Bezugspunkt; die Frist von
`j` Jahren endet im Modell nach `12 * j` Monaten, und „getilgt“ heißt: Monat des Ablaufs höchstens der
betrachtete Monat. Tagesgenaue Berechnung ist nicht modelliert. (2) Strafen sind in Tagen angegeben,
ein Monat hat 30 Tage (§ 3 Abs 3), ein Jahr 360 Tage. (3) Die Liste der gleichzeitigen Verurteilungen
(`vs`) enthält alle Verurteilungen, die noch nicht getilgt waren, als die letzte rechtskräftig wurde;
`vorherUngetilgt` hilft beim Aufstellen. (4) Der gemeinsame Beginn ist der späteste Beginn der
Einzelverurteilungen (Auslegung von § 2 Abs 1 „alle … Strafen“, kein Wortlaut für mehrere
Verurteilungen; vgl. VwGH 2000/20/0396 und OGH RS0126445 oben, Analogie). (5) Die „Summe der … verhängten Strafen“ (§ 4 Abs 2)
zählt je Verurteilung die Freiheitsstrafe samt Ersatzfreiheitsstrafe nur, wenn beide nebeneinander
verhängt wurden (§ 3 Abs 2); die Ersatzfreiheitsstrafe einer allein verhängten Geldstrafe zählt in der
Summe nicht (Lesart, keine Rechtsprechung gefunden).

## Nicht modelliert

* § 7 Abs 5 (Löschung auf Mitteilung), § 7 Abs 2 auf den Tag (hier in Monaten), das Ende der Frist nach § 3 Abs 1 Z 1
  (endgültiges Absehen nach § 13 JGG), Verfallsersatz- und Wertersatzstrafen (§ 2 Abs 3), ‚nur Jugendstraftaten‘ bei
  mehreren Verurteilungen (§ 4 Abs 2 rechnet im Modell wie bisher nach der Strafsumme, die längere Frist).
* Das Zusammentreffen mehrerer nach § 4a verlängerter Verurteilungen untereinander (nach AB 106 BlgNR XXIV. GP zu § 4 Abs 4a von
  der Ausnahme „ausgenommen“; das Modell rechnet auch sie je für sich), die Gruppenbildung
  nach § 4 Abs 5 (Verhältnis des § 265 StPO, Auslandsurteil wegen derselben Tat), die Berechnung des
  Verlängerungsantrags nach § 4a Abs 3 und § 5 Abs 2 (Gericht entscheidet; im Modell ein Parameter).
* Ob eine Verurteilung im Einzelnen Vollzug braucht oder wann „als vollzogen gelten“ (§ 2 Abs 1):
  `Vollzug` ist ein Parameter. Löschung durch das Strafregisteramt (§ 1 Abs 1 und Strafregistergesetz).
* Diversion (`StPO/Diversion.lean`, § 35 SMG in `SMG/Ruecktritt.lean`) und die Verbandsgeldbuße
  (`VbVG/`) sind keine Verurteilung einer Person im Sinn dieses Gesetzes (kein Schuldspruch); sie
  erzeugen im Modell keine `Verurteilung` und damit keine Tilgungsfrist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 5, 7 TilgG 1972 | `zweite_verurteilung_verschiebt_tilgung`, `fristLange_ueber_einzel`, `kurze_verlaengern_nicht`, `untilgbar_blockiert_gruppe`, `getilgt_monoton`

namespace AustrianLawLean.TilgG.Tilgungsfrist

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Vollzugsstand einer Verurteilung für den Beginn der Tilgungsfrist (§ 2 Abs 1 und 2 TilgG). -/
inductive Vollzug where
  /-- § 2 Abs 2: keine Freiheits- oder Geldstrafe (mehr) zu vollziehen und keine freiheitsentziehende
      vorbeugende Maßnahme; die Frist beginnt mit der Rechtskraft. -/
  | keinVollzug
  /-- § 2 Abs 1: alle Strafen und Maßnahmen sind im angegebenen Monat vollzogen, gelten als vollzogen,
      sind nachgesehen oder dürfen nicht mehr vollzogen werden. -/
  | beendetIm (monat : Nat)
  /-- Noch nicht alles vollzogen: die Tilgungsfrist hat noch nicht begonnen. -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis der Tilgungsrechnung. Ehrlich: „nie“ und „noch nicht begonnen“ sind keine Zeitpunkte. -/
inductive Ende where
  /-- Die Verurteilung wird nicht getilgt (§ 5). -/
  | nie
  /-- Die Tilgungsfrist hat noch nicht begonnen (§ 2 Abs 1: es ist noch nicht alles vollzogen). -/
  | nochNichtBegonnen
  /-- Die Tilgung tritt mit Ablauf der Frist im angegebenen Monat ein (§ 1 Abs 1). -/
  | am (monat : Nat)
  deriving DecidableEq, Repr

/-- Art der strafbaren Handlung für § 4a und § 5 Abs 2. -/
inductive Deliktgruppe where
  /-- Weder 10. Abschnitt des Besonderen Teils des StGB noch sonst von § 4a erfasst. -/
  | sonstige
  /-- § 4a Abs 1: §§ 201, 202, 205, 205a, 206, 207, 207a oder 207b StGB. -/
  | sexualliste
  /-- § 4a Abs 2: sonstige strafbare Handlung des 10. Abschnitts des Besonderen Teils des StGB. -/
  | zehnterAbschnittSonst
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung, soweit das Tilgungsgesetz sie braucht. Strafen in Tagen
    (ein Monat 30 Tage, § 3 Abs 3), Zeitpunkte in Monaten. -/
structure Verurteilung where
  /-- Monat der Rechtskraft. -/
  rechtskraft : Nat
  /-- Verhängte Freiheitsstrafe in Tagen (bedingt oder unbedingt), 0 wenn keine. -/
  freiheitTage : Nat := 0
  /-- Ersatzfreiheitsstrafe einer Geldstrafe in Tagen, 0 wenn keine Geldstrafe. -/
  ersatzTage : Nat := 0
  /-- Geldstrafe in Tagessätzen, 0 wenn keine in Tagessätzen bemessene Geldstrafe. Das
      Tilgungsgesetz selbst braucht sie nicht; der Anschluss an § 13 GewO schon. -/
  tagessaetze : Nat := 0
  /-- § 4a: die Freiheitsstrafe ist (zur Gänze) unbedingt. -/
  unbedingt : Bool := false
  /-- § 5 Abs 1: lebenslange Freiheitsstrafe. -/
  lebenslang : Bool := false
  /-- § 3 Abs 1 Z 4, § 4 Abs 4: Anordnung der Unterbringung nach § 21 Abs 1 StGB. -/
  unterbringung : Bool := false
  /-- § 3 Abs 1 Z 1: Jugendstraftaten nach §§ 12 oder 13 JGG 1988. -/
  jugendAbsehenOderVorbehalt : Bool := false
  /-- § 3 Abs 1 Z 2 letzter Halbsatz: nur wegen Jugendstraftaten verurteilt (außerhalb der Z 1). -/
  nurJugend : Wertung := .offen
  /-- § 9 Abs 1g: Das Urteil wurde vor dem 1. Juni 2009 ausgesprochen; dann gelten §§ 4a und 5 Abs 2 nicht. -/
  vorJuni2009 : Wertung := .offen
  /-- § 4a, § 5 Abs 2. -/
  gruppe : Deliktgruppe := .sonstige
  /-- § 5 Abs 2 Satz 2: Das Gericht hat die Tilgbarkeit ausgesprochen. -/
  tilgbarkeitAusgesprochen : Bool := false
  /-- § 4a Abs 3: Das Gericht hat die Verlängerung beendet. -/
  verlaengerungBeendet : Bool := false
  /-- § 6 Abs 2 Z 2: Die Verurteilung erfolgte nur wegen Taten vor Vollendung des 21. Lebensjahres. -/
  nurTatenVor21 : Bool := false
  /-- § 6 Abs 3: Monat der Rechtskraft der bedingten Nachsicht oder der bedingten Entlassung. -/
  bedingtAb : Option Nat := none
  /-- Vollzugsstand (§ 2). -/
  vollzug : Vollzug := .keinVollzug
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 2: Beginn der Tilgungsfrist (Monat); `none`, solange nicht alles vollzogen ist. Der
    Beginn liegt nie vor der Rechtskraft. -/
def beginn (v : Verurteilung) : Option Nat :=
  match v.vollzug with
  | .keinVollzug => some v.rechtskraft
  | .beendetIm m => some (max v.rechtskraft m)
  | .offen => none

/-- Strafmaß in Tagen für die Stufen des § 3: Freiheitsstrafe; sind Freiheits- und Geldstrafe
    nebeneinander verhängt, wird die Ersatzfreiheitsstrafe hinzugerechnet (§ 3 Abs 2). Eine
    Geldstrafe allein zählt 0 (Z 2: „nur zu einer Geldstrafe“). -/
def strafmass (v : Verurteilung) : Nat :=
  if 0 < v.freiheitTage then v.freiheitTage + v.ersatzTage else 0

/-- Freiheits- und Ersatzfreiheitsstrafe oder deren Summe in Tagen (§ 4 Abs 3, § 6 Abs 2). -/
def freiheitUndErsatz (v : Verurteilung) : Nat := v.freiheitTage + v.ersatzTage

/-- § 3 Abs 1: Tilgungsfrist in Jahren für ein Strafmaß in Tagen. Z 1 (Jugendstraftaten nach §§ 12, 13
    JGG) drei Jahre; Z 4 fünfzehn Jahre bei mehr als drei Jahren Freiheitsstrafe oder Unterbringung;
    Z 3 zehn Jahre bei mehr als einem Jahr; sonst Z 2 fünf Jahre. Drei Jahre sind 1080 Tage, ein Jahr
    360 Tage (Annahme 2). -/
def basisJahre (jugend unterbringung : Bool) (tage : Nat) : Nat :=
  if jugend then 3
  else if unterbringung || 1080 < tage then 15
  else if 360 < tage then 10
  else 5

/-- Steht fest, dass das Urteil vor dem 1. Juni 2009 ausgesprochen wurde? Offen zählt nicht: Es bleiben die strengeren Regeln. -/
def vorJuni2009Festgestellt (v : Verurteilung) : Bool := v.vorJuni2009 == .ja

/-- Die Einzelverurteilung ist untilgbar: § 5 Abs 1 (lebenslang) oder § 5 Abs 2 (10. Abschnitt, mehr
    als fünf Jahre = 1800 Tage Freiheitsstrafe), außer das Gericht hat die Tilgbarkeit ausgesprochen.
    § 5 Abs 2 gilt erst für Urteile ab dem 1. Juni 2009 (§ 9 Abs 1g). -/
def untilgbar (v : Verurteilung) : Bool :=
  v.lebenslang ||
    (!vorJuni2009Festgestellt v && decide (v.gruppe ≠ .sonstige) && decide (1800 < v.freiheitTage) && !v.tilgbarkeitAusgesprochen)

/-- § 4a Abs 1 bis 3: Die Verlängerung wirkt (unbedingte Freiheitsstrafe oder Unterbringung wegen einer
    Tat des 10. Abschnitts, Gericht hat sie nicht beendet). § 4a gilt erst für Urteile ab dem 1. Juni 2009 (§ 9 Abs 1g). -/
def verlaengerungAktiv (v : Verurteilung) : Bool :=
  !vorJuni2009Festgestellt v && (v.unbedingt || v.unterbringung) && decide (v.gruppe ≠ .sonstige) && !v.verlaengerungBeendet

/-- Steht fest, dass nur Jugendstraftaten abgeurteilt wurden? Offen zählt nicht: Es bleibt die längere Frist. -/
def nurJugendFestgestellt (v : Verurteilung) : Bool := v.nurJugend == .ja

/-- § 3 Abs 1: Grundfrist in Jahren für eine einzelne Verurteilung. Z 2 letzter Halbsatz: ‚außer im Falle der Z 1 nur wegen
    Jugendstraftaten‘ sind es fünf Jahre, gleich wie hoch die Strafe ist; bei Unterbringung bleibt es vorsichtig bei Z 4. -/
def grundfristJahre (v : Verurteilung) : Nat :=
  if nurJugendFestgestellt v && !v.jugendAbsehenOderVorbehalt && !v.unterbringung then 5
  else basisJahre v.jugendAbsehenOderVorbehalt v.unterbringung (strafmass v)

/-- § 3 mit § 4a: Einzelfrist in Monaten. Sexualliste: um das Einfache, also doppelt; sonstiger 10.
    Abschnitt: um die Hälfte. -/
def einzelfristMonate (v : Verurteilung) : Nat :=
  let b := 12 * grundfristJahre v
  if verlaengerungAktiv v then
    match v.gruppe with
    | .sexualliste => b + b
    | .zehnterAbschnittSonst => b + b / 2
    | .sonstige => b
  else b

/-- Ende der Einzelfrist, ohne andere Verurteilungen (§ 3, § 5). -/
def einzelEnde (v : Verurteilung) : Ende :=
  if untilgbar v then .nie
  else match beginn v with
    | none => .nochNichtBegonnen
    | some b => .am (b + einzelfristMonate v)

/-- § 4 Abs 4 und 4a: Diese Verurteilung wird unabhängig von anderen getilgt (Unterbringung, wirksame
    Verlängerung nach § 4a; Letzteres ist eine Lesart, siehe oben). Eine untilgbare Verurteilung (§ 5) ist nie eigenständig: Sie blockiert die
    Gruppe (§ 5 Abs 1 ausdrücklich, Abs 2 als Anwendung von § 4 Abs 1), auch wenn sie zugleich
    unbedingt verhängt und nach § 4a verlängert wäre. -/
def eigenstaendig (v : Verurteilung) : Bool := (v.unterbringung || verlaengerungAktiv v) && !untilgbar v

/-- § 4 Abs 3: höchstens ein Monat (30 Tage) Freiheits- oder Ersatzfreiheitsstrafe oder deren Summe. -/
def geringfuegig (v : Verurteilung) : Bool := decide (freiheitUndErsatz v ≤ 30)

/-- Summe der Strafmaße (§ 4 Abs 2: „Summe der … verhängten Strafen“). -/
def summeStrafmass (vs : List Verurteilung) : Nat := (vs.map strafmass).foldl (· + ·) 0

/-- Frist (Monate) der Einzelfrist, die am spätesten enden würde (§ 4 Abs 2 Halbsatz 2). Erst
    aufrufen, wenn alle Fristen begonnen haben. -/
def spaetesteEinzelfrist (vs : List Verurteilung) : Nat :=
  (vs.foldl (fun (acc : Nat × Nat) v =>
    let e := (beginn v).getD 0 + einzelfristMonate v
    if acc.1 ≤ e then (e, einzelfristMonate v) else acc) (0, 0)).2

/-- § 4 Abs 2: gemeinsame Frist (Monate) der nicht geringfügigen Verurteilungen. Bei einer einzigen
    gilt ihre Einzelfrist; bei mehreren das Größere aus der Frist für die Summe der Strafen nach § 3
    und der spätesten Einzelfrist plus so vielen Jahren, wie Verurteilungen vorliegen. -/
def fristLange : List Verurteilung → Nat
  | [] => 0
  | [v] => einzelfristMonate v
  | vs => max (12 * basisJahre false false (summeStrafmass vs))
              (spaetesteEinzelfrist vs + 12 * vs.length)

/-- Spätester Beginn in der Liste (Annahme 4). -/
def beginnMax (vs : List Verurteilung) : Nat :=
  vs.foldl (fun a v => max a ((beginn v).getD 0)) 0

/-- § 4 Abs 1 bis 3: Ende der gemeinsamen Tilgung einer Gruppe von Verurteilungen, die nur gemeinsam
    getilgt werden. Die geringfügigen (§ 4 Abs 3) zählen nicht für die Verlängerung, haben jeweils
    ihre Einzelfrist, werden aber gemeinsam getilgt: Das Ende ist das späteste Ende. Eine untilgbare
    Verurteilung (§ 5) macht alle unvertilgbar (Anwendung von § 4 Abs 1). -/
def gemeinsamesEnde (vs : List Verurteilung) : Ende :=
  if vs.any untilgbar then .nie
  else if vs.any (fun v => (beginn v).isNone) then .nochNichtBegonnen
  else
    let lange := vs.filter (fun v => !geringfuegig v)
    let kurze := vs.filter geringfuegig
    let endeLange := if lange.isEmpty then 0 else beginnMax lange + fristLange lange
    let endeKurze := kurze.foldl (fun a v => max a ((beginn v).getD 0 + einzelfristMonate v)) 0
    .am (max endeLange endeKurze)

/-- Ende der Tilgung von `v` in der Verurteilungsliste `vs` (§ 4). Eigenständige Verurteilungen
    (§ 4 Abs 4, 4a) laufen für sich, die übrigen gemeinsam. -/
def tilgungsende (vs : List Verurteilung) (v : Verurteilung) : Ende :=
  if eigenstaendig v then einzelEnde v
  else gemeinsamesEnde (vs.filter (fun w => !eigenstaendig w))

/-- § 1 Abs 1: `v` ist im Monat `jetzt` getilgt (Tilgung kraft Gesetzes mit Ablauf der Frist). -/
def getilgt (jetzt : Nat) (vs : List Verurteilung) (v : Verurteilung) : Bool :=
  match tilgungsende vs v with
  | .am e => decide (e ≤ jetzt)
  | _ => false

/-- § 1 Abs 4 Satz 1: Der Verurteilte gilt als gerichtlich unbescholten, wenn jede seiner
    Verurteilungen getilgt ist („soweit dem nicht eine andere noch ungetilgte Verurteilung
    entgegensteht“). Ohne jede Verurteilung gilt er ohnehin als unbescholten. -/
def gerichtlichUnbescholten (jetzt : Nat) (vs : List Verurteilung) : Bool :=
  vs.all (getilgt jetzt vs)

/-- § 4 Abs 1: Die spätere Verurteilung wird rechtskräftig, bevor die frühere getilgt ist. Sie bilden
    dann eine Gruppe. -/
def vorherUngetilgt (frueher spaeter : Verurteilung) : Bool :=
  match einzelEnde frueher with
  | .am e => decide (spaeter.rechtskraft < e)
  | _ => true

/-! ## Ausländische Verurteilungen (§ 7) -/

/-- § 7 Abs 1: Eine ausländische Verurteilung steht einer inländischen gleich, wenn die Tat auch nach österreichischem Recht
    gerichtlich strafbar ist und das Verfahren den Grundsätzen des Art 6 EMRK entsprach. -/
def auslandGleich (auchHierStrafbar faires : Wertung) : Wertung := Wertung.und auchHierStrafbar faires

/-- § 7 Abs 2: Die Frist beginnt mit dem Tag der Rechtskraft zuzüglich der Dauer der Freiheits- oder Ersatzfreiheitsstrafe
    (hier in Monaten); ohne eine solche mit der Rechtskraft. -/
def auslandBeginn (rechtskraftMonat strafMonate : Nat) : Nat := rechtskraftMonat + strafMonate

/-- § 7 Abs 3 und 4: Getilgt gilt sie auch, wenn sie dort getilgt ist und eine öffentliche Urkunde das bescheinigt; nicht bei
    Taten der §§ 4a, 5 Abs 2. `offen`, wo diese Tilgung dort nicht feststeht. -/
def auslandDortGetilgt (sexualtat : Bool) (dortGetilgt urkunde : Wertung) : Wertung :=
  if sexualtat then .nein else Wertung.und dortGetilgt urkunde

/-- § 7: Grenzfälle. Ohne beides kein ‚ja‘, ohne Strafe Beginn mit der Rechtskraft, bei Sexualtaten hilft die Tilgung dort nie. -/
theorem ausland_beispiele :
    auslandGleich .ja .ja = .ja ∧ auslandGleich .ja .nein = .nein ∧ auslandGleich .nein .ja = .nein ∧ auslandGleich .offen .ja = .offen ∧
    auslandBeginn 10 8 = 18 ∧ auslandBeginn 10 0 = 10 ∧
    auslandDortGetilgt false .ja .ja = .ja ∧ auslandDortGetilgt false .ja .nein = .nein ∧ auslandDortGetilgt true .ja .ja = .nein := by
  decide

/-- § 3 Abs 1 Z 2: Nur wegen Jugendstraftaten: fünf Jahre auch bei zwei oder vier Jahren Strafe; die Z 1 bleibt bei drei. -/
theorem nurJugend_fuenf_jahre :
    einzelfristMonate { rechtskraft := 0, freiheitTage := 720, nurJugend := .ja } = 60 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1440, nurJugend := .ja } = 60 ∧
    einzelfristMonate { rechtskraft := 0, freiheitTage := 1440 } = 180 ∧
    einzelfristMonate { rechtskraft := 0, jugendAbsehenOderVorbehalt := true, nurJugend := .ja } = 36 ∧
    einzelfristMonate { rechtskraft := 0, unterbringung := true, nurJugend := .ja } = 180 ∧
    einzelfristMonate { rechtskraft := 0, ersatzTage := 1200 } = 60 := by
  decide

/-- § 9 Abs 1g: Ein Urteil von vor dem 1. Juni 2009 wegen einer Sexualstraftat mit sechs Jahren unbedingter Haft wird nach 15 Jahren
    getilgt; steht das Datum nicht fest, bleibt es bei ‚nie‘ und bei der Verlängerung. -/
theorem vor_juni_2009_beispiel :
    let v : Verurteilung := { rechtskraft := 0, freiheitTage := 2160, unbedingt := true, gruppe := .sexualliste }
    einzelEnde { v with vorJuni2009 := .ja } = .am 180 ∧ einzelEnde v = .nie ∧ einzelEnde { v with vorJuni2009 := .nein } = .nie ∧
    einzelEnde { v with freiheitTage := 720, vorJuni2009 := .ja } = .am 120 ∧
    einzelEnde { v with freiheitTage := 720 } = .am 240 ∧
    untilgbar { v with vorJuni2009 := .ja, lebenslang := true } = true := by
  decide

/-! ## Beispiele und Sätze -/

/-- Eine einzige Verurteilung: 8 Monate bedingt (240 Tage), Rechtskraft im Monat 0, Beginn sofort:
    fünf Jahre. 14 Monate: zehn Jahre. Vier Jahre: fünfzehn Jahre. Nur Geldstrafe mit hoher
    Ersatzfreiheitsstrafe: fünf Jahre. Jugend nach § 13 JGG: drei Jahre. -/
example :
    einzelEnde { rechtskraft := 0, freiheitTage := 240 } = .am 60 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 420 } = .am 120 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 1440 } = .am 180 ∧
    einzelEnde { rechtskraft := 0, tagessaetze := 300, ersatzTage := 150 } = .am 60 ∧
    einzelEnde { rechtskraft := 0, jugendAbsehenOderVorbehalt := true } = .am 36 ∧
    einzelEnde { rechtskraft := 0, unterbringung := true } = .am 180 := by
  decide

/-- Grenzen: genau ein Jahr (360 Tage) sind fünf, ein Tag mehr zehn Jahre; genau drei Jahre
    (1080 Tage) zehn, ein Tag mehr fünfzehn Jahre; Ersatzfreiheitsstrafe wird nur neben einer
    Freiheitsstrafe hinzugerechnet. -/
example :
    einzelEnde { rechtskraft := 0, freiheitTage := 360 } = .am 60 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 361 } = .am 120 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 1080 } = .am 120 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 1081 } = .am 180 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 300, ersatzTage := 100 } = .am 120 := by
  decide

/-- Beginn: ohne Vollzug mit der Rechtskraft; nach Vollzug im Monat 12 mit diesem Monat; solange
    nicht vollzogen noch nicht begonnen. -/
example :
    einzelEnde { rechtskraft := 3, freiheitTage := 90, vollzug := .keinVollzug } = .am 63 ∧
    einzelEnde { rechtskraft := 3, freiheitTage := 90, unbedingt := true, vollzug := .beendetIm 12 }
      = .am 72 ∧
    einzelEnde { rechtskraft := 3, freiheitTage := 90, vollzug := .offen } = .nochNichtBegonnen := by
  decide

/-- Verlängerung: unbedingte zwei Jahre wegen § 202 StGB (Sexualliste) verdoppeln die zehn Jahre auf
    zwanzig; wegen eines sonstigen Delikts des 10. Abschnitts werden es fünfzehn; bedingt gar nicht;
    nach Beendigung durch das Gericht wieder zehn. Mehr als fünf Jahre Freiheitsstrafe im 10.
    Abschnitt sind untilgbar, außer das Gericht spricht die Tilgbarkeit aus. -/
example :
    einzelEnde { rechtskraft := 0, freiheitTage := 720, unbedingt := true, gruppe := .sexualliste }
      = .am 240 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 720, unbedingt := true,
                 gruppe := .zehnterAbschnittSonst } = .am 180 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 720, gruppe := .sexualliste } = .am 120 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 720, unbedingt := true, gruppe := .sexualliste,
                 verlaengerungBeendet := true } = .am 120 ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 2000, unbedingt := true,
                 gruppe := .zehnterAbschnittSonst } = .nie ∧
    einzelEnde { rechtskraft := 0, freiheitTage := 2000, unbedingt := true,
                 gruppe := .zehnterAbschnittSonst, tilgbarkeitAusgesprochen := true } = .am 270 ∧
    einzelEnde { rechtskraft := 0, lebenslang := true } = .nie := by
  decide

/-- Beispiel zu § 4: Erste Verurteilung (acht Monate bedingt, Monat 0), zweite (Geldstrafe mit 100
    Tagessätzen und 50 Tagen Ersatz, Monat 40, vollzogen im Monat 41; ein Tag Ersatzfreiheitsstrafe
    entspricht zwei Tagessätzen, § 19 Abs 3 StGB). Allein wäre die erste im Monat 60 getilgt. Weil die
    zweite vor Monat 60 rechtskräftig wird, tilgen beide gemeinsam: Summe 240 Tage, also fünf Jahre,
    aber die späteste Einzelfrist (Monat 101) um zwei Jahre überschritten (84 Monate) ab dem
    gemeinsamen Beginn 41, also Monat 125. -/
def v1 : Verurteilung := { rechtskraft := 0, freiheitTage := 240 }
/-- Zweite Verurteilung des Beispiels. -/
def v2 : Verurteilung := { rechtskraft := 40, tagessaetze := 100, ersatzTage := 50,
                           vollzug := .beendetIm 41 }

/-- Befund: Die zweite Verurteilung verschiebt die Tilgung der ersten von Monat 60 auf Monat 125 und
    gilt gemeinsam. Wäre sie erst im Monat 61 rechtskräftig geworden, bliebe die erste bei Monat 60. -/
theorem zweite_verurteilung_verschiebt_tilgung :
    einzelEnde v1 = .am 60 ∧ vorherUngetilgt v1 v2 = true ∧
    tilgungsende [v1, v2] v1 = .am 125 ∧ tilgungsende [v1, v2] v2 = .am 125 ∧
    vorherUngetilgt v1 { v2 with rechtskraft := 61 } = false ∧
    getilgt 124 [v1, v2] v1 = false ∧ getilgt 125 [v1, v2] v1 = true := by
  decide

/-- Geringfügige Verurteilungen (bis 30 Tage) verlängern nicht, werden aber gemeinsam getilgt:
    eine geringfügige Geldstrafe (20 Tage Ersatz, Monat 10) neben der ersten Verurteilung lässt deren
    Frist bei Monat 60, die geringfügige läuft bis Monat 70, getilgt wird gemeinsam im Monat 70. -/
example :
    tilgungsende [v1, { rechtskraft := 10, tagessaetze := 20, ersatzTage := 10 }] v1 = .am 70 ∧
    tilgungsende [v1, { rechtskraft := 10, tagessaetze := 20, ersatzTage := 10 }]
      { rechtskraft := 10, tagessaetze := 20, ersatzTage := 10 } = .am 70 := by
  decide

/-- Untilgbare Verurteilungen und eigenständige: Die lebenslange Strafe blockiert die gemeinsame
    Gruppe, auch wenn sie zugleich eine verlängerte Verurteilung nach § 4a ist (§ 201 Abs 3 StGB, lebenslang,
    unbedingt) oder eine unbedingte Strafe von mehr als fünf Jahren im 10. Abschnitt (§ 5 Abs 2); die
    Unterbringung (§ 4 Abs 4) läuft für sich. -/
example :
    tilgungsende [v1, { rechtskraft := 5, lebenslang := true, unbedingt := true,
                        gruppe := .sexualliste }] v1 = .nie ∧
    tilgungsende [v1, { rechtskraft := 5, freiheitTage := 2160, unbedingt := true,
                        gruppe := .sexualliste }] v1 = .nie ∧
    tilgungsende [v1, { rechtskraft := 5, freiheitTage := 2160, unbedingt := true,
                        gruppe := .sexualliste, tilgbarkeitAusgesprochen := true }] v1 = .am 60 ∧
    tilgungsende [v1, { rechtskraft := 5, lebenslang := true }] v1 = .nie ∧
    tilgungsende [v1, { rechtskraft := 5, unterbringung := true }] v1 = .am 60 ∧
    tilgungsende [v1, { rechtskraft := 5, unterbringung := true }]
      { rechtskraft := 5, unterbringung := true } = .am 185 := by
  decide

/-- Beispiel zu Issue #73 (Lesart, nicht entschieden): Eine kleine Verurteilung (acht Monate bedingt)
    und eine Verurteilung im 10. Abschnitt zu genau fünf Jahren (1800 Tage, nicht „mehr als fünf
    Jahre“) bleiben beide tilgbar; 1801 Tage machen die zweite untilgbar und im Modell zugleich die
    kleine. Hat das Gericht die Tilgbarkeit ausgesprochen, ist die kleine wieder tilgbar (Tilgungsende nicht „nie“). -/
example :
    untilgbar { rechtskraft := 5, freiheitTage := 1800, unbedingt := true,
                gruppe := .zehnterAbschnittSonst } = false ∧
    untilgbar { rechtskraft := 5, freiheitTage := 1801, unbedingt := true,
                gruppe := .zehnterAbschnittSonst } = true ∧
    tilgungsende [v1, { rechtskraft := 5, freiheitTage := 1801, unbedingt := true,
                        gruppe := .zehnterAbschnittSonst }] v1 = .nie ∧
    tilgungsende [v1, { rechtskraft := 5, freiheitTage := 1801, unbedingt := true,
                        gruppe := .zehnterAbschnittSonst, tilgbarkeitAusgesprochen := true }] v1
      ≠ .nie ∧
    getilgt 1000 [v1, { rechtskraft := 5, freiheitTage := 1801, unbedingt := true,
                        gruppe := .zehnterAbschnittSonst }] v1 = false := by
  decide

/-- Frühere Verurteilung des Beispiels zu Issue #74. -/
def vA : Verurteilung := { rechtskraft := 0, freiheitTage := 240, vollzug := .beendetIm 50 }
/-- Spätere Verurteilung des Beispiels zu Issue #74. -/
def vB : Verurteilung := { rechtskraft := 30, freiheitTage := 240, vollzug := .beendetIm 41 }

/-- Beispiel zu Issue #74 (Lesart, Annahme 4, nicht entschieden): Frühere Verurteilung A (Rechtskraft Monat
    0, acht Monate) wird erst im Monat 50 vollzogen, die spätere B (Rechtskraft Monat 30, ebenfalls acht
    Monate) schon im Monat 41. Einzelfristen: A bis Monat 110, B bis Monat 101; die gemeinsame Frist
    beträgt wegen der Summe von 480 Tagen zehn Jahre (120 Monate) und ist länger als die späteste
    Einzelfrist plus zwei Jahre (84 Monate). Das Modell beginnt sie im spätesten Beginn, Monat 50, und
    tilgt beide im Monat 170. Wäre A ebenfalls im Monat 41 vollzogen, endete die Frist im Monat 161;
    ist stattdessen B später (Monat 50) vollzogen und A früher (Monat 41), kommt es auf dasselbe Ende
    170 an: der Beginn ist der späteste, gleich welche Verurteilung später endet. -/
theorem spaeterer_vollzug_der_fruehen_beispiel :
    vorherUngetilgt vA vB = true ∧
    beginn vA = some 50 ∧ beginn vB = some 41 ∧
    tilgungsende [vA, vB] vA = .am 170 ∧ tilgungsende [vA, vB] vB = .am 170 ∧
    getilgt 169 [vA, vB] vA = false ∧ getilgt 170 [vA, vB] vA = true ∧
    tilgungsende [{ vA with vollzug := .beendetIm 41 }, vB] vA = .am 161 ∧
    tilgungsende [{ vA with vollzug := .beendetIm 41 }, { vB with vollzug := .beendetIm 50 }] vB
      = .am 170 := by
  decide

/-- § 3 Abs 1: Mehr Strafe heißt nie kürzere Frist. -/
theorem basisJahre_monoton (j u : Bool) (a b : Nat) (h : a ≤ b) :
    basisJahre j u a ≤ basisJahre j u b := by
  unfold basisJahre
  by_cases hj : j = true
  · simp [hj]
  · by_cases hu : u = true
    · simp [hu]
    · simp only [hu, hj, Bool.false_or, Bool.false_eq_true, ite_false]
      by_cases h1 : 1080 < a <;> by_cases h2 : 1080 < b <;> by_cases h3 : 360 < a <;>
        by_cases h4 : 360 < b <;> simp [h1, h2, h3, h4] <;> omega

/-- § 1 Abs 1: Was getilgt ist, bleibt getilgt. -/
theorem getilgt_monoton (jetzt jetzt' : Nat) (vs : List Verurteilung) (v : Verurteilung)
    (h : jetzt ≤ jetzt') (hg : getilgt jetzt vs v = true) : getilgt jetzt' vs v = true := by
  unfold getilgt at *
  rcases he : tilgungsende vs v with _ | _ | e <;> simp [he] at hg ⊢
  omega

/-- § 1 Abs 4: Eine noch ungetilgte Verurteilung verhindert die gerichtliche Unbescholtenheit. -/
theorem ungetilgte_verhindert_unbescholtenheit (jetzt : Nat) (vs : List Verurteilung)
    (v : Verurteilung) (hv : v ∈ vs) (h : getilgt jetzt vs v = false) :
    gerichtlichUnbescholten jetzt vs = false := by
  unfold gerichtlichUnbescholten
  rw [Bool.eq_false_iff]
  intro hall
  have := List.all_eq_true.mp hall v hv
  rw [h] at this
  exact absurd this (by decide)

/-- § 4 Abs 3: Eine geringfügige Verurteilung ändert die gemeinsame Frist der übrigen nicht. -/
theorem kurze_verlaengern_nicht (v : Verurteilung) (vs : List Verurteilung)
    (h : geringfuegig v = true) :
    fristLange ((v :: vs).filter (fun w => !geringfuegig w)) =
      fristLange (vs.filter (fun w => !geringfuegig w)) := by
  simp [h]

/-- § 4 Abs 2 Halbsatz 2: Bei mindestens zwei nicht geringfügigen Verurteilungen übersteigt die
    gemeinsame Frist die späteste Einzelfrist um mindestens so viele Jahre, wie Verurteilungen
    vorliegen (die zuletzt rechtskräftige mitgezählt). -/
theorem fristLange_ueber_einzel (a b : Verurteilung) (rest : List Verurteilung) :
    spaetesteEinzelfrist (a :: b :: rest) + 12 * (a :: b :: rest).length ≤
      fristLange (a :: b :: rest) := by
  unfold fristLange
  exact Nat.le_max_right _ _

/-- § 5 Abs 1 und § 4 Abs 1: Eine untilgbare Verurteilung in der gemeinsamen Gruppe schließt die
    Tilgung aller anderen gemeinsam getilgten Verurteilungen aus. -/
theorem untilgbar_blockiert_gruppe (vs : List Verurteilung) (u v : Verurteilung)
    (hu : u ∈ vs) (hun : untilgbar u = true)
    (hve : eigenstaendig v = false) : tilgungsende vs v = .nie := by
  unfold tilgungsende gemeinsamesEnde
  have hue : eigenstaendig u = false := by simp [eigenstaendig, hun]
  have hmem : u ∈ vs.filter (fun w => !eigenstaendig w) := by
    simp [List.mem_filter, hu, hue]
  have hany : (vs.filter (fun w => !eigenstaendig w)).any untilgbar = true := by
    simp only [List.any_eq_true]
    exact ⟨u, hmem, hun⟩
  simp [hve, hany]

/-- Lebenslang ist untilgbar. -/
theorem lebenslang_untilgbar (v : Verurteilung) (h : v.lebenslang = true) :
    einzelEnde v = .nie := by
  simp [einzelEnde, untilgbar, h]

end AustrianLawLean.TilgG.Tilgungsfrist
