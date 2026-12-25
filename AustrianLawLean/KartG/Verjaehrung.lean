import AustrianLawLean.AHG.Haftung
import AustrianLawLean.AVG.Fristen

/-!
# Kartellgesetz 2005: Verjährung der Geldbuße (§ 33 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 33 (`NOR40236039`). Eine Abfrage mit `--datum 2028-01-01`
liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht. Im Frühjahr 2020 galt § 33 mit demselben Text wie heute Abs 1 (`NOR40192501`, Abfrage mit `--datum 2020-04-15`); Abs 2 kam später dazu. Bis 30. April 2017 bestand § 33 nur aus einem Satz (`NOR40065818`, Abfrage mit `--datum 2016-05-03`).
Zum Übergang: § 86 (`NOR40277140`) und § 87 (`NOR40093916`).
Dazu § 2 des 1. COVID-19-Justiz-Begleitgesetzes (`NOR40221458`), Fassung vom 1. Mai 2020.

Zitate:
* **§ 33 Abs 1 KartG:** „Eine Geldbuße darf nur verhängt werden, wenn der Antrag binnen fünf Jahren ab Beendigung der Rechtsverletzung gestellt wurde. Diese
  Frist wird unterbrochen, sobald mindestens einem an der Rechtsverletzung beteiligten Unternehmer oder einer beteiligten Unternehmervereinigung eine auf Ermittlung
  oder Verfolgung der Rechtsverletzung gerichtete Handlung der Bundeswettbewerbsbehörde bekannt gegeben wird. Mit jeder Unterbrechung beginnt die Frist neu zu
  laufen; sie endet jedoch jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung. Die Dauer eines Verfahrens vor einem Gericht wird in die Frist nicht
  eingerechnet.“
* **§ 33 Abs 2 KartG:** „Die Verjährung der Rechtsverletzung wird überdies für die Dauer eines Verfahrens vor einer Wettbewerbsbehörde eines EU-Mitgliedstaats oder
  EWR-Vertragsstaats oder vor der Kommission wegen desselben nach Art. 101 oder 102 AEUV verbotenen Verhaltens gehemmt. Die Hemmung der Verjährungsfrist beginnt mit
  der Mitteilung der ersten förmlichen Ermittlungshandlung an mindestens einen Unternehmer, gegen den sich das Verfahren richtet, und endet mit der Entscheidung
  über die Abstellung oder Feststellung, die Annahme einer Verpflichtungszusage oder die Geldbuße oder mit dem Abschluss eines bei einer Rechtsmittelinstanz
  anhängigen Verfahrens. Sie gilt für alle Unternehmer oder Unternehmervereinigungen, die an der Rechtsverletzung beteiligt waren. Die Verjährungsfrist endet jedoch
  jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung.“
