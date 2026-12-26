import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Dauer, Wiederverleihung und Erlöschen der Bewilligung (§§ 12, 21, 27)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Wasserrechtsgesetz 1959 (WRG 1959), BGBl. Nr. 215/1959, Gesetzesnummer `10010290`: § 12 (`NOR40044082`), § 21 (`NOR40208951`), § 27
(`NOR12141094`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom 1. Jänner 2030 trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. § 21 in früheren Fassungen (für die Höchstdauer): `NOR12130557` (1. Juli 1990 bis 30. September 1997), `NOR12141160` (bis 30. März 2011),
`NOR40127540` (bis 31. Dezember 2013), `NOR40151468` (bis 22. November 2018).

Zitate:
* **§ 12 Abs 2 WRG:** „Als bestehende Rechte im Sinne des Abs. 1 sind rechtmäßig geübte Wassernutzungen mit Ausnahme des Gemeingebrauches (§ 8), Nutzungsbefugnisse nach § 5 Abs. 2
  und das Grundeigentum anzusehen.“
* **§ 21 Abs 1 WRG:** „Die Bewilligung zur Benutzung eines Gewässers ist nach Abwägung des Bedarfes des Bewerbers und des wasserwirtschaftlichen Interesses sowie der
  wasserwirtschaftlichen und technischen Entwicklung gegebenenfalls unter Bedachtnahme auf eine abgestufte Projektsverwirklichung, auf die nach dem Ergebnis der Abwägung
  jeweils längste vertretbare Zeitdauer zu befristen. Die Frist darf bei Wasserentnahmen für Bewässerungszwecke 25 Jahre sonst 90 Jahre nicht überschreiten.“
* **§ 21 Abs 2 WRG:** „Wurde die Bestimmung der Bewilligungsdauer unterlassen, kann der Bescheid binnen drei Monaten ab Erlassung ergänzt werden. […] Erfolgt eine Ergänzung nicht,
  gilt die im Abs. 1 genannte Frist.“
* **§ 21 Abs 3 WRG:** „Ansuchen um Wiederverleihung eines bereits ausgeübten Wasserbenutzungsrechtes können frühestens fünf Jahre, spätestens sechs Monate vor Ablauf der
  Bewilligungsdauer gestellt werden. Wird das Ansuchen rechtzeitig gestellt, hat der bisher Berechtigte Anspruch auf Wiederverleihung des Rechtes, wenn öffentliche Interessen nicht
  im Wege stehen und die Wasserbenutzung unter Beachtung des Standes der Technik erfolgt. Der Ablauf der Bewilligungsdauer ist in diesem Fall bis zur rechtskräftigen Entscheidung über
  das Ansuchen um Wiederverleihung gehemmt; […]“
* **§ 27 Abs 1 lit c, lit g WRG:** „Wasserbenutzungsrechte erlöschen: […] c) durch Ablauf der Zeit bei befristeten und durch den Tod des Berechtigten bei höchstpersönlichen Rechten sowie
  durch dauernde Einschränkung oder Untersagung nach § 21a; […] g) durch den Wegfall oder die Zerstörung der zur Wasserbenutzung nötigen Vorrichtungen, wenn die Unterbrechung der
  Wasserbenutzung über drei Jahre gedauert hat, wobei der Wegfall oder die Zerstörung wesentlicher Teile der Anlage dem gänzlichen Wegfall oder der gänzlichen Zerstörung gleichzuhalten ist;“
* **§ 27 Abs 2 WRG:** „Die Wasserrechtsbehörde kann die im Abs. 1 lit. g bestimmte Frist bei Vorliegen außerordentlicher oder wirtschaftlicher Schwierigkeiten bis zu fünf Jahren verlängern.“
* **§ 27 Abs 3 Satz 1 WRG:** „War nach erfolgter Herstellung und Inbetriebsetzung einer genehmigten Anlage der ordnungsgemäße Betrieb während dreier aufeinanderfolgender Jahre eingestellt,
  ohne daß die Voraussetzungen des Erlöschens nach Abs. 1 lit. g vorliegen, so kann dem Berechtigten, falls nicht die Betriebseinstellung erweislich durch die Betriebsverhältnisse oder
  außerordentliche vom Willen des Berechtigten unabhängige Umstände bedingt war, von Amts wegen oder auf Antrag anderer Interessenten von der zur Genehmigung der Anlage berufenen Behörde eine
  angemessene, mindestens mit einem Jahre zu bemessende Frist zur Wiederaufnahme des ordnungsmäßigen Betriebes mit der Ankündigung bestimmt werden, daß nach fruchtlosem Ablaufe der Frist das
  Wasserbenutzungsrecht als erloschen erklärt würde.“
* **§ 12 Abs 1 WRG:** „Das Maß und die Art der zu bewilligenden Wasserbenutzung ist derart zu bestimmen, daß das öffentliche Interesse (§ 105) nicht beeinträchtigt und bestehende Rechte nicht verletzt werden.“
* **§ 12 Abs 4 Satz 1 WRG:** „Die mit einer geplanten Wasserbenutzungsanlage verbundene Änderung des Grundwasserstandes steht der Bewilligung nicht entgegen, wenn das betroffene Grundstück auf die bisher geübte Art benutzbar bleibt.“
* **§ 12 Abs 4 Satz 2 WRG:** „Doch ist dem Grundeigentümer für die nach fachmännischer Voraussicht etwa eintretende Verschlechterung der Bodenbeschaffenheit eine angemessene Entschädigung (§ 117) zu leisten.“
* **§ 21 Abs 2 Satz 2 WRG:** „Im Rahmen eines Beschwerdeverfahrens kann das Verwaltungsgericht – sofern es gemäß § 28 VwGVG in der Sache selbst zu entscheiden hat – die Frist festsetzen.“
* **§ 21 Abs 2 Satz 4 WRG:** „Bescheide, die vor dem 1.Juli 1990 erlassen wurden, werden davon nicht berührt.“
* **§ 21 Abs 3 Satz 3 WRG:** „Der Ablauf der Bewilligungsdauer ist in diesem Fall bis zur rechtskräftigen Entscheidung über das Ansuchen um Wiederverleihung gehemmt; wird gegen die Abweisung eines Ansuchens um Wiederverleihung der Verwaltungsgerichtshof oder der Verfassungsgerichtshof angerufen, wird die Bewilligungsdauer bis zur Entscheidung dieses Gerichtes verlängert.“
* **§ 21 Abs 3 Satz 4 WRG:** „Im Widerstreit mit geplanten Wasserbenutzungen gilt eine solche Wasserbenutzung als bestehendes Recht im Sinne des § 16.“
* **§ 21 Abs 4 Satz 1 WRG:** „Der Zweck der Wasserbenutzung darf nicht ohne Bewilligung geändert werden.“
* **§ 21 Abs 4 Satz 2 WRG:** „Diese ist zu erteilen, wenn die Wasserbenutzung dem Stand der Technik entspricht, der Zweck nicht für die Erteilung der Bewilligung oder die Einräumung von Zwangsrechten entscheidend war und dem neuen Zweck nicht öffentliche Interessen oder fremde Rechte entgegenstehen.“
* **§ 21 Abs 5 WRG:** „Bei Bewilligung von Änderungen bestehender Wasserbenutzungen, die zur Anpassung an den Stand der Technik oder an die wasserwirtschaftlichen Verhältnisse erfolgen und die mit einer Änderung des Maßes oder der Art der Wasserbenutzung verbunden sind, ist die Frist gemäß Abs. 1 neu zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WRG 1959 §27" --gericht Vwgh --text` (die ersten zehn Treffer gelesen) und `ris.py judikatur "WRG 1959 §27 Abs2" --gericht Vwgh --text` (sechs Treffer), zu § 21 am 26. 12. 2026 VwGH `WRG 1959 §21` (192 Treffer, die ersten zehn geholt).
* **VwGH Ra 2024/07/0106 (9. 7. 2024), Rechtssatz L06 (Stammrechtssatz, GRS wie 2013/07/0092):** »Es bedarf keines aktiven Einschreitens der Behörde, um den in § 27 Abs. 1 lit. g WRG 1959
  dargestellten Sachverhalt zu verwirklichen. Das Wasserrecht erlischt vielmehr nach Eintritt der Tatbestandsvorrausetzungen bereits ex lege durch Fristablauf.« Das Modell rechnet
  deshalb ohne Bescheid: `erloschenDurchUnterbrechung` gilt vom Eintritt der Voraussetzungen an (der Bescheid nach § 29 stellt es nur fest).
