import AustrianLawLean.Grundlagen.FristendeWerktag
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Forstgesetz 1975: Schutz hiebsunreifer Bestände und Fällungsbewilligung (§§ 80, 81, 85, 86, 91 und 92)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 80 (`NOR40256552`) (seit 17. November 2023; frühere Fassungen `NOR40152130`, `NOR40029339`), § 81 (`NOR40029340`), § 85
(`NOR40029341`), § 86 (`NOR12132217`), § 91 (`NOR12132222`), § 92 (`NOR40029343`). Außerdem gelesen: die Fassungen bis 31. Mai
2002 (`NOR12132211`, `NOR12132212`, `NOR12132216`, `NOR12132223`).

## Geltungsbeginn

§§ 81, 85 und 92 gelten in den geltenden Fassungen seit 1. Juni 2002, §§ 86 und 91 seit 1. Jänner 1976 (§ 179). Die
Altersgrenze 50 Jahre für die Fichte (§ 80 Abs 3a) gilt seit 17. November 2023; davor galt für sie die Grenze von 60 Jahren
(`NOR40152130`, gleich lautend bis auf Abs 3a). Die Ausnahme für Kurzumtriebsflächen (§ 80 Abs 6 lit b) gilt seit 21. Juni
2013; davor nannte lit b nur die Christbaumzucht (`NOR40029339`). Bis 31. Mai 2002 galt für die Gleichhaltung mit dem
Kahlhieb (§ 85 Abs 2) die Grenze von sechs statt fünf Zehnteln (`NOR12132216`) und für die Fällungsbewilligung eine Dauer von
drei statt fünf Jahren (§ 92 Abs 1, `NOR12132223`). `altersgrenzeJahre`, `verbotenNach80`, `ausnahme81`, `bewilligungspflichtig` und `bewilligungGilt` geben für Zeitpunkte bzw.
Bewilligungen vor dem 1. Juni 2002 `none`; die übrigen Funktionen prüfen keinen Stichtag. Ob eine damals noch laufende Dreijahresbewilligung durch die Novelle länger gilt, sagt der gelesene Text nicht.

Zitate:
* **§ 80 Abs 1 ForstG:** „In hiebsunreifen Hochwaldbeständen sind Kahlhiebe sowie über das pflegliche Ausmaß hinausgehende
  Einzelstammentnahmen (Abs. 2) verboten.“
* **§ 80 Abs 2 ForstG:** „Das pflegliche Ausmaß im Sinne des Abs. 1 wird überschritten, wenn nach der Einzelstammentnahme weniger
  als sechs Zehntel der vollen Überschirmung zurückbleiben würden. Dieser Wert kann bei Pflegeeingriffen unterschritten werden, wenn
  a) das Alter der solcherart behandelten Bestände die Hälfte des in den Abs. 3 und 4 angegebenen Alters nicht überschreitet und
  b) zu erwarten ist, daß spätestens fünf Jahre nach dem Pflegeeingriff wieder eine Überschirmung von mehr als sechs Zehnteln
  erreicht sein wird.“
* **§ 80 Abs 3 ForstG:** „Hiebsunreif sind Hochwaldbestände von nicht raschwüchsigen Baumarten a) in gleichaltrigen Beständen mit
  einem Alter von noch nicht 60 Jahren, b) in ungleichaltrigen Beständen mit einem Durchschnittsalter von noch nicht 60 Jahren,
  wenn mehr als die Hälfte der Anzahl der Stämme des Bestandes ein Alter von 60 Jahren noch nicht erreicht hat.“
* **§ 80 Abs 3a ForstG:** „Für die Baumart Fichte gilt 50 Jahre als Alter im Sinne des Abs. 3.“
* **§ 80 Abs 6 ForstG:** „Das Verbot gemäß Abs. 1 gilt nicht für Fällungen a) auf Waldboden, der für die Errichtung einer
  Bringungsanlage in Anspruch genommen wird, sowie für Fällungen gemäß § 86 Abs. 1 lit. c, b) auf Waldboden, der ausdrücklich der
  Christbaumzucht oder dem Kurzumtrieb gewidmet ist, nach Maßgabe des Abs. 7, c) die für Aufhiebe, wie Los-, Frei- oder
  Grenzhiebe erforderlich sind, wenn ihre Breite nicht mehr als zehn Meter beträgt, d) die als Vorbereitungsmaßnahmen für die
  Aufforstung von Räumden erforderlich sind.“
* **§ 81 Abs 1 ForstG:** „Die Behörde hat auf Antrag Ausnahmen vom Verbot des § 80 Abs. 1 zu bewilligen, wenn a) Aufhiebe mit
  einer Breite von mehr als zehn Metern für forstbetriebliche Maßnahmen, wie Los-, Frei- oder Grenzhiebe oder für im Interesse
  der Walderhaltung gelegene Maßnahmen der Wildstandsbewirtschaftung, erforderlich sind“
* **§ 81 Abs 8 ForstG:** „Die Bestimmungen des Abs. 1 lit. c und d sowie des Abs. 2 finden auf Schutzwald, Bannwald oder Bewuchs
  in der Kampfzone des Waldes keine Anwendung.“
* **§ 85 Abs 1 ForstG:** „Einer Bewilligung der Behörde bedürfen a) Kahlhiebe und diesen gleichzuhaltende Einzelstammentnahmen
  (Abs. 2) auf einer zusammenhängenden Fläche ab einer Größe von einem halben Hektar“
* **§ 85 Abs 2 ForstG:** „Einzelstammentnahmen sind Kahlhieben gleichzuhalten, wenn nach ihrer Ausführung weniger als fünf Zehntel
  der vollen Überschirmung zurückbleiben würde.“
* **§ 86 Abs 2 ForstG:** „Der Waldeigentümer hat Fällungen gemäß Abs. 1 lit. a und b, sofern diese ein halbes Hektar oder mehr
  umfassen, spätestens eine Woche vor deren Beginn der Behörde zu melden.“
