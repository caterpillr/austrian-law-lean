import AustrianLawLean.TirWFG.Kuendigung

/-!
# Steiermärkisches Wohnbauförderungsgesetz 1993: Kündigung, Fälligstellung, Zinsen und Rückzahlung (§§ 13, 14, 47, 55)

Fassung: RIS, Landesrecht Steiermark, Wohnbauförderungsgesetz 1993 (Gesetzesnummer `20000948`), abgefragt am 25. Dezember 2026. § 13 in der
Fassung ab 1. Jänner 1999 (`LST40014114`), § 14 ab 1. Jänner 1999 (`LST40014115`), § 47 ab 1. September 2016 (`LST40020312`), § 55 ab
1. September 2016 (`LST40020314`). § 2 Z 12 lit d, auf den § 13 Abs 3 Z 3 verweist: geltend `LST40034350` (ab 1. September 2025), frühere
Fassungen `LST40014102` (ab 1. März 2011), `LST40018079`, `LST40023303` und `LST40032909`; die lit d lautet in allen fünf gleich.

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 13 Abs 1** (`LST40014114`): „Im Darlehensvertrag ist vorzusehen, daß das Förderungsdarlehen unter Einhaltung einer Kündigungsfrist von
  mindestens sechs Monaten gekündigt wird, wenn der Schuldner“
* **§ 13 Abs 1 Z 1:** „nach schriftlicher Mahnung trotz Gewährung einer angemessenen Frist ohne Vorliegen triftiger Gründe seinen
  Zahlungsverpflichtungen aus den Verträgen über das Förderungsdarlehen oder über sonstige zur Finanzierung des Bauvorhabens aufgenommene
  Darlehen nicht nachkommt;“
* **§ 13 Abs 2:** „Von einer Kündigung gemäß Abs. 1 Z 1 kann abgesehen werden, wenn dadurch schutzwürdige Interessen von Wohnungsinhabern oder
  künftigen Wohnungsinhabern gefährdet würden.“
* **§ 13 Abs 3 Z 1:** „die zur Benützung durch den (künftigen) Eigentümer bestimmte Wohnung weder von diesem noch von den ihm nahestehenden
  Personen oder von seinen Dienstnehmern zur Befriedigung ihres dringenden Wohnbedürfnisses regelmäßig verwendet wird, es sei denn, der
  Wohnungsinhaber ist wegen Krankheit, zu Kur- oder Unterrichtszwecken oder aus zwingenden beruflichen oder familiären Gründen vorübergehend
  abwesend“
* **§ 13 Abs 3 Z 3:** „bei Mietwohnungen kann die Kündigung des Förderungsdarlehens nur ausgesprochen werden, wenn sie dem Förderungswerber
  schriftlich angedroht wurde und innerhalb von sechs Monaten ab Androhung weder der Mieter das Recht an der bisherigen Wohnung aufgegeben hat,
  noch der Förderungswerber das Mietverhältnis über die geförderte Wohnung aufgekündigt hat;“
* **§ 2 Z 12 lit d** (`LST40034350`): „die sich verpflichtet, ihre Rechte an einer bisher zur Befriedigung ihres dringenden Wohnbedürfnisses
  regelmäßig verwendeten Wohnung binnen sechs Monaten nach Bezug der geförderten Wohnung aufzugeben. Ausnahmen sind mit Zustimmung des Landes
  nur dann zulässig, wenn sie die bisherige Wohnung aus beruflichen Gründen für sich selbst dringend benötigt oder wenn Verwandte in gerader
  Linie diese Wohnung zur Befriedigung ihres dringenden Wohnbedürfnisses regelmäßig verwenden“
* **§ 13 Abs 3 Z 4:** „der Förderungswerber nicht innerhalb von sechs Monaten nach Vorliegen aller gesetzlichen und vertraglichen
  Voraussetzungen die zur Einverleibung des Eigentums erforderlichen Anträge stellt und die hiefür notwendigen Urkunden errichtet;“
* **§ 13 Abs 3 Z 5:** „Wohnungen oder Geschäftsräume nicht innerhalb von sechs Monaten nach Erteilung der baubehördlichen Benützungsbewilligung
  oder nach Räumung durch den Vorbenützer in Benützung genommen werden; bei Vorliegen wichtiger Gründe ist eine Erstreckung der Frist möglich;“
* **§ 13 Abs 5:** „Für den Fall einer Kündigung sind die aushaftenden Darlehensbeträge vom Eintritt des Kündigungsgrundes an mit jährlich 5 %
  über dem Basiszinssatz zu verzinsen. In begründeten Ausnahmefällen kann davon ganz oder teilweise Abstand genommen werden.“
