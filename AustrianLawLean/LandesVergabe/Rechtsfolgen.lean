import AustrianLawLean.LandesVergabe.Feststellung

/-!
# Landes-Vergaberechtsschutz: Vertrag, Geldbuße und Widerruf nach einer Feststellung (K, Sbg, Vbg, Bgld, Stmk)

Keine Rechtsauskunft. Siehe README.

Stellt das Landesverwaltungsgericht fest, dass rechtswidrig vergeben wurde, so ist zu entscheiden, was mit dem Vertrag geschieht: Er
wird für nichtig erklärt, nur für die Zukunft oder teilweise aufgehoben oder bleibt mit einer Geldbuße aufrecht. Dieses Modul
modelliert die Regeln dazu und die Frage, wann ein Widerruf für unwirksam erklärt wird. Unbestimmte Begriffe (zwingende Gründe,
offenkundig unzulässig, Interessenabwägung, Rückstellbarkeit) sind Eingaben als `Wertung`.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000328` (K-VergRG 2018): § 28 (`LKT40012410`), § 29 (`LKT40012411`).

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20001173` (S.VKG 2018): § 26 (`LSB40021366`), § 27 (`LSB40021367`).

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000369` (Vergabenachprüfungsgesetz): § 13 (`LVB40005092`), § 14 (`LVB40036013`),
§ 15 (`LVB40005094`), § 16 (`LVB40005095`), § 17 (`LVB40005096`), § 18 (`LVB40005097`).

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `20000601` (Bgld. VergRSG): § 16 (`LBG40020122`), § 16a (`LBG40015800`).

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001432` (StVergRG 2018): § 19 (`LST40022663`), § 22 (`LST40022666`).

**§ 28 Abs 2 K-VergRG 2018** (Auszug): Von der Nichtigerklärung ist abzusehen, „wenn der Auftraggeber dies beantragt hat und zwingende
Gründe eines Allgemeininteresses es rechtfertigen, den Vertrag aufrechtzuerhalten.“

**§ 28 Abs 3 K-VergRG 2018** (Auszug): Im Unterschwellenbereich ist der Vertrag für nichtig zu erklären, wenn die Vorgangsweise
„offenkundig unzulässig war“.

**§ 26 Abs 6 S.VKG 2018** (Auszug): Das Gericht hat abzusehen, „wenn der Auftraggeber bzw die Auftraggeberin dies beantragt hat“; dafür
ist abzuwägen. Ein Überwiegen nennt dieser Absatz nicht.

**§ 28 Abs 7 K-VergRG 2018** (Auszug): Die Abs. 2 bis 6 gelten nur, wenn der Antrag „binnen sechs Monaten ab dem auf die
Zuschlagserteilung folgenden Tag eingebracht wurde“, abweichend davon bei einer Mitteilung oder Bekanntgabe nur binnen 30 Tagen.

**§ 28 Abs 10 K-VergRG 2018** (Auszug): „Die Höchstgrenze für eine Geldbuße beträgt 20 %, im Unterschwellenbereich 10 % der
Auftragssumme bzw. des Wertes der Konzession. Wird ein Vertrag trotz festgestellter Rechtswidrigkeit nur teilweise, mit dem Zeitpunkt
der Entscheidung des Landesverwaltungsgerichts oder zu einem späteren Zeitpunkt aufgehoben, ist die Höchstgrenze von jenem Teil der
Auftragssumme des Vertrags zu berechnen, der dem Teil des Vertrags entspricht, der nicht aufgehoben wurde.“

**§ 16 Abs 2 Vergabenachprüfungsgesetz**: „Die Geldbuße muss wirksam, abschreckend und angemessen sein. Sie darf 10 % der
Auftragssumme nicht übersteigen.“

**§ 29 K-VergRG 2018** (Auszug): Der Widerruf ist für unwirksam zu erklären, wenn der Antragsteller dies beantragt hat und „das Interesse
der Bieter an der Fortführung des Vergabeverfahrens das Interesse des Auftraggebers“ an der Beendigung „überwiegt“.

## Geltungsbeginn

Wie in `LandesVergabe.Verfuegung`: `none` für Vergabeverfahren, die vor dem Inkrafttreten des Landesgesetzes eingeleitet wurden.

## Lesarten

* **Absehen und Aufhebung für die Zukunft (Abs 5):** Salzburg (Abs 2 und 6) und Kärnten im Oberschwellenbereich (Abs 2) nennen beim
  Absehen Abs 5 nicht; sind beide beantragt, ist das Ergebnis dort `offen`.
* **Geldbuße in der Steiermark:** § 22 Abs 8 nennt nur das Absehen. Bei teilweiser Aufhebung stützt sich `ja` auf VwGH 2013/04/0046 X02
  (Fassung 2012, **Analogie**); bei Aufhebung ab einem Zeitpunkt ist es `offen`. Gegenlesart: VwGH Ra 2017/04/0005 hält unerheblich,
  aus welchem Grund nicht für nichtig erklärt wurde; im Oberschwellenbereich verlangt Art 2d Abs 2 RL 89/665/EWG (Fassung 2014,
  nach dem Richtlinientext gelesen) dann alternative Sanktionen nach Art 2e Abs 2 (Geldbuße oder kürzere Laufzeit). Ebenso in
  Oberösterreich (§ 16 Abs 7).
* **Welche Feststellungen gemeint sind:** Die Nichtigerklärung knüpft an die Feststellungen nach den Ziffern 3 bis 5 (K, Sbg, Bgld)
  bzw. 2 bis 4 (Stmk) an; ob eine solche vorliegt, setzt der Aufrufer voraus.
