import AustrianLawLean.EheG.Eheschliessungsform
import AustrianLawLean.EheG.Geltung
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.EPG.Nichtigkeit

/-!
# Scheinehe, Klage auf Nichtigerklärung und ihre Folgen (§§ 23, 27, 28, 31, 32, 45 EheG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 23 (`NOR12024739`), § 27
(`NOR12024747`), § 28 (`NOR40270605`), § 31 (`NOR40192563`), § 32 (`NOR12024757`), § 45 (`NOR40046950`); frühere Fassungen des
§ 28: `NOR40112791` (2010 bis 30. Juni 2018), `NOR40192561` (1. Juli 2018 bis 31. Juli 2025).

Zitate:
* **§ 23 Abs 1 EheG:** „Eine Ehe ist nichtig, wenn sie ausschließlich oder vorwiegend zu dem Zweck geschlossen ist, der Frau die
  Führung des Familiennamens des Mannes oder den Erwerb der Staatsangehörigkeit des Mannes zu ermöglichen, ohne daß die eheliche
  Lebensgemeinschaft begründet werden soll.“
* **§ 23 Abs 2 EheG:** „Die Ehe ist jedoch als von Anfang an gültig anzusehen, wenn die Ehegatten nach der Eheschließung fünf
  Jahre oder, falls einer von ihnen vorher verstorben ist, bis zu seinem Tode, jedoch mindestens drei Jahre, als Ehegatten
  miteinander gelebt haben, es sei denn, daß bei Ablauf der fünf Jahre oder zur Zeit des Todes des einen Ehegatten die
  Nichtigkeitsklage erhoben ist.“
* **§ 27 EheG:** „Niemand kann sich auf die Nichtigkeit einer Ehe berufen, solange nicht die Ehe durch gerichtliches Urteil für
  nichtig erklärt worden ist.“
* **§ 28 Abs 1 EheG:** „Ist eine Ehe auf Grund des § 23 Abs. 1 nichtig, so kann nur der Staatsanwalt die Nichtigerklärung
  begehren.“
* **§ 28 Abs 2 EheG:** „In allen übrigen Fällen der Nichtigkeit können der Staatsanwalt und jeder der Ehegatten, im Fall des § 24
  auch der frühere Ehegatte oder eingetragene Partner die Nichtigerklärung begehren. Ist die Ehe aufgelöst, so kann nur der
  Staatsanwalt die Nichtigerklärung begehren.“
* **§ 28 Abs 3 EheG:** „Sind beide Ehegatten verstorben, so kann die Nichtigerklärung nicht mehr begehrt werden.“
* **§ 28 Abs 1 EheG in der Fassung 1. Juli 2018 bis 31. Juli 2025** (`NOR40192561`), Satz 1: „Ist eine Ehe auf Grund des § 22
  Abs. 1 nichtig, so kann einer der beiden Ehegatten die Nichtigerklärung begehren.“
* **§ 31 Abs 1 EheG:** „Hat auch nur einer der Ehegatten die Nichtigkeit der Ehe bei der Eheschließung nicht gekannt, so finden auf
  das Verhältnis der Ehegatten in vermögensrechtlicher Beziehung die im Falle der Scheidung geltenden Vorschriften entsprechende
  Anwendung. Dabei ist ein Ehegatte, dem die Nichtigkeit der Ehe bei der Eheschließung bekannt war, wie ein für schuldig
  erklärter Ehegatte zu behandeln.“
* **§ 31 Abs 2 EheG:** „Ein Ehegatte, der die Nichtigkeit der Ehe bei der Eheschließung nicht gekannt hat, kann binnen sechs
  Monaten, nachdem die Ehe rechtskräftig für nichtig erklärt ist, dem anderen Ehegatten erklären, daß es für ihr Verhältnis in
  vermögensrechtlicher Beziehung bei den Folgen der Nichtigkeit bewenden solle. Gibt er eine solche Erklärung ab, so findet die
  Vorschrift des Abs. 1 keine Anwendung.“
* **§ 32 EheG:** „Einem Dritten gegenüber können aus der Nichtigkeit der Ehe Einwendungen gegen ein zwischen ihm und einem der
  Ehegatten vorgenommenes Rechtsgeschäft oder gegen ein zwischen ihnen ergangenes rechtskräfiges Urteil nur hergeleitet werden,
  wenn die Ehe bereits zur Zeit der Vornahme des Rechtsgeschäfts oder zur Zeit des Eintritts der Rechtshängigkeit für nichtig
  erklärt oder die Nichtigkeit dem Dritten bekannt war.“