* **Ebenda, Rechtssatz L03 (GRS wie Ro 2016/07/0002):** »Für das Erlöschen eines Wasserbenutzungsrechtes im Grunde des § 27 Abs. 1 lit. g WRG 1959 ist allein der Umstand maßgebend, ob sich die zur Wasserbenützung erforderlichen Anlagen schon über
  drei Jahre in einem betriebsunfähigen Zustand befinden«. Der Maßstab ist also die Betriebsunfähigkeit der Anlage (Wegfall oder Zerstörung wesentlicher Teile), nicht jede Nichtbenutzung; bloße Nichtbenutzung einer betriebsfähigen Anlage fällt unter Abs 3.
* **Ebenda, Rechtssatz L04 (GRS wie 2003/07/0131):** »Von einer ununterbrochenen Wasserbenutzung im Sinne des § 27 Abs 1 lit g WRG 1959 kann nur solange gesprochen werden, als die Berechtigten
  bzw. ihre Rechtsnachfolger in der Lage sind, die Wasserbenutzung in der bewilligten Weise mit Hilfe der bewilligten Anlage auszuüben«, und **L05:** »die Renovierung einer betriebsunfähig
  gewordenen Wasserbenutzungsanlage nicht als deren "Nutzung" angesehen werden kann«. Daraus folgt für das Modell: Die Betriebsunfähigkeit der Anlage zählt als Unterbrechung; eine
  Renovierung unterbricht die Zeit nicht (`betriebsunfaehigkeit_beispiel`, Anwendung der Rechtssätze auf die Eingabe `beginn` der Betriebsunfähigkeit).
* **VwGH Ro 2016/07/0013 (14. 12. 2017), Rechtssatz J01:** »Im WRG 1959 ist keine Bestimmung vorgesehen, nach der die gemäß § 27 Abs. 3 WRG 1959 gesetzte Frist zur Wiederaufnahme des ordnungsgemäßen Betriebs einer Anlage verlängert werden kann.
  § 27 Abs. 2 WRG 1959 bezieht sich ausdrücklich nur auf die Möglichkeit der Verlängerung der gesetzlich bestimmten dreijährigen Erlöschensfrist nach § 27 Abs. 1 lit. g WRG 1959«. Im Modell: `fristMonate` betrifft nur lit g; die Frist nach Abs 3 ist nicht verlängerbar
  (nicht modelliert). Der Satz nennt die Verlängerung der dreijährigen Frist, entscheidet aber nicht, ob „bis zu fünf Jahren“ die Gesamtdauer oder die Verlängerung meint.
* **VwGH 87/07/0079 (12. 7. 1988), Entscheidungstext (`JWT_1987070079_19880712X00`, ECLI:AT:VWGH:1988:1987070079.X00), Begründung Punkt 3 (kein Rechtssatz, nur der Entscheidungstext):** Die Anlage war seit 1. 3. 1982 betriebsunfähig. Die Behörde hatte erwogen, ein Antrag »auf Verlängerung der Erlöschensfrist von drei auf fünf Jahre (§ 27 Abs. 1 lit. g und Abs. 2 WRG 1959)« erübrige sich, »da die begehrte Fünf-Jahre-Frist auch im Falle der Stattgebung des betreffenden Antrages mit 1. März 1987 abgelaufen wäre«. Der VwGH weist die Beschwerde ab: »Da, ausgehend von der unbedenklichen Annahme, die Anlage der Beschwerdeführerin habe sich seit 1. März 1982 nicht mehr in betriebsfähigem Zustand befunden, eine Fristverlängerung gemäß § 27 Abs. 2
  WRG 1959 äußerstenfalls bis 1. März 1987 zulässig gewesen wäre, ist die beschwerdeführende Gesellschaft durch die nach diesem Zeitpunkt ergangene ersatzlose Aufhebung der von der Erstinstanz ausgesprochenen Fristerstreckung bis 31. Mai 1987 […] nicht verletzt worden.«
  **Issue #137 gelöst:** „Bis zu fünf Jahren“ ist die Gesamtdauer der Erlöschensfrist (fünf Jahre ab Beginn der Betriebsunfähigkeit), nicht eine Verlängerung um fünf weitere Jahre (3 + 5). Der Gerichtshof begründet es nicht ausführlich, die Rechnung (Betriebsunfähigkeit
  seit 1. 3. 1982, äußerstenfalls bis 1. 3. 1987) trägt aber die Abweisung. Die Rechtssätze der Entscheidung (RS 1, Stammrechtssatz, `JWR_1987070079_19880712X01`) sagen dazu nichts; spätere Entscheidungen im RIS rechnen nicht anders. Die Normfassung ist seit dem Stand 1. 1. 1991 unverändert
  (`NOR12130564`, Fassung 1991; `NOR12141094`, Fassung 2000).