* **Aufhebung nach Zeitpunkt (Abs 5):** Ist sie beantragt, entscheidet das Gericht nach Abwägung („kann“): `ermessen`.
* **Unterschwellenbereich, nicht offenkundig:** Abs 4 (Aufhebung, soweit nicht rückstellbar) setzt die Offenkundigkeit nach seinem
  Wortlaut nicht voraus, steht aber neben Abs 3: Ist die Vorgangsweise nicht offenkundig unzulässig und die Leistung nicht
  rückstellbar, ist das Ergebnis `offen`.
* **Salzburg, Abs 6 und § 27:** Der Wortlaut verlangt kein Überwiegen. Ohne feststehendes Überwiegen ist das Ergebnis `offen`, nicht
  `nein`.
* **Widerruf in Konzessionsvergabeverfahren (K § 29, S § 27):** Dort genügt die Feststellung nach § 6 Abs 4 Z 1, eine Beschränkung auf
  den Unterschwellenbereich nennt der Text dafür nicht. Die Feststellung nach Z 3 (Widerruf ohne Mitteilung) nennen beide Bestimmungen
  ohne Einschränkung, also auch für Konzessionen.
* **Abs 7, Zeitschranke:** Ob sich die 30-Tage-Frist nur an Bieter mit Mitteilung bzw. Nicht-Bieter mit Bekanntgabe richtet, folgt aus
  dem Einschub; fehlt die Mitteilung oder Bekanntgabe, gilt die Sechsmonatsfrist. „Ab dem auf die Zuschlagserteilung folgenden Tag“
  lässt den ersten und den zweiten Tag als Anfang zu: Das Ende ist eine Spanne.
* **Vorarlberg ohne Antrag auf Unwirksamerklärung:** § 4 Abs 4 lässt ihn im Feststellungsantrag zu, § 14 Abs 1 (Vertrag) und § 18
  (Widerruf) nennen ihn nicht. Ohne Antrag ist die Unwirksamkeit `offen` (`antragVorarlberg`); beim Vertrag und beim Widerruf
  antwortet das Modell dann gleich.
* **Geldbuße ohne Offenkundigkeit:** Bleibt der Vertrag im Unterschwellenbereich, weil Abs 3 nicht greift, ist offen, ob das ein
  Absehen im Sinn der Geldbußen-Bestimmung ist (`nichtOffenkundig`).
* **Steiermark, verspäteter Antrag:** Abs 2 bis 6 gelten dann nicht; anders als K § 28 Abs 9 Satz 2 (Sbg § 26 Abs 9, Bgld § 16 Abs 9)
  ordnet § 22 Abs 8 keine Geldbuße an. Dass keine zu verhängen ist, folgt daraus nicht: `offen`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (VwGH, Normtreffer ‚LVergRG Stmk 2012 §22‘, vier Rechtssätze zum Vorgängergesetz; ‚LVergRG Krnt 2018
§28‘ und ‚LVergRSG Bgld 2006 §16‘ ohne Treffer). Die Übertragung auf die Fassungen von 2018 ist eine **Analogie**.

* VwGH 2013/04/0046, 9. September 2015, ECLI:AT:VWGH:2015:2013040046.X02 (StVergRG 2012 § 22 Abs 7): Wird ein bereits erfüllter
  Vertragsteil aufrechterhalten, ist »mit der Verhängung der Geldbuße vorzugehen«.
* ECLI:AT:VWGH:2015:2013040046.X04 (StVergRG 2012 § 22 Abs 7 und 8): »Bei der Bestimmung der Höchstgrenze gemäß Abs. 7 leg.cit. spielt
  der Umfang des aufrecht erhaltenen Vertragsteiles keine Rolle.«

## Spannungen

### Höchstgrenze der Geldbuße bei teilweise aufgehobenem Vertrag
**Art:** Höchstgericht

**Wortlaut:** § 22 Abs 8 StVergRG 2018 („Die Geldbuße ist nach dem Umfang jenes Teiles der Auftragssumme des Vertrages zu bemessen, der
trotz festgestellter Rechtswidrigkeit nicht aufgehoben wird.“), § 16 Abs 10 Bgld. VergRSG ebenso; § 28 Abs 10 K-VergRG 2018 und § 26
Abs 10 S.VKG 2018 berechnen die Höchstgrenze selbst vom nicht aufgehobenen Teil.

**Rechtsprechung:** VwGH 2013/04/0046, 9. September 2015 (StVergRG 2012): »Bei der Bestimmung der Höchstgrenze gemäß Abs. 7 leg.cit.
spielt der Umfang des aufrecht erhaltenen Vertragsteiles keine Rolle.«

Das StVergRG 2012 ließ das Ausmaß der Aufrechterhaltung nur bei der Bemessung berücksichtigen; § 22 Abs 8 von 2018 enthält dazu den
zitierten Satz. Die Übertragung auf die neue Fassung ist darum eine Analogie.

**Modell:** `geldbusseUnterHoechstgrenze` gibt in der Steiermark und im Burgenland (dort Analogie zur Entscheidung aus der
Steiermark) zwischen den beiden Grenzen `offen`; in Kärnten und Salzburg gilt nach dem Wortlaut der nicht aufgehobene Teil
(`vergaberecht_geldbusse_basis`).

## Befunde

* **Verspäteter Feststellungsantrag (`vergaberecht_spaeter_antrag_geldbusse`):** In Kärnten, Salzburg und Burgenland ist bei einem
  Antrag nach der Zeitschranke und festgestellter Rechtswidrigkeit eine Geldbuße zu verhängen, in der Steiermark nennt der Wortlaut das
  nicht.