* **§ 45 EheG:** „Geht ein Ehegatte nach Auflösung seiner Ehe durch eine ausländische Entscheidung eine neue Ehe ein, so ist die
  neue Ehe nicht deswegen nichtig, weil die Voraussetzungen für eine Anerkennung der ausländischen Entscheidung nicht gegeben
  sind. Dies gilt nicht, wenn beide Gatten der neuen Ehe bei ihrer Eheschließung wussten, dass die ausländische Entscheidung im
  Inland nicht anerkannt werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 23: 13, § 27: 5, § 28: 10, § 31: 5, § 32: 0, § 45: 1 Treffer, alle gelesen.
* § 23, OGH **RS0056102** (`ECLI:AT:OGH0002:1988:RS0056102`, 6Ob720/88; 2010-04-20): »Die durch die StbGNov 1983 nachträglich
  bewirkte Lücke des § 23 Abs 1 EheG ist durch Analogie zu schließen und die Regelung in folgendem Sinne zu verstehen: "Eine Ehe ist
  nichtig, wenn sie ausschließlich oder vorwiegend zu dem Zweck geschlossen ist, einem Ehegatten ... den Erwerb der
  Staatsbürgerschaft des anderen zu ermöglichen, ohne daß die eheliche Lebensgemeinschaft begründet werden soll".« Einordnung: in
  `nichtig23` (beide Richtungen).
* § 23, OGH **RS0052090** (`ECLI:AT:OGH0002:1994:RS0052090`, 8Ob577/93; 2010-04-21): »Eine Ehe ist auch dann gemäß § 23 Abs 1
  2. Fall EheG nichtig, wenn sie - ohne die Absicht, eine Lebensgemeinschaft zu begründen - ausschließlich oder zumindest
  überwiegend zum Zweck geschlossen wurde, dem Fremden den unbeschränkten Aufenthalt in Österreich und/oder den unbeschränkten
  Zugang zum österreichischen Arbeitsmarkt zu ermöglichen, und zwar auch dann, wenn nach Erfüllung der Voraussetzungen (§ 11 a
  StbG) der Erwerb der österreichischen Staatsbürgerschaft nicht angestrebt wird (unter Ablehnung der Entscheidung 6 Ob 564/92).«
  Einordnung: in `nichtig23` (`aufenthaltOderArbeitsmarkt`).
* § 23, OGH **RS0056026** (`ECLI:AT:OGH0002:1985:RS0056026`): Maßgebend ist der Zeitpunkt der Eheschließung; fallen die Umstände
  später weg, heilt die Ehe nur nach Abs 2. Einordnung: die Eingaben beschreiben diesen Zeitpunkt.
* § 23, OGH **RS0117045** (`ECLI:AT:OGH0002:2002:RS0117045`): Bis zur rechtskräftigen Nichtigerklärung kann auch die Scheidung nach
  § 49 begehrt werden. Einordnung: entspricht § 27.
* § 23, OGH **RS0056046** (`ECLI:AT:OGH0002:1988:RS0056046`), **RS0102982** (`ECLI:AT:OGH0002:1996:RS0102982`), **RS0105093**
  (`ECLI:AT:OGH0002:1996:RS0105093`), **RS0109140** (`ECLI:AT:OGH0002:1998:RS0109140`): Verfassungs- und
  Konventionskonformität; nicht gerechnet. **RS0112623** (`ECLI:AT:OGH0002:1999:RS0112623`), **RS0056020**
  (`ECLI:AT:OGH0002:1989:RS0056020`), **RS0107654** (`ECLI:AT:OGH0002:1997:RS0107654`), **RS0056036**
  (`ECLI:AT:OGH0002:1950:RS0056036`): Verfahren, ausländisches Recht, Anschein einer Ehe, Strafrecht; nicht modelliert.
* § 27, OGH **RS0105123** (`ECLI:AT:RG00002:1939:RS0105123`): Über die Nichtigkeit wird nur im Eheverfahren entschieden, nicht als
  Vorfrage. Einordnung: in `berufungMoeglich`. **RS0055990**, **RS0045759** siehe `Eheschliessungsform`; **RS0056149**
  (`ECLI:AT:OGH0002:1965:RS0056149`): Witwenpension vor Nichtigerklärung; nicht modelliert.
