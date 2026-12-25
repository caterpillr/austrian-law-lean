import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Kündigung, Fälligstellung, Einstellung der Zuschüsse (§§ 23, 24, 45 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 24. Dezember 2026:
§ 18 (`LTI40033766`), § 23 (`LTI40045115`, in Kraft seit 1. Jänner 2021), § 24 (`LTI40033771`, seit 1. Juli 2012), § 45 (`LTI40040209`).
Frühere Fassung des § 23 (`LTI40043300`, gelesen mit Stichtag 31. Dezember 2020). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 23 Abs 1:** „Der Förderungskredit ist unter Einhaltung einer Kündigungsfrist von mindestens sechs Monaten zu kündigen, wenn der
  Förderungswerber a) nach schriftlicher Mahnung trotz Gewährung einer angemessenen Frist seinen Zahlungsverpflichtungen hinsichtlich des
  Förderungskredits oder sonstiger zur Finanzierung des Vorhabens aufgenommener Kredite nicht vollständig nachkommt“.
* **§ 23 Abs 2 lit a:** „die zur Benützung durch den Eigentümer bestimmte Wohnung weder von diesem noch von ihm nahestehenden Personen zur
  Befriedigung ihres regelmäßigen Wohnbedürfnisses verwendet wird, außer der Wohnungsinhaber ist wegen Krankheit, zu Kur- oder
  Unterrichtszwecken, aus zwingenden beruflichen oder sonstigen wichtigen Gründen vorübergehend abwesend“.
* **§ 23 Abs 2 lit h:** „der Förderungswerber Wohnungen an nicht begünstigte Personen überlässt; die Kündigung ist nur auszusprechen, wenn sie
  dem Förderungswerber schriftlich angedroht wurde und wenn innerhalb von sechs Monaten ab der Androhung der Förderungswerber das
  Mietverhältnis nicht gekündigt hat.“
* **§ 23 Abs 5:** „Der Förderungskredit kann ohne vorangegangene Kündigung sofort fällig gestellt und zurückgefordert werden, wenn“ eine der
  Lagen der lit a bis c vorliegt. **Abs 6:** „Von einer Kündigung nach Abs. 1 lit. a und von einer Fälligstellung nach Abs. 5 lit. b kann
  abgesehen werden, wenn dadurch schutzwürdige Interessen von Wohnungsinhabern oder künftigen Wohnungseigentümern gefährdet würden.“
* **§ 24 Abs 1:** „Annuitäten-, Zinsen- und sonstige Zuschüsse sind einzustellen und vom Zeitpunkt des Eintrittes des Einstellungsgrundes
  an unter sinngemäßer Anwendung des § 23 Abs. 4 zurückzufordern“.
* **§ 45 Abs 9 (Auszug):** die Bestimmungen „§ 23 Abs. 4, 5 und 6“ sind auch auf Vorhaben anzuwenden, für die nach den Wohnbauförderungsgesetzen
  1954, 1968, 1984, dem Wohnhaussanierungsgesetz oder dem Gesetz über den Tiroler Landeswohnbaufonds gefördert wurde.

## Geltungsbeginn

Die Funktionen zur Kündigung (§ 23 Abs 1, 2, 5) nehmen den Tag der Beurteilung (`heute`) und antworten vor dem 1. Jänner 2021 mit `none`:
§ 23 Abs 2 lit h lautete damals nur „der Förderungswerber Wohnungen an nicht begünstigte Personen überläßt“, ohne Androhung und
Sechsmonatsfrist. § 24 gilt in dieser Fassung seit 1. Juli 2012. Für Förderungen nach den früheren Gesetzen (`Recht.frueher`) sagt das Modell zu
§ 23 Abs 1 und 2 und zu § 24 nichts (§ 45 Abs 9 nennt sie nicht), zu § 23 Abs 4 bis 6 gelten die neuen Regeln. `faelligstellungAbsehen`
nimmt keinen Tag und gibt nur die geltende Fassung wieder.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `ris.py judikatur` mit ‚Wohnbauförderungsgesetz Tirol Kündigung Förderungskredit‘ und ‚Wohnbauförderung Tirol 1991
Förderungsdarlehen Kündigung‘ (Justiz, Rechtssätze: kein Treffer) sowie ‚Tiroler Wohnbauförderungsgesetz Kündigung‘ (Justiz, Entscheidungstexte:
zwei Treffer, OGH 27. 6. 2017, 5 Ob 183/16x, und 20. 7. 2017, 5 Ob 217/16x). Beide im Volltext gelesen: 5 Ob 183/16x hält fest, dass § 23 nicht die
Kündigung von Mietverträgen regelt, sondern die von Förderungskrediten; 5 Ob 217/16x betrifft eine Kündigungsklausel eines Mietvertrags
(§ 30 Abs 2 Z 13 MRG), die an die Förderungswürdigkeit nach dem TWFG und den Richtlinien anknüpft, und sagt zur Kündigung des Kredits nichts.
Keine Entscheidung zur Kreditkündigung nach § 23 oder zur Einstellung nach § 24 gefunden.