* **§ 33 KartG bis 30. April 2017:** „Eine Geldbuße darf nur verhängt werden, wenn der Antrag binnen fünf Jahren ab Beendigung der Rechtsverletzung gestellt wurde.“
* **§ 86 Abs 5 KartG:** § 33 „in der Fassung des Bundesgesetzes BGBl. I Nr. 56/2017“ gilt ab „1. Mai 2017“. Eine Regel für ältere Verstöße steht dort nicht, auch nicht in Abs 6 und 7.
* **§ 86 Abs 12 Satz 3 KartG:** „§ 33 in der Fassung des Bundesgesetzes BGBl. I Nr. 176/2021 ist auf Rechtsverletzungen anzuwenden, die zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes noch nicht verjährt sind.“
* **§ 2 1. COVID-19-JuBG:** „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht
  eingerechnet.“ In Kraft getreten ist das Gesetz am 22. März 2020 (`NOR40221468`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §33" --gericht Justiz --text` (ein Rechtssatz):
* **OGH RS0130390** (zu § 33 KartG 2005): »Bei fortgesetzten Delikten, also solchen Verstößen, die aus mehreren Teilhandlungen bestehen, die in ihrer Begehungsweise gleichartig
  sind, in einem nahen zeitlichen Zusammenhang stehen und von einem Gesamtvorsatz getragen sind, beginnt die Verjährungsfrist erst mit Beendigung des letzten Teilakts zu laufen.«
  Das Modell nimmt als Beginn die „Beendigung der Rechtsverletzung“ als Eingabe (bei einem fortgesetzten Delikt: den Tag des letzten Teilakts).

Zum Übergang am 1. Mai 2017, abgefragt am 25. Dezember 2026 in den Entscheidungstexten der Justiz (`'§ 33 KartG'`, `'56/2017' UND Geldbuße`, `Verfolgungsverjährung UND Kartellgericht`, `'Beendigung der Rechtsverletzung' UND Geldbuße`,
`KaWeRÄG 2017 Verjährung`): **Es wurde keine Entscheidung gefunden,** die eine damals laufende Frist nach der Novelle beurteilt. 16 Ok 3/14, 16 Ok 10/15d, 16 Ok 2/15b und 16 Ok 7/15p sind älter; 16 Ok 4/23h (Rz 62) und 4 Ob 24/24v (Rz 43) nennen § 33 nur nebenbei.

## Materialien zum 1. Mai 2017

Die Erläuterungen zur Regierungsvorlage (1522 der Beilagen XXV. GP, zu Z 5) sagen: »Einer Übergangsregel bedarf es nicht«. Rechtsverletzungen, »die am 30.4.2012 beendet waren und für die noch keine Verfolgungshandlung gesetzt wurde«, seien am
1. Mai 2017 »bereits verjährt«. War die Tat am 30. April 2012 noch nicht beendet, unterbricht eine Handlung, die am 1. Mai 2017 bekannt gegeben wird, die Frist »nach dem neuen Regime«. So rechnet das Modul. Zu Handlungen vor dem 1. Mai 2017
sagen die Erläuterungen nichts Eindeutiges; der Nebensatz zur Verfolgungshandlung passt nicht zum alten Gesetz, das keine Unterbrechung kannte.

## Modellannahmen

* **Welche Regeln für welche Tat gelten:** Endete sie vor dem 1. Jänner 2006, gibt es keine Antwort (`none`). War sie am 1. Mai 2017 verjährt, zählen nur die fünf Jahre. Lief die Frist damals noch, wirken Unterbrechungen und Gerichtsverfahren ab diesem Tag.
  Ob auch frühere zählen, ist nicht geklärt. Das Modul nennt deshalb zwei mögliche letzte Tage (`LetzterTag`), und ein Antrag dazwischen ist `offen`. Die Hemmung nach Abs 2 zählt nur, wenn die Tat am 10. September 2021 ohne sie noch nicht verjährt war;
  dann auch für die Zeit davor (Lesart: § 86 Abs 12 Satz 3 nennt die Rechtsverletzung, nicht den Tag des Verfahrens).
* Eine Ermittlungshandlung vor der Beendigung des Verstoßes ändert nichts, weil die Frist noch nicht läuft.

* Der Tag der Beendigung der Rechtsverletzung ist Eingabe. Die Frist von fünf Jahren endet am Tag gleicher Zahl fünf Jahre danach (`plusJahre`, mit Klemmregel für den 29. Februar); eine
  Verschiebung wegen Samstag, Sonntag oder Feiertag ist **nicht** modelliert (Lesart: eine Frist des materiellen Rechts; das Gesetz sagt dazu nichts).
* Die Unterbrechungen (Abs 1 Satz 2 und 3) sind eine nach Tagen **aufsteigend geordnete** Liste der Tage, an denen eine auf Ermittlung oder Verfolgung gerichtete Handlung der
  Bundeswettbewerbsbehörde mindestens einem Beteiligten bekannt gegeben wurde. Eine Unterbrechung wirkt nur, wenn sie innerhalb der gerade laufenden Frist liegt; sie lässt die Frist neu
  beginnen. Eine Unterbrechung nach Ablauf der Frist lässt die verjährte Rechtsverletzung nicht wieder aufleben (Lesart).
* Die Dauer eines Gerichtsverfahrens (Abs 1 letzter Satz) und die Hemmung nach Abs 2 (Verfahren einer anderen Wettbewerbsbehörde oder der Kommission) sind als Zahl von Tagen Eingabe; sie
  verlängern das Ende der fünfjährigen Frist. Die absolute Grenze von zehn Jahren nach der Beendigung gilt „jedenfalls“ und deckelt das Ergebnis, auch bei der Dauer eines Gerichtsverfahrens
  (Lesart; im Abs 1 steht der Satz über das Gericht nach dem Satz über die zehn Jahre). **Die Gegenlesart** („zehn Jahre plus Gerichtsdauer“, `verjaehrungsEndeGerichtLesart`) ist
  ebenfalls vertretbar, siehe Befunde; welche gilt, ist nicht entschieden.
* **Frühjahr 2020:** Den Antrag auf eine Geldbuße stellen die Amtsparteien beim Kartellgericht, also bei einem Gericht. Lief die Frist zwischen 22. März und 30. April 2020, zählen diese Tage nicht mit, höchstens 40
  (`mitFruehjahr2020`, gerechnet mit `AHG.Haftung.covidTage`). Der Bericht des Budgetausschusses zu § 2 (112 der Beilagen XXVII. GP) nennt „Verjährungsfristen“ als erstes Beispiel für die gehemmten Fristen. Das gilt hier auch
  für die Grenze von zehn Jahren: § 2 nimmt keine Frist zum Antrag aus und ist das spätere, besondere Gesetz; „jedenfalls“ in § 33 regelt das Verhältnis zur Unterbrechung und Hemmung nach dem KartG. Das ist eine Lesart, eine Entscheidung dazu
  ist nicht bekannt.
* Hemmungstage und Tage eines Gerichtsverfahrens, die selbst zwischen 22. März und 30. April 2020 liegen, gibt der Aufrufer nicht an: Das Modell rechnet diesen Zeitraum schon ein, jeder Tag zählt nur einmal. Ob eine Unterbrechung noch in die Frist fällt,
  prüft das Modell ohne die eingegebenen Tage, weil es nicht weiß, wann sie lagen.
* Der Antrag ist rechtzeitig, wenn der Tag der Antragstellung nicht nach dem Ende der Frist liegt.

## Befunde

* Jede Unterbrechung schiebt das Ende hinaus (`unterbrechung_beispiele`), aber nie über zehn Jahre nach der Beendigung, wobei die Tage des Frühjahrs 2020 nicht mitzählen (`nie_ueber_zehn_jahre`).
* War die Tat am 30. April 2012 beendet, hilft keine spätere Handlung mehr; endete sie einen Tag später, kann eine Handlung vom 1. Mai 2017 die Frist noch verlängern (`kartg_geldbusse_verjaehrung_mai_2017`).
* Endete die Verletzung vor dem 30. April 2020 und lief die Frist im Frühjahr 2020 noch, kann der Antrag bis zu 40 Tage später kommen (`kartg_geldbusse_verjaehrung_fruehjahr_2020`, `mitFruehjahr2020_hoechstens`); danach begonnene Fristen ändern sich nicht (`mitFruehjahr2020_danach`).
* Wird die Rechtsverletzung vier Jahre nach Beendigung durch ein Auskunftsverlangen unterbrochen, hat die Behörde wieder fünf Jahre, bis höchstens zehn Jahre nach Beendigung
  (`unterbrechung_beispiele`).
* **Offen (Lesart, gestützt auf Materialien und Unionsrecht, keine Entscheidung): Schiebt die Dauer eines Gerichtsverfahrens die Zehnjahresgrenze hinaus?** Der Wortlaut des Abs 1 („sie endet jedoch jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung.
  Die Dauer eines Verfahrens vor einem Gericht wird in die Frist nicht eingerechnet.“) bleibt mehrdeutig: Der Satz über das Gericht steht hinter dem Satz über die zehn Jahre, und „in die Frist“ kann die
  Fünfjahresfrist oder die Frist samt Zehnjahresgrenze meinen; Abs 2 sagt für die Hemmung dagegen ausdrücklich „jedenfalls zehn Jahre“. Die Materialien sprechen eher für die Gegenlesart: Die Erläuterungen
  zum Ministerialentwurf 230/ME XXV. GP (zu Z 3, § 33; nicht die Regierungsvorlage) sagen, die Regelung ergänze die Unterbrechung „durch eine absolute Verjährungsfrist von in der Regel zehn Jahren (Art. 25 Abs. 5 zweiter Satz)
  und die Anordnung, dass die Verfolgungsverjährung während eines anhängigen Gerichtsverfahrens ruht“ und „bildet diese europarechtliche Bestimmung auch für das nationale Verfahrensrecht ab“; „Wesentlich ist auch, dass
  die Dauer eines Zwischenverfahrens vor einem Gericht nicht in die Frist eingerechnet werden soll.“ („Deshalb soll weder ein Verfahren vor dem Bundesverwaltungsgericht oder den Gerichtshöfen öffentlichen Rechts noch ein
  Verfahren vor dem Kartell- oder Kartellobergericht in die Verjährungszeit eingerechnet werden.“) Art 25 Abs 5 der Verordnung (EG) Nr. 1/2003, die § 33 nachbildet, sagt (Wortlaut am Amtsblatt gelesen, konsolidierte Fassung): „Die Verjährung tritt jedoch spätestens mit dem Tag ein, an dem die doppelte Verjährungsfrist verstrichen ist, ohne dass die Kommission eine Geldbuße oder ein Zwangsgeld festgesetzt hat. Diese Frist verlängert sich um den Zeitraum, in dem die Verjährung gemäß Absatz 6 ruht.“ (Abs 6: Ruhen, „solange wegen der Entscheidung der Kommission ein Verfahren vor dem Gerichtshof anhängig ist“; das stützt die Gegenlesart). Weder der Ministerialentwurf noch die Regierungsvorlage zum KaWeRÄG 2017 (1522 der Beilagen XXV. GP) sagen ausdrücklich, dass sich
  die absolute Zehnjahresfrist um die Gerichtsdauer verlängert; Materialien binden die Gerichte nicht. **Issue #149, teilweise (Materialien, keine Entscheidung):** Die Regierungsvorlage 1522 der Beilagen XXV. GP (KaWeRÄG 2017) enthält zu Z 5 (§ 33) denselben Wortlaut wie der Ministerialentwurf (Art 25 Abs 5 zweiter Satz, „Ruhen“ während eines Gerichtsverfahrens, „Wesentlich ist auch, dass die Dauer eines Zwischenverfahrens vor einem Gericht nicht in die Frist eingerechnet werden soll.“) und begründet die Zehnjahresgrenze mit: „Da die Verjährungsfrist für den (zunächst) unentdeckt gebliebenen Kartellanten ohnedies mit zehn Jahren nach Beendigung der Rechtsverletzung begrenzt ist, bedeutet die vorgeschlagene Regelung keine unzumutbare Beschränkung des Rechtsschutzes.“ Die Regierungsvorlage 951 der Beilagen XXVII. GP (KaWeRÄG 2021, zu § 33 Abs 2) gibt § 33 Abs 1 wieder („Die Frist beginnt mit jeder Unterbrechung neu zu laufen, endet jedoch jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung. Die Dauer eines Verfahrens vor einem Gericht wird in die Frist nicht eingerechnet.“) und sagt zur Hemmung nach Abs 2: „Auch dafür soll es aber bei der absoluten Verjährungsfrist von zehn Jahren ab Beendigung der Rechtsverletzung bleiben.“ Zur Gerichtsdauer und der Zehnjahresgrenze äußert sich keine der Vorlagen ausdrücklich; im RIS (Norm KartG 2005 §33, Justiz) steht nur RS0130390 (Fristbeginn), und der Entscheidungstext 16 Ok 6/23b (OGH 16. 10. 2024) behandelt die Verjährung nicht. Das Issue bleibt offen. Das Modell hält deshalb an `min` fest: `nie_ueber_zehn_jahre` gilt im Modell auch bei Gerichtsdauer; das ist die Lesart des Moduls
  (siehe Modellannahmen), keine Aussage des Gesetzes. Die Gegenlesart rechnet `verjaehrungsEndeGerichtLesart` (zehn Jahre plus Gerichtsdauer; `gerichtslesarten_beispiel`).
* **Ausgewiesen:** `fristEnde_grenze` und `nie_ueber_zehn_jahre` entfalten `min` in `fristEnde`; `fristEnde_monoton` ist Monotonie derselben Definition. Gehalt haben nur die Beispiele.
* Die Hemmung wegen eines Verfahrens einer anderen Wettbewerbsbehörde verlängert die Frist nur bis zum Ende der zehn Jahre (`hemmung_beispiele`).

## Nicht modelliert

* Verstöße, die vor dem 1. Jänner 2006 endeten: Für sie gilt § 143c KartG 1988 mit drei Jahren (§ 87 Abs 2). Die Funktionen geben dann `none` (`kartg_geldbusse_verjaehrung_vor_2006`). Dauerte der Verstoß über diesen Tag hinaus, gilt § 33 (OGH 16 Ok 2/15b, `KartG.Uebergangsrecht.bussrecht`).
* @nicht-modelliert 20004174/p33/abs2/satz2, 20004174/p33/abs2/satz3: Beginn und Ende der Hemmung und für wen sie gilt; die gehemmten Tage sind Eingabe.
* Die Zurechnung der Unterbrechung auf alle Beteiligten (Abs 1: es genügt die Bekanntgabe an einen), die Verjährung von Zwangsgeldern und Strafen der Bundeswettbewerbsbehörde (WettbG § 11a),
  die Verjährung der Vollstreckung der Geldbuße, Beginn und Ende der Hemmung im Einzelnen, Verschiebung eines Fristendes auf einen Werktag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 86, 87 KartG, § 2 1. COVID-19-JuBG, OGH RS0130390 | `kartg_geldbusse_verjaehrung_vor_2006`, `kartg_geldbusse_verjaehrung_mai_2017`, `kartg_geldbusse_verjaehrung_fruehjahr_2020`, `nie_ueber_zehn_jahre`, `fristEnde_monoton`, `unterbrechung_beispiele`, `hemmung_beispiele`

namespace AustrianLawLean.KartG.Verjaehrung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AHG.Haftung (covidTage covidVon covidBis covidTage_mono)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- Ein Verstoß und was die Verjährung beeinflussen kann. -/
structure Fall where
  /-- Tag, an dem die Rechtsverletzung beendet war. -/
  ende : Tag
  /-- § 33 Abs 1 Satz 2: Tage, an denen einem Beteiligten eine Ermittlungshandlung der Bundeswettbewerbsbehörde bekannt gegeben wurde, aufsteigend. -/
  unterbrechungen : List Tag
  /-- § 33 Abs 1 Satz 4: Tage eines Gerichtsverfahrens vor dem 1. Mai 2017. -/
  gerichtVorMai2017 : Nat
  /-- § 33 Abs 1 Satz 4: Tage eines Gerichtsverfahrens ab dem 1. Mai 2017. -/
  gerichtAbMai2017 : Nat
  /-- § 33 Abs 2: Tage, in denen ein Verfahren der Kommission oder einer Behörde eines anderen Staates die Frist hemmt. -/
  hemmung : Nat
  deriving DecidableEq, Repr

/-- 1. Jänner 2006: Das KartG 2005 tritt in Kraft. -/
def inKraft : Tag := tagNr 2006 1 1

/-- 1. Mai 2017: Seither gibt es Unterbrechung, Zehnjahresgrenze und die Regel zum Gerichtsverfahren (§ 86 Abs 5). -/
def novelle2017 : Tag := tagNr 2017 5 1

/-- 10. September 2021: Seither gibt es § 33 Abs 2 (§ 86 Abs 11 und 12). -/
def novelle2021 : Tag := tagNr 2021 9 10

/-- § 2 1. COVID-19-JuBG: Das Ende einer Frist, die am Tag `beginn` beginnt und sonst am Tag `ende` endet: Die Zeit vom 22. März bis 30. April 2020 zählt nicht mit, wenn die Frist damals lief (höchstens 40 Tage).
    * @key 20011087/p2/t1 -/
def mitFruehjahr2020 (beginn ende : Tag) : Tag := ende + covidTage .zivilrecht (argKalender .offen) false false beginn ende

/-- Der Tag `jahre` Jahre nach dem Tag `t`. -/
def jahreNach (t : Tag) (jahre : Nat) : Tag := (plusJahre (Datum.ofTag t) jahre).toTag

/-- § 33 Abs 1 Satz 2 und 3 KartG: Der Tag, an dem die laufende Fünfjahresfrist begonnen hat: die Beendigung (`beginn`) oder die letzte Unterbrechung. Eine Unterbrechung (`us`, aufsteigend) wirkt nur, wenn sie in die gerade laufende Frist fällt. Eine Handlung vor der Beendigung ändert nichts, weil die Frist noch nicht läuft.
    * @key 20004174/p33/abs1/satz2, 20004174/p33/abs1/satz3 -/
def letzterBeginn (beginn : Tag) : List Tag → Tag
  | [] => beginn
  | u :: us => if u ≤ mitFruehjahr2020 beginn (jahreNach beginn 5) then letzterBeginn (max beginn u) us else beginn

/-- § 33 Abs 1 KartG: Das Ende der fünfjährigen Frist mit den Unterbrechungen `us`, verlängert um `tage` nicht eingerechnete oder gehemmte Tage und um die Tage des Frühjahrs 2020.
    * @key 20004174/p33/abs1/satz1 -/
def fristEnde5 (beginn : Tag) (us : List Tag) (tage : Nat) : Tag :=
  mitFruehjahr2020 (letzterBeginn beginn us) (jahreNach (letzterBeginn beginn us) 5 + tage)

/-- § 33 KartG in der heutigen Fassung: letzter Tag für den Antrag. Das Ende der Fünfjahresfrist, höchstens aber zehn Jahre nach der Beendigung (und `zusatz` Tage nach der Gegenlesart). Die Hemmung zählt nur, wenn die Frist am 10. September 2021 ohne sie noch lief (§ 86 Abs 12 Satz 3).
    * @key 20004174/p33/abs1/satz3, 20004174/p33/abs1/satz4, 20004174/p33/abs2/satz1, 20004174/p33/abs2/satz4 -/
def fristEnde (ende : Tag) (us : List Tag) (gericht hemmung zusatz : Nat) : Tag :=
  let grenze := mitFruehjahr2020 ende (jahreNach ende 10 + zusatz)
  let ohneHemmung := min (fristEnde5 ende us gericht) grenze
  if ohneHemmung < novelle2021 then ohneHemmung else min (fristEnde5 ende us (gericht + hemmung)) grenze

/-- Der letzte Tag für den Antrag. Vor dem 1. Mai 2017 sagte das Gesetz nichts zu Unterbrechung und Gerichtsverfahren, und eine Übergangsregel fehlt. Deshalb gibt es zwei mögliche Tage. -/
structure LetzterTag where
  /-- Handlungen und Gerichtsverfahren vor dem 1. Mai 2017 zählen nicht. -/
  frueh : Tag
  /-- Sie zählen mit. -/
  spaet : Tag
  deriving DecidableEq, Repr

/-- `verjaehrungsEnde` für beide Lesarten zum Gerichtsverfahren: Bei `gegenlesart` schiebt es auch die Grenze von zehn Jahren hinaus. -/
def rechne (gegenlesart : Bool) (f : Fall) : Option LetzterTag :=
  let ende us gericht := fristEnde f.ende us gericht f.hemmung (if gegenlesart then gericht else 0)
  if f.ende < inKraft then none
  else if jahreNach f.ende 5 < novelle2017 then some ⟨fristEnde f.ende [] 0 0 0, fristEnde f.ende [] 0 0 0⟩
  else some ⟨ende (f.unterbrechungen.filter (novelle2017 ≤ ·)) f.gerichtAbMai2017, ende f.unterbrechungen (f.gerichtVorMai2017 + f.gerichtAbMai2017)⟩

/-- § 33, § 86 Abs 5, § 87 Abs 2 KartG: Bis zu welchem Tag kann eine Geldbuße beantragt werden? War die Tat am 1. Mai 2017 schon verjährt, zählen nur die fünf Jahre. `none`: Sie endete vor dem 1. Jänner 2006, dann gilt das KartG 1988. -/
def verjaehrungsEnde (f : Fall) : Option LetzterTag := rechne false f

/-- Gegenlesart zu § 33 Abs 1 letzter Satz: Die Dauer eines Gerichtsverfahrens schiebt auch die absolute Zehnjahresgrenze hinaus (so die Materialien zum Ministerialentwurf 230/ME XXV. GP
    und Art 25 Abs 5 der Verordnung (EG) Nr. 1/2003; **Lesart**, keine Entscheidung); die Hemmung nach Abs 2 verlängert nur die Fünfjahresfrist und bleibt an „jedenfalls zehn Jahre“ gebunden
    (ohne die Gerichtsdauer). -/
def verjaehrungsEndeGerichtLesart (f : Fall) : Option LetzterTag := rechne true f

/-- Das Ergebnis der Prüfung der Verjährung. -/
inductive Antrag where
  /-- Der Antrag auf Verhängung einer Geldbuße ist rechtzeitig gestellt. -/
  | rechtzeitig
  /-- Verjährt: Der Antrag wurde nach dem Ende der Frist gestellt. -/
  | verjaehrt
  /-- Es hängt davon ab, ob Handlungen oder Gerichtsverfahren vor dem 1. Mai 2017 zählen. Das ist nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 33 Abs 1 KartG: Ist der Antrag am Tag `antragAm` rechtzeitig? `none`: Die Rechtsverletzung endete vor dem 1. Jänner 2006.
    * @key 20004174/p33/abs1/satz1 -/
def pruefe (f : Fall) (antragAm : Tag) : Option Antrag :=
  (verjaehrungsEnde f).map fun t => if antragAm ≤ t.frueh then .rechtzeitig else if antragAm ≤ t.spaet then .offen else .verjaehrt

/-- Die Tage des Frühjahrs 2020 verlängern eine Frist um höchstens 40 Tage. -/
theorem mitFruehjahr2020_hoechstens (beginn ende : Tag) : mitFruehjahr2020 beginn ende ≤ ende + 40 := by
  refine Nat.add_le_add_left ?_ ende
  simp only [covidTage, AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit, Bool.false_eq_true, ite_false]
  split
  · exact Nat.le_trans (Nat.sub_le_sub_left (Nat.le_max_right _ _) _) (by decide)
  · exact Nat.zero_le _

/-- Beginnt eine Frist am 30. April 2020 oder später, ändert sich nichts. -/
theorem mitFruehjahr2020_danach (beginn ende : Tag) (h : covidBis ≤ beginn) : mitFruehjahr2020 beginn ende = ende := by
  have h0 : covidBis - max beginn (covidVon - 1) = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_max_left _ _))
  simp only [mitFruehjahr2020, covidTage, AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit, Bool.false_eq_true, ite_false, h0, ite_self]
  rfl