* **Vorarlberg im Unterschwellenbereich (`vergaberecht_vorarlberg_geldbusse_unterschwelle`):** § 16 ordnet eine Geldbuße nur für den
  Oberschwellenbereich an.
* **Aufhebung für die Zukunft:** Vorarlberg § 15 Abs 2 verpflichtet bei überwiegendem Interesse („muss“), die anderen vier Länder
  räumen Ermessen ein („kann“).

## Nicht modelliert

* Die Feststellung selbst, ihr Maßstab (wesentlicher Einfluss, K § 28 Abs 1 und die Entsprechungen), die Bemessung der Geldbuße
  (Schwere, Milderungsgründe) und ihre Verwendung.
* Ob die freiwillige Bekanntmachung zulässig war und die zehn Tage abgelaufen sind (Eingabe `freiwilligBekanntgemacht`).
-/

-- Modultabelle: §§ 28, 29 K-VergRG 2018, §§ 26, 27 S.VKG 2018, §§ 13 bis 18 Vergabenachprüfungsgesetz, §§ 16, 16a Bgld. VergRSG, §§ 19, 22 StVergRG 2018: Nichtigerklärung, Aufhebung, Zeitschranke, Geldbuße und Höchstgrenze, Unwirksamerklärung des Widerrufs | `vergaberecht_spaeter_antrag_geldbusse`, `vergaberecht_geldbusse_basis`, `vergaberecht_vorarlberg_geldbusse_unterschwelle`

namespace AustrianLawLean.LandesVergabe.Rechtsfolgen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Nachpruefung
open AustrianLawLean.LandesVergabe.Verfuegung

/-- Die Tatsachen und Wertungen für die Entscheidung über den Vertrag. -/
structure Vertragsfall where
  oberschwelle : Bool
  /-- Ist die Vorgangsweise offenkundig unzulässig (nur Unterschwellenbereich)? -/
  offenkundig : Wertung
  /-- Hat der Auftraggeber beantragt, von der Nichtigerklärung bzw. Aufhebung abzusehen? -/
  absehenBeantragt : Bool
  /-- Rechtfertigen zwingende Gründe des Allgemeininteresses die Aufrechterhaltung (Oberschwellenbereich)? -/
  zwingendeGruende : Wertung
  /-- Überwiegt das Interesse des Auftraggebers an der Aufrechterhaltung? -/
  interesseAuftraggeber : Wertung
  /-- Kann die Leistung nicht mehr oder nur wertvermindert zurückgestellt werden? -/
  nichtRueckstellbar : Wertung
  /-- Hat der Auftraggeber die Aufhebung mit dem Zeitpunkt der Entscheidung oder später beantragt? -/
  zeitpunktBeantragt : Bool
  /-- Antrag nach Abs 1 Z 2, obwohl der Auftraggeber die Entscheidung in zulässiger Weise freiwillig bekannt gemacht und den Zuschlag
  erst nach Ablauf von zehn Tagen erteilt hat (K § 28 Abs 8, S § 26 Abs 8, Bgld § 16 Abs 8, Stmk § 22 Abs 7)? -/
  freiwilligBekanntgemacht : Wertung
  deriving DecidableEq, Repr

/-- Was mit dem Vertrag geschieht. -/
inductive Vertragsfolge where
  /-- Für (absolut) nichtig erklärt bzw. rückwirkend unwirksam. -/
  | nichtig
  /-- Nur soweit aufgehoben, als Leistungen noch ausständig oder rückstellbar sind. -/
  | teilweise
  /-- Mit dem Zeitpunkt der Entscheidung oder später aufgehoben. -/
  | abZeitpunkt
  /-- Von Nichtigerklärung und Aufhebung wird abgesehen; der Vertrag bleibt. -/
  | aufrecht
  /-- Unterschwellenbereich: keine Nichtigerklärung, weil die Vorgangsweise nicht offenkundig unzulässig war (Abs 3). -/
  | nichtOffenkundig
  /-- Ermessen des Gerichts (Abs 5: Aufhebung oder Nichtigkeit). -/
  | ermessen
  /-- Die Regeln über Nichtigerklärung und Aufhebung gelten nicht (zulässige freiwillige Bekanntmachung mit Wartezeit). -/
  | regelnGeltenNicht
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- K § 28 Abs 2 bis 6, S § 26 Abs 2 bis 6, Bgld § 16 Abs 2 bis 6, Stmk § 22 Abs 2 bis 6, im Anschluss an eine Feststellung, die zur
Nichtigerklärung führen kann. Feststehende Abwendungsgründe gehen vor, dann die beantragte Aufhebung für die Zukunft (Abs 5), dann die
Rückstellbarkeit (Abs 4), dann die Offenkundigkeit (Abs 3). Vorarlberg hat eigene Regeln (`vertragsfolgeVorarlberg`). -/
def vertragsfolge (l : Land) (eingeleitet : Datum) (f : Vertragsfall) : Option Vertragsfolge :=
  if l = .vorarlberg then none else
  abInkraft l.inkraft eingeleitet
    (let interesse : Wertung :=
       match l, f.interesseAuftraggeber with
       | .salzburg, .ja => .ja
       | .salzburg, _ => .offen
       | _, w => w
     let absehen : Wertung :=
       if !f.absehenBeantragt then .nein
       else if f.oberschwelle then f.zwingendeGruende else interesse
     -- Ob das Absehen auch die Aufhebung nach Abs 5 erfasst: in Salzburg (Abs 2 und 6) und in Kärnten im Oberschwellenbereich
     -- (Abs 2) nennt der Wortlaut Abs 5 nicht.
     let abs5Offen : Bool := f.zeitpunktBeantragt && (l == .salzburg || (l == .kaernten && f.oberschwelle))
     let folge : Vertragsfolge := match absehen with
     | .ja => if abs5Offen then .offen else .aufrecht
     | .offen => .offen
     | .nein =>
       if f.zeitpunktBeantragt then .ermessen
       else if f.oberschwelle then
         match f.nichtRueckstellbar with
         | .ja => .teilweise
         | .nein => .nichtig
         | .offen => .offen
       else
         match f.offenkundig, f.nichtRueckstellbar with
         | .ja, .ja => .teilweise
         | .ja, .nein => .nichtig
         | .nein, .nein => .nichtOffenkundig
         | _, _ => .offen
     match f.freiwilligBekanntgemacht with
     | .ja => .regelnGeltenNicht
     | .nein => folge
     | .offen => .offen)