* **§ 13 Abs 6:** „Das Förderungsdarlehen kann ohne Kündigung fällig gestellt werden, wenn über das Vermögen des Darlehensschuldners der Konkurs
  oder das Ausgleichsverfahren eröffnet wird und schutzwürdige Interessen von Wohnungsinhabern durch die Fälligstellung nicht gefährdet werden.“
* **§ 14 Abs 1** (`LST40014115`, gekürzt): „Für die Rückzahlung von Darlehen (Abstattungskrediten) können auf die Dauer von mindestens 5 und
  höchstens 25 Jahren Annuitäten- oder Zinsenzuschüsse gewährt werden“
* **§ 14 Abs 4:** „Bei Vorliegen von Kündigungsgründen gemäß § 13 Abs. 1 und 3 sind die Annuitäten- und Zinsenzuschüsse einzustellen und
  zurückzuzahlen.“
* **§ 47 Abs 5** (`LST40020312`): „Vor Zuzählung von Darlehensbeträgen oder Zuschüssen kann die Zusicherung widerrufen werden, wenn der
  Förderungswerber nicht alle für die Auszahlung vorgesehenen Voraussetzungen (Bedingungen) erfüllt.“
* **§ 47 Abs 8:** „Bei widmungswidriger Verwendung sind Förderungen zurückzuzahlen. Ab dem Zeitpunkt der widmungswidrigen Verwendung ist eine
  jährliche Verzinsung von 5 % über dem Basiszinssatz zu verrechnen.“
* **§ 55 Abs 4** (`LST40020314`, gekürzt): „des § 13 Abs. 5 über die Verzinsung der aushaftenden Darlehensbeträge im Falle einer Kündigung des
  Förderungsdarlehens und des § 47 Abs. 8 über die Rückzahlung und Verzinsung von Förderungen bei widmungswidriger Verwendung“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 13 und 14 gelten in der zitierten Fassung ab 1. Jänner 1999, § 47 ab 1. September 2016. Jede Funktion mit einem Bezugstag gibt davor keine
Antwort; frühere Fassungen der §§ 13 und 14 sind nicht gelesen. § 47 Abs 5 und 8 lauteten in der Fassung davor (`LST40014149`, abgerufen mit
Stand 31. August 2016) gleich; das Modell rechnet sie trotzdem erst ab dem 1. September 2016. § 2 Z 12 lit d ist im RIS erst ab dem
1. März 2011 gespeichert: Für einen Bezug davor gibt das Modell bei der Vorwohnung keine Antwort.

**Altförderungen** (§ 55 Abs 4): Für Förderungen nach den Wohnbauförderungsgesetzen 1954, 1968 und 1984, dem Gesetz von 1989 (1990 bis 1992),
dem Wohnbauförderungsfonds, dem Landeswohnbauförderungsgesetz 1986 oder sonst aus Landesmitteln ordnet § 55 Abs 4 von den Bestimmungen dieses
Moduls nur § 13 Abs 5 (Zinsen nach einer Kündigung) und § 47 Abs 8 (widmungswidrige Verwendung) an. Die Kündigungsgründe des § 13 Abs 1, 3 und 6
nennt er nicht: Das Modell antwortet dafür `altesRecht` und rechnet die alten Gesetze nicht.

## Rechtsprechung

Abgefragt (25. 12. 2026): `ris.py judikatur "Stmk WFG 1993 §13"` bei `Justiz`, `Vwgh` und `Lvwg` sowie die Suchworte
‚Wohnbauförderungsgesetz 1993 Kündigung Förderungsdarlehen Steiermark‘ bei `Justiz` und `Vwgh`: keine Treffer. Es gibt deshalb keinen
Rechtsprechungssatz in dieser Datei.

## Befunde

Die genannten Sätze folgen unmittelbar aus den Definitionen (ausgewiesen).

* **Die Mahnung steht in der Steiermark nur bei den Zahlungen** (`auflagen_ohne_mahnung`, `zahlung_ohne_mahnung`): § 13 Abs 1 Z 1 verlangt
  Mahnung und Frist im Wortlaut der Z 1, die Z 2 bis 6 verlangen sie nicht.
* **Die Vorwohnung eines Mieters führt erst nach schriftlicher Androhung und sechs Monaten zur Kündigung** (`vorwohnung_miete_ohne_androhung`),
  beim Eigentümer genügt das Versäumen der sechs Monate ab Bezug.