/-- Endet eine Frist ohne die Tage des Frühjahrs 2020 später, endet sie auch mit ihnen später. -/
theorem mitFruehjahr2020_monoton (beginn ende ende' : Tag) (h : ende ≤ ende') : mitFruehjahr2020 beginn ende ≤ mitFruehjahr2020 beginn ende' :=
  Nat.add_le_add h (covidTage_mono _ _ _ _ (Nat.le_refl _) h)

/-- Kein Ergebnis liegt hinter der Grenze von zehn Jahren. Ausgewiesen: entfaltet `min`. -/
theorem fristEnde_grenze (ende : Tag) (us : List Tag) (gericht hemmung zusatz : Nat) : fristEnde ende us gericht hemmung zusatz ≤ mitFruehjahr2020 ende (jahreNach ende 10 + zusatz) := by
  simp only [fristEnde]
  split <;> exact Nat.min_le_right _ _

/-- Die absolute Grenze: Ein Antrag nach Ablauf von zehn Jahren seit der Beendigung der Rechtsverletzung (ohne die Tage vom 22. März bis 30. April 2020) ist immer verjährt, was auch unterbrochen oder gehemmt wurde
    (für die Hemmung nach Abs 2 sagt das der Wortlaut; für die Dauer eines Gerichtsverfahrens nach Abs 1 ist es die Lesart dieses Moduls). -/