* **§ 21 Abs 3, VwGH Ro 2025/07/0003** (20. 3. 2025, `ECLI:AT:VWGH:2025:RO2025070003.J01`): »Voraussetzung einer Verlängerung der Bewilligungsdauer bis zur Entscheidung durch den Verwaltungsgerichtshof ist nach § 21 Abs. 3 WRG 1959, dass das Ansuchen auf Wiederverleihung abgewiesen wurde« Deshalb verlängert eine Zurückweisung nicht (`ablaufStand`).
* **§ 21 Abs 3 Satz 2, VwGH Ra 2020/07/0068** (26. 1. 2023, `ECLI:AT:VWGH:2023:RA2020070068.L02`): »Der zweite Satz des § 21 Abs. 3 WRG 1959 räumt nur dem bisher Berechtigten einen Anspruch auf Wiederverleihung eines Wasserbenutzungsrechtes ein.« `wiederverleihung` rechnet für den bisher Berechtigten.
* **§ 21 Abs 3, VwGH Ra 2025/07/0054** (26. 6. 2025, `ECLI:AT:VWGH:2025:RA2025070054.L06`): »dem Antrag auf Wiederverleihung eines Wasserbenutzungsrechtes gemäß § 21 Abs. 3 leg. cit. ist nur dann stattzugeben, wenn der im Zeitpunkt der Wiederverleihung maßgebliche Stand der Technik (vgl. dazu § 12a WRG 1959) eingehalten ist.« Maßgeblich ist der Stand der Technik bei der Wiederverleihung (Eingabe `beachtetStandDerTechnik`).

## Modellannahmen

* **Dauer (§ 21 Abs 1):** Die Höchstdauer (25 oder 90 Jahre) ist im Wortlaut genannt; wie lang die Bewilligung im Einzelfall ist, ist das Ergebnis einer Abwägung der Behörde und Eingabe.
  Ein Bescheid, dessen Frist die Höchstdauer überschreitet, gilt im Modell als nicht zulässig; was mit ihm geschieht, regelt das Modell nicht.
* **Wiederverleihung (§ 21 Abs 3):** Die Fristen werden vom Antragstag aus vorwärts gerechnet (Antragstag plus fünf Jahre beziehungsweise plus sechs Monate, mit der Klemmregel am
  Monatsende); `ablauf` ist der Tag, an dem die Bewilligungsdauer abläuft. Rückwärts vom Ablauf gerechnet wäre das Ende am Monatsende um bis zu drei Tage anders; das Gesetz sagt es nicht.
  Eine Verschiebung des Fristendes auf einen Werktag (§ 33 Abs 2 AVG) ist nicht modelliert; eine Antragsfrist, die das Gesetz „spätestens sechs Monate vor Ablauf“ nennt, ist eine Frist
  des Gesetzes, ob die Verschiebung gilt, wurde nicht geprüft.
* **Ergänzung (§ 21 Abs 2):** „binnen drei Monaten ab Erlassung“ wird als Monatsfrist nach dem Muster des § 32 Abs 2 AVG gerechnet (Monat endet mit Ablauf des Tages gleicher Zahl, Klemmregel);
  ob das AVG auf diese Frist der Behörde anzuwenden ist, wurde nicht geprüft (Annahme).
* **Eingaben `beginn` und `stichtag` (§ 27 Abs 1 lit g):** `beginn` ist der Tag, seit dem die zur Wasserbenutzung nötigen Vorrichtungen weggefallen, zerstört oder (wesentliche Teile) betriebsunfähig sind (Rechtssatz L03); wer eine betriebsfähige Anlage bloß nicht benutzt, erfüllt
  lit g nicht (dafür § 27 Abs 3: Fristsetzung zur Wiederaufnahme, `wiederaufnahmefristZulaessig`). Die Frist (`fristMonate`) läuft bis zum nach Benennung entsprechenden Tag.