* § 28, OGH **RS0056176** (`ECLI:AT:OGH0002:1978:RS0056176`, 5Ob619/78): Auch nach Scheidung kann der Staatsanwalt klagen.
  Einordnung: in `klageberechtigt`. **RS0056164** (`ECLI:AT:OGH0002:1970:RS0056164`): das öffentliche Interesse prüft der
  Staatsanwalt, nicht das Gericht; nicht modelliert. **RS0113166** (`ECLI:AT:OGH0002:2000:RS0113166`), **RS0113325**
  (`ECLI:AT:OGH0002:2000:RS0113325`), **RS0035512** (`ECLI:AT:OGH0002:1970:RS0035512`): Zuständigkeit und Streitgenossenschaft;
  nicht modelliert. **RS0056161** (`ECLI:AT:OGH0002:1978:RS0056161`): Ringwechsel als Indiz gegen eine Staatsbürgerschaftsehe
  (Beweiswürdigung). **RS0009197** (`ECLI:AT:OGH0002:1967:RS0009197`), **RS0056173** (`ECLI:AT:OGH0002:1949:RS0056173`):
  Auslandsehe und Bigamie; nicht modelliert.
* § 31, OGH **RS0022431** (`ECLI:AT:OGH0002:1971:RS0022431`, 7Ob189/71): »Für die Kenntnis der Nichtigkeit ist nur der Zeitpunkt
  der Eheschließung maßgebend. Ein nachträglich auftretender böser Glaube, also eine nachträgliche Kenntnisnahme vom
  Nichtigkeitsgrund, ändert daran nichts, daß in vermögensrechtlicher Beziehung die Scheidungsfolgen eintreten.« Einordnung: die
  Eingabe `kenntnis` meint die Eheschließung. **RS0022341** (`ECLI:AT:OGH0002:1971:RS0022341`), **RS0022429**
  (`ECLI:AT:OGH0002:1988:RS0022429`), **RS0104672** (`ECLI:AT:AUSL000:1954:RS0104672`): Ehepakte, Aufgriffsrecht,
  deutsches Recht; nicht modelliert.
* § 45, OGH **RS0125751** (`ECLI:AT:OGH0002:2010:RS0125751`, 1Ob138/09i): »Das Vorliegen einer „ausländischen Entscheidung“ iSd
  § 45 EheG ist zu bejahen, wenn ein ausländisches Gericht zumindest durch Abhaltung eines gerichtlichen Termins, Registrierung der
  Scheidung und Ausstellung einer Urkunde an der Scheidung mitgewirkt hat.« Einordnung: Eingabe `behoerdlichMitgewirkt`; die
  Aufzählung ist nicht abschließend geprüft.

VwGH (Aufenthaltsehe, Abfrage „EheG §23“: 309 Treffer, nur die ersten 50 gesichtet): **Ra 2017/20/0293**
(`ECLI:AT:VWGH:2017:RA2017200293.L03`): »Nach der Judikatur des VwGH, setzt die fremdenpolizeiliche Feststellung, eine Ehe sei nur
zum Schein geschlossen worden, nicht voraus, dass die Ehe für nichtig erklärt wurde (vgl. VwGH vom 23. März 2010, 2010/18/0034).«
Weiteres VwGH-Fremdenrecht ist nicht modelliert.

## Spannungen

### Analogie zur Staatsangehörigkeits- und Aufenthaltsehe geht über den Wortlaut hinaus

**Art:** Analogie
**Wortlaut:** § 23 Abs 1 nennt nur, „der Frau die Führung des Familiennamens des Mannes oder den Erwerb der Staatsangehörigkeit des
Mannes zu ermöglichen“.
**Rechtsprechung:** RS0056102 (Staatsbürgerschaft in beide Richtungen), RS0052090 (Aufenthalt und Arbeitsmarkt).
**Modell:** `nichtig23` folgt der Rechtsprechung, `nichtigNachWortlaut` nur dem Wortlaut; `ehegScheineheAnalogie` zeigt den
Unterschied.

### Das Namensrecht und gleichgeschlechtliche Ehen kennt der Wortlaut des § 23 nicht

**Art:** Ergänzung
**Wortlaut:** „der Frau ... des Mannes“.
**Rechtsprechung:** Zur Namensehe in der umgekehrten Richtung oder zwischen gleichgeschlechtlichen Ehegatten ist unter „EheG §23“
nichts gefunden.
**Modell:** `nichtig23` ist dafür `offen`.

### Die fremdenpolizeiliche Scheinehe braucht keine Nichtigerklärung

**Art:** Höchstgericht
**Wortlaut:** § 27: „solange nicht die Ehe durch gerichtliches Urteil für nichtig erklärt worden ist“.
**Rechtsprechung:** VwGH Ra 2017/20/0293: die Feststellung im Fremdenrecht setzt die Nichtigerklärung nicht voraus.
**Modell:** `berufungMoeglich` gilt für das Zivilrecht; das Fremdenrecht ist nicht modelliert.