theorem nie_ueber_zehn_jahre (f : Fall) (antragAm : Tag) (h2006 : inKraft ≤ f.ende) (h : mitFruehjahr2020 f.ende (jahreNach f.ende 10) < antragAm) :
    pruefe f antragAm = some .verjaehrt := by
  have g (us : List Tag) (n m : Nat) : ¬ antragAm ≤ fristEnde f.ende us n m 0 := Nat.not_le.2 (Nat.lt_of_le_of_lt (fristEnde_grenze _ _ _ _ _) h)
  simp only [pruefe, verjaehrungsEnde, rechne, ite_eq_right (Nat.not_lt.2 h2006), Bool.false_eq_true, ite_false]
  split <;> simp only [Option.map_some, ite_eq_right (g _ _ _)]

/-- Ein längeres Gerichtsverfahren oder eine längere Hemmung verkürzt die Frist nie. -/
theorem fristEnde_monoton (ende : Tag) (us : List Tag) (n n' m m' z : Nat) (hn : n ≤ n') (hm : m ≤ m') :
    fristEnde ende us n m z ≤ fristEnde ende us n' m' z := by
  have k (a b : Nat) (h : a ≤ b) : min (fristEnde5 ende us a) (mitFruehjahr2020 ende (jahreNach ende 10 + z)) ≤ min (fristEnde5 ende us b) (mitFruehjahr2020 ende (jahreNach ende 10 + z)) :=
    Nat.le_min.2 ⟨Nat.le_trans (Nat.min_le_left _ _) (mitFruehjahr2020_monoton _ _ _ (Nat.add_le_add_left h _)), Nat.min_le_right _ _⟩
  simp only [fristEnde]
  split <;> split
  · exact k _ _ hn
  · exact k _ _ (Nat.le_trans hn (Nat.le_add_right _ _))
  · next h1 h2 => exact absurd (Nat.lt_of_le_of_lt (k _ _ hn) h2) h1
  · exact k _ _ (Nat.add_le_add hn hm)