* **Abs 2 des § 27:** „bis zu fünf Jahren verlängern“ meint die Gesamtdauer der Erlöschensfrist (VwGH 87/07/0079, Entscheidungstext, siehe oben; Issue #137 gelöst, mit Vorbehalt: eine einzelne Entscheidung von 1988 zur Fassung vor 1988, die im RIS nicht konsolidiert ist (älteste Fassung dort Stand 1. 1. 1991, wortgleich); eine spätere Bestätigung wurde nicht gefunden). `verlaengerteFrist` begrenzt die geltende Frist deshalb auf 60 Monate (`hoechstfristMonate`);
  die Behörde entscheidet im Einzelfall, wie weit sie verlängert (Eingabe `gewuenscht`, Ermessen und die außerordentliche oder wirtschaftliche Schwierigkeiten sind nicht modelliert). Bleibt die Verlängerung aus, gilt die Frist von 36 Monaten.

## Befunde

* **Befund in Alltagssprache (`antragszeitpunkt_drei_ausgaenge`):** Wer sein Wasserrecht verlängern will, muss den Antrag zwischen fünf Jahren und sechs Monaten vor dem Ablauf stellen.
* **Bewässerung kürzer (`bewaesserung_kuerzer`):** Die höchste Dauer einer Bewilligung ist bei der Entnahme für Bewässerung 25, sonst 90 Jahre (§ 21 Abs 1); `befristung_bewaesserung_mono` zeigt, dass jede Frist, die für
  Bewässerung zulässig ist, auch sonst zulässig ist.
* **Das Fenster für die Wiederverleihung (`antragszeitpunkt_drei_ausgaenge`):** Der Antrag auf Wiederverleihung ist nur im Fenster von fünf Jahren bis sechs Monaten vor Ablauf rechtzeitig;
  `rechtzeitig_hemmt_ablauf` verbindet die Rechtzeitigkeit mit der Hemmung des Ablaufs: Nur der rechtzeitige Antrag hemmt, ein zu früher oder verspäteter nicht (Modell: Der Wortlaut des Satzes 3 knüpft die Hemmung an „in diesem Fall“);
  `verspaetet_hemmt_nicht` ist das Beispiel zum verspäteten Antrag.
* **Drei Jahre über (`erloschen_ueber_drei_jahre`):** Ist die Anlage (wesentliche Teile weggefallen, zerstört, betriebsunfähig) über drei Jahre nicht nutzbar, erlischt das Recht, also erst am Tag nach dem dritten Jahrestag des Beginns (`nicht_erloschen_genau_drei_jahre`). Wer eine
  betriebsfähige Anlage nur nicht benutzt, erfüllt § 27 Abs 1 lit g nicht. Die Verlängerung der Frist verschiebt das Erlöschen (`verlaengerung_verschiebt`).

## Nicht modelliert

* Die Abwägung der Dauer, Grundeigentum und Nutzungsbefugnisse im Einzelnen (§ 12). Die übrigen Erlöschensgründe und die Zurücknahme und Entziehung stehen in `WRG.Erloeschen28`.
* Übergangsrecht zu den geänderten Höchstdauern: § 145 enthält zu § 21 keine Regel (Volltext durchsucht). Ein Bescheid ohne Frist aus der Zeit vom 1. Juli 1990 bis zum 22. November 2018 für Bewässerung
  bleibt im Modell ohne Zahl (`geltendeDauerJahreAm` gibt nichts aus).
* @nicht-modelliert p12/abs3: Verweis auf den achten Abschnitt für Zwangsrechte
* @nicht-modelliert p21/abs1/satz1: Abwägung der Behörde über die längste vertretbare Dauer; ihr Ergebnis ist Eingabe

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 21, 27 WRG (bestehende Rechte, Befristung nach Fassungen, Wiederverleihung, Zweckänderung, Erlöschen durch Unterbrechung), VwGH Ra 2024/07/0106 | `bewaesserung_kuerzer`, `befristung_bewaesserung_mono`, `befristung_grenzen`, `ohne_bestimmung_gilt_hoechstdauer`, `antragszeitpunkt_drei_ausgaenge`

namespace AustrianLawLean.WRG.Bewilligung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Zweck der Wasserentnahme, soweit § 21 Abs 1 zwischen Höchstdauern unterscheidet. -/
inductive Zweck where
  /-- Wasserentnahme für Bewässerungszwecke (§ 21 Abs 1 Satz 2: höchstens 25 Jahre). -/
  | bewaesserung
  /-- Jeder andere Zweck (höchstens 90 Jahre). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Satz 2 WRG: Höchstdauer der Bewilligung in Jahren nach der geltenden Fassung: 25 bei Entnahme für Bewässerungszwecke, sonst 90.
    @key p21/abs1/satz2 -/
def hoechstdauerJahre : Zweck → Nat
  | .bewaesserung => 25
  | .sonstiger => 90

/-- § 21 Abs 1 Satz 2 WRG: Ist eine Befristung von `jahre` Jahren zulässig? Die Frist darf die Höchstdauer „nicht überschreiten“, also `≤`. -/
def befristungZulaessig (z : Zweck) (jahre : Nat) : Bool := decide (jahre ≤ hoechstdauerJahre z)

/-- § 21 Abs 2 Satz 3 WRG: Die geltende Dauer in Jahren: die bestimmte Frist, sonst „die im Abs. 1 genannte Frist“, also die Höchstdauer (geltende Fassung; ältere Bescheide: `geltendeDauerJahreAm`).
    @key p21/abs2/satz3 -/
def geltendeDauerJahre (z : Zweck) (bestimmt : Option Nat) : Nat :=
  match bestimmt with
  | some j => j
  | none => hoechstdauerJahre z

/-- § 21 Abs 2 Satz 1 WRG: Ist die Ergänzung des Bescheids um die Bewilligungsdauer rechtzeitig, also binnen drei Monaten ab Erlassung? Monatsfrist nach dem Muster des § 32 Abs 2 AVG
    (Klemmregel), ohne Verschiebung (siehe Annahmen).
    @key p21/abs2/satz1 -/
def ergaenzungRechtzeitig (erlassung ergaenzung : Datum) : Bool :=
  Datum.le ergaenzung (Datum.plusMonate erlassung 3)

/-- Der Zeitpunkt des Antrags auf Wiederverleihung im Verhältnis zum Fenster des § 21 Abs 3 Satz 1. -/
inductive Antragszeitpunkt where
  /-- Mehr als fünf Jahre vor Ablauf: zu früh. -/
  | zuFrueh
  /-- Im Fenster von fünf Jahren bis sechs Monaten vor Ablauf: rechtzeitig. -/
  | rechtzeitig
  /-- Weniger als sechs Monate vor Ablauf: verspätet. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 1 WRG: „frühestens fünf Jahre, spätestens sechs Monate vor Ablauf der Bewilligungsdauer“. Zu früh ist der Antrag, wenn der Antragstag plus fünf Jahre vor dem Ablauf liegt;
    verspätet, wenn der Ablauf vor dem Antragstag plus sechs Monaten liegt.
    @key p21/abs3/satz1 -/
def antragszeitpunkt (antrag ablauf : Datum) : Antragszeitpunkt :=
  if Datum.lt (Datum.plusJahre antrag 5) ablauf then .zuFrueh
  else if Datum.lt ablauf (Datum.plusMonate antrag 6) then .verspaetet
  else .rechtzeitig

/-- § 21 Abs 3 Satz 3 WRG: Der Ablauf der Bewilligungsdauer ist gehemmt, wenn das Ansuchen rechtzeitig gestellt wurde („in diesem Fall“). -/
def ablaufGehemmt (antrag ablauf : Datum) : Bool :=
  decide (antragszeitpunkt antrag ablauf = .rechtzeitig)

/-- Der Anspruch auf Wiederverleihung nach § 21 Abs 3 Satz 2 WRG. -/
inductive Wiederverleihung where
  /-- Der bisher Berechtigte hat Anspruch auf Wiederverleihung. -/
  | anspruch
  /-- Kein Anspruch nach Satz 2 (verspäteter oder zu früher Antrag, entgegenstehendes öffentliches Interesse oder Wasserbenutzung nicht nach dem Stand der Technik). Das ist keine Aussage darüber,
      ob die Behörde die Bewilligung nach den allgemeinen Regeln erteilen kann. -/
  | keinAnspruchNachAbs3
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 2 WRG: Anspruch auf Wiederverleihung, wenn der Antrag rechtzeitig gestellt wurde, öffentliche Interessen nicht im Wege stehen und die Wasserbenutzung unter Beachtung des
    Standes der Technik erfolgt (die beiden letzten Voraussetzungen sind Eingaben).
    @key p21/abs3/satz2 -/
def wiederverleihung (antrag ablauf : Datum) (oeffentlicheInteressenImWeg beachtetStandDerTechnik : Bool) : Wiederverleihung :=
  if antragszeitpunkt antrag ablauf = .rechtzeitig && !oeffentlicheInteressenImWeg && beachtetStandDerTechnik then .anspruch
  else .keinAnspruchNachAbs3

/-- § 27 Abs 1 lit g WRG: Das Wasserbenutzungsrecht erlischt, wenn die Unterbrechung der Wasserbenutzung wegen Wegfall oder Zerstörung der Vorrichtungen „über drei Jahre“ gedauert hat. `beginn` ist der Tag, seit dem die
    Vorrichtungen weggefallen, zerstört oder betriebsunfähig sind, `stichtag` der Tag der Prüfung; über drei Jahre ist die Dauer erst nach dem Tag,
    der `beginn` nach `fristMonate` Monaten entspricht (keine Handlung, kein Verschieben an freien Tagen) (VwGH Ra 2024/07/0106, Rechtssatz L03: maßgebend ist der betriebsunfähige Zustand); die Nichtbenutzung einer betriebsfähigen Anlage zählt nicht
    (dafür Abs 3). `fristMonate` ist die geltende Frist (36, bei einer Verlängerung nach Abs 2 höchstens 60, siehe `verlaengerteFrist`). Erlöschen mit Eintritt der Voraussetzungen, ohne Bescheid (VwGH Ra 2024/07/0106, Rechtssatz L06).
    @key p27/abs1/litg -/
def erloschenDurchUnterbrechung (beginn stichtag : Datum) (fristMonate : Nat) : Bool := Datum.lt (beginn.plusMonate fristMonate) stichtag

/-- § 27 Abs 2 WRG: Die Behörde kann die Frist „bis zu fünf Jahren verlängern“. „Bis zu fünf Jahren“ ist die Gesamtdauer der Frist (VwGH 87/07/0079, 12. 7. 1988: bei Betriebsunfähigkeit seit 1. 3. 1982 war eine Fristverlängerung
    „äußerstenfalls bis 1. März 1987“ zulässig): 60 Monate ab Beginn der Betriebsunfähigkeit. -/
def hoechstfristMonate : Nat := 60

/-- § 27 Abs 1 lit g, Abs 2 WRG: Die geltende Erlöschensfrist in Monaten, wenn die Behörde eine Frist von `gewuenscht` Monaten festsetzt: nie unter den gesetzlichen 36 Monaten (ohne Verlängerung) und nie über der Gesamtdauer von 60 Monaten
    (`hoechstfristMonate`). Ob die Voraussetzungen („außerordentlicher oder wirtschaftlicher Schwierigkeiten“) vorliegen und wie weit verlängert wird, ist Ermessen der Behörde und hier die Eingabe `gewuenscht`.
    @key p27/abs2 -/
def verlaengerteFrist (gewuenscht : Nat) : Nat := max 36 (min gewuenscht hoechstfristMonate)

/-- § 27 Abs 3 Satz 1 WRG: Die Frist zur Wiederaufnahme des Betriebs ist angemessen und „mindestens mit einem Jahre zu bemessen“ (hier in Monaten): zulässig ab zwölf Monaten. -/
def wiederaufnahmefristZulaessig (monate : Nat) : Bool := decide (12 ≤ monate)

/-- § 12 Abs 2 WRG: Rechtspositionen, die „bestehende Rechte“ im Sinn des Abs 1 sind. -/
inductive Rechtsposition where
  /-- Rechtmäßig geübte Wassernutzung. -/
  | rechtmaessigeWassernutzung
  /-- Gemeingebrauch (§ 8): ausdrücklich ausgenommen. -/
  | gemeingebrauch
  /-- Nutzungsbefugnis nach § 5 Abs 2: Privatgewässer benutzen, denen sie gehören, mit den Beschränkungen durch Gesetz oder besonderen Rechtstitel. -/
  | nutzungsbefugnisAbs5Abs2
  /-- Grundeigentum. -/
  | grundeigentum
  /-- Eine nicht rechtmäßig geübte Wassernutzung. -/
  | rechtswidrigeWassernutzung
  deriving DecidableEq, Repr

/-- § 12 Abs 2 WRG: Ist die Position ein bestehendes Recht?
    @key p12/abs2 -/
def istBestehendesRecht : Rechtsposition → Bool
  | .rechtmaessigeWassernutzung => true
  | .gemeingebrauch => false
  | .nutzungsbefugnisAbs5Abs2 => true
  | .grundeigentum => true
  | .rechtswidrigeWassernutzung => false

/-- Die Höchstdauer bei Bewässerung ist kürzer als sonst (Zahlenvergleich 25 gegen 90, ausgewiesen). -/
theorem bewaesserung_kuerzer : hoechstdauerJahre .bewaesserung < hoechstdauerJahre .sonstiger := by decide

/-- Eine Frist, die für Bewässerung zulässig ist, ist auch für jeden anderen Zweck zulässig (§ 21 Abs 1: 25 gegen 90 Jahre; Zahlenvergleich, ausgewiesen). -/
theorem befristung_bewaesserung_mono (jahre : Nat) (h : befristungZulaessig .bewaesserung jahre = true) :
    befristungZulaessig .sonstiger jahre = true := by
  unfold befristungZulaessig hoechstdauerJahre at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Die Höchstdauer selbst ist zulässig, ein Jahr mehr nicht (§ 21 Abs 1: „nicht überschreiten“). Beide Ausgänge kommen vor. -/
theorem befristung_grenzen :
    befristungZulaessig .bewaesserung 25 = true ∧ befristungZulaessig .bewaesserung 26 = false ∧
    befristungZulaessig .sonstiger 90 = true ∧ befristungZulaessig .sonstiger 91 = false := by decide

/-- Ohne Bestimmung der Bewilligungsdauer gilt die Höchstdauer (§ 21 Abs 2 Satz 3; Definitionssatz, ausgewiesen: entfaltet `geltendeDauerJahre`). -/
theorem ohne_bestimmung_gilt_hoechstdauer (z : Zweck) : geltendeDauerJahre z none = hoechstdauerJahre z := rfl

/-- Beispiele zum Fenster des § 21 Abs 3: Bewilligung bis 31. 12. 2040. Antrag am 31. 12. 2035 (genau fünf Jahre vorher): rechtzeitig; am 30. 12. 2035: zu früh; am 30. 6. 2040 (sechs Monate vorher):
    rechtzeitig; am 1. 7. 2040: verspätet. Alle drei Ausgänge kommen vor. -/
theorem antragszeitpunkt_drei_ausgaenge :
    antragszeitpunkt ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ = .rechtzeitig ∧
    antragszeitpunkt ⟨2035, 12, 30⟩ ⟨2040, 12, 31⟩ = .zuFrueh ∧
    antragszeitpunkt ⟨2040, 6, 30⟩ ⟨2040, 12, 31⟩ = .rechtzeitig ∧
    antragszeitpunkt ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ = .verspaetet := by decide

/-- Nur ein rechtzeitiger Antrag hemmt den Ablauf (§ 21 Abs 3 Satz 3, „in diesem Fall“; Definitionssatz, ausgewiesen: entfaltet `ablaufGehemmt`). -/
theorem rechtzeitig_hemmt_ablauf (antrag ablauf : Datum) :
    ablaufGehemmt antrag ablauf = true ↔ antragszeitpunkt antrag ablauf = .rechtzeitig := by
  unfold ablaufGehemmt
  simp

/-- Ein verspäteter Antrag hemmt den Ablauf nicht (Beispiel: Antrag am 1. 7. 2040 bei Ablauf 31. 12. 2040). -/
theorem verspaetet_hemmt_nicht : ablaufGehemmt ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ = false := by decide

/-- Der Anspruch auf Wiederverleihung setzt den rechtzeitigen Antrag voraus (§ 21 Abs 3 Satz 2: „Wird das Ansuchen rechtzeitig gestellt“; Definitionssatz, ausgewiesen: entfaltet `wiederverleihung`). -/
theorem anspruch_nur_bei_rechtzeitigem_antrag (antrag ablauf : Datum) (i s : Bool)
    (h : wiederverleihung antrag ablauf i s = .anspruch) : antragszeitpunkt antrag ablauf = .rechtzeitig := by
  unfold wiederverleihung at h
  by_cases hr : antragszeitpunkt antrag ablauf = .rechtzeitig
  · exact hr
  · simp [hr] at h

/-- Beispiele zur Wiederverleihung: rechtzeitig, ohne entgegenstehendes Interesse und nach dem Stand der Technik: Anspruch; sonst keiner. Beide Ausgänge kommen vor. -/
theorem wiederverleihung_beispiele :
    wiederverleihung ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ false true = .anspruch ∧
    wiederverleihung ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ true true = .keinAnspruchNachAbs3 ∧
    wiederverleihung ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ false true = .keinAnspruchNachAbs3 := by decide

/-- Unterbrechung seit 1. Jänner 2020: genau drei Jahre (Stichtag 1. Jänner 2023) lassen das Recht noch bestehen („über drei Jahre“), ab dem
    2. Jänner 2023 ist es erloschen (§ 27 Abs 1 lit g). Beide Ausgänge kommen vor. -/
theorem erloschen_ueber_drei_jahre :
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2023, 1, 1⟩ 36 = false ∧
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2023, 1, 2⟩ 36 = true := by decide

/-- Genau drei Jahre erlöschen das Recht nicht. -/
theorem nicht_erloschen_genau_drei_jahre : erloschenDurchUnterbrechung ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ 36 = false := by decide

/-- Die verlängerte Frist liegt immer zwischen 36 und 60 Monaten (§ 27 Abs 1 lit g, Abs 2; VwGH 87/07/0079). -/
theorem verlaengerte_frist_grenzen (g : Nat) : 36 ≤ verlaengerteFrist g ∧ verlaengerteFrist g ≤ 60 := by
  unfold verlaengerteFrist hoechstfristMonate
  omega

/-- Issue #137, Beispiel: Anlage seit 1. Jänner 2020 betriebsunfähig. Mit der größten Verlängerung (gesamt fünf Jahre) ist das Recht am 1. Jänner
    2025 noch nicht erloschen, ab dem 2. Jänner 2025 erloschen; auch ein Antrag auf mehr als fünf Jahre (hier 96 Monate, die Lesart 3 + 5) ändert daran
    nichts. Die frühere Lesart (Verlängerung um fünf Jahre auf 96 Monate) würde das Recht am 2. Jänner 2025 noch bestehen lassen (Gegenprobe, ohne
    `verlaengerteFrist`). Beide Ausgänge kommen vor. -/
theorem frist_gesamtdauer_beispiel :
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ (verlaengerteFrist 60) = false ∧
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2025, 1, 2⟩ (verlaengerteFrist 60) = true ∧
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2025, 1, 2⟩ (verlaengerteFrist 96) = true ∧
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2025, 1, 2⟩ 96 = false := by decide

/-- Ohne Verlängerung bleibt es bei 36 Monaten. -/
theorem ohne_verlaengerung_36 :
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2023, 1, 2⟩ (verlaengerteFrist 0) = true ∧
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2023, 1, 1⟩ (verlaengerteFrist 0) = false := by decide

/-- Die Betriebsunfähigkeit zählt als Unterbrechung, eine Renovierung nicht als Nutzung (VwGH Ra 2024/07/0106, Rechtssätze L03 bis L05, Anwendung auf die
    Eingaben; Zahlenbeispiel, ausgewiesen): Ist die Anlage seit 1. Jänner 2020 betriebsunfähig (auch wenn sie renoviert wird), ist das Recht am 1. März
    2023 erloschen. -/
theorem betriebsunfaehigkeit_beispiel : erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2023, 3, 1⟩ 36 = true := by decide

/-- Eine längere Frist verschiebt das Erlöschen: Was bei 60 Monaten erloschen ist, ist es auch bei 36 (§ 27 Abs 2). Beispiel an zwei Stichtagen. -/
theorem verlaengerung_verschiebt :
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2025, 1, 2⟩ 60 = true ∧ erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2025, 1, 2⟩ 36 = true ∧
    erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2024, 1, 2⟩ 60 = false ∧ erloschenDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2024, 1, 2⟩ 36 = true := by decide

/-- Die Frist zur Wiederaufnahme des Betriebs: zwölf Monate sind noch zulässig, elf nicht (§ 27 Abs 3 Satz 1). -/
theorem wiederaufnahmefrist_grenze : wiederaufnahmefristZulaessig 12 = true ∧ wiederaufnahmefristZulaessig 11 = false := by decide

/-- § 12 Abs 2 WRG: Gemeingebrauch und rechtswidrige Nutzung sind keine bestehenden Rechte, rechtmäßige Nutzung und Grundeigentum sind es. Beide Ausgänge kommen vor. -/
theorem bestehende_rechte_beispiele :
    istBestehendesRecht .rechtmaessigeWassernutzung = true ∧ istBestehendesRecht .grundeigentum = true ∧
    istBestehendesRecht .gemeingebrauch = false ∧ istBestehendesRecht .rechtswidrigeWassernutzung = false := by decide

/-- § 12 Abs 1 WRG: Wahrt ein Maß und eine Art der Benutzung beides, was die Bestimmung verlangt: kein beeinträchtigtes öffentliches Interesse, kein verletztes bestehendes Recht?
    `ja` sagt nichts darüber, ob die Bewilligung zu erteilen ist.
    @key p12/abs1 -/
def wahrtInteressenUndRechte (oeffentlichesInteresseBeeintraechtigt bestehendesRechtVerletzt : Wertung) : Wertung :=
  (oeffentlichesInteresseBeeintraechtigt.oder bestehendesRechtVerletzt).nicht

/-- Die Folge einer Änderung des Grundwasserstandes nach § 12 Abs 4. -/
inductive Grundwasserfolge where
  /-- Steht der Bewilligung nicht entgegen; für die voraussichtliche Verschlechterung des Bodens gebührt Entschädigung. -/
  | nichtEntgegenMitEntschaedigung
  /-- Steht der Bewilligung nicht entgegen; eine Verschlechterung ist nicht vorauszusehen. -/
  | nichtEntgegen
  /-- Das Grundstück bleibt nicht auf die bisher geübte Art benutzbar; § 12 Abs 4 sagt nicht, was dann gilt. -/
  | nichtInAbs4Geregelt
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 4 WRG: Änderung des Grundwasserstandes durch eine geplante Anlage.
    @key p12/abs4/satz1
    @key p12/abs4/satz2 -/
def grundwasseraenderung (wieBisherBenutzbar verschlechterungVorauszusehen : Wertung) : Grundwasserfolge :=
  match wieBisherBenutzbar, verschlechterungVorauszusehen with
  | .nein, _ => .nichtInAbs4Geregelt
  | .ja, .ja => .nichtEntgegenMitEntschaedigung
  | .ja, .nein => .nichtEntgegen
  | _, _ => .offen

/-- § 21 Abs 1 Satz 2 WRG in der am Tag `tag` geltenden Fassung: Höchstdauer. Vor dem 1. Juli 1990 ist keine Fassung gelesen (`none`). Bewässerung: 10 Jahre bis 30. März 2011,
    12 Jahre bis 22. November 2018, dann 25. Sonst durchgehend 90.
    @key p21/abs1/satz2 -/
def hoechstdauerJahreAm (tag : Datum) (z : Zweck) : Option Nat :=
  if Datum.lt tag ⟨1990, 7, 1⟩ then none
  else match z with
  | .sonstiger => some 90
  | .bewaesserung =>
      if Datum.lt tag ⟨2011, 3, 31⟩ then some 10
      else if Datum.lt tag ⟨2018, 11, 23⟩ then some 12
      else some 25

/-- § 21 Abs 2 Satz 3 und 4 WRG: Geltende Dauer eines Bescheids vom Tag `erlassen`. Mit bestimmter Frist gilt sie. Ohne Bestimmung: Bescheide vor dem 1. Juli 1990 werden nicht berührt
    (`none`); sonst die Höchstdauer, solange sie seit dem Erlass gleich geblieben ist. Für Bewässerungsbescheide vor dem 23. November 2018 bleibt offen, welche Frist „die im Abs. 1
    genannte“ ist (`none`).
    @key p21/abs2/satz4 -/
def geltendeDauerJahreAm (erlassen : Datum) (z : Zweck) (bestimmt : Option Nat) : Option Nat :=
  match bestimmt with
  | some j => some j
  | none =>
      if Datum.lt erlassen ⟨1990, 7, 1⟩ then none
      else match z with
      | .sonstiger => some 90
      | .bewaesserung => if Datum.lt erlassen ⟨2018, 11, 23⟩ then none else some 25

/-- § 21 Abs 2 Satz 2 WRG: Darf das Verwaltungsgericht eine im Bescheid fehlende Frist ergänzen? Nur im Beschwerdeverfahren, wenn es nach § 28 VwGVG in der Sache selbst entscheidet. `nein` sagt nichts darüber, ob
    das Gericht eine bestimmte Frist im Beschwerdeverfahren ändern darf.
    @key p21/abs2/satz2 -/
def gerichtDarfFristErgaenzen (fristImBescheid beschwerdeverfahren entscheidetInDerSache : Bool) : Bool :=
  !fristImBescheid && beschwerdeverfahren && entscheidetInDerSache

/-- Der Stand des Verfahrens über das Ansuchen um Wiederverleihung. -/
inductive Verfahrensstand where
  /-- Noch nicht rechtskräftig entschieden. -/
  | anhaengig
  /-- Rechtskräftig abgewiesen, ohne Anrufung eines Höchstgerichts. -/
  | abgewiesen
  /-- Gegen die Abweisung wurde der VwGH oder der VfGH angerufen, der noch nicht entschieden hat. -/
  | hoechstgerichtAngerufen
  /-- Der Antrag wurde rechtskräftig zurückgewiesen, nicht abgewiesen (VwGH Ro 2025/07/0003); solange die Zurückweisung nicht rechtskräftig ist, ist der Stand `anhaengig`. -/
  | zurueckgewiesen
  deriving DecidableEq, Repr

/-- Was der Ablauf der Bewilligungsdauer bewirkt. -/
inductive Ablauf where
  /-- Die Bewilligung läuft mit der Bewilligungsdauer ab. -/
  | laeuftAb
  /-- Der Ablauf ist bis zur rechtskräftigen Entscheidung gehemmt. -/
  | gehemmt
  /-- Die Bewilligungsdauer wird bis zur Entscheidung des Gerichtes verlängert. -/
  | verlaengert
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 3 Satz 3 WRG: Wirkung eines Ansuchens um Wiederverleihung auf den Ablauf. Die Verlängerung bei Anrufung eines Höchstgerichts nennt „die Abweisung eines Ansuchens“, ohne zu sagen,
    ob auch die eines verspäteten; das Modell lässt diesen Fall offen.
    @key p21/abs3/satz3 -/
def ablaufStand (antrag ablauf : Datum) (stand : Verfahrensstand) : Ablauf :=
  match antragszeitpunkt antrag ablauf, stand with
  | .rechtzeitig, .anhaengig => .gehemmt
  | .rechtzeitig, .hoechstgerichtAngerufen => .verlaengert
  | .rechtzeitig, .abgewiesen => .laeuftAb
  | _, .zurueckgewiesen => .laeuftAb
  | _, .hoechstgerichtAngerufen => .offen
  | _, _ => .laeuftAb

/-- § 21 Abs 3 Satz 4 WRG: Gilt die Wasserbenutzung im Widerstreit mit geplanten Wasserbenutzungen als bestehendes Recht (§ 16)? Nur bei rechtzeitigem Ansuchen.
    @key p21/abs3/satz4 -/
def giltAlsBestehendImWiderstreit (antrag ablauf : Datum) : Bool := decide (antragszeitpunkt antrag ablauf = .rechtzeitig)

/-- Die Antwort zur Änderung des Zwecks. -/
inductive Zweckantwort where
  /-- Die Bewilligung zur Änderung ist zu erteilen. -/
  | zuErteilen
  /-- Kein Anspruch nach Satz 2; ob die Behörde dennoch bewilligen darf, sagt Satz 2 nicht. -/
  | keinAnspruchNachSatz2
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 4 WRG: Die Änderung des Zwecks braucht eine Bewilligung; diese ist zu erteilen, wenn die Benutzung dem Stand der Technik entspricht, der bisherige Zweck nicht entscheidend war und
    dem neuen Zweck weder öffentliche Interessen noch fremde Rechte entgegenstehen.
    @key p21/abs4/satz1
    @key p21/abs4/satz2 -/
def zweckaenderung (entsprichtStandDerTechnik bisherigerZweckEntscheidend neuemZweckSteht : Wertung) : Zweckantwort :=
  match (entsprichtStandDerTechnik.und bisherigerZweckEntscheidend.nicht).und neuemZweckSteht.nicht with
  | .ja => .zuErteilen
  | .nein => .keinAnspruchNachSatz2
  | .offen => .offen

/-- § 21 Abs 5 WRG: Ist die Frist neu zu bestimmen? Bei Bewilligung von Änderungen zur Anpassung an den Stand der Technik oder an die wasserwirtschaftlichen Verhältnisse, die mit einer Änderung des
    Maßes oder der Art verbunden sind.
    @key p21/abs5 -/
def fristNeuZuBestimmen (aenderungZurAnpassung massOderArtGeaendert : Bool) : Bool := aenderungZurAnpassung && massOderArtGeaendert

/-- Am Stichtag der geltenden Fassung stimmen `hoechstdauerJahre` und `hoechstdauerJahreAm` überein. -/
theorem hoechstdauer_heute (z : Zweck) : hoechstdauerJahreAm ⟨2026, 12, 26⟩ z = some (hoechstdauerJahre z) := by
  cases z <;> decide

/-- Die Höchstdauer bei Bewässerung nach den Fassungen, je beiderseits der Grenzen. -/
theorem hoechstdauer_nach_fassung :
    hoechstdauerJahreAm ⟨1990, 6, 30⟩ .bewaesserung = none ∧ hoechstdauerJahreAm ⟨1990, 7, 1⟩ .bewaesserung = some 10 ∧
    hoechstdauerJahreAm ⟨2011, 3, 30⟩ .bewaesserung = some 10 ∧ hoechstdauerJahreAm ⟨2011, 3, 31⟩ .bewaesserung = some 12 ∧
    hoechstdauerJahreAm ⟨2018, 11, 22⟩ .bewaesserung = some 12 ∧ hoechstdauerJahreAm ⟨2018, 11, 23⟩ .bewaesserung = some 25 ∧
    hoechstdauerJahreAm ⟨1990, 6, 30⟩ .sonstiger = none ∧ hoechstdauerJahreAm ⟨2000, 1, 1⟩ .sonstiger = some 90 := by
  decide

/-- Ohne Frist: Bescheide vor Juli 1990 ohne Zahl; danach bei sonstigem Zweck 90 Jahre, bei Bewässerung erst ab 23. November 2018 eine Zahl; die bestimmte Frist gilt immer. -/
theorem geltende_dauer_nach_erlass :
    geltendeDauerJahreAm ⟨1990, 6, 30⟩ .sonstiger none = none ∧ geltendeDauerJahreAm ⟨1990, 7, 1⟩ .sonstiger none = some 90 ∧
    geltendeDauerJahreAm ⟨2018, 11, 22⟩ .bewaesserung none = none ∧ geltendeDauerJahreAm ⟨2018, 11, 23⟩ .bewaesserung none = some 25 ∧
    geltendeDauerJahreAm ⟨1980, 1, 1⟩ .bewaesserung (some 30) = some 30 := by
  decide

/-- Das Gericht darf eine fehlende Frist nur unter allen drei Bedingungen ergänzen. -/
theorem gericht_beispiele :
    gerichtDarfFristErgaenzen false true true = true ∧ gerichtDarfFristErgaenzen true true true = false ∧
    gerichtDarfFristErgaenzen false false true = false ∧ gerichtDarfFristErgaenzen false true false = false := by
  decide

/-- Der Ablauf bei rechtzeitigem Antrag (31. 12. 2035 bei Ablauf 31. 12. 2040) und bei verspätetem (1. 7. 2040). -/
theorem ablauf_beispiele :
    ablaufStand ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ .anhaengig = .gehemmt ∧ ablaufStand ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ .hoechstgerichtAngerufen = .verlaengert ∧
    ablaufStand ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ .abgewiesen = .laeuftAb ∧ ablaufStand ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ .anhaengig = .laeuftAb ∧
    ablaufStand ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ .hoechstgerichtAngerufen = .offen ∧
    ablaufStand ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ .zurueckgewiesen = .laeuftAb ∧
    giltAlsBestehendImWiderstreit ⟨2035, 12, 31⟩ ⟨2040, 12, 31⟩ = true ∧ giltAlsBestehendImWiderstreit ⟨2040, 7, 1⟩ ⟨2040, 12, 31⟩ = false := by
  decide

/-- Zweckänderung: alle Voraussetzungen; eine fehlende schließt den Anspruch aus; die Frist ist nur bei Anpassung mit geändertem Maß oder geänderter Art neu zu bestimmen. -/
theorem zweck_und_neue_frist :
    zweckaenderung .ja .nein .nein = .zuErteilen ∧ zweckaenderung .nein .nein .nein = .keinAnspruchNachSatz2 ∧
    zweckaenderung .ja .ja .nein = .keinAnspruchNachSatz2 ∧ zweckaenderung .ja .nein .ja = .keinAnspruchNachSatz2 ∧ zweckaenderung .ja .offen .nein = .offen ∧
    fristNeuZuBestimmen true true = true ∧ fristNeuZuBestimmen true false = false ∧ fristNeuZuBestimmen false true = false := by
  decide

/-- § 12 Abs 1 und 4 an Beispielen: beide Bedingungen; Grundwasserfolgen. -/
theorem abs1_und_abs4 :
    wahrtInteressenUndRechte .nein .nein = .ja ∧ wahrtInteressenUndRechte .ja .nein = .nein ∧ wahrtInteressenUndRechte .nein .ja = .nein ∧
    wahrtInteressenUndRechte .nein .offen = .offen ∧ grundwasseraenderung .ja .ja = .nichtEntgegenMitEntschaedigung ∧
    grundwasseraenderung .ja .nein = .nichtEntgegen ∧ grundwasseraenderung .nein .ja = .nichtInAbs4Geregelt ∧ grundwasseraenderung .ja .offen = .offen := by
  decide

/-- § 21 Abs 2: Der letzte Tag der Dreimonatsfrist ist rechtzeitig, der folgende nicht. -/
theorem ergaenzung_grenze :
    ergaenzungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧ ergaenzungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by
  decide +kernel

/-- § 21 Abs 3: Genau sechs Monate vor Ablauf ist der Antrag noch rechtzeitig. -/
theorem antrag_genau_sechs_monate : antragszeitpunkt ⟨2040, 6, 15⟩ ⟨2040, 12, 15⟩ = .rechtzeitig := by decide +kernel

/-- § 12 Abs 2: Auch die Nutzungsbefugnis nach § 5 Abs 2 ist ein bestehendes Recht. -/
theorem nutzungsbefugnis_bestehend : istBestehendesRecht .nutzungsbefugnisAbs5Abs2 = true := rfl

end AustrianLawLean.WRG.Bewilligung