### § 31: Fristende an freien Tagen

**Art:** Ergänzung
**Wortlaut:** „binnen sechs Monaten“.
**Rechtsprechung:** nichts gefunden.
**Modell:** Die Erklärung ist eine Handlung, das Ende rückt an freien Tagen (§ 903 ABGB), ebenso in `EPG.Nichtigkeit`
(§ 42 Abs 3 EPG, `ehegVermoegenWieEPG`).

## Annahmen

* Wessen Zweck und Absicht nach § 23 zählt, ist nicht entschieden: `zweck` und `lebensgemeinschaftGewollt` beschreiben die Ehe,
  nicht einen Ehegatten.
* § 28: Die 2025 geänderte Fassung wird nach dem Tag des Schriftsatzes angewendet (keine Übergangsbestimmung, siehe
  `EheG.Geltung`); die Fassung 2018 für Verfahren ab 1. Juli 2018; die Fassung 2010 ab 1. Jänner 2010, früher `offen`.
* § 28 Fassung 2018 bei § 22 und aufgelöster Ehe: nicht geregelt, `offen`.
* § 31 Abs 2 (Lesarten): Die Erklärung geht an den anderen Ehegatten; maßgebend ist der Tag, an dem sie ihm zugeht (der Tag
  in `erklaerung`). Eine vor der Rechtskraft abgegebene Erklärung wirkt nicht („nachdem die Ehe rechtskräftig für nichtig
  erklärt ist“).
* § 32: Ohne Urteil gibt es keine Einwendung, auch bei Kenntnis (§ 27).
* § 32: Wird die Nichtigerklärung am selben Tag rechtskräftig wie das Geschäft, ist das Ergebnis `offen`.
* § 45: Gilt für Verfahren, deren Schriftsatz ab 1. Jänner 2005 einlangt (Art 32 § 9 BGBl I 112/2003), auch für ältere Ehen.

## Nicht modelliert

* Die Zuständigkeit und das Verfahren über die Nichtigkeitsklage.
* Die Rechtsfolgen für Kinder (§ 29 ABGB u. a.).
* Die Scheidungsfolgen selbst (Aufteilung, Unterhalt: §§ 66 ff, §§ 81 ff).
* Fremdenrecht, StbG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 27, 28, 31, 32, 45 EheG (Scheinehe, Klagerecht, Vermögen nach Nichtigerklärung, Dritte, ausländische Scheidung) | `ehegScheineheAnalogie`, `ehegScheineheKlagtNurStaatsanwalt`, `ehegEhefaehigkeitKlageFassung`, `ehegBeideWisstenNurNichtigkeit`, `ehegKlageFassungsgrenzen`, `ehegAuslandsscheidung`

namespace AustrianLawLean.EheG.Nichtigkeitsklage

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.EPG.Nichtigkeit (Partner)

/-! ## Namens-, Staatsangehörigkeits- und Aufenthaltsehe (§ 23) -/

/-- Der Zweck, zu dem die Ehe geschlossen wurde. -/
inductive Zweck where
  /-- Die Frau soll den Familiennamen des Mannes führen können (Wortlaut). -/
  | namensfuehrungDerFrau
  /-- Ein anderer Namenszweck (etwa der Mann den Namen der Frau, oder gleichgeschlechtliche Ehe). -/
  | andererNamenszweck
  /-- Die Frau soll die Staatsangehörigkeit des Mannes erwerben (Wortlaut). -/
  | staatsangehoerigkeitDerFrau
  /-- Ein Ehegatte soll sonst die Staatsangehörigkeit des anderen erwerben. -/
  | staatsangehoerigkeitSonst
  /-- Aufenthalt in Österreich oder Zugang zum Arbeitsmarkt. -/
  | aufenthaltOderArbeitsmarkt
  /-- Ein anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 23 Abs 1 nach dem Wortlaut. `ueberwiegend`: ausschließlich oder vorwiegend zu diesem Zweck geschlossen;
    `lebensgemeinschaftGewollt`: die eheliche Lebensgemeinschaft soll begründet werden. -/
def nichtigNachWortlaut (z : Zweck) (ueberwiegend lebensgemeinschaftGewollt : Bool) : Bool :=
  (z == .namensfuehrungDerFrau || z == .staatsangehoerigkeitDerFrau) && ueberwiegend && !lebensgemeinschaftGewollt

/-- § 23 Abs 1 mit der Rechtsprechung (RS0056102, RS0052090). Ein anderer Namenszweck ist nicht entschieden.
    * @key 10001871/p23/abs1 -/