/-- Die Tatsachen und Wertungen für die Entscheidung in Vorarlberg (§§ 14, 15). -/
structure VertragsfallVbg where
  oberschwelle : Bool
  /-- Ist auf Antrag des Auftraggebers festgestellt, dass der Antragsteller auch rechtmäßig keine echte Chance auf den Zuschlag gehabt
  hätte (§ 13 Abs 2)? -/
  keineEchteChance : Wertung
  /-- Rechtfertigen zwingende Gründe das Fortbestehen, und ist das beantragt? (§ 14 Abs 2 lit b) -/
  zwingendeGruende : Wertung
  /-- War die Rechtsverletzung nicht offenkundig, und ist das beantragt (nur Unterschwellenbereich)? (§ 14 Abs 3 lit a) -/
  nichtOffenkundig : Wertung
  /-- Überwiegt das Interesse des Auftraggebers die Beendigung, und ist das beantragt (nur Unterschwellenbereich)? (§ 14 Abs 3 lit b) -/
  absehenUnterschwelle : Wertung
  nichtRueckstellbar : Wertung
  /-- Hat der Auftraggeber die Aufhebung beantragt, und überwiegt sein Interesse (§ 15 Abs 2)? -/
  aufhebungUeberwiegt : Wertung
  /-- Hat der Antragsteller im Feststellungsantrag beantragt, den Vertrag für unwirksam zu erklären (§ 4 Abs 4; nach sechs Monaten
  nicht mehr möglich, § 8 Abs 3)? -/
  unwirksamkeitBeantragt : Bool
  deriving DecidableEq, Repr

/-- Ob nach dem Antrag nach § 4 Abs 4 unwirksam zu erklären ist: Mit Antrag ja, ohne Antrag offen (Lesart im Kopf). -/
def antragVorarlberg (beantragt : Bool) : Wertung := if beantragt then .ja else .offen

/-- Vbg §§ 14 und 15: Unwirksamerklärung von Anfang an, sonst Aufhebung. § 14 Abs 2 lit a und b und Abs 3 hindern die Unwirksamkeit und
nach § 15 Abs 3 auch die Aufhebung; § 15 Abs 2 geht Abs 1 vor. Ohne Antrag nach § 4 Abs 4 ist offen, ob unwirksam zu erklären ist
(§ 14 Abs 1 nennt den Antrag nicht). -/
def vertragsfolgeVorarlberg (eingeleitet : Datum) (f : VertragsfallVbg) : Option Vertragsfolge :=
  abInkraft Land.vorarlberg.inkraft eingeleitet
    (let hindert : Wertung :=
       (f.keineEchteChance.oder f.zwingendeGruende).oder
         (if f.oberschwelle then .nein else f.nichtOffenkundig.oder f.absehenUnterschwelle)
     match hindert with
     | .ja => .aufrecht
     | .offen => .offen
     | .nein =>
       match f.aufhebungUeberwiegt with
       | .ja => .abZeitpunkt
       | .offen => .offen
       | .nein =>
         match f.nichtRueckstellbar with
         | .ja => .teilweise
         | .nein => if antragVorarlberg f.unwirksamkeitBeantragt = .ja then .nichtig else .offen
         | .offen => .offen)

/-- K § 28 Abs 7, S § 26 Abs 7, Bgld § 16 Abs 7, Stmk § 19 Abs 2: Wurde der Antrag nach Abs 1 Z 2 bis 4 früh genug eingebracht, dass die
Regeln zur Nichtigerklärung und Aufhebung gelten? `mitteilung` ist die Übermittlung (Stmk: Absendung) der Mitteilung an einen im
Verfahren verbliebenen Bieter, `bekanntgabe` die erstmalige Verfügbarkeit der Bekanntgabe (nur Z 2 und Nicht-Bieter); beides `none`,
wenn es sie nicht gab. Vorarlberg hat stattdessen § 8 Abs 3 (`unwirksamkeitNochBeantragbar`). -/
def vertragsfolgenZeitgerecht (l : Land) (eingeleitet zuschlag antragstag : Datum) (verbliebenerBieter istZ2 : Bool)
    (mitteilung bekanntgabe : Option Datum) : Option Wertung :=
  if l = .vorarlberg then none else
  if !ab2000 antragstag then none else
  covidFrei ((if verbliebenerBieter then mitteilung else if istZ2 then bekanntgabe else none).getD zuschlag)
    (if (if verbliebenerBieter then mitteilung else if istZ2 then bekanntgabe else none).isSome then 30 else 184) <|
  abInkraft l.inkraft eingeleitet
    (let kurz : Option Datum :=
       if verbliebenerBieter then mitteilung else if istZ2 then bekanntgabe else none
     match kurz with
     | some d => (fristende d 30).rechtzeitig antragstag.toTag
     | none =>
       let frueh := Fristende.endeAvgOderArt5 (zuschlag.plusMonate 6)
       let spaet := Fristende.endeAvgOderArt5 ((zuschlag.plusTage 1).plusMonate 6)
       (Fristende.Ende.aus frueh.frueh spaet.spaet).rechtzeitig antragstag.toTag)