## Lesarten

* **Die Gründe des Abs 1 und 2 sind eine Pflicht** („ist … zu kündigen“), Abs 5 eine Befugnis („kann“), Abs 6 eine Befugnis, davon abzusehen.
* **„innerhalb von sechs Monaten ab der Androhung“** (Abs 2 lit c und h): Die Frist endet nach Monaten (§ 902 Abs 2 ABGB, analog), ein Ende auf
  Samstag, Sonntag oder Feiertag verschiebt sich nach der Zivilrechtsregel (`Regel.zivilrecht`) oder nicht; der Text sagt dazu nichts, daher ist
  das Ergebnis zwischen dem rechnerischen und dem verschobenen Tag `offen`.
* **Die Aufzählung in Abs 2 lit a** („sonstigen wichtigen Gründen“) ist offen: Ob ein Grund wichtig ist, gibt der Aufrufer als Wertung an.
* **Abs 2 lit c mit § 18 Abs 3:** Die bisherige Wohnung ist „binnen sechs Monaten nach dem Bezug der geförderten Wohnung aufzugeben“; vorher
  besteht kein Grund. Die Ausnahmen („insbesondere“ beruflicher Bedarf, volljährige Verwandte) sind eine Wertung.
* **Abs 2 lit c:** Die Androhung und die Sechsmonatsfrist stehen nur beim Satzteil „bei Mietwohnungen“; bei Eigentum gilt die Kündigung
  ohne sie.
* **Abs 6:** Ist die Gefährdung nicht entschieden, ist offen, ob das Land absehen darf.
* **Abs 5 und 6:** „kann“ gibt dem Land bei jeder Lage des Abs 5 eine Befugnis; Abs 6 nimmt dem Land bei lit a und c das Ermessen nicht,
  also darf es dort absehen (`faelligstellungAbsehen` ja). Bei lit b gibt das Modell die Voraussetzung des Abs 6 wieder (sonst wäre die
  Nennung von lit b ohne Wirkung). Gegenlesart: Auch bei lit b darf das Land ohne Gefährdung schon wegen „kann“ zuwarten.
* **Abs 2 lit c bei Eigentum, verspätetes Aufgeben:** Gibt der Eigentümer die Vorwohnung erst nach den sechs Monaten auf, sieht das Modell ab
  dem Tag der Aufgabe keinen Grund mehr, weil lit c darauf abstellt, dass das Recht „nicht aufgibt“. Gegenlesart: Die Frist des § 18 Abs 3 ist
  versäumt und die Verspätung schadet, wie beim Antrag auf Eigentumseinverleibung (lit d), wo das Modell sie zählt.

## Befunde

* **Ein Mieter kann die Kündigung bei der Vorwohnung abwenden, ein Eigentümer nicht** (`vorwohnung_eigentum`, `vorwohnung_miete_gekuendigt`):
  Nur bei Mietwohnungen verlangt § 23 Abs 2 lit c eine schriftliche Androhung und sechs Monate; für beide gilt zuerst die Frist des § 18 Abs 3
  samt Ausnahmen.
* **Die Überlassung an nicht Begünstigte führt erst nach Androhung und sechs Monaten zur Kündigung** (`nichtBeguenstigt_ohne_androhung`), seit
  2021; vorher gibt das Modell keine Antwort (`nichtBeguenstigt_alt`).