def nichtig23 (z : Zweck) (ueberwiegend lebensgemeinschaftGewollt : Bool) : Wertung :=
  if !ueberwiegend || lebensgemeinschaftGewollt then .nein
  else match z with
    | .namensfuehrungDerFrau => .ja
    | .staatsangehoerigkeitDerFrau => .ja
    | .staatsangehoerigkeitSonst => .ja
    | .aufenthaltOderArbeitsmarkt => .ja
    | .andererNamenszweck => .offen
    | .anderer => .nein

/-! ## Berufung auf die Nichtigkeit (§ 27) -/

/-- § 27: Kann sich jemand darauf berufen, dass keine wirksame Ehe besteht? `nichtehe`: die Ehe ist nie zustande gekommen (§ 15);
    `urteil`: sie ist durch Urteil für nichtig erklärt.
    * @key 10001871/p27/t1 -/
def berufungMoeglich (nichtehe urteil : Bool) : Bool := nichtehe || urteil

/-! ## Klageberechtigung (§ 28) -/

/-- Der Nichtigkeitsgrund. -/
inductive Grund where
  /-- § 21. -/
  | formmangel
  /-- § 22. -/
  | ehefaehigkeit
  /-- § 23. -/
  | scheinehe
  /-- § 24. -/
  | doppelehe
  /-- § 25. -/
  | verwandtschaft
  deriving DecidableEq, Repr

/-- Wer klagt. -/
inductive Klaeger where
  /-- Staatsanwalt. -/
  | staatsanwalt
  /-- Einer der beiden Ehegatten der angefochtenen Ehe. -/
  | ehegatte
  /-- Der frühere Ehegatte oder eingetragene Partner (nur § 24). -/
  | fruehererEhegatteOderPartner
  deriving DecidableEq, Repr

/-- § 28 in der seit 1. August 2025 geltenden Fassung.
    * @key 10001871/p28/abs1
    * @key 10001871/p28/abs2/satz1
    * @key 10001871/p28/abs2/satz2
    * @key 10001871/p28/abs3 -/
def klageberechtigt2025 (g : Grund) (aufgeloest beideVerstorben : Bool) (k : Klaeger) : Bool :=
  if beideVerstorben then false
  else if aufgeloest || g == .scheinehe then k == .staatsanwalt
  else match k with
    | .staatsanwalt => true
    | .ehegatte => true
    | .fruehererEhegatteOderPartner => g == .doppelehe

/-- § 28 nach dem Tag des verfahrenseinleitenden Schriftsatzes. Fassung 2018: Bei § 22 klagen nur die Ehegatten; für die
    aufgelöste Ehe ist dort nichts geregelt. Fassung 2010 (Art 79 Abs 1 BGBl I 135/2009: in Kraft seit 1. Jänner 2010): wie heute.
    * @key 10001871/art79/abs1 -/
def klageberechtigt (schriftsatz : Datum) (g : Grund) (aufgeloest beideVerstorben : Bool) (k : Klaeger) : Wertung :=
  if Datum.lt schriftsatz ⟨2010, 1, 1⟩ then .offen
  else if !Geltung.inKraft2025 schriftsatz && Geltung.inKraft2018 schriftsatz && g == .ehefaehigkeit then
    if beideVerstorben then .nein
    else if aufgeloest then .offen
    else Wertung.ofBool (k == .ehegatte)
  else Wertung.ofBool (klageberechtigt2025 g aufgeloest beideVerstorben k)

/-! ## Vermögensrechtliche Folgen (§ 31) -/

/-- Die vermögensrechtlichen Folgen der Nichtigerklärung. -/
inductive Vermoegen where
  /-- Nur die Folgen der Nichtigkeit. -/
  | nichtigkeitsfolgen
  /-- Die Scheidungsfolgen; `schuldig`: wer wie ein für schuldig erklärter Ehegatte behandelt wird. -/
  | scheidungsfolgen (schuldig : Option Partner)
  /-- Die Erklärung nach Abs 2 ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 31. `kenntnis p`: dem Ehegatten `p` war die Nichtigkeit bei der Eheschließung bekannt; `rechtskraft`: der
    Nichtigerklärung; `erklaerung`: wer wann erklärt, dass es bei den Folgen der Nichtigkeit bleiben soll.
    * @key 10001871/p31/abs1/satz1
    * @key 10001871/p31/abs1/satz2
    * @key 10001871/p31/abs2/satz1
    * @key 10001871/p31/abs2/satz2 -/