/-- Vbg § 8 Abs 3: Nach sechs Monaten ab dem Zuschlag kann die Unwirksamerklärung nicht mehr beantragt werden. -/
def unwirksamkeitNochBeantragbar (eingeleitet zuschlag antragstag : Datum) : Option Wertung :=
  if !ab2000 antragstag then none else
  covidFrei zuschlag 184 <| abInkraft Land.vorarlberg.inkraft eingeleitet
    ((Fristende.endeAvgOderArt5 (zuschlag.plusMonate 6)).rechtzeitig antragstag.toTag)

/-- K § 28 Abs 9, S § 26 Abs 9, Bgld § 16 Abs 9, Stmk § 22 Abs 8: Ist nach der Folge `folge` eine Geldbuße zu verhängen? `spaet`: Der
Antrag kam nach der Zeitschranke (dann gelten die Regeln zum Vertrag nicht, `folge` ist `aufrecht`) und das Gericht hat eine
Rechtswidrigkeit festgestellt. -/
def geldbusseZuVerhaengen (l : Land) (eingeleitet : Datum) (folge : Vertragsfolge) (spaet : Bool) : Option Wertung :=
  if l = .vorarlberg then none else
  abInkraft l.inkraft eingeleitet
    (if spaet then (match l with
        | .steiermark => .offen
        | _ => .ja)
     else match folge with
       | .aufrecht | .teilweise => .ja
       | .abZeitpunkt => if l = .steiermark then .offen else .ja
       | .nichtig => .nein
       | .nichtOffenkundig | .ermessen | .regelnGeltenNicht | .offen => .offen)

/-- Vbg § 16 Abs 1: Geldbuße im Oberschwellenbereich bei zwingenden Gründen (§ 14 Abs 2 lit b) und bei Aufhebung (§ 15 Abs 1 und 2).
`wegenZwingenderGruende` sagt, dass die Unwirksamkeit gerade deshalb unterbleibt. Für den Unterschwellenbereich nennt § 16 nichts
(`none`). -/
def geldbusseVorarlberg (eingeleitet : Datum) (oberschwelle : Bool) (folge : Vertragsfolge) (wegenZwingenderGruende : Bool) :
    Option Wertung :=
  if !oberschwelle then none else
  abInkraft Land.vorarlberg.inkraft eingeleitet
    (match folge with
     | .teilweise | .abZeitpunkt => .ja
     | .aufrecht => Wertung.ofBool wegenZwingenderGruende
     | .nichtig => .nein
     | .nichtOffenkundig | .ermessen | .regelnGeltenNicht | .offen => .offen)

/-- K § 28 Abs 10, S § 26 Abs 10, Bgld § 16 Abs 10, Stmk § 22 Abs 8: der Höchstsatz der Geldbuße in Prozent. Vbg § 16 Abs 2: 10. -/
def geldbusseSatz (l : Land) (oberschwelle : Bool) : Nat :=
  if l = .vorarlberg then 10 else if oberschwelle then 20 else 10

/-- Die Auftragssumme in Cent, von der die Höchstgrenze jedenfalls bzw. höchstens gerechnet wird. In Kärnten und Salzburg ist es nach
dem Wortlaut der nicht aufgehobene Teil (`nichtAufgehoben`), in Vorarlberg die ganze Summe. In der Steiermark und im Burgenland liegt
die Grenze zwischen beiden Lesarten (Wortlaut „zu bemessen“ gegen VwGH 2013/04/0046 zur Fassung 2012, siehe Spannungen). -/
def geldbusseBasis (l : Land) (gesamt nichtAufgehoben : Nat) : Nat × Nat :=
  match l with
  | .kaernten | .salzburg => (min nichtAufgehoben gesamt, min nichtAufgehoben gesamt)
  | .burgenland | .steiermark => (min nichtAufgehoben gesamt, gesamt)
  | .vorarlberg => (gesamt, gesamt)

/-- Ob eine Geldbuße von `betrag` Cent die Höchstgrenze nicht übersteigt (ganzzahlig verglichen). Ob sie im Einzelfall richtig bemessen
ist, sagt das nicht. In Vorarlberg gibt es im Unterschwellenbereich keine Geldbuße (§ 16 Abs 1, `none`). -/
def geldbusseUnterHoechstgrenze (l : Land) (eingeleitet : Datum) (oberschwelle : Bool) (gesamt nichtAufgehoben betrag : Nat) :
    Option Wertung :=
  if l = .vorarlberg && !oberschwelle then none else
  abInkraft l.inkraft eingeleitet
    (let satz := geldbusseSatz l oberschwelle
     let basis := geldbusseBasis l gesamt nichtAufgehoben
     if betrag * 100 ≤ satz * basis.1 then .ja else if betrag * 100 ≤ satz * basis.2 then .offen else .nein)

/-- Die Art der Feststellung beim Widerruf. -/
inductive Widerrufsfall where
  /-- Die Erklärung des Widerrufs war rechtswidrig (K, Sbg, Bgld: Z 1 nach § 6 Abs 4 bzw. § 2 Abs 5; Stmk: Z 5). -/
  | widerrufRechtswidrig
  /-- Widerruf ohne Mitteilung oder Bekanntmachung der Widerrufsentscheidung (Z 3; Stmk: Z 6). -/
  | ohneMitteilung
  deriving DecidableEq, Repr