* **Die Insolvenz führt nicht zur Kündigung, sondern zur Befugnis der Fälligstellung** (`insolvenz_keine_pflicht`). Ein Absehen bei Gefährdung
  schutzwürdiger Interessen nennt Abs 6 für sie; bei den anderen Lagen des Abs 5 folgt es schon aus „kann“ (`absehen_von_faelligstellung`).

## Nicht modelliert

* § 23 Abs 3 (Teilbetrag je Wohnung oder Geschäftsraum) und Abs 4 (Verzinsung ab dem Kündigungsgrund mit dem höchstzulässigen Zinssatz nach § 6 Abs 5
  lit c Z 3): Berechnungsschlüssel und Zinssatz stehen in anderen Bestimmungen.
* § 24 Abs 2 (Einstellung spätestens mit der Tilgung des bezuschussten Kredits): Der Satz nennt nur den spätesten Zeitpunkt, es gibt nichts zu
  rechnen. Die Höhe der Rückforderung ist nicht modelliert.
* Ob ein vor 2021 eingetretener Grund nach der damaligen Fassung zu beurteilen ist (Übergang nicht geregelt gefunden).
* Wer „nahestehende Person“ ist (§ 2) und ob eine Person begünstigt ist (§ 18): Tatsachen des Aufrufers. Die Wohnung in Abs 2 lit a ist als
  nicht benützt vorausgesetzt.
* Die Fassung des § 23 vor 2021 und die Regeln der früheren Förderungsgesetze (§ 45 Abs 1 bis 4).
* @nicht-modelliert 20000205/p23/abs3: Teilbetrag des Kredits je Wohnung oder Geschäftsraum nach dem Schlüssel des § 2 Abs 14, der nicht modelliert ist.
* @nicht-modelliert 20000205/p23/abs4: Befugnis zur Verzinsung zum Höchstzinssatz des § 6 Abs 5, der nicht modelliert ist.
* @nicht-modelliert 20000205/p24/abs2: nennt nur den spätesten Zeitpunkt der Einstellung (mit der Tilgung), es gibt nichts zu rechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24, 45 Abs 9 TWFG 1991 | `kuendigungsPflicht`, `faelligstellungMoeglich`, `vorwohnung_eigentum`

namespace AustrianLawLean.TirWFG.Kuendigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende kalender2026)

/-- Nach welchem Recht die Förderung zugesichert wurde (§ 45 Abs 9). -/
inductive Recht where
  /-- Nach dem TWFG 1991. -/
  | twfg1991
  /-- Nach den früheren Wohnbauförderungsgesetzen (1954, 1968, 1984, Wohnhaussanierungsgesetz, Landeswohnbaufonds). -/
  | frueher
  deriving DecidableEq, Repr

/-- Beginn der geltenden Fassung des § 23 (`LTI40045115`). -/
def fassung23 : Datum := ⟨2021, 1, 1⟩

/-- Beginn der geltenden Fassung des § 24 (`LTI40033771`). -/
def fassung24 : Datum := ⟨2012, 7, 1⟩