def vermoegensfolge (k : Fristkalender) (kenntnis : Partner → Bool) (rechtskraft : Datum)
    (erklaerung : Option (Partner × Datum)) : Vermoegen :=
  if kenntnis .a && kenntnis .b then .nichtigkeitsfolgen
  else
    let scheidung : Vermoegen :=
      .scheidungsfolgen (if kenntnis .a then some .a else if kenntnis .b then some .b else none)
    match erklaerung with
    | none => scheidung
    | some (p, d) =>
      if kenntnis p || Datum.lt d rechtskraft then scheidung
      else match inFrist k (rechtskraft.plusMonate 6) d with
        | .ja => .nichtigkeitsfolgen
        | .nein => scheidung
        | .offen => .offen

/-! ## Schutz des gutgläubigen Dritten (§ 32) -/

/-- § 32: Kann aus der Nichtigkeit dem Dritten etwas entgegengehalten werden? Ohne Urteil nie (§ 27); die Kenntnis des
    Dritten ersetzt nur den Zeitpunkt. `erklaert`: Tag, seit dem die Ehe für nichtig erklärt ist; `massgeblich`: Vornahme des
    Rechtsgeschäfts oder Eintritt der Rechtshängigkeit; `bekannt`: dem Dritten war die Nichtigkeit bekannt.
    * @key 10001871/p32/t1 -/
def einwendungGegenDritte (erklaert : Option Datum) (massgeblich : Datum) (bekannt : Bool) : Wertung :=
  match erklaert with
  | none => .nein
  | some e =>
    if bekannt then .ja
    else if Datum.lt e massgeblich then .ja else if e = massgeblich then .offen else .nein

/-! ## Neue Ehe nach ausländischer Scheidung (§ 45) -/

/-- § 45: Ist die neue Ehe wegen der fehlenden Anerkennung der ausländischen Scheidung nichtig? `anerkennungsfaehig`: die
    Entscheidung wird im Inland anerkannt; `behoerdlichMitgewirkt`: es liegt eine ausländische Entscheidung vor (RS0125751),
    keine reine Privatscheidung; `beideWussten`: beide neuen Ehegatten wussten von der fehlenden Anerkennung. `ja` heißt: Die
    Vorehe besteht fort, die neue Ehe ist nach § 24 nichtig.
    * @key 10001871/p45/t1/satz1
    * @key 10001871/p45/t1/satz2
    * @key 10001871/art32p9/t1 -/
def nichtig45 (schriftsatz : Datum) (anerkennungsfaehig behoerdlichMitgewirkt beideWussten : Bool) : Wertung :=
  if anerkennungsfaehig then .nein
  else if !behoerdlichMitgewirkt then .ja
  else if Datum.lt schriftsatz ⟨2005, 1, 1⟩ then .offen
  else .ofBool beideWussten

/-- Übersetzung der Folge des EPG in die Sprache dieses Moduls. -/
def ausEPG : EPG.Nichtigkeit.Vermoegensfolge → Vermoegen
  | .nurNichtigkeitsfolgen => .nichtigkeitsfolgen
  | .wieAufloesung s => .scheidungsfolgen s
  | .offen => .offen

/-! ## Sätze -/

/-- § 31 EheG und § 42 Abs 2 und 3 EPG lauten gleich und antworten gleich, auch am freien letzten Tag. -/
theorem ehegVermoegenWieEPG (k : Fristkalender) (kenntnis : Partner → Bool) (rk : Datum) (e : Option (Partner × Datum)) :
    vermoegensfolge k kenntnis rk e = ausEPG (EPG.Nichtigkeit.vermoegensfolge k kenntnis rk e) := by
  unfold vermoegensfolge EPG.Nichtigkeit.vermoegensfolge EPG.Nichtigkeit.erklaerungRechtzeitig
  by_cases hb : (kenntnis .a && kenntnis .b) = true
  · simp [hb, ausEPG]
  · simp only [hb, Bool.false_eq_true, ite_false]
    cases e with
    | none => simp [ausEPG]
    | some pd =>
      obtain ⟨p, d⟩ := pd
      by_cases hp : (kenntnis p || Datum.lt d rk) = true
      · simp [hp, ausEPG]
      · simp only [hp, Bool.false_eq_true, ite_false]
        cases inFrist k (rk.plusMonate 6) d <;> simp [ausEPG]

/-- Die Scheinehe zum Zweck des Aufenthalts und die Staatsangehörigkeit des Mannes durch die Frau sind nach dem Wortlaut nicht
    nichtig, mit der Rechtsprechung schon; wer die Lebensgemeinschaft will, ist nach beiden nicht betroffen. -/