* **Für alte Förderungen sind die Zinsen neu, die Gründe alt** (`altfoerderung_kein_grund_aus_diesem_gesetz`, `zinsen_nach_kuendigung_ohne_abstand`).
* **Vor der Zuzählung darf, aber muss das Land nicht widerrufen** (`widerruf_ist_befugnis`).

## Lesarten

* **Zuschüsse und Absehen** (§ 13 Abs 7 gegen § 14 Abs 4): `zuschussEinzustellen` gibt bei gefährdeten Interessen `offen`.
* **Verspätete Aufgabe der Vorwohnung beim Eigentümer:** Ob der Grund des § 13 Abs 3 Z 3 durch eine Aufgabe nach Fristablauf wegfällt, sagt
  der Text nicht: `offen`.

## Nicht modelliert

* @nicht-modelliert 20000948/p47/abs8/satz2-4: Verzinsung ab der widmungswidrigen Verwendung und Absehen davon.
* **Annahme zum Anwendungsbereich:** § 13 gilt hier für Förderungsdarlehen zur Errichtung (und nach § 27 Abs 2 sinngemäß für die
  Sanierung), § 14 Abs 4 nur für Zuschüsse nach § 14. Nicht modelliert sind die eigenen Einstellungsgründe für
  Sanierungsförderungen (§ 28 Abs 2) und § 42 Abs 2, der nur §§ 11 Abs 2 und 12 sinngemäß anwendet (nicht § 13).
* § 13 Abs 1 Z 5: Das Modell bezieht „ohne Zustimmung des Landes“ auch auf die wertmindernden Änderungen (**Lesart**).
* @nicht-modelliert 20000948/p14/abs5: Verordnungsermächtigung.
* @nicht-modelliert 20000948/p47/abs1-4: Inhalt der Zusicherung, vorzuschreibende Bedingungen (Fernwärme, Bankkonto, Skonti, Überlassung der
  Wohnung); nicht Teil dieses Pakets.
* @nicht-modelliert 20000948/p47/abs6-7: Unübertragbarkeit des Anspruchs aus der Zusicherung und Überwachung; nicht Teil dieses Pakets.
* @nicht-modelliert 20000948/p55/abs1-3: Fortgeltung alter Vorschriften, Wohnbeihilfen und Eigenmittelersatzdarlehen; nicht Teil dieses Pakets.
* @nicht-modelliert 20000948/p55/abs5-19: Verstärkte Tilgung alter Darlehen (mit eigenen Sätzen) und Übergang für Ansuchen und Bescheide;
  nicht Teil dieses Pakets.
* @nicht-modelliert 20000948/p13/abs4: Teilbetrag je Wohnung nach dem „zur Anwendung gelangenden Aufteilschlüssel“, der nicht in dieser
  Bestimmung steht.
* @nicht-modelliert 20000948/p13/abs7: Sinngemäße Anwendung auf Förderungsbeiträge (§ 15); für Zuschüsse ist nur das Zusammentreffen mit § 14
  Abs 4 berücksichtigt.
* @nicht-modelliert 20000948/p14/abs2: sinngemäße Anwendung des § 12 auf rückzahlbare Zuschüsse, Sicherstellung.
* @nicht-modelliert 20000948/p14/abs3: Änderungsklausel in der Zusicherung.
* Die Ausnahme zu § 13 Abs 3 Z 3 (Zustimmung des Landes, berufliches Benötigen, Verwandte in gerader Linie, § 2 Z 12 lit d) geht als eine
  Wertung ein; die Begriffe „Wohnung“, „nahestehende Person“ und „begünstigt“ sind nicht geprüft.
* § 13 Abs 3 Z 1 Halbsatz 2 (ehemaliger Dienstnehmer: Belassen aus sozialer Härte) geht als eine Wertung ein.
* Der Basiszinssatz ist eine Eingabe in Basispunkten (er ändert sich); die Ausnahme vom Zinsaufschlag ist eine Wertung ohne eigenen Zinssatz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14 Abs 4, 47 Abs 5 und 8, 55 Abs 4 Stmk WFG 1993 | `auflagen_ohne_mahnung`, `zinsen_nach_kuendigung_ohne_abstand`, `widerruf_ist_befugnis`

namespace AustrianLawLean.StmkWFG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.TirWFG.Kuendigung (abgelaufen innerhalb ausWertung Folge)

/-- Nach welchem Recht die Förderung gewährt wurde (§ 55 Abs 4). -/
inductive Recht where
  /-- Nach dem Wohnbauförderungsgesetz 1993 (dieses Gesetz). -/
  | dieses
  /-- Nach den in § 55 Abs 4 genannten früheren Gesetzen oder sonst aus Landesmitteln. -/
  | frueher
  deriving DecidableEq, Repr