/-- Die Gründe des § 23 Abs 1 und 2 mit den Tatsachen, die der Wortlaut zu jedem verlangt. -/
inductive Grund where
  /-- Abs 1 lit a: nach schriftlicher Mahnung und angemessener Frist nicht vollständig gezahlt. -/
  | zahlung (schriftlichGemahnt angemesseneFrist vollstaendigBezahlt : Bool)
  /-- Abs 1 lit b: Bedingungen oder Auflagen der Zusicherung nicht erfüllt. -/
  | auflagen
  /-- Abs 1 lit c: Kredit nicht bestimmungsgemäß verwendet. -/
  | widmungKredit
  /-- Abs 1 lit d: gesetzliche Verpflichtung zur Erhaltung des Gebäudes nicht erfüllt. -/
  | erhaltung
  /-- Abs 1 lit e: ohne Zustimmung des Landes umgewandelt, widmungswidrig verwendet, vereinigt, getrennt oder erheblich wertmindernd verändert. -/
  | umbau (zustimmungDesLandes : Bool)
  /-- Abs 1 lit f: Gebäude nicht ausreichend gegen Brandschaden versichert. -/
  | brandschutzversicherung
  /-- Abs 1 lit g: Recht am geförderten Objekt verloren. -/
  | rechtVerloren
  /-- Abs 2 lit a: die zur Eigennutzung bestimmte Wohnung wird nicht von Eigentümer oder Nahestehenden bewohnt. `krankheitOderKur`,
      `unterricht` und `zwingenderBeruf` sind die genannten Gründe vorübergehender Abwesenheit, `sonstWichtig` die offene Klausel. -/
  | leerstand (voruebergehend : Wertung) (krankheitOderKur unterricht : Bool) (zwingenderBeruf sonstWichtig : Wertung)
  /-- Abs 2 lit b: Geschäftsräume werden nicht regelmäßig geschäftlich verwendet. -/
  | geschaeftsraeumeUngenutzt
  /-- Abs 2 lit c: Recht an der bisherigen Wohnung nicht aufgegeben (entgegen § 18 Abs 3). `bezugAm`: Bezug der geförderten Wohnung;
      `ausnahme`: eine Ausnahme des § 18 Abs 3 Satz 2 liegt vor; `androhung`: Tag der schriftlichen Androhung; `aufgegeben`: Tag, an dem das Recht
      aufgegeben wurde; `vermieterKuendigt`: Tag, an dem der Förderungswerber das Mietverhältnis kündigte. -/
  | vorwohnung (mietwohnung : Bool) (bezugAm : Datum) (ausnahme : Wertung) (androhung aufgegeben vermieterKuendigt : Option Datum)
  /-- Abs 2 lit d: Anträge nicht binnen sechs Monaten gestellt und Urkunden nicht errichtet. `erledigtAm`: Tag, an dem beides geschehen war. -/
  | eigentumsantrag (voraussetzungenAm : Datum) (erledigtAm : Option Datum)
  /-- Abs 2 lit e: der künftige Eigentümer unterfertigt die Urkunden ohne wichtigen Grund nicht. -/
  | urkundeNichtUnterfertigt (wichtigerGrund : Wertung)
  /-- Abs 2 lit f: Räume nicht binnen sechs Monaten nach Benützungsbewilligung oder Räumung in Benützung genommen. `erstreckt`: die Frist
      wurde aus wichtigen Gründen erstreckt bis zu diesem Tag. -/
  | nichtBezogen (bewilligungOderRaeumungAm : Datum) (bezogenAm erstreckt : Option Datum)
  /-- Abs 2 lit g: zu hoher Mietzins oder Umgehung der Mietzinsbestimmungen. -/
  | mietzins
  /-- Abs 2 lit h: Wohnung an nicht begünstigte Person überlassen. -/
  | nichtBeguenstigt (androhung mietverhaeltnisGekuendigt : Option Datum)

/-- Ergebnis für § 23 Abs 1 und 2 zu einem Tag. -/
inductive Folge where
  /-- Das Land hat den Kredit (mit mindestens sechs Monaten Frist) zu kündigen. -/
  | kuendigen
  /-- Von der Kündigung darf abgesehen werden (§ 23 Abs 6). -/
  | absehenMoeglich
  /-- Der Tatbestand ist (noch) nicht erfüllt. -/
  | keinGrund
  /-- Offen: eine Wertung oder die Fristverschiebung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ende der sechsmonatigen Frist ab `t`, zwischen rechnerischem und nach der Zivilrechtsregel verschobenem Tag (siehe Kopf). -/
def sechsMonate (k : Fristkalender) (t : Datum) : Ende :=
  let tag := Datum.toTag (Datum.plusMonate t 6)
  Ende.aus tag (Regel.zivilrecht.ende k tag).spaet

/-- Ab diesem Tag zählt `Datum.toTag`; frühere Ereignistage vergleicht das Modell nur grob. -/
def ab2000 : Datum := ⟨2000, 1, 1⟩

/-- Ist zum Tag `heute` die Sechsmonatsfrist ab `beginn` abgelaufen? `ja` erst nach dem spätesten möglichen letzten Tag. Bei einem Beginn vor
    2000 ist sie jedenfalls abgelaufen, wenn `heute` nach 2000 liegt. -/