* **§ 91 Abs 1 ForstG:** „Die Behörde hat über den Fällungsantrag binnen sechs Wochen nach dessen Einlangen zu entscheiden. Trifft
  sie innerhalb dieser Frist keine Entscheidung, so darf der Antragsteller die beantragte Fällung unter Einhaltung der
  Bestimmungen dieses Bundesgesetzes durchführen.“
* **§ 92 Abs 1 und 2 ForstG:** „Die Geltungsdauer einer Fällungsbewilligung erlischt mit Ablauf von fünf Jahren nach Eintritt der
  Rechtskraft des Bescheides.“ „Die Geltungsdauer erlischt ferner bei Wechsel im Eigentum des Waldes, ausgenommen bei Übergang von
  Todes wegen oder auf Grund von Übergabsverträgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 30. Dezember 2026 auf der RIS-Webseite (Norm „ForstG 1975 §…“, Rechtssätze und Entscheidungstexte): VwGH
Treffer zu § 80: 26, § 81: 14, § 85: 31, § 86: 4, § 87: 28, § 88: 22, § 91: 10, § 92: keine; OGH zu keiner dieser Bestimmungen.
Gelesen wurden nicht alle Treffer, sondern die neueren Rechtssätze zu §§ 80 und 85 und acht zu § 91. Inhalt in eigenen Worten:

* VwGH 2001/10/0168 (`ECLI:AT:VWGH:2004:2001100168.X02`): Die Übertretungen gegen §§ 80 Abs 1 und 85 Abs 1 lit a sind
  Ungehorsamsdelikte; ein Schaden oder eine Gefahr ist nicht nötig.
* VwGH 2001/10/0168 (`ECLI:AT:VWGH:2004:2001100168.X04`): Auch zu verschiedenen Zeiten gesetzte Schlägerungen zählen zusammen,
  wenn sie insgesamt einen Kahlhieb von mehr als einem halben Hektar herstellen. Die Eingabe `flaecheM2` ist deshalb die
  gesamte zusammenhängende Fläche.
* VwGH 2023/10/0407 (`ECLI:AT:VWGH:2025:RA2023100407.L01`): Der Verstoß gegen § 80 Abs 1 ist ein Begehungsdelikt, die
  Verfolgungsverjährung beginnt mit Abschluss des Kahlhiebes.
* VwGH 2006/10/0082 (`ECLI:AT:VWGH:2006:2006100082.X01`): Für die Antragsberechtigung nach § 87 genügt, dass die Person an sich
  zu Fällungen auf der Fläche berechtigt ist; das Ausmaß ist Zivilsache.
* VwGH 2012/05/0073 (`ECLI:AT:VWGH:2015:2012050073.X06`): Die Ausnahme nach § 81 Abs 1 lit b schließt nicht aus, dass ein
  Trassenaufhieb zugleich eine Rodung ist.

Keine der gelesenen Entscheidungen beantwortet die Lesarten 1 bis 6.

## Lesarten

1. **Freie Fällungen zuerst.** Fällungen nach § 86 Abs 1 lit a bis c (Räumung, höhere Gewalt, Bringungsrecht) sind hier auch ab
   einem halben Hektar nicht nach § 85 Abs 1 lit a und b bewilligungspflichtig; nur lit d stellt ausdrücklich auf § 85 Abs 1 ab.
   Unter besonderer Überwachung (lit c) ist es offen. Eine Meldung nach Abs 2 kann trotzdem nötig sein.
2. **Zustimmung durch Schweigen** (§ 91 Abs 1) setzt einen Antrag mit den Angaben nach § 87 Abs 4 voraus; ist offen, ob er
   vollständig war, ist das Ergebnis offen. Die sechs Wochen sind eine Frist der Behörde; fällt ihr Ende auf einen freien Tag, ist
   der Zeitraum bis zum nächsten Werktag offen. Berührt sie den Zeitraum vom 22. März bis 30. April 2020, rechnet
   `Grundlagen.GrundverkehrFrist.behoerdenfrist`. Entscheidet die Behörde erst nach Fristablauf, sagt § 91 nicht, was das für eine
   noch nicht durchgeführte Fällung bedeutet: ab diesem Tag offen.
3. **Geltungsdauer** (§ 92 Abs 1) ist ein bloßer Zeitablauf ohne Verschiebung an freien Tagen (Gegenlesart: letzter Tag rückt auf
   den nächsten Werktag, weil bis dahin gefällt werden muss). Am Jahrestag der Rechtskraft gilt die Bewilligung noch.
4. **Meldefrist rückwärts** (§ 86 Abs 2): Ist der siebente Tag vor dem Beginn frei, ist eine Meldung zwischen dem vorangehenden
   Werktag und diesem Tag offen.
5. **Pflegeeingriff bei Landesgrenze** (§ 80 Abs 2 lit a): Die „Hälfte des in den Abs. 3 und 4 angegebenen Alters“ kann die im
   Land geltende Obergrenze meinen (§ 95 Abs 1 lit a verschiebt die Grenze des Abs 3; bei 80 Jahren: bis 40 Jahre) oder die
   Zahl im Bundesgesetz (bis 30 Jahre). Weichen die Lesarten im Ergebnis ab, ist es offen (`ueberPfleglich`).
6. **Anschlussflächen** (§ 85 Abs 1 lit b): Ob die nicht gesichert verjüngte Fläche zur „danach entstehenden gesamten
   unbestockten Fläche“ zählt, sagt der Text nicht. Erreicht erst die Summe aus Hiebsfläche, Kahlflächen und ungesicherter
   Verjüngung das halbe Hektar, ist die Bewilligungspflicht offen (`litB`).

## Nicht modelliert