/-- Beginn der zitierten Fassung der §§ 13 und 14 (`LST40014114`, `LST40014115`). -/
def fassung13 : Datum := ⟨1999, 1, 1⟩

/-- Beginn der zitierten Fassung des § 47 (`LST40020312`). -/
def fassung47 : Datum := ⟨2016, 9, 1⟩

/-- Beginn der ältesten gelesenen Fassung des § 2 Z 12 lit d (`LST40014102`). -/
def fassungZ12 : Datum := ⟨2011, 3, 1⟩

/-- Die Gründe des § 13 Abs 1 und 3, je mit den Tatsachen des Wortlauts. -/
inductive Grund where
  /-- Abs 1 Z 1: nach schriftlicher Mahnung und angemessener Frist ohne triftige Gründe nicht gezahlt. -/
  | zahlung (schriftlichGemahnt angemesseneFrist nichtGezahlt : Bool) (triftigeGruende : Wertung)
  /-- Abs 1 Z 2: Verpflichtungen nach § 12 oder Bedingungen der Zusicherung nicht erfüllt. -/
  | auflagen
  /-- Abs 1 Z 3: Darlehen nicht bestimmungsgemäß verwendet. -/
  | widmungDarlehen
  /-- Abs 1 Z 4: gesetzlich obliegende Erhaltung des Gebäudes unterlassen. -/
  | erhaltung
  /-- Abs 1 Z 5: ohne Zustimmung des Landes umgewandelt, widmungswidrig verwendet, vereinigt, getrennt oder erheblich wertmindernd verändert. -/
  | umbau (zustimmungDesLandes : Bool)
  /-- Abs 1 Z 6: Gebäude nicht ausreichend gegen Brandschaden versichert. -/
  | brandschutzversicherung
  /-- Abs 3 Z 1: die zur Eigennutzung bestimmte Wohnung wird nicht regelmäßig vom Eigentümer, Nahestehenden oder Dienstnehmern verwendet. -/
  | leerstand (krankheit kurOderUnterricht : Bool) (zwingendBeruflichOderFamiliaer voruebergehend sozialeHaerteDienstnehmer : Wertung)
  /-- Abs 3 Z 3: Recht an der bisherigen Wohnung nicht binnen sechs Monaten nach Bezug aufgegeben (§ 2 Z 12 lit d). -/
  | vorwohnung (mietwohnung : Bool) (bezugAm : Datum) (ausnahme : Wertung) (androhung aufgegeben vermieterKuendigt : Option Datum)
  /-- Abs 3 Z 4: Anträge zur Einverleibung des Eigentums nicht binnen sechs Monaten gestellt und die Urkunden nicht errichtet
      (`erledigtAm`: Tag, an dem beides erledigt war). -/
  | eigentumsantrag (voraussetzungenAm : Datum) (erledigtAm : Option Datum)
  /-- Abs 3 Z 5: nicht binnen sechs Monaten nach Benützungsbewilligung oder Räumung bezogen; `erstreckt`: Ende der erstreckten Frist. -/
  | nichtBezogen (bewilligungOderRaeumungAm : Datum) (bezogenAm erstreckt : Option Datum)
  /-- Abs 3 Z 6: höherer als der zulässige Mietzins oder Umgehung. -/
  | mietzins