set_option maxRecDepth 20000 in
/-- Endete die Rechtsverletzung vor dem 1. Jänner 2006, gibt das Modul keine Antwort. Nach altem Recht waren es drei Jahre: Nach einem Ende am 27. Februar 2004 wäre ein Antrag
    im Mai 2008 mit den fünf Jahren des § 33 rechtzeitig, tatsächlich ist er verspätet. Endete sie am 1. Jänner 2006, gilt § 33, auch wenn sie früher begonnen hat. -/
theorem kartg_geldbusse_verjaehrung_vor_2006 :
    verjaehrungsEnde ⟨tagNr 2004 2 27, [], 0, 0, 0⟩ = none ∧ pruefe ⟨tagNr 2004 2 27, [], 0, 0, 0⟩ (tagNr 2008 5 5) = none ∧
    verjaehrungsEnde ⟨tagNr 2005 12 31, [], 0, 0, 0⟩ = none ∧ verjaehrungsEndeGerichtLesart ⟨tagNr 2005 12 31, [], 0, 0, 0⟩ = none ∧
    verjaehrungsEnde ⟨tagNr 2006 1 1, [], 0, 0, 0⟩ = some ⟨tagNr 2011 1 1, tagNr 2011 1 1⟩ ∧
    pruefe ⟨tagNr 2006 1 1, [], 0, 0, 0⟩ (tagNr 2011 1 1) = some .rechtzeitig ∧ pruefe ⟨tagNr 2006 1 1, [], 0, 0, 0⟩ (tagNr 2011 1 2) = some .verjaehrt := by
  decide