def abgelaufen (k : Fristkalender) (beginn heute : Datum) : Wertung :=
  if Datum.lt beginn ab2000 then (if Datum.lt ⟨2000, 12, 31⟩ heute then .ja else .offen)
  else Wertung.nicht ((sechsMonate k beginn).rechtzeitig (Datum.toTag heute))

/-- Wurde die Handlung an `handlung` (falls sie stattfand) noch innerhalb der Frist ab `beginn` gesetzt? Keine Handlung ergibt `nein`. Liegt ein
    Tag vor 2000, steht nur fest, dass eine Handlung mehr als ein Jahr danach verspätet ist; sonst `offen`. -/
def innerhalb (k : Fristkalender) (beginn : Datum) : Option Datum → Wertung
  | none => .nein
  | some h =>
      if Datum.lt beginn ab2000 || Datum.lt h ab2000 then (if Datum.lt (Datum.plusJahre beginn 1) h then .nein else .offen)
      else (sechsMonate k beginn).rechtzeitig (Datum.toTag h)

/-- Kündigungspflicht nach einer Wertung: `ja` zwingt, `nein` gibt keinen Grund. -/
def ausWertung : Wertung → Folge
  | .ja => .kuendigen
  | .nein => .keinGrund
  | .offen => .offen

/-- § 23 Abs 2 lit c und h: Bleibt nach Androhung die Abhilfe in der Frist aus und ist die Frist abgelaufen, ist zu kündigen.
    `abhilfe`: früheste der Handlungen, die die Kündigung abwenden. -/
def nachAndrohung (k : Fristkalender) (androhung : Option Datum) (abhilfe : Wertung) (heute : Datum) : Folge :=
  match androhung with
  | none => .keinGrund
  | some a => ausWertung (Wertung.und (Wertung.nicht abhilfe) (abgelaufen k a heute))

/-- Die Tatbestände des § 23 Abs 1 und 2, ohne Fassungsprüfung und Abs 6. -/
def tatbestand (k : Fristkalender) (heute : Datum) : Grund → Folge
  | .zahlung gemahnt frist bezahlt => ausWertung (Wertung.ofBool (gemahnt && frist && !bezahlt))
  | .auflagen => .kuendigen
  | .widmungKredit => .kuendigen
  | .erhaltung => .kuendigen
  | .umbau zustimmung => ausWertung (Wertung.ofBool (!zustimmung))
  | .brandschutzversicherung => .kuendigen
  | .rechtVerloren => .kuendigen
  | .leerstand vor krank unter beruf sonst =>
      ausWertung (Wertung.nicht (Wertung.und vor (Wertung.oder (Wertung.ofBool (krank || unter)) (Wertung.oder beruf sonst))))
  | .geschaeftsraeumeUngenutzt => .kuendigen
  | .vorwohnung miete bezug ausnahme androhung aufgegeben gekuendigt =>
      -- § 18 Abs 3: erst nach sechs Monaten ab Bezug und ohne Ausnahme liegt ein Behalten „entgegen den Bestimmungen“ vor.
      let entgegen := Wertung.und (Wertung.nicht ausnahme) (abgelaufen k bezug heute)
      if miete then
        match androhung with
        | none => .keinGrund
        | some a => ausWertung (Wertung.und entgegen
            (Wertung.und (Wertung.nicht (Wertung.oder (innerhalb k a aufgegeben) (innerhalb k a gekuendigt))) (abgelaufen k a heute)))
      else ausWertung (Wertung.und entgegen (Wertung.ofBool ((aufgegeben.map (fun d => Datum.lt heute d)).getD true)))
  | .eigentumsantrag vAm antrag =>
      ausWertung (Wertung.und (Wertung.nicht (innerhalb k vAm antrag)) (abgelaufen k vAm heute))
  | .urkundeNichtUnterfertigt wichtig => ausWertung (Wertung.nicht wichtig)
  | .nichtBezogen ab bezogen erstreckt =>
      let gesetzlich := Wertung.und (Wertung.nicht (innerhalb k ab bezogen)) (abgelaufen k ab heute)
      match erstreckt with
      | none => ausWertung gesetzlich
      | some bis =>
          ausWertung (Wertung.und gesetzlich (Wertung.ofBool (Datum.lt bis heute && (bezogen.map (fun b => Datum.lt bis b)).getD true)))
  | .mietzins => .kuendigen
  | .nichtBeguenstigt androhung gekuendigt =>
      match androhung with
      | none => .keinGrund
      | some a => nachAndrohung k androhung (innerhalb k a gekuendigt) heute