/-- Die Tatbestände ohne Fassungs- und Altfallprüfung und ohne Abs 2. -/
def tatbestand (k : Fristkalender) (heute : Datum) : Grund → Folge
  | .zahlung gemahnt frist offenBetrag triftig =>
      ausWertung (Wertung.und (Wertung.ofBool (gemahnt && frist && offenBetrag)) (Wertung.nicht triftig))
  | .auflagen => .kuendigen
  | .widmungDarlehen => .kuendigen
  | .erhaltung => .kuendigen
  | .umbau zustimmung => ausWertung (Wertung.ofBool (!zustimmung))
  | .brandschutzversicherung => .kuendigen
  | .leerstand krank kur beruf voruebergehend haerte =>
      ausWertung (Wertung.und
        (Wertung.nicht (Wertung.und voruebergehend (Wertung.oder (Wertung.ofBool (krank || kur)) beruf)))
        (Wertung.nicht haerte))
  | .vorwohnung miete bezug ausnahme androhung aufgegeben gekuendigt =>
      let entgegen := Wertung.und (Wertung.nicht ausnahme) (abgelaufen k bezug heute)
      if miete then
        match androhung with
        | none => .keinGrund
        | some a => ausWertung (Wertung.und entgegen
            (Wertung.und (Wertung.nicht (Wertung.oder (innerhalb k a aufgegeben) (innerhalb k a gekuendigt))) (abgelaufen k a heute)))
      else match aufgegeben.filter (fun d => !Datum.lt heute d) with
        | none => ausWertung entgegen
        | some d => ausWertung (Wertung.und entgegen (Wertung.und (Wertung.nicht (innerhalb k bezug (some d))) .offen))
  | .eigentumsantrag vAm antrag =>
      ausWertung (Wertung.und (Wertung.nicht (innerhalb k vAm antrag)) (abgelaufen k vAm heute))
  | .nichtBezogen ab bezogen erstreckt =>
      let gesetzlich := Wertung.und (Wertung.nicht (innerhalb k ab bezogen)) (abgelaufen k ab heute)
      match erstreckt with
      | none => ausWertung gesetzlich
      | some bis =>
          ausWertung (Wertung.und gesetzlich (Wertung.ofBool (Datum.lt bis heute && (bezogen.map (fun b => Datum.lt bis b)).getD true)))
  | .mietzins => .kuendigen

/-- Ergebnis einer Prüfung zum Bezugstag. `altesRecht`: § 55 Abs 4 ordnet § 13 Abs 1 bis 3 nicht an. -/
inductive Ergebnis where
  | folge (f : Folge)
  | altesRecht
  deriving DecidableEq, Repr

/-- Ist der Grund an die nicht gelesene Zeit vor `fassungZ12` geknüpft? Nur die Vorwohnung verweist auf § 2 Z 12 lit d. -/
def vorZ12 : Grund → Bool
  | .vorwohnung _ bezug .. => Datum.lt bezug fassungZ12
  | _ => false

/-- § 13 Abs 1 und 3 (Förderungsdarlehen zur Errichtung, nach § 27 Abs 2 auch Sanierung) samt dem Absehen nach Abs 2 (nur für Z 1; `interessenGefaehrdet`: schutzwürdige Interessen von Wohnungsinhabern würden
    gefährdet). `none` vor dem 1. Jänner 1999 und bei einer Vorwohnung mit Bezug vor dem 1. März 2011.
    @key p13/abs1
    @key p13/abs2
    @key p13/abs3
    @key p55/abs4 -/
def kuendigung (k : Fristkalender) (recht : Recht) (stichtag : Datum) (g : Grund) (interessenGefaehrdet : Wertung) : Option Ergebnis :=
  if Datum.lt stichtag fassung13 then none
  else match recht with
  | .frueher => some .altesRecht
  | .dieses =>
      if vorZ12 g then none else
      match tatbestand k stichtag g with
      | .kuendigen =>
          match g with
          | .zahlung .. => some (.folge (match interessenGefaehrdet with
              | .nein => .kuendigen
              | .ja => .absehenMoeglich
              | .offen => .offen))
          | _ => some (.folge .kuendigen)
      | f => some (.folge f)

/-- § 13 Abs 1 und 3: Die Kündigungsfrist des Vertrags beträgt mindestens sechs Monate. -/
def kuendigungsfristZulaessig (monate : Nat) : Bool := decide (6 ≤ monate)

/-- Ergebnis zur Verzinsung nach einer Kündigung. -/
inductive Zinsfolge where
  /-- Der Satz des § 13 Abs 5 in Basispunkten je Jahr. -/
  | satz (bp : Int)
  /-- Das Land nimmt ganz oder teilweise Abstand; welcher Satz dann gilt, sagt das Gesetz nicht. -/
  | abstandGenommen
  /-- Ob Abstand genommen wird, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13 Abs 5: Verzinsung in Basispunkten je Jahr ab dem Eintritt des Kündigungsgrundes: Basiszinssatz plus 500, außer das Land nimmt im
    begründeten Ausnahmefall Abstand (dann nennt das Gesetz keinen Satz). § 55 Abs 4 ordnet dies auch für die früheren Förderungen an.
    `none` vor dem 1. Jänner 1999.
    @key p13/abs5 -/
def zinsenNachKuendigungBp (stichtag : Datum) (basisBp : Int) (abstand : Wertung) : Option Zinsfolge :=
  if Datum.lt stichtag fassung13 then none
  else some (match abstand with
    | .nein => .satz (basisBp + 500)
    | .ja => .abstandGenommen
    | .offen => .offen)