/-- Ob § 29 K-VergRG 2018 bzw. § 27 S.VKG 2018 die eigene Regel für Konzessionsvergabeverfahren anwendet. Die Bestimmungen im Burgenland
und in der Steiermark nennen keine. -/
def eigeneKonzessionsregel (l : Land) (konzession : Bool) : Bool := konzession && (l == .kaernten || l == .salzburg)

/-- K § 29, S § 27, Bgld § 16a, Stmk § 22 Abs 10: Ist der Widerruf für unwirksam zu erklären? Immer nur auf Antrag. Bei einer
rechtswidrigen Erklärung nur im Unterschwellenbereich, in Konzessionsvergabeverfahren in Kärnten und Salzburg auch darüber; bei
fehlender Mitteilung greift sie ohne diese Beschränkung. Vorarlberg hat andere Voraussetzungen
(`widerrufUnwirksamVorarlberg`, dort `none`). -/
def widerrufUnwirksam (l : Land) (eingeleitet : Datum) (oberschwelle konzession : Bool) (art : Widerrufsfall) (beantragt : Bool)
    (interesseBieterUeberwiegt : Wertung) : Option Wertung :=
  if l = .vorarlberg then none else
  abInkraft l.inkraft eingeleitet
    (let erfasst : Wertung :=
       match art with
       | .widerrufRechtswidrig => Wertung.ofBool (!oberschwelle || eigeneKonzessionsregel l konzession)
       | .ohneMitteilung => .ja
     let abwaegung : Wertung :=
       match l, interesseBieterUeberwiegt with
       | .salzburg, .ja => .ja
       | .salzburg, _ => .offen
       | _, w => w
     if !beantragt then .nein else erfasst.und abwaegung)

/-- Vbg § 18 (mit § 4 Abs 4, § 17 Abs 3): Der Widerruf ist für unwirksam zu erklären, wenn er ohne vorherige Mitteilung oder
Bekanntmachung der Widerrufsentscheidung (`ohneMitteilung`) und ohne rechtlich anerkannten Grund erfolgt ist und das Interesse des
Antragstellers an der Fortsetzung überwiegt; nicht, wenn er auch bei rechtmäßigem Verhalten keine echte Chance gehabt hätte (auf Antrag
des Auftraggebers festgestellt). -/
def widerrufUnwirksamVorarlberg (eingeleitet : Datum) (beantragt ohneMitteilung : Bool)
    (ohneAnerkanntenGrund interesseAntragstellerUeberwiegt keineEchteChance : Wertung) : Option Wertung :=
  abInkraft Land.vorarlberg.inkraft eingeleitet
    (if !ohneMitteilung then .nein
     else (antragVorarlberg beantragt).und ((ohneAnerkanntenGrund.und interesseAntragstellerUeberwiegt).und keineEchteChance.nicht))

/-! ## Sätze -/

/-- Ein Muster für die Sätze und Beispiele: Oberschwelle, nichts beantragt, rückstellbar. -/
def musterfall : Vertragsfall :=
  { oberschwelle := true, offenkundig := .nein, absehenBeantragt := false, zwingendeGruende := .nein,
    interesseAuftraggeber := .nein, nichtRueckstellbar := .nein, zeitpunktBeantragt := false,
    freiwilligBekanntgemacht := .nein }

/-- Im Oberschwellenbereich ist der Vertrag nichtig, wenn nichts entgegensteht; mit zwingenden Gründen und Antrag bleibt er; ohne Antrag
helfen zwingende Gründe nicht; ist die Leistung nicht rückstellbar, wird nur teilweise aufgehoben. -/
theorem vergaberecht_oberschwelle :
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ musterfall = some .nichtig ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .aufrecht ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with zwingendeGruende := .ja } = some .nichtig ∧
    vertragsfolge .steiermark ⟨2026, 1, 5⟩ { musterfall with nichtRueckstellbar := .ja } = some .teilweise ∧
    vertragsfolge .burgenland ⟨2026, 1, 5⟩ { musterfall with zeitpunktBeantragt := true } = some .ermessen := by
  decide +kernel

/-- Im Unterschwellenbereich braucht die Nichtigerklärung die Offenkundigkeit; ist die Leistung dann nicht rückstellbar, bleibt es bei der
teilweisen Aufhebung, und ohne Offenkundigkeit bei nicht rückstellbarer Leistung ist es offen. -/
theorem vergaberecht_unterschwelle :
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false } = some .nichtOffenkundig ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .ja } = some .nichtig ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .ja, nichtRueckstellbar := .ja } =
      some .teilweise ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, nichtRueckstellbar := .ja } = some .offen := by
  decide +kernel

/-- Salzburg: Der Auftraggeber hat das Absehen im Unterschwellenbereich beantragt und sein Interesse überwiegt nicht. Nach dem Wortlaut
verlangt Abs 6 kein Überwiegen, darum ist es in Salzburg offen; in Kärnten (dort ist Überwiegen Voraussetzung) bleibt die
Nichtigkeit. -/
theorem vergaberecht_salzburg_absehen :
    vertragsfolge .salzburg ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, absehenBeantragt := true } = some .offen ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, offenkundig := .ja, absehenBeantragt := true } = some .nichtig := by
  decide +kernel

/-- Verspätet (nach der Zeitschranke) und rechtswidrig: Geldbuße in Kärnten, Salzburg und Burgenland, in der Steiermark offen. -/
theorem vergaberecht_spaeter_antrag_geldbusse :
    (∀ l, l = .kaernten ∨ l = .salzburg ∨ l = .burgenland →
      geldbusseZuVerhaengen l ⟨2026, 1, 5⟩ .aufrecht true = some .ja) ∧
    geldbusseZuVerhaengen .steiermark ⟨2026, 1, 5⟩ .aufrecht true = some .offen := by
  refine ⟨?_, by decide +kernel⟩
  intro l h
  rcases h with rfl | rfl | rfl <;> decide +kernel