/-- § 23 Abs 6: Nur bei Abs 1 lit a darf abgesehen werden, wenn schutzwürdige Interessen gefährdet würden. -/
def mitAbs6 (g : Grund) (schutzGefaehrdet : Wertung) (f : Folge) : Folge :=
  match g, f with
  | .zahlung .., .kuendigen =>
      match schutzGefaehrdet with
      | .ja => .absehenMoeglich
      | .nein => .kuendigen
      | .offen => .offen
  | _, f => f

/-- § 23 Abs 1, 2, 6: die Folge eines Grundes, der zum Tag `heute` (mit den Tatsachen in `g`) zu beurteilen ist. `none`: vor dem 1. Jänner
    2021 oder bei einer Förderung nach früherem Recht (§ 45 Abs 9 nennt Abs 1 und 2 nicht).
    @key 20000205/p23/abs1
    @key 20000205/p23/abs2
    @key 20000205/p23/abs6 -/
def kuendigungsPflicht (k : Fristkalender) (recht : Recht) (heute : Datum) (schutzGefaehrdet : Wertung) (g : Grund) : Option Folge :=
  if recht = .frueher then none
  else if Datum.lt heute fassung23 then none
  else some (mitAbs6 g schutzGefaehrdet (tatbestand k heute g))

/-- Die Lagen des § 23 Abs 5. -/
inductive Sofortgrund where
  /-- lit a: Zwangsverwaltung oder Zwangsversteigerung bewilligt. -/
  | zwangsverwertung
  /-- lit b: Insolvenzverfahren eröffnet, mangels Vermögens nicht eröffnet oder Zahlungen eingestellt. -/
  | insolvenz
  /-- lit c: zu Unrecht gewährt wegen unrichtiger oder unvollständiger Angaben. -/
  | unrichtigeAngaben
  deriving DecidableEq, Repr

/-- § 23 Abs 5 und 6: Darf der Kredit sofort fällig gestellt werden? Eine Befugnis, keine Pflicht. Bei lit b kann das Land davon absehen, das
    ändert die Befugnis nicht. Seit 1. Jänner 2021 (Fassung `LTI40045115`; der Inhalt der Abs 5 und 6 ist gegenüber der Fassung davor gleich,
    das Modell beantwortet frühere Tage dennoch nicht).
    @key 20000205/p23/abs5 -/
def faelligstellungMoeglich (heute : Datum) (g : Option Sofortgrund) : Option Bool :=
  if Datum.lt heute fassung23 then none else some g.isSome

/-- Gründe des § 24 Abs 1 für die Einstellung und Rückforderung von Zuschüssen. -/
inductive Zuschussgrund where
  /-- lit a: Zuschuss oder bezuschusster Kredit nicht bestimmungsgemäß verwendet oder Kredit gekündigt. -/
  | zweckwidrigOderGekuendigt
  /-- lit b: Bedingungen oder Auflagen nicht erfüllt. -/
  | auflagen
  /-- lit c: Eigentum, Wohnungseigentum oder Baurecht ohne Zustimmung durch Rechtsgeschäft unter Lebenden übertragen. -/
  | uebertragung (zustimmung : Bool) (unterLebenden : Bool)
  /-- lit d: Erhaltungspflicht verletzt. -/
  | erhaltung
  /-- lit e: Wohnungen ohne Zustimmung umgewandelt oder widmungswidrig verwendet. -/
  | umwandlung (zustimmung : Bool)

/-- § 23 Abs 5 und 6: Darf von der Fälligstellung abgesehen werden? Bei lit a und c ja, weil Abs 5 nur eine Befugnis gibt („kann“); bei lit b
    die Voraussetzung des Abs 6 (`nein`: der Grund des Abs 6 liegt nicht vor). Die Lesart steht im Kopf.
    @key 20000205/p23/abs6 -/
def faelligstellungAbsehen (g : Sofortgrund) (schutzGefaehrdet : Wertung) : Wertung :=
  if g = .insolvenz then schutzGefaehrdet else .ja