/-- § 13 Abs 6: Fälligstellung ohne Kündigung bei Konkurs oder Ausgleichsverfahren ist eine Befugnis, sofern schutzwürdige Interessen nicht
    gefährdet werden. `none`: nicht geregelt für frühere Förderungen oder vor 1999.
    @key p13/abs6 -/
def faelligstellungBeiKonkurs (recht : Recht) (stichtag : Datum) (eroeffnet : Bool) (interessenGefaehrdet : Wertung) : Option Wertung :=
  if Datum.lt stichtag fassung13 then none
  else match recht with
  | .frueher => none
  | .dieses => some (Wertung.und (Wertung.ofBool eroeffnet) (Wertung.nicht interessenGefaehrdet))

/-- § 14 Abs 1: Dauer der Annuitäten- oder Zinsenzuschüsse, in Jahren.
    @key p14/abs1 -/
def zuschussDauerZulaessig (jahre : Nat) : Bool := decide (5 ≤ jahre) && decide (jahre ≤ 25)

/-- § 14 Abs 4 (nur Zuschüsse nach § 14): Liegt ein Kündigungsgrund nach § 13 Abs 1 oder 3 vor, sind die Zuschüsse einzustellen und zurückzuzahlen. § 13 Abs 7 lässt
    Abs 1 bis 6 für Zuschüsse sinngemäß gelten, also auch das Absehen nach Abs 2 (nur Z 1): Bei gefährdeten Interessen stehen die Lesarten
    „einzustellen“ (§ 14 Abs 4) und „Absehen möglich“ nebeneinander, das Modell gibt `offen`. `none` wie bei `kuendigung`.
    @key p14/abs4 -/
def zuschussEinzustellen (k : Fristkalender) (recht : Recht) (stichtag : Datum) (g : Grund) (interessenGefaehrdet : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag fassung13 then none
  else match recht with
  | .frueher => none
  | .dieses => if vorZ12 g then none else some (match tatbestand k stichtag g with
      | .kuendigen =>
          match g with
          | .zahlung .. => (match interessenGefaehrdet with | .nein => .ja | _ => .offen)
          | _ => .ja
      | .offen => .offen
      | _ => .nein)

/-- § 47 Abs 5: Widerruf der Zusicherung vor der Zuzählung: eine Befugnis („kann“), keine Pflicht. `some true`: das Land darf nach Abs 5
    widerrufen. Sonst `none`: Abs 5 sagt zum Widerruf nach der Zuzählung oder bei erfüllten Voraussetzungen nichts.
    @key p47/abs5 -/
def widerrufMoeglich (stichtag : Datum) (vorZuzaehlung alleVoraussetzungenErfuellt : Bool) : Option Bool :=
  if Datum.lt stichtag fassung47 || !vorZuzaehlung || alleVoraussetzungenErfuellt then none else some true

/-- § 47 Abs 8: Bei widmungswidriger Verwendung sind Förderungen zurückzuzahlen (auch die früheren, § 55 Abs 4). Ohne widmungswidrige
    Verwendung `none`: Andere Bestimmungen ordnen eine Rückzahlung an (etwa § 14 Abs 4).
    @key p47/abs8/satz1 -/
def rueckzahlungPflicht (stichtag : Datum) (widmungswidrig : Bool) : Option Bool :=
  if Datum.lt stichtag fassung47 || !widmungswidrig then none else some true

/-! ## Sätze -/

/-- Z 2 bis 6 brauchen keine Mahnung: Die Auflagen allein führen zur Kündigungspflicht. -/
theorem auflagen_ohne_mahnung (k : Fristkalender) (s : Datum) (i : Wertung) (h : Datum.lt s fassung13 = false) :
    kuendigung k .dieses s .auflagen i = some (.folge .kuendigen) := by
  simp [kuendigung, h, tatbestand, vorZ12]

example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .auflagen .nein = some (.folge .kuendigen) := by decide

/-- Z 1 braucht die schriftliche Mahnung: ohne sie kein Grund, auch bei offenen Beträgen. -/
theorem zahlung_ohne_mahnung (k : Fristkalender) (s : Datum) (t i : Wertung) (fr o : Bool) (h : Datum.lt s fassung13 = false) :
    kuendigung k .dieses s (.zahlung false fr o t) i = some (.folge .keinGrund) := by
  cases t <;> simp [kuendigung, h, vorZ12, tatbestand, ausWertung, Wertung.und, Wertung.nicht, Wertung.ofBool]

/-- Die Zahlungsverweigerung führt bei nicht gefährdeten Interessen zur Kündigung, bei gefährdeten darf abgesehen werden. -/
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.zahlung true true true .nein) .nein = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.zahlung true true true .nein) .ja = some (.folge .absehenMoeglich) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.zahlung true true true .ja) .nein = some (.folge .keinGrund) := by decide
/-- Vor der Fassung keine Antwort, am ersten Tag schon. -/
example : kuendigung kalender2026 .dieses ⟨1998, 12, 31⟩ .auflagen .nein = none := by decide
example : kuendigung kalender2026 .dieses ⟨1999, 1, 1⟩ .auflagen .nein = some (.folge .kuendigen) := by decide