set_option maxRecDepth 20000 in
/-- Der Stichtag 1. Mai 2017. Endete die Tat am 30. April 2012, war der 30. April 2017 der letzte Tag, und nichts verlängert die Frist mehr. Endete sie einen Tag später, lief die Frist am 1. Mai 2017 noch, und
    eine Handlung an diesem Tag unterbricht sie. Beides steht so in den Erläuterungen. Eine Handlung vom 30. April 2017 oder ein Gerichtsverfahren aus dieser Zeit: Ob sie zählen, ist offen. -/
theorem kartg_geldbusse_verjaehrung_mai_2017 :
    verjaehrungsEnde ⟨tagNr 2012 4 30, [tagNr 2014 5 5, tagNr 2017 5 2], 50, 100, 200⟩ = some ⟨tagNr 2017 4 30, tagNr 2017 4 30⟩ ∧
    verjaehrungsEndeGerichtLesart ⟨tagNr 2012 4 30, [tagNr 2014 5 5], 50, 100, 200⟩ = some ⟨tagNr 2017 4 30, tagNr 2017 4 30⟩ ∧
    verjaehrungsEnde ⟨tagNr 2012 5 1, [], 0, 0, 0⟩ = some ⟨tagNr 2017 5 1, tagNr 2017 5 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2012 5 1, [tagNr 2017 5 1], 0, 0, 0⟩ = some ⟨tagNr 2022 6 10, tagNr 2022 6 10⟩ ∧
    verjaehrungsEnde ⟨tagNr 2012 5 1, [tagNr 2017 5 2], 0, 0, 0⟩ = some ⟨tagNr 2017 5 1, tagNr 2017 5 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2012 5 1, [tagNr 2017 4 30], 0, 0, 0⟩ = some ⟨tagNr 2017 5 1, tagNr 2022 6 9⟩ ∧
    verjaehrungsEnde ⟨tagNr 2012 6 1, [], 30, 10, 0⟩ = some ⟨tagNr 2017 6 11, tagNr 2017 7 11⟩ ∧
    verjaehrungsEnde ⟨tagNr 2010 4 1, [tagNr 2014 4 1, tagNr 2018 4 3], 0, 0, 0⟩ = some ⟨tagNr 2015 4 1, tagNr 2015 4 1⟩ ∧
    pruefe ⟨tagNr 2012 5 1, [tagNr 2017 4 30], 0, 0, 0⟩ (tagNr 2017 5 1) = some .rechtzeitig ∧ pruefe ⟨tagNr 2012 5 1, [tagNr 2017 4 30], 0, 0, 0⟩ (tagNr 2017 5 2) = some .offen ∧
    pruefe ⟨tagNr 2012 5 1, [tagNr 2017 4 30], 0, 0, 0⟩ (tagNr 2022 6 9) = some .offen ∧ pruefe ⟨tagNr 2012 5 1, [tagNr 2017 4 30], 0, 0, 0⟩ (tagNr 2022 6 10) = some .verjaehrt := by
  decide