/-- § 24 Abs 1: Sind die Zuschüsse einzustellen (und ab Eintritt des Grundes zurückzufordern)? `none` vor dem 1. Juli 2012 und bei früherer
    Förderung (§ 45 Abs 9 nennt § 24 nicht).
    @key 20000205/p24/abs1 -/
def zuschussEinzustellen (recht : Recht) (heute : Datum) (g : Zuschussgrund) : Option Bool :=
  if recht = .frueher then none
  else if Datum.lt heute fassung24 then none
  else some <| match g with
    | .zweckwidrigOderGekuendigt => true
    | .auflagen => true
    | .uebertragung zustimmung lebend => lebend && !zustimmung
    | .erhaltung => true
    | .umwandlung zustimmung => !zustimmung

/-! ## Beispiele und Sätze -/

/-- Ein Tag 2026 nach Ablauf der Frist aller Beispiele. -/
def heute2026 : Datum := ⟨2026, 11, 2⟩

/-- Der Kalender 2026/2027, Karfreitag offen. -/
def k26 : Fristkalender := kalender2026

theorem zahlung_nach_mahnung_kuendigen :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung true true false) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .ja (.zahlung true true false) = some .absehenMoeglich ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .offen (.zahlung true true false) = some .offen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung false true false) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung true false false) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.zahlung true true true) = some .keinGrund := by decide

/-- § 23 Abs 6 gilt nur für den Zahlungsrückstand, nicht für andere Gründe. -/
theorem abs6_nur_zahlung :
    kuendigungsPflicht k26 .twfg1991 heute2026 .ja .auflagen = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .ja .erhaltung = some .kuendigen := by decide

/-- Vor 2021 und bei früherer Förderung antwortet das Modell nicht; am 1. Jänner 2021 beginnt die Fassung. -/
theorem tir_fassungsgrenze :
    kuendigungsPflicht k26 .twfg1991 ⟨2020, 12, 31⟩ .nein .auflagen = none ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2021, 1, 1⟩ .nein .auflagen = some .kuendigen ∧
    kuendigungsPflicht k26 .frueher heute2026 .nein .auflagen = none := by decide

theorem nichtBeguenstigt_alt :
    kuendigungsPflicht k26 .twfg1991 ⟨2020, 6, 1⟩ .nein (.nichtBeguenstigt none none) = none := by decide

theorem nichtBeguenstigt_ohne_androhung :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.nichtBeguenstigt none none) = some .keinGrund := by decide

/-- Androhung am 2. März 2026 (Montag): Frist bis 2. September 2026. Kündigt der Förderungswerber am letzten Tag, gibt es keinen Grund;
    ohne Kündigung am 2. September noch nicht, am 3. September schon. -/
theorem androhung_sechs_monate :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 2⟩)) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 2⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.nichtBeguenstigt (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 3⟩)) = some .kuendigen := by
  decide

/-- Fällt der letzte Tag auf einen Samstag (5. September 2026, Androhung 5. März), ist bis Montag, 7. September, offen, ob die Frist noch läuft. -/
theorem androhung_wochenende :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 5⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 5⟩) none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 7⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 5⟩) none) = some .offen ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 8⟩ .nein (.nichtBeguenstigt (some ⟨2026, 3, 5⟩) none) = some .kuendigen := by decide

/-- Bei Mietwohnungen verlangt lit c Androhung und sechs Monate; die Aufgabe durch den Mieter oder die Kündigung durch den Förderungswerber in der
    Frist wendet die Kündigung ab. -/
theorem vorwohnung_miete_gekuendigt :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true ⟨2025, 1, 2⟩ .nein none none none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true ⟨2025, 1, 2⟩ .nein (some ⟨2026, 3, 2⟩) none none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true ⟨2025, 1, 2⟩ .nein (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 2⟩) none) =
      some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung true ⟨2025, 1, 2⟩ .nein (some ⟨2026, 3, 2⟩) none (some ⟨2026, 9, 2⟩)) =
      some .keinGrund := by decide

/-- Bei Eigentum genügt nach Ablauf der sechs Monate ab Bezug das Nichtaufgeben, ohne Androhung. Vor Ablauf der Frist und bei einer Ausnahme
    besteht kein Grund. -/