/-- § 55 Abs 4 nennt die Gründe des § 13 nicht: für frühere Förderungen antwortet das Modell mit dem alten Recht. -/
theorem altfoerderung_kein_grund_aus_diesem_gesetz (k : Fristkalender) (s : Datum) (g : Grund) (i : Wertung)
    (h : Datum.lt s fassung13 = false) : kuendigung k .frueher s g i = some .altesRecht := by
  simp [kuendigung, h]

example : kuendigung kalender2026 .frueher ⟨2026, 3, 2⟩ .auflagen .nein = some .altesRecht := by decide

/-- Ohne Abstandnahme ist es der Basiszinssatz plus 500 Basispunkte. Die Funktion nimmt das Recht der Förderung nicht: § 55 Abs 4 ordnet § 13
    Abs 5 auch für die früheren Förderungen an. -/
theorem zinsen_nach_kuendigung_ohne_abstand (s : Datum) (b : Int) (h : Datum.lt s fassung13 = false) :
    zinsenNachKuendigungBp s b .nein = some (.satz (b + 500)) := by
  simp [zinsenNachKuendigungBp, h]

/-- Basiszinssatz 1,53 % ergibt 6,53 %; ein negativer Basiszinssatz senkt den Satz entsprechend. -/
example : zinsenNachKuendigungBp ⟨2026, 3, 2⟩ 153 .nein = some (.satz 653) := by decide
example : zinsenNachKuendigungBp ⟨2026, 3, 2⟩ (-62) .nein = some (.satz 438) := by decide
example : zinsenNachKuendigungBp ⟨2026, 3, 2⟩ 153 .ja = some .abstandGenommen := by decide
example : zinsenNachKuendigungBp ⟨2026, 3, 2⟩ 153 .offen = some .offen := by decide
example : zinsenNachKuendigungBp ⟨1998, 1, 1⟩ 153 .nein = none := by decide

/-- Eine Mietwohnung: ohne schriftliche Androhung kein Grund, auch wenn die sechs Monate ab Bezug lange vorbei sind. -/
theorem vorwohnung_miete_ohne_androhung (k : Fristkalender) (s bezug : Datum) (a : Wertung) (aufg gek : Option Datum) (i : Wertung)
    (h : Datum.lt s fassung13 = false) (hb : Datum.lt bezug fassungZ12 = false) :
    kuendigung k .dieses s (.vorwohnung true bezug a none aufg gek) i = some (.folge .keinGrund) := by
  simp [kuendigung, h, vorZ12, hb, tatbestand]

/-- Eigentümer: sechs Monate nach Bezug am 1. März 2025 sind am 2. März 2026 vorbei; am 1. September 2025 (letzter Tag) noch nicht. -/
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.vorwohnung false ⟨2025, 3, 1⟩ .nein none none none) .nein
    = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2025, 9, 1⟩ (.vorwohnung false ⟨2025, 3, 1⟩ .nein none none none) .nein
    = some (.folge .keinGrund) := by decide
/-- Aufgabe in der Frist: kein Grund. Aufgabe erst nach der Frist: ob der Grund damit wegfällt, sagt der Text nicht (`offen`). -/
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.vorwohnung false ⟨2025, 3, 1⟩ .nein none (some ⟨2025, 9, 1⟩) none) .nein
    = some (.folge .keinGrund) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.vorwohnung false ⟨2025, 3, 1⟩ .nein none (some ⟨2026, 3, 1⟩) none) .nein
    = some (.folge .offen) := by decide

/-- Leerstand: Krankheit und vorübergehende Abwesenheit entschuldigen, ohne „vorübergehend“ nicht. -/
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.leerstand true false .nein .ja .nein) .nein = some (.folge .keinGrund) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.leerstand true false .nein .nein .nein) .nein = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.leerstand false false .nein .ja .nein) .nein = some (.folge .kuendigen) := by decide
/-- Sechsmonatsfrist für den Eigentumsantrag: ein Antrag am letzten Tag (1. September 2025) zählt, einer am 3. September nicht. -/
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.eigentumsantrag ⟨2025, 3, 1⟩ (some ⟨2025, 9, 1⟩)) .nein
    = some (.folge .keinGrund) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.eigentumsantrag ⟨2025, 3, 1⟩ (some ⟨2025, 9, 3⟩)) .nein
    = some (.folge .kuendigen) := by decide