theorem ehegScheineheAnalogie :
    nichtigNachWortlaut .aufenthaltOderArbeitsmarkt true false = false ∧
    nichtig23 .aufenthaltOderArbeitsmarkt true false = .ja ∧
    nichtigNachWortlaut .staatsangehoerigkeitSonst true false = false ∧
    nichtig23 .staatsangehoerigkeitSonst true false = .ja ∧
    nichtig23 .aufenthaltOderArbeitsmarkt true true = .nein ∧
    nichtig23 .aufenthaltOderArbeitsmarkt false false = .nein := by decide

/-- Wo der Wortlaut die Nichtigkeit anordnet, ordnet sie auch `nichtig23` an. -/
theorem ehegWortlautBleibt (z : Zweck) (u l : Bool) (h : nichtigNachWortlaut z u l = true) : nichtig23 z u l = .ja := by
  cases z <;> cases u <;> cases l <;> simp_all [nichtigNachWortlaut, nichtig23]

/-- Die Scheinehe kann nur der Staatsanwalt angreifen; die eingetragene Partnerschaft gibt bei der Scheinpartnerschaft auch den
    Partnern ein Klagerecht. -/
theorem ehegScheineheKlagtNurStaatsanwalt :
    klageberechtigt2025 .scheinehe false false .ehegatte = false ∧
    klageberechtigt2025 .scheinehe false false .staatsanwalt = true ∧
    EPG.Nichtigkeit.klageberechtigt .scheinpartnerschaft false false .partner = true := by decide

/-- Der frühere Ehegatte klagt nur bei Doppelehe; nach Auflösung nur der Staatsanwalt, nach dem Tod beider niemand. -/
theorem ehegNachAufloesungNurStaatsanwalt (g : Grund) (k : Klaeger) :
    (klageberechtigt2025 g true false k = true ↔ k = .staatsanwalt) ∧ klageberechtigt2025 g false true k = false := by
  cases g <;> cases k <;> decide

/-- Bei fehlender Ehefähigkeit klagte bis Juli 2025 nur ein Ehegatte, seit August 2025 auch der Staatsanwalt. -/
theorem ehegEhefaehigkeitKlageFassung :
    klageberechtigt ⟨2025, 7, 31⟩ .ehefaehigkeit false false .staatsanwalt = .nein ∧
    klageberechtigt ⟨2025, 8, 1⟩ .ehefaehigkeit false false .staatsanwalt = .ja ∧
    klageberechtigt ⟨2025, 7, 31⟩ .ehefaehigkeit false false .ehegatte = .ja := by decide

/-- § 31: Wussten beide Bescheid, bleibt es bei den Folgen der Nichtigkeit. -/
theorem ehegBeideWisstenNurNichtigkeit (k : Fristkalender) (rk : Datum) (e : Option (Partner × Datum)) :
    vermoegensfolge k (fun _ => true) rk e = .nichtigkeitsfolgen := by
  simp [vermoegensfolge]

/-- § 31 Abs 2: Die Erklärung der ahnungslosen Person wirkt am letzten Tag der sechs Monate, die einer, die Bescheid wusste, nie. -/
theorem ehegErklaerungNurDurchAhnungslose :
    vermoegensfolge (argKalender) (fun p => p == .a) ⟨2027, 3, 1⟩ (some (.b, ⟨2027, 9, 1⟩)) = .nichtigkeitsfolgen ∧
    vermoegensfolge (argKalender) (fun p => p == .a) ⟨2027, 3, 1⟩ (some (.a, ⟨2027, 9, 1⟩)) = .scheidungsfolgen (some .a) ∧
    vermoegensfolge (argKalender) (fun p => p == .a) ⟨2027, 3, 1⟩ (some (.b, ⟨2027, 9, 2⟩)) = .scheidungsfolgen (some .a) := by
  decide +kernel

/-- § 32: Wer nicht wusste, dem schadet nur eine schon vorher ausgesprochene Nichtigkeit; wer wusste, dem auch eine später
    ausgesprochene, aber keiner ohne Urteil. -/
theorem ehegDritteGeschuetzt :
    einwendungGegenDritte none ⟨2027, 1, 1⟩ false = .nein ∧
    einwendungGegenDritte (some ⟨2027, 2, 1⟩) ⟨2027, 1, 1⟩ false = .nein ∧
    einwendungGegenDritte (some ⟨2026, 12, 1⟩) ⟨2027, 1, 1⟩ false = .ja ∧
    einwendungGegenDritte none ⟨2027, 1, 1⟩ true = .nein ∧
    einwendungGegenDritte (some ⟨2027, 2, 1⟩) ⟨2027, 1, 1⟩ true = .ja := by decide