theorem vorwohnung_eigentum :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 2⟩ .nein (.vorwohnung false ⟨2026, 3, 2⟩ .nein none none none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.vorwohnung false ⟨2026, 3, 2⟩ .nein none none none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.vorwohnung false ⟨2026, 3, 2⟩ .ja none none none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.vorwohnung false ⟨2026, 3, 2⟩ .offen none none none) = some .offen ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.vorwohnung false ⟨2026, 3, 2⟩ .nein none (some ⟨2026, 9, 3⟩) none) = some .keinGrund := by
  decide

/-- Leerstand: vorübergehende Abwesenheit aus genannten Gründen schadet nicht, ein sonstiger Grund ist eine Wertung, ohne „vorübergehend“
    hilft kein Grund. -/
theorem tir_leerstand_ausnahmen :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand .ja true false .nein .nein) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand .ja false false .ja .nein) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand .ja false false .nein .offen) = some .offen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand .ja false false .nein .nein) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand .nein true true .ja .ja) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.leerstand .offen true false .nein .nein) = some .offen := by decide

/-- Anträge auf Eigentumseinverleibung: binnen sechs Monaten nach Vorliegen der Voraussetzungen. Vor Fristablauf besteht noch kein Grund. -/
theorem eigentumsantrag_frist :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 2⟩ .nein (.eigentumsantrag ⟨2026, 3, 2⟩ none) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.eigentumsantrag ⟨2026, 3, 2⟩ none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.eigentumsantrag ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩)) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.eigentumsantrag ⟨2026, 3, 2⟩ (some ⟨2026, 9, 3⟩)) = some .kuendigen := by decide

/-- Nichtbezug: eine Erstreckung verschiebt das Ende. -/
theorem bezug_erstreckung :
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.nichtBezogen ⟨2026, 3, 2⟩ none none) = some .kuendigen ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2026, 9, 3⟩ .nein (.nichtBezogen ⟨2026, 3, 2⟩ none (some ⟨2026, 12, 31⟩)) = some .keinGrund ∧
    kuendigungsPflicht k26 .twfg1991 ⟨2027, 1, 4⟩ .nein (.nichtBezogen ⟨2026, 3, 2⟩ none (some ⟨2026, 12, 31⟩)) = some .kuendigen := by decide

/-- Bezug 1995 und alte Wohnung behalten: Die Frist ist längst abgelaufen. -/
theorem bezug_vor_2000 :
    kuendigungsPflicht k26 .twfg1991 heute2026 .nein (.vorwohnung false ⟨1995, 6, 1⟩ .nein none none none) = some .kuendigen := by decide

/-- Insolvenz ist kein Kündigungsgrund des Abs 1 oder 2, sondern eine Fälligstellungsbefugnis. -/
theorem insolvenz_keine_pflicht :
    faelligstellungMoeglich heute2026 (some .insolvenz) = some true ∧
    faelligstellungMoeglich heute2026 none = some false ∧
    faelligstellungMoeglich ⟨2020, 1, 1⟩ (some .insolvenz) = none := by decide

theorem absehen_von_faelligstellung :
    faelligstellungAbsehen .insolvenz .ja = .ja ∧ faelligstellungAbsehen .insolvenz .offen = .offen ∧
    faelligstellungAbsehen .insolvenz .nein = .nein ∧
    faelligstellungAbsehen .zwangsverwertung .nein = .ja ∧ faelligstellungAbsehen .unrichtigeAngaben .nein = .ja := by decide

theorem zuschuss_uebertragung :
    zuschussEinzustellen .twfg1991 heute2026 (.uebertragung false true) = some true ∧
    zuschussEinzustellen .twfg1991 heute2026 (.uebertragung true true) = some false ∧
    zuschussEinzustellen .twfg1991 heute2026 (.uebertragung false false) = some false ∧
    zuschussEinzustellen .twfg1991 ⟨2012, 6, 30⟩ .auflagen = none ∧
    zuschussEinzustellen .twfg1991 ⟨2012, 7, 1⟩ .auflagen = some true ∧
    zuschussEinzustellen .frueher heute2026 .auflagen = none := by decide

end AustrianLawLean.TirWFG.Kuendigung