set_option maxRecDepth 20000 in
/-- Beispiele: Ende der Rechtsverletzung am 1. März 2021: ohne Unterbrechung endet die Frist am 1. März 2026; wird am 1. März 2025 ein Auskunftsverlangen bekannt gegeben, am 1. März 2030; eine
    zweite Unterbrechung am 1. Juni 2029 schiebt sie weiter auf den 1. Juni 2034, aber die absolute Grenze ist der 1. März 2031. Eine Unterbrechung am letzten Tag wirkt, eine nach Ablauf (2. März 2026) ändert nichts,
    ebenso eine Handlung, als der Verstoß noch lief (1. Juli 2020). -/
theorem unterbrechung_beispiele :
    verjaehrungsEnde ⟨tagNr 2021 3 1, [], 0, 0, 0⟩ = some ⟨tagNr 2026 3 1, tagNr 2026 3 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [tagNr 2025 3 1], 0, 0, 0⟩ = some ⟨tagNr 2030 3 1, tagNr 2030 3 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [tagNr 2025 3 1, tagNr 2029 6 1], 0, 0, 0⟩ = some ⟨tagNr 2031 3 1, tagNr 2031 3 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [tagNr 2026 3 1], 0, 0, 0⟩ = some ⟨tagNr 2031 3 1, tagNr 2031 3 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [tagNr 2026 3 2], 0, 0, 0⟩ = some ⟨tagNr 2026 3 1, tagNr 2026 3 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [tagNr 2020 7 1], 0, 0, 0⟩ = some ⟨tagNr 2026 3 1, tagNr 2026 3 1⟩ ∧
    pruefe ⟨tagNr 2021 3 1, [], 0, 0, 0⟩ (tagNr 2026 3 1) = some .rechtzeitig ∧
    pruefe ⟨tagNr 2021 3 1, [], 0, 0, 0⟩ (tagNr 2026 3 2) = some .verjaehrt ∧
    pruefe ⟨tagNr 2021 3 1, [tagNr 2025 3 1], 0, 0, 0⟩ (tagNr 2028 3 2) = some .rechtzeitig := by
  decide

set_option maxRecDepth 20000 in
/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG): Endete die Rechtsverletzung am 1. März 2020, endet die Fünfjahresfrist 40 Tage später, am 10. April 2025; eine Unterbrechung an diesem Tag wirkt noch. Endete die Verletzung am 29. April 2020, ist es
    ein Tag mehr, ab dem 30. April 2020 keiner. Eine Frist, die am 21. März 2020 ablief, blieb abgelaufen; wäre sie am 22. März abgelaufen, lief sie bis 1. Mai 2020. Auch die zehn Jahre werden länger: Nach dem Ende am 1. Juni 2012 und
    Unterbrechungen im Mai 2017 und im Mai 2021 war erst der 11. Juli 2022 der letzte Tag. -/
theorem kartg_geldbusse_verjaehrung_fruehjahr_2020 :
    verjaehrungsEnde ⟨tagNr 2020 3 1, [], 0, 0, 0⟩ = some ⟨tagNr 2025 4 10, tagNr 2025 4 10⟩ ∧
    verjaehrungsEnde ⟨tagNr 2020 3 1, [tagNr 2025 4 10], 0, 0, 0⟩ = some ⟨tagNr 2030 4 10, tagNr 2030 4 10⟩ ∧
    verjaehrungsEnde ⟨tagNr 2020 3 1, [tagNr 2025 4 11], 0, 0, 0⟩ = some ⟨tagNr 2025 4 10, tagNr 2025 4 10⟩ ∧
    verjaehrungsEnde ⟨tagNr 2020 4 29, [], 0, 0, 0⟩ = some ⟨tagNr 2025 4 30, tagNr 2025 4 30⟩ ∧
    verjaehrungsEnde ⟨tagNr 2020 4 30, [], 0, 0, 0⟩ = some ⟨tagNr 2025 4 30, tagNr 2025 4 30⟩ ∧
    verjaehrungsEnde ⟨tagNr 2015 3 21, [], 0, 0, 0⟩ = some ⟨tagNr 2020 3 21, tagNr 2020 3 21⟩ ∧
    verjaehrungsEnde ⟨tagNr 2015 3 22, [], 0, 0, 0⟩ = some ⟨tagNr 2020 5 1, tagNr 2020 5 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2015 3 22, [tagNr 2020 4 1], 0, 0, 0⟩ = some ⟨tagNr 2025 4 30, tagNr 2025 4 30⟩ ∧
    verjaehrungsEnde ⟨tagNr 2015 3 1, [], 0, 20, 0⟩ = some ⟨tagNr 2020 3 21, tagNr 2020 3 21⟩ ∧
    verjaehrungsEnde ⟨tagNr 2015 3 1, [], 0, 21, 0⟩ = some ⟨tagNr 2020 5 1, tagNr 2020 5 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2012 6 1, [tagNr 2017 5 15, tagNr 2021 5 3], 0, 0, 0⟩ = some ⟨tagNr 2022 7 11, tagNr 2022 7 11⟩ ∧
    pruefe ⟨tagNr 2020 3 1, [], 0, 0, 0⟩ (tagNr 2025 4 10) = some .rechtzeitig ∧
    pruefe ⟨tagNr 2020 3 1, [], 0, 0, 0⟩ (tagNr 2025 4 11) = some .verjaehrt := by
  decide