/-- Erstreckung der Bezugsfrist bis 31. März 2026: an diesem Tag noch kein Grund. -/
example : kuendigung kalender2026 .dieses ⟨2026, 3, 31⟩ (.nichtBezogen ⟨2025, 3, 1⟩ none (some ⟨2026, 3, 31⟩)) .nein
    = some (.folge .keinGrund) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 4, 1⟩ (.nichtBezogen ⟨2025, 3, 1⟩ none (some ⟨2026, 3, 31⟩)) .nein
    = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.umbau true) .nein = some (.folge .keinGrund) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.umbau false) .nein = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .erhaltung .nein = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .widmungDarlehen .nein = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .brandschutzversicherung .nein = some (.folge .kuendigen) := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ .mietzins .nein = some (.folge .kuendigen) := by decide

example : kuendigungsfristZulaessig 6 = true ∧ kuendigungsfristZulaessig 5 = false := by decide
example : zuschussDauerZulaessig 5 = true ∧ zuschussDauerZulaessig 25 = true ∧ zuschussDauerZulaessig 4 = false
    ∧ zuschussDauerZulaessig 26 = false := by decide

/-- Bei gefährdeten Interessen darf von der Kündigung abgesehen werden; ob die Zuschüsse trotzdem einzustellen sind, bleibt offen. -/
theorem zuschuss_bei_gefaehrdeten_interessen_offen :
    kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.zahlung true true true .nein) .ja = some (.folge .absehenMoeglich)
    ∧ zuschussEinzustellen kalender2026 .dieses ⟨2026, 3, 2⟩ (.zahlung true true true .nein) .ja = some .offen
    ∧ zuschussEinzustellen kalender2026 .dieses ⟨2026, 3, 2⟩ (.zahlung true true true .nein) .nein = some .ja := by decide

example : zuschussEinzustellen kalender2026 .dieses ⟨2026, 3, 2⟩ .auflagen .ja = some .ja := by decide
example : zuschussEinzustellen kalender2026 .dieses ⟨2026, 3, 2⟩ (.umbau true) .nein = some .nein := by decide
example : zuschussEinzustellen kalender2026 .frueher ⟨2026, 3, 2⟩ .mietzins .nein = none := by decide
example : faelligstellungBeiKonkurs .dieses ⟨2026, 3, 2⟩ true .nein = some .ja := by decide
example : faelligstellungBeiKonkurs .dieses ⟨2026, 3, 2⟩ true .ja = some .nein := by decide
example : faelligstellungBeiKonkurs .dieses ⟨2026, 3, 2⟩ false .nein = some .nein := by decide
example : faelligstellungBeiKonkurs .frueher ⟨2026, 3, 2⟩ true .nein = none := by decide

/-- „Kann“: Die Funktion sagt nur, ob widerrufen werden darf. -/
theorem widerruf_ist_befugnis (s : Datum) (h : Datum.lt s fassung47 = false) :
    widerrufMoeglich s true false = some true ∧ widerrufMoeglich s false false = none
    ∧ widerrufMoeglich s true true = none := by
  simp [widerrufMoeglich, h]

example : widerrufMoeglich ⟨2016, 8, 31⟩ true false = none := by decide
example : kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.vorwohnung false ⟨2011, 2, 28⟩ .nein none none none) .nein = none
    ∧ zuschussEinzustellen kalender2026 .dieses ⟨2026, 3, 2⟩ (.vorwohnung false ⟨2011, 2, 28⟩ .nein none none none) .nein = none
    ∧ kuendigung kalender2026 .dieses ⟨2026, 3, 2⟩ (.vorwohnung false ⟨2011, 3, 1⟩ .nein none none none) .nein
      = some (.folge .kuendigen) := by decide

example : rueckzahlungPflicht ⟨2026, 3, 2⟩ true = some true ∧ rueckzahlungPflicht ⟨2026, 3, 2⟩ false = none
    ∧ rueckzahlungPflicht ⟨2016, 8, 31⟩ true = none := by decide

/-! Grenztage der Fassungen. -/

example : rueckzahlungPflicht fassung47 true = some true := by decide

example (k : Fristkalender) : zuschussEinzustellen k .dieses fassung13 .auflagen .offen = some .ja := by rfl

end AustrianLawLean.StmkWFG.Kuendigung