/-- § 23: Wortlautfälle sind beide Zwecke zugunsten der Frau; der umgekehrte Namenszweck bleibt offen, andere Zwecke machen nicht
    nichtig. -/
theorem ehegZweckeDerScheinehe :
    nichtigNachWortlaut .namensfuehrungDerFrau true false = true ∧ nichtigNachWortlaut .staatsangehoerigkeitDerFrau true false = true ∧
    nichtig23 .andererNamenszweck true false = .offen ∧ nichtig23 .anderer true false = .nein := by decide

/-- § 27: Auf eine Nichtehe kann man sich ohne Urteil berufen, auf die Nichtigkeit erst nach dem Urteil. -/
theorem ehegBerufungErstNachUrteil :
    berufungMoeglich true false = true ∧ berufungMoeglich false false = false ∧ berufungMoeglich false true = true := by decide

/-- § 28 Abs 2: Bei aufrechter Ehe klagen Ehegatten und Staatsanwalt, der frühere Ehegatte oder Partner nur bei Doppelehe. -/
theorem ehegKlaegerKreis :
    klageberechtigt2025 .formmangel false false .ehegatte = true ∧
    klageberechtigt2025 .doppelehe false false .fruehererEhegatteOderPartner = true ∧
    klageberechtigt2025 .verwandtschaft false false .fruehererEhegatteOderPartner = false := by decide

/-- § 28 nach dem Tag des Schriftsatzes: vor 2010 offen; die Sonderregel für § 22 gilt nur vom 1. Juli 2018 bis 31. Juli 2025 und
    ließ die aufgelöste Ehe ungeregelt. -/
theorem ehegKlageFassungsgrenzen :
    klageberechtigt ⟨2009, 12, 31⟩ .formmangel false false .ehegatte = .offen ∧
    klageberechtigt ⟨2010, 1, 1⟩ .formmangel false false .ehegatte = .ja ∧
    klageberechtigt ⟨2018, 6, 30⟩ .ehefaehigkeit false false .staatsanwalt = .ja ∧
    klageberechtigt ⟨2018, 7, 1⟩ .ehefaehigkeit false false .staatsanwalt = .nein ∧
    klageberechtigt ⟨2020, 1, 1⟩ .ehefaehigkeit true false .ehegatte = .offen ∧
    klageberechtigt ⟨2020, 1, 1⟩ .ehefaehigkeit false true .ehegatte = .nein ∧
    klageberechtigt ⟨2027, 1, 1⟩ .formmangel true false .ehegatte = .nein := by decide

/-- § 31 Abs 1 und 2: Wer Bescheid wusste, gilt als schuldig; eine Erklärung vor der Rechtskraft wirkt nicht, eine am Tag der
    Rechtskraft schon. -/
theorem ehegWerBescheidWusste :
    vermoegensfolge (argKalender) (fun p => p == .b) ⟨2027, 3, 1⟩ none = .scheidungsfolgen (some .b) ∧
    vermoegensfolge (argKalender) (fun _ => false) ⟨2027, 3, 1⟩ (some (.a, ⟨2027, 2, 28⟩)) = .scheidungsfolgen none ∧
    vermoegensfolge (argKalender) (fun _ => false) ⟨2027, 3, 1⟩ (some (.a, ⟨2027, 3, 1⟩)) = .nichtigkeitsfolgen := by
  decide +kernel

/-- § 32: Am Tag der Nichtigerklärung selbst ist der Schutz offen. -/
theorem ehegDritteAmSelbenTag : einwendungGegenDritte (some ⟨2027, 1, 1⟩) ⟨2027, 1, 1⟩ false = .offen := by decide

/-- § 45: Eine anerkannte Scheidung schadet nie; die bloße Privatscheidung löst die Vorehe nicht; sonst ist die neue Ehe nur
    nichtig, wenn beide Bescheid wussten. -/
theorem ehegAuslandsscheidung :
    nichtig45 ⟨2027, 1, 1⟩ true false true = .nein ∧ nichtig45 ⟨2027, 1, 1⟩ false false false = .ja ∧
    nichtig45 ⟨2027, 1, 1⟩ false true false = .nein ∧ nichtig45 ⟨2027, 1, 1⟩ false true true = .ja ∧
    nichtig45 ⟨2004, 12, 31⟩ false true false = .offen ∧ nichtig45 ⟨2005, 1, 1⟩ false true false = .nein := by decide

end AustrianLawLean.EheG.Nichtigkeitsklage