set_option maxRecDepth 20000 in
/-- Hemmung nach Abs 2: Läuft ein Verfahren der Kommission 400 Tage, verlängert sich die Frist (Ende 1. März 2021) auf den 5. April 2027, höchstens aber bis zur Grenze von zehn Jahren (1. März 2031).
    Lief die Frist schon am 9. September 2021 ab, hilft die Hemmung nicht mehr (Ende 31. Juli 2016, mit den 40 Tagen des Frühjahrs 2020). Endete der Verstoß einen Tag später, zählt sie. -/
theorem hemmung_beispiele :
    verjaehrungsEnde ⟨tagNr 2021 3 1, [], 0, 0, 400⟩ = some ⟨tagNr 2027 4 5, tagNr 2027 4 5⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [], 0, 0, 3000⟩ = some ⟨tagNr 2031 3 1, tagNr 2031 3 1⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [], 0, 100, 300⟩ = some ⟨tagNr 2027 4 5, tagNr 2027 4 5⟩ ∧
    verjaehrungsEnde ⟨tagNr 2016 7 31, [], 0, 0, 400⟩ = some ⟨tagNr 2021 9 9, tagNr 2021 9 9⟩ ∧
    verjaehrungsEnde ⟨tagNr 2016 8 1, [], 0, 0, 20⟩ = some ⟨tagNr 2021 9 30, tagNr 2021 9 30⟩ := by
  decide

set_option maxRecDepth 20000 in
/-- Beide Lesarten zur Gerichtsdauer (Ende der Rechtsverletzung 1. März 2021, keine Hemmung nach Abs 2): Bei 3 000 Tagen Gerichtsverfahren endet die Frist nach der Lesart des Moduls (`min`) am 1. März 2031; nach der
    Gegenlesart liegt die Zehnjahresgrenze um die Gerichtsdauer später, die Frist endet dann am 18. Mai 2034 (1. März 2026 plus 3 000 Tage). Bei 400 Tagen kommen beide auf den 5. April 2027. Bei Ende am 1. März 2020 kommen
    in beiden Lesarten 40 Tage dazu. -/
theorem gerichtslesarten_beispiel :
    verjaehrungsEnde ⟨tagNr 2021 3 1, [], 0, 3000, 0⟩ = some ⟨tagNr 2031 3 1, tagNr 2031 3 1⟩ ∧
    verjaehrungsEndeGerichtLesart ⟨tagNr 2021 3 1, [], 0, 3000, 0⟩ = some ⟨tagNr 2034 5 18, tagNr 2034 5 18⟩ ∧
    verjaehrungsEndeGerichtLesart ⟨tagNr 2021 3 1, [tagNr 2025 3 1, tagNr 2029 6 1], 0, 400, 0⟩ = some ⟨tagNr 2032 4 4, tagNr 2032 4 4⟩ ∧
    verjaehrungsEndeGerichtLesart ⟨tagNr 2021 3 1, [], 0, 400, 3000⟩ = some ⟨tagNr 2032 4 4, tagNr 2032 4 4⟩ ∧
    verjaehrungsEnde ⟨tagNr 2021 3 1, [], 0, 400, 0⟩ = some ⟨tagNr 2027 4 5, tagNr 2027 4 5⟩ ∧
    verjaehrungsEndeGerichtLesart ⟨tagNr 2021 3 1, [], 0, 400, 0⟩ = some ⟨tagNr 2027 4 5, tagNr 2027 4 5⟩ ∧
    verjaehrungsEnde ⟨tagNr 2020 3 1, [], 0, 3000, 0⟩ = some ⟨tagNr 2030 4 10, tagNr 2030 4 10⟩ ∧
    verjaehrungsEndeGerichtLesart ⟨tagNr 2020 3 1, [], 0, 3000, 0⟩ = some ⟨tagNr 2033 6 27, tagNr 2033 6 27⟩ := by
  decide

/-- Die Gegenlesart liegt nie vor der Lesart des Moduls: Wer die Gerichtsdauer auch hinter die Zehnjahresgrenze schiebt, kommt auf ein Ende, das nicht früher liegt. -/
theorem gerichtslesart_nie_frueher (ende : Tag) (us : List Tag) (n m : Nat) : fristEnde ende us n m 0 ≤ fristEnde ende us n m n := by
  have k (a b : Nat) (h : a ≤ b) : min (fristEnde5 ende us a) (mitFruehjahr2020 ende (jahreNach ende 10 + 0)) ≤ min (fristEnde5 ende us b) (mitFruehjahr2020 ende (jahreNach ende 10 + n)) :=
    Nat.le_min.2 ⟨Nat.le_trans (Nat.min_le_left _ _) (mitFruehjahr2020_monoton _ _ _ (Nat.add_le_add_left h _)), Nat.le_trans (Nat.min_le_right _ _) (mitFruehjahr2020_monoton _ _ _ (Nat.add_le_add_left (Nat.zero_le _) _))⟩
  simp only [fristEnde]
  split <;> split
  · exact k _ _ (Nat.le_refl _)
  · exact k _ _ (Nat.le_add_right _ _)
  · next h1 h2 => exact absurd (Nat.lt_of_le_of_lt (k _ _ (Nat.le_refl _)) h2) h1
  · exact k _ _ (Nat.le_refl _)

end AustrianLawLean.KartG.Verjaehrung