/-- Steiermark: § 22 Abs 8 nennt für die Geldbuße nur das Absehen; bei Aufhebung ab einem Zeitpunkt ist sie offen. -/
theorem vergaberecht_stmk_geldbusse_zeitpunkt :
    geldbusseZuVerhaengen .steiermark ⟨2026, 1, 5⟩ .abZeitpunkt false = some .offen ∧
    geldbusseZuVerhaengen .kaernten ⟨2026, 1, 5⟩ .abZeitpunkt false = some .ja := by
  decide +kernel

/-- Zulässige freiwillige Bekanntmachung mit Wartezeit: Die Regeln zum Vertrag gelten nicht. Salzburg, Absehen mit zwingenden Gründen und
zugleich beantragte Aufhebung ab Zeitpunkt: offen, im Burgenland (dort nennt Abs 2 auch Abs 5) bleibt der Vertrag. -/
theorem vergaberecht_bekanntmachung_und_abs5 :
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with freiwilligBekanntgemacht := .ja } = some .regelnGeltenNicht ∧
    vertragsfolge .kaernten ⟨2026, 1, 5⟩ { musterfall with freiwilligBekanntgemacht := .offen } = some .offen ∧
    vertragsfolge .salzburg ⟨2026, 1, 5⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true } = some .offen ∧
    vertragsfolge .burgenland ⟨2026, 1, 5⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true } = some .aufrecht := by
  decide +kernel

/-- Nach einer Nichtigerklärung keine Geldbuße, nach Aufrechterhaltung oder teilweiser Aufhebung eine. -/
theorem vergaberecht_geldbusse_folge (l : Land) (hl : l ≠ .vorarlberg) :
    geldbusseZuVerhaengen l ⟨2026, 1, 5⟩ .nichtig false = some .nein ∧
    geldbusseZuVerhaengen l ⟨2026, 1, 5⟩ .aufrecht false = some .ja ∧
    geldbusseZuVerhaengen l ⟨2026, 1, 5⟩ .teilweise false = some .ja := by
  cases l <;> first | exact absurd rfl hl | decide +kernel

/-- Auftragssumme 1 000 000 Euro, davon 400 000 Euro aufrecht, Oberschwelle: In Kärnten sind höchstens 80 000 Euro zulässig; in der
Steiermark sind bis 80 000 Euro sicher zulässig, bis 200 000 Euro offen, darüber nicht. -/
theorem vergaberecht_geldbusse_basis :
    geldbusseUnterHoechstgrenze .steiermark ⟨2026, 1, 5⟩ true 100000000 40000000 8000000 = some .ja ∧
    geldbusseUnterHoechstgrenze .steiermark ⟨2026, 1, 5⟩ true 100000000 40000000 8000001 = some .offen ∧
    geldbusseUnterHoechstgrenze .steiermark ⟨2026, 1, 5⟩ true 100000000 40000000 20000000 = some .offen ∧
    geldbusseUnterHoechstgrenze .steiermark ⟨2026, 1, 5⟩ true 100000000 40000000 20000001 = some .nein ∧
    geldbusseUnterHoechstgrenze .kaernten ⟨2026, 1, 5⟩ true 100000000 40000000 8000000 = some .ja ∧
    geldbusseUnterHoechstgrenze .kaernten ⟨2026, 1, 5⟩ true 100000000 40000000 8000001 = some .nein ∧
    geldbusseUnterHoechstgrenze .kaernten ⟨2026, 1, 5⟩ false 100000000 100000000 10000000 = some .ja ∧
    geldbusseUnterHoechstgrenze .kaernten ⟨2026, 1, 5⟩ false 100000000 100000000 10000001 = some .nein ∧
    geldbusseUnterHoechstgrenze .vorarlberg ⟨2026, 1, 5⟩ true 100000000 100000000 10000001 = some .nein := by
  decide +kernel

/-- Vorarlberg nennt für den Unterschwellenbereich keine Geldbuße (`none`). -/
theorem vergaberecht_vorarlberg_geldbusse_unterschwelle (f : Vertragsfolge) (z : Bool) :
    geldbusseVorarlberg ⟨2026, 1, 5⟩ false f z = none := rfl

/-- Dort gibt es auch keine Höchstgrenze, die ein Betrag einhalten könnte. -/
example : geldbusseUnterHoechstgrenze .vorarlberg ⟨2026, 1, 5⟩ false 100000000 100000000 10000000 = none := by decide +kernel

/-- Vorarlberg: zwingende Gründe halten den Vertrag (mit Geldbuße); die beantragte und überwiegende Aufhebung führt zur Aufhebung ab
Zeitpunkt, sonst bei nicht rückstellbarer Leistung zur teilweisen, sonst zur Unwirksamkeit. -/
theorem vergaberecht_vorarlberg_vertrag :
    let f : VertragsfallVbg := ⟨true, .nein, .nein, .nein, .nein, .nein, .nein, true⟩
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ f = some .nichtig ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with unwirksamkeitBeantragt := false } = some .offen ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with zwingendeGruende := .ja } = some .aufrecht ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with keineEchteChance := .ja } = some .aufrecht ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with aufhebungUeberwiegt := .ja } = some .abZeitpunkt ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with nichtRueckstellbar := .ja } = some .teilweise ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with nichtOffenkundig := .ja } = some .nichtig ∧
    vertragsfolgeVorarlberg ⟨2026, 1, 5⟩ { f with oberschwelle := false, nichtOffenkundig := .ja } = some .aufrecht ∧
    geldbusseVorarlberg ⟨2026, 1, 5⟩ true .aufrecht true = some .ja ∧
    geldbusseVorarlberg ⟨2026, 1, 5⟩ true .aufrecht false = some .nein := by
  decide +kernel