Die Verordnung nach § 80 Abs 4 (raschwüchsige Baumarten, Mindestdurchmesser nach Abs 5) und Landesrecht nach § 95 Abs 1 lit a
bis auf die Altersgrenze als Eingabe; die Widmung nach § 80 Abs 6 lit b und Abs 7 (Anzeige- und Untersagungsfristen) als Eingabe
`gewidmet`; die Inhalte von Anträgen, Bescheiden und Auflagen (§§ 87 bis 89, § 81 Abs 5 Sätze 1 und 3, Abs 6); die Sicherheitsleistung; die
Verpflichtung sonstiger Personen (§ 90); zivilrechtliche Einwendungen (§ 91 Abs 3); die Dauer nach § 92 Abs 3 (Leitungsanlagen);
die Strafen (siehe `ForstG.Strafen`); die Ausnahmen vom Großkahlhiebverbot (§ 82 Abs 3); wie lange die Berechtigung aus dem Schweigen
(§ 91 Abs 1) besteht (ob § 92 sinngemäß gilt, sagt der Text nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80, 81, 85, 86, 91, 92 ForstG (hiebsunreife Bestände, Fällungsbewilligung, Fristen) | `hieb_alte_fichte`, `fiktion_fruehestens_tag_43`, `bewilligung_fuenf_jahre`

namespace AustrianLawLean.ForstG.Faellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender vorangehenderTagAvg)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist endeAvgOderArt5)

/-! ## Hiebsunreife (§ 80 Abs 3 und 3a) -/

/-- Die Baumart, soweit § 80 sie unterscheidet. -/
inductive Baumart where
  | fichte
  | andereNichtRaschwuechsig
  /-- Alter und Durchmesser stehen in der Verordnung nach § 80 Abs 4 (nicht modelliert). -/
  | raschwuechsig
  deriving DecidableEq, Repr

/-- Die im Bundesgesetz selbst genannte Obergrenze: 50 Jahre für die Fichte seit dem 17. November 2023 (Abs 3a), sonst 60. -/
def gesetzesgrenze (stichtag : Datum) (art : Baumart) : Nat :=
  if art == .fichte && Datum.le ⟨2023, 11, 17⟩ stichtag then 50 else 60

/-- § 80 Abs 3, 3a, 4 und § 95 Abs 1 lit a ForstG: die Obergrenze der Hiebsunreife in Jahren. `landesgrenze` ist eine durch
    Landesgesetz herab- oder hinaufgesetzte Grenze (§ 95 Abs 1 lit a: 50 bis 80 Jahre). `none`: nicht modelliert (raschwüchsige
    Art, Stichtag vor dem 1. Juni 2002, Grenze außerhalb von 50 bis 80, oder Fichte zusammen mit einer Landesgrenze seit dem
    17. November 2023: wie sich Abs 3a und das Landesgesetz verhalten, sagt der Wortlaut nicht).
    @key 10010371/p80/abs3/lita
    @key 10010371/p80/abs3/litb
    @key 10010371/p80/abs3a
    @nicht-modelliert 10010371/p80/abs4: Verordnung über raschwüchsige Baumarten.
    @nicht-modelliert 10010371/p80/abs5: Mindestdurchmesser nach derselben Verordnung. -/
def altersgrenzeJahre (stichtag : Datum) (art : Baumart) (landesgrenze : Option Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 6, 1⟩ then none else
  let fichte2023 := art == .fichte && Datum.le ⟨2023, 11, 17⟩ stichtag
  match art, landesgrenze with
  | .raschwuechsig, _ => none
  | _, some g => if fichte2023 || g < 50 || 80 < g then none else some g
  | _, none => some (gesetzesgrenze stichtag art)

/-- Der Altersaufbau des Bestandes (§ 80 Abs 3 lit a und b). `alter` ist bei ungleichaltrigen Beständen das Durchschnittsalter. -/
structure Bestand where
  gleichaltrig : Bool
  alter : Nat
  /-- lit b: Mehr als die Hälfte der Stämme hat die Altersgrenze noch nicht erreicht. -/
  mehrAlsHaelfteDarunter : Bool
  deriving DecidableEq, Repr

/-- § 80 Abs 3 ForstG mit der Grenze `g`: hiebsunreif.
    @key 10010371/p80/abs3/satz1 -/
def hiebsunreif (g : Nat) (b : Bestand) : Bool :=
  if b.gleichaltrig then decide (b.alter < g) else decide (b.alter < g) && b.mehrAlsHaelfteDarunter

/-! ## Verbot nach § 80 Abs 1, 2 und 6 -/

/-- Die Art des Hiebs; `restProzent` ist die nach der Einzelstammentnahme verbleibende Überschirmung. -/
inductive Hieb where
  | kahlhieb
  | einzelstammentnahme (restProzent : Nat)
  deriving DecidableEq, Repr

/-- § 80 Abs 2 ForstG bei der Obergrenze `g`: Pflegeeingriff nur, wenn das Alter die Hälfte davon nicht überschreitet. -/
def ueberPfleglichBei (g alter : Nat) (hieb : Hieb) (pflege erholung : Wertung) : Wertung :=
  match hieb with
  | .kahlhieb => .ja
  | .einzelstammentnahme r =>
    if 60 ≤ r then .nein
    else if 2 * alter ≤ g then Wertung.nicht (Wertung.und pflege erholung)
    else .ja

/-- § 80 Abs 2 ForstG: Ein Kahlhieb oder eine Einzelstammentnahme unter sechs Zehnteln Überschirmung geht über das pflegliche
    Ausmaß hinaus, außer bei einem Pflegeeingriff (`pflege`), wenn das Alter die Hälfte der in Abs 3 und 4 angegebenen Grenze
    nicht überschreitet und binnen fünf Jahren wieder mehr als sechs Zehntel zu erwarten sind (`erholung`). `g` ist die im
    Land geltende Grenze, `gesetz` die im Bundesgesetz genannte; weichen die beiden Lesarten (Lesart 5) ab, ist das Ergebnis
    offen.
    @key 10010371/p80/abs2/satz1
    @key 10010371/p80/abs2/satz2
    @key 10010371/p80/abs2/lita
    @key 10010371/p80/abs2/litb -/
def ueberPfleglich (g gesetz alter : Nat) (hieb : Hieb) (pflege erholung : Wertung) : Wertung :=
  let a := ueberPfleglichBei g alter hieb pflege erholung
  if a = ueberPfleglichBei gesetz alter hieb pflege erholung then a else .offen

/-- Die Tatbestände des § 80 Abs 6 (keine Geltung des Verbots). -/
structure Ausnahmen80 where
  bringungsanlage : Bool
  bringungsrechtNach86 : Bool
  /-- lit b: ausdrücklich der Christbaumzucht gewidmet (nach Maßgabe des Abs 7). -/
  christbaumGewidmet : Bool
  /-- lit b: ausdrücklich dem Kurzumtrieb gewidmet (seit 21. Juni 2013). -/
  kurzumtriebGewidmet : Bool
  /-- lit c: Breite des erforderlichen Aufhiebs in Metern; `none`: kein erforderlicher Aufhieb. -/
  aufhiebBreiteM : Option Nat
  raeumdenaufforstung : Bool
  deriving DecidableEq, Repr

/-- Keine Ausnahme. -/
def keineAusnahme : Ausnahmen80 := ⟨false, false, false, false, none, false⟩

/-- § 80 Abs 6 ForstG.
    @key 10010371/p80/abs6/satz1
    @key 10010371/p80/abs6/lita
    @key 10010371/p80/abs6/litb
    @key 10010371/p80/abs6/litc
    @key 10010371/p80/abs6/litd
    @nicht-modelliert 10010371/p80/abs7: Anzeige und Untersagung der Widmung, hier die Eingaben zur Widmung. -/
def ausgenommenNach80Abs6 (stichtag : Datum) (a : Ausnahmen80) : Bool :=
  a.bringungsanlage || a.bringungsrechtNach86 || a.christbaumGewidmet ||
    (a.kurzumtriebGewidmet && Datum.le ⟨2013, 6, 21⟩ stichtag) || a.raeumdenaufforstung ||
    (match a.aufhiebBreiteM with | some b => decide (b ≤ 10) | none => false)

/-- § 80 Abs 1 ForstG: Ist der Hieb verboten? `none`: Stichtag vor dem 1. Juni 2002 oder Altersgrenze nicht modelliert. Außerhalb des Hochwalds und in einem
    hiebsreifen Bestand verbietet Abs 1 nichts (andere Verbote, etwa § 82, bleiben unberührt). `ausnahmeBewilligt` heißt: eine
    Bewilligung nach § 81 liegt vor oder ist nach § 81 Abs 7 nicht erforderlich (`ausnahme81` liefert `.nichtErforderlich`).
    @key 10010371/p80/abs1 -/
def verbotenNach80 (stichtag : Datum) (hochwald : Bool) (art : Baumart) (landesgrenze : Option Nat) (b : Bestand) (hieb : Hieb)
    (pflege erholung : Wertung) (a : Ausnahmen80) (ausnahmeBewilligt : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2002, 6, 1⟩ then none else
  if !hochwald || ausgenommenNach80Abs6 stichtag a || ausnahmeBewilligt then some .nein else
  match altersgrenzeJahre stichtag art landesgrenze with
  | none => none
  | some g => some (if hiebsunreif g b then ueberPfleglich g (gesetzesgrenze stichtag art) b.alter hieb pflege erholung else .nein)

/-! ## Ausnahmebewilligung (§ 81 Abs 1, 2, 7 und 8) -/

/-- Der Antragsgrund nach § 81. -/
inductive Grund81 where
  /-- lit a: Aufhieb mit der Breite in Metern, `erforderlich` ist die Wertung der Behörde. -/
  | aufhieb (breiteM : Nat) (erforderlich : Wertung)
  /-- lit b: Trassenaufhieb für eine energiewirtschaftliche Leitungsanlage. -/
  | leitungsanlage (erforderlich : Wertung)
  /-- lit c: offenbares Missverhältnis zwischen Produktionskraft und Ertragsleistung. `massnahmenGeeignet`: Die im Antrag
      angegebenen forstlichen Maßnahmen sind nach den Erhebungen geeignet (Abs 5). -/
  | missverhaeltnis (vorhanden massnahmenGeeignet : Wertung)
  /-- lit d: Zuwachssteigerung ohne Gefährdung der Wirkungen des Waldes. -/
  | zuwachssteigerung (durchgefuehrt keineGefaehrdung : Wertung)
  /-- Abs 2: außergewöhnlicher Unglücksfall; `voraussetzungen` fasst Abs 2 zusammen. -/
  | notlage (voraussetzungen : Wertung)
  deriving DecidableEq, Repr

/-- Was die Behörde nach § 81 zu tun hat. -/
inductive Ausnahme81 where
  /-- „Die Behörde hat … zu bewilligen“ (Abs 1). -/
  | zuBewilligen
  /-- Abs 2: „kann die Behörde … bewilligen“ (Ermessen). -/
  | ermessen
  /-- Nach dieser Bestimmung keine Ausnahme. -/
  | nicht
  | offen
  /-- Abs 7: Fällung als Teil eines Förderungsprojektes, keine Bewilligung nach Abs 1 nötig. -/
  | nichtErforderlich
  deriving DecidableEq, Repr

/-- Abs 1: Die Voraussetzung steht fest (ja), fehlt (nein) oder ist offen. -/
def ausWertung : Wertung → Ausnahme81
  | .ja => .zuBewilligen
  | .nein => .nicht
  | .offen => .offen

/-- § 81 Abs 1, 2, 5 Satz 2, 7 und 8 ForstG. `schutz` ist Schutzwald, Bannwald oder Bewuchs in der Kampfzone (dort sind lit c, d und Abs 2
    ausgeschlossen); `foerderprojekt`: Abs 7 (nur für Fälle nach lit c; ist offen, ob ein solcher vorliegt, ist das Ergebnis
    offen). `none`: Antrag vor dem 1. Juni 2002 (ältere Fassung).
    @key 10010371/p81/abs1/satz1
    @key 10010371/p81/abs1/lita
    @key 10010371/p81/abs1/litb
    @key 10010371/p81/abs1/litc
    @key 10010371/p81/abs1/litd
    @key 10010371/p81/abs2
    @key 10010371/p81/abs7
    @key 10010371/p81/abs8
    @nicht-modelliert 10010371/p81/abs1/s1: Verweis auf den Inhalt des Antrags (§ 87).
    @nicht-modelliert 10010371/p81/abs3: Beispiele zur lit c, Wertung als Eingabe.
    @nicht-modelliert 10010371/p81/abs4: Begriff der Zuwachssteigerung, Wertung als Eingabe.
    @key 10010371/p81/abs5/satz2
    @nicht-modelliert 10010371/p81/abs5: Angabe im Antrag (Satz 1), Vorschreibung als Auflagen und Sicherheitsleistung (Satz 3).
    @nicht-modelliert 10010371/p81/abs6: Verweis auf §§ 88 und 92. -/
def ausnahme81 (stichtag : Datum) (schutz foerderprojekt : Bool) (g : Grund81) : Option Ausnahme81 :=
  if Datum.lt stichtag ⟨2002, 6, 1⟩ then none else some <| match g with
  | .aufhieb b e => if b ≤ 10 then .nicht else ausWertung e
  | .leitungsanlage e => ausWertung e
  | .missverhaeltnis v m =>
    if schutz then .nicht
    else if foerderprojekt then
      match v with
      | .ja => .nichtErforderlich
      | .offen => .offen
      | .nein => .nicht
    else ausWertung (Wertung.und v m)
  | .zuwachssteigerung d k => if schutz then .nicht else ausWertung (Wertung.und d k)
  | .notlage v =>
    if schutz then .nicht else
    match v with
    | .ja => .ermessen
    | .nein => .nicht
    | .offen => .offen

/-! ## Bewilligungspflicht (§ 85 Abs 1 und 2, § 86 Abs 1) -/

/-- § 86 Abs 1 lit a bis c ForstG: freie Fällungen ohne Rücksicht auf die Größe.
    @key 10010371/p86/abs1/satz1
    @key 10010371/p86/abs1/lita
    @key 10010371/p86/abs1/litb
    @key 10010371/p86/abs1/litc -/
inductive Freigrund where
  | raeumung
  | hoehereGewalt
  | bringungsrecht
  | keiner
  deriving DecidableEq, Repr

/-- Die Fläche und ihre Nachbarschaft in Quadratmetern. -/
structure Hiebsflaeche where
  /-- zusammenhängende Hiebsfläche -/
  flaecheM2 : Nat
  /-- unmittelbar angrenzende Kahlflächen (ohne Rücksicht auf Eigentumsgrenzen) -/
  angrenzendKahlM2 : Nat
  /-- unmittelbar angrenzende Flächen mit nicht gesicherter Verjüngung -/
  angrenzendUngesichertM2 : Nat
  deriving DecidableEq, Repr

/-- § 85 Abs 2 ForstG: Der Hieb ist ein Kahlhieb oder ihm gleichzuhalten (Überschirmung unter fünf Zehnteln). Gesicherte
    Verjüngungen auf Teilflächen sind in `restProzent` als voll überschirmt einzurechnen.
    @key 10010371/p85/abs2/satz1
    @nicht-modelliert 10010371/p85/abs2/satz2: Die gesicherten Verjüngungen sind in `restProzent` einzurechnen (Eingabe). -/
def kahlhiebGleich : Hieb → Bool
  | .kahlhieb => true
  | .einzelstammentnahme r => decide (r < 50)

/-- § 85 Abs 1 lit a: zusammenhängende Fläche ab einem halben Hektar (5 000 m²).
    @key 10010371/p85/abs1/satz1
    @key 10010371/p85/abs1/lita -/
def litA (h : Hiebsflaeche) : Bool := decide (5000 ≤ h.flaecheM2)

/-- § 85 Abs 1 lit b: Anschluss an Kahlflächen oder ungesicherte Verjüngungen und dadurch ein halbes Hektar oder mehr. Sicher
    ist es, wenn die Hiebsfläche mit den Kahlflächen („die danach entstehende gesamte unbestockte Fläche“) oder mit der
    ungesicherten Verjüngung allein 5 000 m² erreicht. Erreicht erst die Summe aller drei Flächen 5 000 m², ist offen, ob die
    ungesicherte Verjüngung zur unbestockten Fläche zählt (Lesart 6).
    @key 10010371/p85/abs1/litb -/
def litB (h : Hiebsflaeche) : Wertung :=
  if !(decide (0 < h.angrenzendKahlM2) || decide (0 < h.angrenzendUngesichertM2)) then .nein
  else if decide (5000 ≤ h.flaecheM2 + h.angrenzendKahlM2) || decide (5000 ≤ h.flaecheM2 + h.angrenzendUngesichertM2) then .ja
  else if decide (5000 ≤ h.flaecheM2 + h.angrenzendKahlM2 + h.angrenzendUngesichertM2) then .offen
  else .nein

/-- § 85 Abs 1 ForstG samt den vorbehaltenen Sonderregeln: Braucht die Fällung eine Bewilligung? `ueberwacht`: Der Wald steht
    durch Bescheid unter besonderer Überwachung (lit c). `sonderregel`: Eine andere Vorschrift verlangt eine Bewilligung (§ 22
    Abs 4 lit a Schutzwaldverordnung, § 25 Abs 1 Kampfzone, § 28 Abs 3 lit a Bannlegung, Landesrecht nach §§ 96 und 97). Ob
    lit c auch eine freie Fällung nach § 86 Abs 1 lit a bis c erfasst, ist offen. `none`: Fällung vor dem 1. Juni 2002 (Abs 2
    nannte sechs Zehntel).
    @key 10010371/p85/abs1/litc
    @key 10010371/p86/abs1/litd -/
def bewilligungspflichtig (stichtag : Datum) (grund : Freigrund) (ueberwacht : Bool) (sonderregel : Wertung) (hieb : Hieb)
    (h : Hiebsflaeche) : Option Wertung :=
  if Datum.lt stichtag ⟨2002, 6, 1⟩ then none
  else
    let nach85 : Wertung :=
      if grund = .keiner then
        Wertung.oder (Wertung.ofBool ueberwacht)
          (Wertung.und (Wertung.ofBool (kahlhiebGleich hieb)) (Wertung.oder (Wertung.ofBool (litA h)) (litB h)))
      else if ueberwacht then .offen else .nein
    some (Wertung.oder nach85 sonderregel)

/-- § 85 Abs 3 ForstG: Zählt ein rechtskräftiges Straferkenntnis noch? Es darf nicht länger als fünf Jahre vor dem Beginn der
    beabsichtigten Fällung liegen.
    @key 10010371/p85/abs3/s1
    @nicht-modelliert 10010371/p85/abs3/satz1: Katalog der Übertretungen (lit a bis c), in der Eingabe `straferkenntnis`.
    @nicht-modelliert 10010371/p85/abs3/lita: Katalog, Eingabe.
    @nicht-modelliert 10010371/p85/abs3/litb: Katalog, Eingabe.
    @nicht-modelliert 10010371/p85/abs3/litc: Katalog, Eingabe. -/
def uebertretungBeachtlich (straferkenntnis beginnFaellung : Datum) : Bool :=
  Datum.le beginnFaellung (Datum.plusJahre straferkenntnis 5)

/-! ## Meldung freier Fällungen (§ 86 Abs 2) -/

/-- § 86 Abs 2 ForstG: Meldepflichtig sind Räumung und Aufarbeitung nach höherer Gewalt ab einem halben Hektar.
    @key 10010371/p86/abs2/satz1 -/
def meldepflichtig (grund : Freigrund) (flaecheM2 : Nat) : Bool :=
  (decide (grund = .raeumung) || decide (grund = .hoehereGewalt)) && decide (5000 ≤ flaecheM2)

/-- § 86 Abs 2 ForstG: Ist die Meldung am Tag `meldung` für den Beginn `beginn` rechtzeitig (spätestens eine Woche vorher)? -/
def meldungRechtzeitig (meldung beginn : Datum) : Wertung :=
  let d := beginn.toTag - 7
  let w := vorangehenderTagAvg (argKalender .offen) d
  if meldung.toTag ≤ w then .ja else if d < meldung.toTag then .nein else .offen

/-! @nicht-modelliert 10010371/p86/abs2/satz2: Verweis auf die Angaben nach § 87 Abs 4.
    @nicht-modelliert 10010371/p86/abs3: Sorgfaltsgebot ohne berechenbaren Inhalt.
    @nicht-modelliert 10010371/p86/abs4: Vorbehalt anderer Bestimmungen. -/

/-! ## Entscheidungsfrist und Geltungsdauer (§§ 91, 92) -/

/-- § 91 Abs 1 und 2 ForstG: Darf am Tag `tag` gefällt werden, weil die Behörde nicht rechtzeitig entschieden hat?
    `verlaengertBis`: durch Bescheid nach Abs 2 bis zum Wegfallen der Verhinderung verlängerte Frist (Annahme: Der Bescheid
    wurde innerhalb der sechs Wochen zugestellt). `entschieden`: Die Entscheidung der Behörde wurde am Tag `e` erlassen
    (zugestellt). `vollstaendig`: Der Antrag enthielt die Angaben nach § 87 Abs 4. Ein Tag in
    `verlaengertBis` vor dem Ablauf der sechs Wochen verkürzt nichts. Ab dem Tag einer verspäteten Entscheidung ist das
    Ergebnis offen (Lesart 2).
    @key 10010371/p91/abs1/satz1
    @key 10010371/p91/abs1/satz2
    @key 10010371/p91/abs2/satz1
    @nicht-modelliert 10010371/p91/abs2/satz2: Mitteilung durch Bescheid, hier Eingabe `verlaengertBis`.
    @nicht-modelliert 10010371/p91/abs3: zivilrechtliche Einwendungen. -/
def fiktionNach91 (vollstaendig : Wertung) (einlangen : Datum) (verlaengertBis entschieden : Option Datum) (tag : Datum) :
    Wertung :=
  let basis := Datum.plusTage einlangen 42
  let ende := match verlaengertBis with
    | some v => if Datum.lt v basis then basis else v
    | none => basis
  let abgelaufen := Wertung.nicht (behoerdenfrist einlangen ende tag)
  match entschieden with
  | some e =>
    match behoerdenfrist einlangen ende e with
    | .ja => .nein
    | .offen => Wertung.und .offen abgelaufen
    | .nein =>
      let r := Wertung.und vollstaendigOderOffen abgelaufen
      if Datum.le e tag then Wertung.und .offen r else r
  | none => Wertung.und vollstaendigOderOffen abgelaufen
where
  /-- Ein nicht oder nicht sicher vollständiger Antrag führt nie zu `ja`; ob er trotzdem die Frist in Lauf setzt, ist offen. -/
  vollstaendigOderOffen : Wertung := if vollstaendig = .ja then .ja else .offen

/-- Ob die Bewilligung beim Eigentumswechsel bestehen bleibt (§ 92 Abs 2). -/
inductive Wechsel where
  | keiner
  | vonTodesWegen
  | uebergabsvertrag
  /-- Kauf, Schenkung und jeder andere Wechsel. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 92 Abs 1 und 2 ForstG: Gilt die Fällungsbewilligung am Tag `tag` noch? `jahre` ist die Dauer
    im Land: 5, wenn das Landesgesetz sie nicht nach § 95 Abs 1 lit c herabgesetzt hat (bis auf ein Jahr). `none`: Rechtskraft
    vor dem 1. Juni 2002 oder eine Dauer außerhalb von einem bis fünf Jahren.
    @key 10010371/p92/abs1
    @key 10010371/p92/abs2
    @nicht-modelliert 10010371/p92/abs3: Dauer bei Leitungsanlagen. -/
def bewilligungGilt (jahre : Nat) (rechtskraft tag : Datum) (wechsel : Wechsel) : Option Bool :=
  if Datum.lt rechtskraft ⟨2002, 6, 1⟩ || jahre < 1 || 5 < jahre then none
  else some (Datum.le rechtskraft tag && Datum.le tag (Datum.plusJahre rechtskraft jahre) && decide (wechsel ≠ .sonstiger))

/-! ## Sätze -/

/-- Seit dem 17. November 2023 ist ein gleichaltriger Fichtenbestand ab 50 Jahren nicht mehr hiebsunreif, andere nicht
    raschwüchsige Arten erst ab 60 (§ 80 Abs 3, 3a). -/
theorem hieb_alte_fichte :
    verbotenNach80 ⟨2026, 12, 30⟩ true .fichte none ⟨true, 50, false⟩ .kahlhieb .nein .nein keineAusnahme false = some .nein ∧
    verbotenNach80 ⟨2026, 12, 30⟩ true .fichte none ⟨true, 49, false⟩ .kahlhieb .nein .nein keineAusnahme false = some .ja ∧
    verbotenNach80 ⟨2026, 12, 30⟩ true .andereNichtRaschwuechsig none ⟨true, 59, false⟩ .kahlhieb .nein .nein keineAusnahme false = some .ja ∧
    verbotenNach80 ⟨2026, 12, 30⟩ true .andereNichtRaschwuechsig none ⟨true, 60, false⟩ .kahlhieb .nein .nein keineAusnahme false = some .nein := by
  decide +kernel

/-- Vor der Novelle 2023 lag die Grenze auch für die Fichte bei 60 Jahren. -/
theorem fichte_vor_2023 :
    altersgrenzeJahre ⟨2023, 11, 16⟩ .fichte none = some 60 ∧ altersgrenzeJahre ⟨2023, 11, 17⟩ .fichte none = some 50 ∧
    altersgrenzeJahre ⟨2002, 5, 31⟩ .fichte none = none := by decide +kernel

/-- In einem hiebsreifen Bestand verbietet § 80 Abs 1 keinen Hieb. -/
theorem reif_nicht_verboten (s : Datum) (hw : Bool) (art : Baumart) (l : Option Nat) (b : Bestand) (hieb : Hieb) (p e : Wertung)
    (a : Ausnahmen80) (x : Bool) (g : Nat) (hg : altersgrenzeJahre s art l = some g) (hr : hiebsunreif g b = false)
    (hs : Datum.lt s ⟨2002, 6, 1⟩ = false) : verbotenNach80 s hw art l b hieb p e a x = some .nein := by
  simp only [verbotenNach80, hs, Bool.false_eq_true, ite_false]
  split
  · rfl
  · simp [hg, hr]

/-- Sechs Zehntel oder mehr verbleibende Überschirmung sind nie über dem pfleglichen Ausmaß; bei 59 Prozent in einem älteren
    Bestand (mehr als die Hälfte der Grenze) immer. -/
theorem pfleglich_grenze (g alter : Nat) (p e : Wertung) :
    ueberPfleglich g g alter (.einzelstammentnahme 60) p e = .nein ∧
    (g < 2 * alter → ueberPfleglich g g alter (.einzelstammentnahme 59) p e = .ja) := by
  refine ⟨by simp [ueberPfleglich, ueberPfleglichBei], fun h => ?_⟩
  simp [ueberPfleglich, ueberPfleglichBei, show ¬ 2 * alter ≤ g by omega]

/-- Gilt im Land eine Grenze von 80 Jahren, ist für einen 35 Jahre alten Bestand offen, ob ein Pflegeeingriff über das
    pflegliche Ausmaß hinausgeht; bei 30 Jahren nicht, bei 41 Jahren schon (Lesart 5). -/
theorem pfleglich_landesgrenze_offen :
    ueberPfleglich 80 60 35 (.einzelstammentnahme 40) .ja .ja = .offen ∧
    ueberPfleglich 80 60 30 (.einzelstammentnahme 40) .ja .ja = .nein ∧
    ueberPfleglich 80 60 41 (.einzelstammentnahme 40) .ja .ja = .ja ∧
    ueberPfleglich 50 60 28 (.einzelstammentnahme 40) .ja .ja = .offen ∧
    gesetzesgrenze ⟨2023, 11, 17⟩ .fichte = 50 ∧ gesetzesgrenze ⟨2023, 11, 16⟩ .fichte = 60 ∧
    gesetzesgrenze ⟨2026, 1, 1⟩ .andereNichtRaschwuechsig = 60 := by decide +kernel

/-- § 81 Abs 7: Im Förderungsprojekt ist offen, ob eine Bewilligung nötig ist, solange offen ist, ob das Missverhältnis
    besteht. -/
theorem foerderprojekt_missverhaeltnis :
    ausnahme81 ⟨2026, 12, 30⟩ false true (.missverhaeltnis .ja .nein) = some .nichtErforderlich ∧
    ausnahme81 ⟨2026, 12, 30⟩ false true (.missverhaeltnis .offen .nein) = some .offen ∧
    ausnahme81 ⟨2026, 12, 30⟩ false true (.missverhaeltnis .nein .ja) = some .nicht ∧
    ausnahme81 ⟨2026, 12, 30⟩ false false (.missverhaeltnis .offen .nein) = some .nicht := by decide +kernel

/-- Ein Aufhieb bis 10 m Breite ist vom Verbot ausgenommen, ein breiterer braucht die Bewilligung nach § 81 Abs 1 lit a. -/
theorem aufhieb_zehn_meter :
    ausgenommenNach80Abs6 ⟨2026, 12, 30⟩ ⟨false, false, false, false, some 10, false⟩ = true ∧
    ausgenommenNach80Abs6 ⟨2026, 12, 30⟩ ⟨false, false, false, false, some 11, false⟩ = false ∧
    ausnahme81 ⟨2026, 12, 30⟩ false false (.aufhieb 10 .ja) = some .nicht ∧
    ausnahme81 ⟨2026, 12, 30⟩ false false (.aufhieb 11 .ja) = some .zuBewilligen := by decide +kernel

/-- Im Schutz- oder Bannwald und in der Kampfzone gibt es keine Ausnahme nach lit c, d oder Abs 2 (Abs 8). -/
theorem schutzwald_keine_ausnahme (s : Datum) (hs : Datum.lt s ⟨2002, 6, 1⟩ = false) (f : Bool) (v d k n : Wertung) :
    ausnahme81 s true f (.missverhaeltnis v k) = some .nicht ∧ ausnahme81 s true f (.zuwachssteigerung d k) = some .nicht ∧
    ausnahme81 s true f (.notlage n) = some .nicht := by
  simp [ausnahme81, hs]

/-- Ein Kahlhieb von genau einem halben Hektar ist bewilligungspflichtig, einer von 4 999 m² ohne Nachbarflächen nach § 85
    nicht; eine Sonderregel kann die Bewilligung trotzdem verlangen. -/
theorem halbes_hektar :
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨5000, 0, 0⟩ = some .ja ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨4999, 0, 0⟩ = some .nein ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .ja .kahlhieb ⟨4999, 0, 0⟩ = some .ja ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .offen .kahlhieb ⟨4999, 0, 0⟩ = some .offen ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨3000, 2000, 0⟩ = some .ja ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨3000, 1999, 1999⟩ = some .offen ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨3000, 999, 1000⟩ = some .nein ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨3000, 1000, 1000⟩ = some .offen ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein .kahlhieb ⟨3000, 0, 2000⟩ = some .ja ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein (.einzelstammentnahme 50) ⟨3000, 1999, 1999⟩ = some .nein ∧
    bewilligungspflichtig ⟨2026, 12, 30⟩ .keiner false .nein (.einzelstammentnahme 50) ⟨9000, 0, 0⟩ = some .nein ∧
    bewilligungspflichtig ⟨2002, 5, 31⟩ .keiner false .nein .kahlhieb ⟨9000, 0, 0⟩ = none := by decide +kernel

/-- Freie Fällungen nach § 86 Abs 1 lit a bis c brauchen ohne besondere Überwachung und ohne Sonderregel keine Bewilligung
    (Lesart 1). -/
theorem frei_ohne_bewilligung (s : Datum) (hs : Datum.lt s ⟨2002, 6, 1⟩ = false) (g : Freigrund) (hg : g ≠ .keiner)
    (hieb : Hieb) (h : Hiebsflaeche) : bewilligungspflichtig s g false .nein hieb h = some .nein := by
  simp [bewilligungspflichtig, hs, hg, Wertung.oder]

/-- Unter besonderer Überwachung ist für eine freie Fällung offen, ob § 85 Abs 1 lit c greift. -/
theorem frei_ueberwacht_offen :
    bewilligungspflichtig ⟨2026, 12, 30⟩ .raeumung true .nein .kahlhieb ⟨100, 0, 0⟩ = some .offen := by decide +kernel

/-- Schweigt die Behörde, so darf erst nach Ablauf der sechs Wochen gefällt werden: Antrag am 2. März 2026 (Montag), die Frist
    endet am 13. April 2026 (Montag); am 13. April noch nicht, ab dem 14. April. -/
theorem fiktion_fruehestens_tag_43 :
    fiktionNach91 .ja ⟨2026, 3, 2⟩ none none ⟨2026, 4, 13⟩ = .nein ∧ fiktionNach91 .ja ⟨2026, 3, 2⟩ none none ⟨2026, 4, 14⟩ = .ja := by
  decide +kernel

/-- Eine Entscheidung innerhalb der Frist schließt die Zustimmung durch Schweigen aus. -/
theorem entscheidung_schliesst_aus :
    fiktionNach91 .ja ⟨2026, 3, 2⟩ none (some ⟨2026, 4, 13⟩) ⟨2026, 6, 1⟩ = .nein ∧
    fiktionNach91 .ja ⟨2026, 3, 2⟩ none (some ⟨2026, 4, 20⟩) ⟨2026, 4, 17⟩ = .ja ∧
    fiktionNach91 .ja ⟨2026, 3, 2⟩ none (some ⟨2026, 4, 20⟩) ⟨2026, 6, 1⟩ = .offen ∧
    fiktionNach91 .ja ⟨2026, 3, 2⟩ (some ⟨2026, 3, 9⟩) none ⟨2026, 3, 10⟩ = .nein := by decide +kernel

/-- Die Bewilligung gilt bis zum fünften Jahrestag der Rechtskraft, danach nicht; ein Verkauf beendet sie, der Erbfall nicht. -/
theorem bewilligung_fuenf_jahre :
    bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2031, 3, 2⟩ .keiner = some true ∧
    bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2031, 3, 3⟩ .keiner = some false ∧
    bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .sonstiger = some false ∧
    bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .vonTodesWegen = some true ∧
    bewilligungGilt 5 ⟨2002, 5, 31⟩ ⟨2003, 1, 1⟩ .keiner = none ∧
    bewilligungGilt 1 ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .keiner = some false ∧
    bewilligungGilt 6 ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .keiner = none := by
  decide +kernel

/-- Die übrigen Ausgänge: die Meldung eine Woche vorher, mit freiem siebentem Tag (Sonntag, 8. März 2026) offen. -/
theorem forstg_meldung_grenzen :
    meldungRechtzeitig ⟨2026, 3, 13⟩ ⟨2026, 3, 20⟩ = .ja ∧ meldungRechtzeitig ⟨2026, 3, 14⟩ ⟨2026, 3, 20⟩ = .nein ∧
    meldungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 3, 15⟩ = .ja ∧ meldungRechtzeitig ⟨2026, 3, 8⟩ ⟨2026, 3, 15⟩ = .offen ∧
    meldungRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 15⟩ = .nein := by decide +kernel

/-- Die Sätze über Flächen: die Meldepflicht beginnt bei 5 000 m², das Straferkenntnis zählt bis zum fünften Jahrestag. -/
theorem melde_und_ueberwachung :
    meldepflichtig .raeumung 5000 = true ∧ meldepflichtig .raeumung 4999 = false ∧ meldepflichtig .bringungsrecht 9000 = false ∧
    uebertretungBeachtlich ⟨2021, 6, 1⟩ ⟨2026, 6, 1⟩ = true ∧ uebertretungBeachtlich ⟨2021, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by
  decide +kernel

/-! ## Ränder -/

example : ueberPfleglichBei 60 20 (.einzelstammentnahme 40) .ja .nein = .ja := by decide
example : ausnahme81 ⟨2027, 1, 1⟩ false false (.zuwachssteigerung .ja .nein) = some .nicht := by decide
example : ausnahme81 ⟨2027, 1, 1⟩ false false (.notlage .ja) = some .ermessen ∧
    ausnahme81 ⟨2027, 1, 1⟩ false false (.notlage .nein) = some .nicht := by decide
example : litB ⟨4999, 1, 0⟩ = .ja ∧ litB ⟨4999, 0, 1⟩ = .ja ∧ litB ⟨6000, 0, 0⟩ = .nein := by decide

end AustrianLawLean.ForstG.Faellung