/-- Zeitschranke ohne Mitteilung: Zuschlag Montag, 2. März 2026; sicher bis 2. September, am 3. September offen, ab 4. September
versäumt. Mit Mitteilung an einen verbliebenen Bieter am 2. März gelten 30 Tage (bis 1. April). -/
theorem vergaberecht_zeitschranke :
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ false false none none = some .ja ∧
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ false false none none = some .offen ∧
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 4⟩ false false none none = some .nein ∧
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ true false (some ⟨2026, 3, 2⟩) none = some .ja ∧
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ true false (some ⟨2026, 3, 2⟩) none = some .nein ∧
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ false true none (some ⟨2026, 3, 2⟩) = some .nein ∧
    vertragsfolgenZeitgerecht .kaernten ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ false false none (some ⟨2026, 3, 2⟩) = some .ja ∧
    unwirksamkeitNochBeantragbar ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = some .ja ∧
    unwirksamkeitNochBeantragbar ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .nein := by
  decide +kernel

/-- Widerruf (keine Konzession): nur auf Antrag; im Oberschwellenbereich nur bei fehlender Mitteilung. In Salzburg ohne
feststehendes Überwiegen offen. -/
theorem vergaberecht_widerruf :
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true false .widerrufRechtswidrig true .ja = some .nein ∧
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ false false .widerrufRechtswidrig true .ja = some .ja ∧
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true false .ohneMitteilung true .ja = some .ja ∧
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true false .ohneMitteilung false .ja = some .nein ∧
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true false .ohneMitteilung true .nein = some .nein ∧
    widerrufUnwirksam .salzburg ⟨2026, 1, 5⟩ true false .ohneMitteilung true .nein = some .offen ∧
    widerrufUnwirksam .vorarlberg ⟨2026, 1, 5⟩ true false .ohneMitteilung true .ja = none := by
  decide +kernel

/-- Konzessionsvergabe im Oberschwellenbereich, rechtswidriger Widerruf, beantragt, Interesse der Bieter überwiegt: In Kärnten und Salzburg
ist der Widerruf für unwirksam zu erklären, im Burgenland und in der Steiermark nicht. Fehlt nur die Mitteilung, ist es in Kärnten und
Salzburg offen, bei nicht überwiegendem Interesse in Kärnten ist die Antwort nein. -/
theorem vergaberecht_widerruf_konzession :
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true true .widerrufRechtswidrig true .ja = some .ja ∧
    widerrufUnwirksam .salzburg ⟨2026, 1, 5⟩ true true .widerrufRechtswidrig true .ja = some .ja ∧
    widerrufUnwirksam .burgenland ⟨2026, 1, 5⟩ true true .widerrufRechtswidrig true .ja = some .nein ∧
    widerrufUnwirksam .steiermark ⟨2026, 1, 5⟩ true true .widerrufRechtswidrig true .ja = some .nein ∧
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true true .ohneMitteilung true .ja = some .ja ∧
    widerrufUnwirksam .salzburg ⟨2026, 1, 5⟩ true true .ohneMitteilung true .ja = some .ja ∧
    widerrufUnwirksam .burgenland ⟨2026, 1, 5⟩ true true .ohneMitteilung true .ja = some .ja ∧
    widerrufUnwirksam .kaernten ⟨2026, 1, 5⟩ true true .ohneMitteilung true .nein = some .nein ∧
    widerrufUnwirksam .steiermark ⟨2026, 1, 5⟩ true true .ohneMitteilung true .ja = some .ja := by
  decide +kernel

/-- Vorarlberg: Unwirksamerklärung nur auf Antrag, ohne Mitteilung, ohne anerkannten Grund und bei überwiegendem Interesse des
Antragstellers; nicht ohne echte Chance. -/
theorem vergaberecht_vorarlberg_widerruf :
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ true true .ja .ja .nein = some .ja ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ false true .ja .ja .nein = some .offen ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ false true .nein .ja .nein = some .nein ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ false false .ja .ja .nein = some .nein ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ true false .ja .ja .nein = some .nein ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ true true .nein .ja .nein = some .nein ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ true true .ja .nein .nein = some .nein ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ true true .ja .ja .ja = some .nein ∧
    widerrufUnwirksamVorarlberg ⟨2026, 1, 5⟩ true true .ja .offen .nein = some .offen := by
  decide +kernel

/-- Ein Antragstag vor dem Jahr 2000 wird nicht gerechnet: kein Ergebnis (31. Dezember 1999 gegen 1. Jänner 2000). -/
theorem vergaberecht_tageszaehlung :
    unwirksamkeitNochBeantragbar ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨1999, 12, 31⟩ = none ∧
    (unwirksamkeitNochBeantragbar ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2000, 1, 1⟩).isSome = true := by
  decide +kernel

/-- Übergang: Vor dem Inkrafttreten gibt es kein Ergebnis (Burgenland: 21. gegen 22. August 2018). -/
theorem vergaberecht_rechtsfolgen_geltungsbeginn :
    vertragsfolge .burgenland ⟨2018, 8, 21⟩ musterfall = none ∧
    vertragsfolge .burgenland ⟨2018, 8, 22⟩ musterfall = some .nichtig ∧
    geldbusseUnterHoechstgrenze .burgenland ⟨2018, 8, 21⟩ true 100 100 1 = none := by
  decide +kernel

end AustrianLawLean.LandesVergabe.Rechtsfolgen
