import AustrianLawLean.KartG.Geldbusse

/-!
# Wettbewerbsgesetz: Befugnisse der Bundeswettbewerbsbehörde, Auskunft und Hausdurchsuchung (§§ 2, 11a, 12 WettbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wettbewerbsgesetz (WettbG) § 2 (`NOR40277145`, in dieser Fassung seit 24. April 2026), § 11a (`NOR40258001`)
und § 12 (`NOR40146392`). Eine Abfrage mit `--datum 2028-01-01` liefert für § 11a und § 12 dieselben Dokumentnummern wie die geltende Fassung; eine kundgemachte künftige
Fassung gibt es nicht.

Zitate:
* **§ 2 Abs 1 WettbG (Anfang):** „Zur Erreichung ihrer Ziele gemäß § 1 ist die Bundeswettbewerbsbehörde befugt zur Untersuchung und Bekämpfung vermuteter oder drohender
  Wettbewerbsverzerrungen oder -beschränkungen (§ 1), insbesondere durch Ausübung der in den folgenden Ziffern genannten Befugnisse: 1. Wahrnehmung der der
  Bundeswettbewerbsbehörde in Verfahren vor dem Kartellgericht und Kartellobergericht zukommenden Parteistellung nach § 40 KartG 2005, […] 3. allgemeine Untersuchung eines
  Wirtschaftszweigs, sofern die Umstände vermuten lassen, dass der Wettbewerb in dem betreffenden Wirtschaftszweig eingeschränkt oder verfälscht ist, […]“
* **§ 2 Abs 3 WettbG:** „Die Bundeswettbewerbsbehörde nimmt ihre Befugnisse von Amts wegen wahr.“
* **§ 2 Abs 5 WettbG (Satz 1):** „Unternehmer und Unternehmervereinigungen können die Bundeswettbewerbsbehörde um eine informelle Einschätzung von unter § 1 oder das I.
  Hauptstück 3. Abschnitt des KartG 2005 oder Art. 101 Abs. 1 AEUV fallenden Sachverhalten ersuchen.“
* **§ 11a Abs 1 WettbG:** „Die Bundeswettbewerbsbehörde ist, soweit dies zur Wahrnehmung ihrer Aufgaben gemäß diesem Bundesgesetz erforderlich ist, auch befugt: 1. von
  Unternehmern, Unternehmervereinigungen und anderen natürlichen oder juristischen Personen die Erteilung von Auskünften innerhalb einer jeweils zu setzenden, angemessenen
  Frist anzufordern, 2. geschäftliche Unterlagen, auf die im oder vom Unternehmen aus zugegriffen werden kann, unabhängig davon, in welcher Form diese vorliegen, einzusehen
  und zu prüfen oder durch geeignete Sachverständige einsehen und prüfen zu lassen, Abschriften und Auszüge der Unterlagen anzufertigen sowie 3. vor Ort alle für die
  Durchführung von Ermittlungshandlungen erforderlichen Auskünfte zu verlangen […]“
* **§ 11a Abs 3 WettbG:** „Die Erteilung der Auskünfte und die Vorlage von Unterlagen nach Abs. 1 kann unter Anwendung des AVG auch mit Bescheid angeordnet werden. Einer
  Beschwerde gegen diesen Bescheid kommt keine aufschiebende Wirkung zu. Auf Antrag ist die aufschiebende Wirkung von der Rechtsmittelbehörde binnen zwei Wochen nach
  Vorlage des Rechtsmittels zuzuerkennen, wenn diese unter Abwägung aller beteiligten Interessen gerechtfertigt ist.“
* **§ 11a Abs 4 WettbG (Satz 2):** „Es gilt das Verwaltungsvollstreckungsgesetz 1991 - VVG, BGBl. Nr. 53/1991, mit der Maßgabe, dass die Zwangsmittel nach § 5 Abs. 3 VVG den
  Höchstbetrag von 5% des im vorausgegangenen Geschäftsjahr erzielten durchschnittlichen Tagesumsatzes für jeden Tag des Verzugs von dem im Bescheid bestimmten Zeitpunkt an
  nicht übersteigen dürfen.“
* **§ 11a Abs 5 WettbG (Satz 1 und 2):** „Die Bundeswettbewerbsbehörde hat Geldstrafen gegen Unternehmer und Unternehmervereinigungen zu verhängen, wenn der Unternehmer selbst
  oder Personen, die allein oder als Teil eines Organs der juristischen Person gehandelt haben und eine Führungsposition innerhalb der juristischen Person aufgrund 1. der
  Befugnis zur Vertretung der juristischen Person, 2. der Befugnis, Entscheidungen im Namen der juristischen Person zu treffen, oder 3. einer Kontrollbefugnis innerhalb der
  juristischen Person innehaben, vorsätzlich oder fahrlässig unrichtige oder irreführende Angaben in einer Auskunft nach Abs. 2 gemacht haben oder entgegen einem Bescheid nach
  Abs. 3 vorsätzlich oder fahrlässig keine, unrichtige, irreführende, unvollständige oder nicht fristgerechte Auskünfte erteilt haben. Der Höchstbetrag der Geldstrafe beträgt
  0,5% des im vorausgegangenen Geschäftsjahr erzielten Gesamtumsatzes bei Verstößen im Rahmen von Auskunftsverlangen im Sinne des Abs. 2 sowie 1% des im vorausgegangenen
  Geschäftsjahr erzielten Gesamtumsatzes bei Verstößen gegen Bescheide im Sinne des Abs. 3.“
* **§ 11a Abs 5 WettbG (Satz 3):** „Ebenso mit einer Geldstrafe von höchstens 1% des im vorausgegangenen Geschäftsjahr erzielten Gesamtumsatzes zu bestrafen sind Unternehmer und
  Unternehmervereinigungen, die nicht gemäß Abs. 2 dafür Sorge tragen, dass ihre Vertreter im Sinne des Abs. 2 einem Ladungsbescheid nach § 19 AVG in Verfahren nach diesem Bundesgesetz nachkommen.“
* **§ 11a Abs 6 WettbG:** „Gegen Bescheide der Bundeswettbewerbsbehörde nach Abs. 3 bis 5 ist das Rechtsmittel der Beschwerde an das Bundesverwaltungsgericht zulässig.“
* **§ 12 Abs 1 WettbG:** „Das Kartellgericht hat, wenn dies zur Erlangung von Informationen aus geschäftlichen Unterlagen erforderlich ist, auf Antrag der
  Bundeswettbewerbsbehörde bei Vorliegen des begründeten Verdachts einer Zuwiderhandlung gegen §§ 1, 5 oder 17 KartG 2005, Art. 101 oder 102 AEUV eine Hausdurchsuchung
  anzuordnen.“
* **§ 12 Abs 3 WettbG (Satz 2 und 3):** „Gegen den Beschluss steht ausschließlich das Rechtsmittel des Rekurses offen; dieses hat keine aufschiebende Wirkung. Mit der
  Durchführung der Hausdurchsuchung ist die Bundeswettbewerbsbehörde zu beauftragen, die den Hausdurchsuchungsbefehl den in § 11a Abs. 2 genannten Personen sogleich oder doch
  innerhalb von 24 Stunden zuzustellen hat.“
* **§ 12 Abs 6 WettbG (Satz 2):** „Der Betroffene (Abs. 4) ist von der Bundeswettbewerbsbehörde aufzufordern, innerhalb einer von ihr zu setzenden Frist von mindestens zwei Wochen
  die Unterlagen einzeln zu bezeichnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WettbG §12"` (zehn von 30), `"WettbG §11a"` (sieben), `"WettbG §11"` (neun) und `"WettbG §2"` (ein Treffer), je `--gericht Justiz --text`.
* **OGH RS0127267** (zu § 12 WettbG): „Zwischen den der Bundeswettbewerbsbehörde zustehenden Ermittlungsbefugnissen besteht keine hierarchische Ordnung. Es ist daher weder die
  Durchführung eines Auskunftsverlangens noch dessen Ankündigung Voraussetzung für die Erlassung eines Hausdurchsuchungsbefehls.“ Das Modell fragt deshalb für die Hausdurchsuchung
  nicht nach einem vorangegangenen Auskunftsverlangen (`hausdurchsuchungAnzuordnen`).
* **OGH RS0127268:** „Da Hausdurchsuchungen einen schwerwiegenden Eingriff in die Individualsphäre des Betroffenen bewirken, ist an das Interesse an der Sachaufklärung ein strengerer Maßstab
  anzulegen als bei Auskunftsverlangen.“ Die Erforderlichkeit steht im Modell als Eingabe.
* **OGH RS0125748:** „Der begründete Verdacht einer Zuwiderhandlung gegen die im Gesetz genannten wettbewerbsrechtlichen Vorschriften muss sich grundsätzlich nicht gegen die Person richten,
  in deren Räumlichkeiten die Hausdurchsuchung anzuordnen ist.“
* **OGH RS0119410** (zu § 2 WettbG): „Die Durchführung von Verfahren zur Prüfung von Zusammenschlüssen fällt nicht in den der Bundeswettbewerbsbehörde zugewiesenen Aufgabenbereich, sondern ist
  dem Kartellgericht vorbehalten.“ (Im Modell entscheidet über die Prüfung das Kartellgericht, `entscheidet`.)

## Modellannahmen

* Die Zuordnung der Maßnahmen (`Massnahme`) zur entscheidenden Stelle und zum Rechtsmittel folgt dem Wortlaut: Auskunftsverlangen und Einsicht bedürfen keiner Anordnung des Gerichts; ein Bescheid
  (Abs 3) und eine Geldstrafe (Abs 5) ergehen durch die Behörde mit Beschwerde an das Bundesverwaltungsgericht (Abs 6); die Hausdurchsuchung ordnet das Kartellgericht an (§ 12 Abs 1, 3), Rechtsmittel ist
  der Rekurs. Der Antrag auf Geldbuße (§ 2 Abs 1 Z 1 iVm KartG § 29) geht an das Kartellgericht, das die Geldbuße verhängt.
* Aufschiebende Wirkung: Das Gesetz schließt sie ausdrücklich nur beim Bescheid nach Abs 3 und beim Rekurs gegen die Anordnung der Hausdurchsuchung aus (`gesetzlichOhneAufschub`). Für die übrigen Maßnahmen
  sagt § 11a nichts; „falsch“ heißt dort nicht „hat aufschiebende Wirkung“, sondern „das Gesetz sagt es nicht“.
* Zwangsmittel nach Abs 4: Höchstens 5 % des durchschnittlichen Tagesumsatzes des vorausgegangenen Geschäftsjahrs für jeden Tag des Verzugs. Der Tagesumsatz wird wie in `KartG.Geldbusse.zwangsgeldProTagCent`
  gerechnet (Jahresumsatz durch Zahl der Tage, abgerundet; Lesart).
* Geldstrafen nach Abs 5: höchstens 0,5 % des Gesamtumsatzes bei unrichtigen oder irreführenden Angaben in einer Auskunft nach Abs 2, 1 % bei Verstößen gegen einen Bescheid nach Abs 3 oder bei Nichtsorge für das Erscheinen auf Ladung.
  0,5 % sind `umsatz / 200`, abgerundet.
* Zustellung der Hausdurchsuchung nach § 12 Abs 3: „sogleich oder doch innerhalb von 24 Stunden“: höchstens 24 Stunden nach Beginn (Lesart; der Wortlaut sagt nicht, ab wann die 24 Stunden laufen). Die Frist zur Bezeichnung von Unterlagen (Abs 6) ist mindestens zwei Wochen, also 14 Tage.
* Hausdurchsuchung: Das Kartellgericht ordnet an, wenn Antrag der Behörde, begründeter Verdacht einer Zuwiderhandlung gegen § 1, 5 oder 17 KartG oder Art 101 oder 102 AEUV und Erforderlichkeit zur Erlangung von Informationen
  aus geschäftlichen Unterlagen vorliegen (Wortlaut „hat … anzuordnen“, kein Ermessen).

## Befunde

* Ein Verlangen nach Auskunft ist kein Bescheid: Erst der Bescheid nach Abs 3 ist mit Beschwerde bekämpfbar, und die Beschwerde hat keine aufschiebende Wirkung (`gesetzlichOhneAufschub`, `rechtsmittel_beispiele`).
* Für die Hausdurchsuchung braucht die Behörde immer das Kartellgericht, für das Auskunftsverlangen nie (`entscheidet_beispiele`).
* Die Höchststrafen sind gestaffelt: 0,5 % bei falscher Auskunft, 1 % bei Verstoß gegen den Bescheid (`geldstrafe_beispiele`).
* Der Verdacht einer Zuwiderhandlung nach § 6 (Vergeltung) oder wegen anderer Verstöße trägt keine Hausdurchsuchung nach § 12 Abs 1 (`hausdurchsuchung_beispiele`).
* **Ausgewiesen:** `hausdurchsuchung_braucht_verdacht` entfaltet die Konjunktion in `hausdurchsuchungAnzuordnen`; `entscheidet_beispiele` und `rechtsmittel_beispiele` geben die Zuordnungstabellen wieder; `bescheid_nie_milder` ist die Ungleichung `u/200 ≤ u/100`.

## Nicht modelliert

* Die Hausdurchsuchung auf Grund einer Nachprüfungsentscheidung der Europäischen Kommission (§ 12 Abs 2: das Kartellgericht prüft nur Echtheit und Verhältnismäßigkeit), das vorgeschaltete Auskunftsverlangen bei Branchenuntersuchungen
  (§ 11a Abs 8).
* Die Befugnisse nach § 2 im Einzelnen (Branchenuntersuchung, Monitoring, Amtshilfe, informelle Einschätzung), die Zusammenarbeit (§ 10), das Verwertungsverbot (§ 11 Abs 1), Rechte des Betroffenen bei der Durchsuchung (Abs 4 und 5),
  die Verhängung von Geldstrafen gegen Einzelpersonen, die Auskunftsverweigerung wegen strafgerichtlicher Verfolgung (§ 11a Abs 2), die Vollstreckung im Einzelnen (VVG), die Amtshilfe (§ 14), die Wahrung der Grundrechte (§ 13).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WettbG.Ermittlung

/-- Die Maßnahmen der Bundeswettbewerbsbehörde, die dieses Modul unterscheidet. -/
inductive Massnahme where
  /-- Auskunftsverlangen (§ 11a Abs 1 Z 1 und 3, Abs 2): kein Bescheid. -/
  | auskunftsverlangen
  /-- Einsicht in geschäftliche Unterlagen (§ 11a Abs 1 Z 2): kein Bescheid. -/
  | unterlageneinsicht
  /-- Bescheid über Auskunft oder Vorlage (§ 11a Abs 3). -/
  | auskunftsbescheid
  /-- Geldstrafe der Behörde (§ 11a Abs 5). -/
  | geldstrafe
  /-- Hausdurchsuchung (§ 12). -/
  | hausdurchsuchung
  /-- Antrag auf Verhängung einer Geldbuße (§ 2 Abs 1 Z 1 WettbG iVm § 29 KartG). -/
  | geldbussenantrag
  /-- Prüfung eines Zusammenschlusses (KartG §§ 11, 12; nicht Sache der Behörde, RS0119410). -/
  | zusammenschlusspruefung
  deriving DecidableEq, Repr

/-- Wer über die Maßnahme entscheidet. -/
inductive Entscheidet where
  /-- Die Bundeswettbewerbsbehörde selbst. -/
  | behoerde
  /-- Das Kartellgericht. -/
  | kartellgericht
  deriving DecidableEq, Repr

/-- Das Rechtsmittel gegen die Maßnahme nach dem Wortlaut des WettbG. -/
inductive Rechtsmittel where
  /-- Das Gesetz nennt kein eigenes Rechtsmittel im Rahmen dieser Bestimmungen (keine Entscheidung mit Bescheid). -/
  | keines
  /-- Beschwerde an das Bundesverwaltungsgericht (§ 11a Abs 6). -/
  | beschwerdeBvwg
  /-- Rekurs (§ 12 Abs 3). -/
  | rekurs
  deriving DecidableEq, Repr

/-- § 11a, § 12 WettbG, § 2 Abs 1 Z 1 WettbG: Wer entscheidet. -/
def entscheidet : Massnahme → Entscheidet
  | .auskunftsverlangen => .behoerde
  | .unterlageneinsicht => .behoerde
  | .auskunftsbescheid => .behoerde
  | .geldstrafe => .behoerde
  | .hausdurchsuchung => .kartellgericht
  | .geldbussenantrag => .kartellgericht
  | .zusammenschlusspruefung => .kartellgericht

/-- § 11a Abs 6, § 12 Abs 3 WettbG: Das Rechtsmittel. -/
def rechtsmittel : Massnahme → Rechtsmittel
  | .auskunftsbescheid => .beschwerdeBvwg
  | .geldstrafe => .beschwerdeBvwg
  | .hausdurchsuchung => .rekurs
  | _ => .keines

/-- § 11a Abs 3, § 12 Abs 3 WettbG: Das Gesetz schließt die aufschiebende Wirkung ausdrücklich aus: bei der Beschwerde gegen den Auskunftsbescheid und beim Rekurs gegen die Anordnung der Hausdurchsuchung.
    `false` heißt nur: Das Gesetz sagt es nicht. -/
def gesetzlichOhneAufschub : Massnahme → Bool
  | .auskunftsbescheid => true
  | .hausdurchsuchung => true
  | _ => false

/-- § 12 Abs 1 WettbG: Die Verdachtsnorm der Hausdurchsuchung. -/
inductive Verdacht where
  /-- Kartellverbot (§ 1 KartG). -/
  | kartellverbot
  /-- Missbrauchsverbot (§ 5 KartG). -/
  | missbrauch
  /-- Durchführungsverbot (§ 17 KartG). -/
  | durchfuehrungsverbot
  /-- Art 101 AEUV. -/
  | art101
  /-- Art 102 AEUV. -/
  | art102
  /-- Eine andere Zuwiderhandlung (etwa Vergeltungsmaßnahmen nach § 6 KartG): von § 12 Abs 1 nicht genannt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 12 Abs 1 WettbG: Die Verdachtsnorm ist im Gesetz genannt. -/
def Verdacht.genannt : Verdacht → Bool
  | .andere => false
  | _ => true

/-- § 12 Abs 1 WettbG: Das Kartellgericht hat die Hausdurchsuchung anzuordnen, wenn die Behörde den Antrag stellt, der begründete Verdacht einer genannten Zuwiderhandlung besteht und die Hausdurchsuchung zur
    Erlangung von Informationen aus geschäftlichen Unterlagen erforderlich ist. Ein vorheriges Auskunftsverlangen braucht es nicht (OGH RS0127267). -/
def hausdurchsuchungAnzuordnen (antrag : Bool) (v : Verdacht) (begruendeterVerdacht erforderlich : Bool) : Bool :=
  antrag && v.genannt && begruendeterVerdacht && erforderlich

/-- § 12 Abs 3 WettbG: Der Hausdurchsuchungsbefehl wird „sogleich oder doch innerhalb von 24 Stunden“ zugestellt; `stunden` seit dem Beginn der Durchsuchung. -/
def zustellungRechtzeitig (stunden : Nat) : Bool := decide (stunden ≤ 24)

/-- § 12 Abs 6 WettbG: Die Frist, die die Behörde für die Bezeichnung der Unterlagen setzt, beträgt mindestens zwei Wochen (14 Tage). -/
def bezeichnungsfristZulaessig (tage : Nat) : Bool := decide (14 ≤ tage)

/-- Die Verstöße, die § 11a Abs 5 WettbG mit Geldstrafe belegt. -/
inductive Auskunftsverstoss where
  /-- Unrichtige oder irreführende Angaben in einer Auskunft nach Abs 2 (höchstens 0,5 %). -/
  | unrichtigeAuskunft
  /-- Verstoß gegen einen Bescheid nach Abs 3: keine, unrichtige, irreführende, unvollständige oder nicht fristgerechte Auskünfte (höchstens 1 %). -/
  | verstossGegenBescheid
  /-- Nicht Sorge getragen, dass Vertreter einem Ladungsbescheid nachkommen (höchstens 1 %). -/
  | ladungsbescheidNichtBefolgt
  deriving DecidableEq, Repr

/-- § 11a Abs 5 WettbG: Der Höchstbetrag der Geldstrafe in Cent bei Gesamtumsatz gesamtumsatzCent des vorausgegangenen Geschäftsjahrs, abgerundet. -/
def hoechstGeldstrafeCent (v : Auskunftsverstoss) (gesamtumsatzCent : Nat) : Nat :=
  match v with
  | .unrichtigeAuskunft => gesamtumsatzCent / 200
  | .verstossGegenBescheid => gesamtumsatzCent / 100
  | .ladungsbescheidNichtBefolgt => gesamtumsatzCent / 100

/-- § 11a Abs 4 WettbG: Der Höchstbetrag der Zwangsmittel nach VVG in Cent für `verzugstage` Tage Verzug: 5 % des durchschnittlichen Tagesumsatzes (wie `KartG.Geldbusse.zwangsgeldHoechstCent`). -/
def zwangsmittelHoechstCent (jahresumsatzCent tage verzugstage : Nat) : Nat :=
  KartG.Geldbusse.zwangsgeldHoechstCent jahresumsatzCent tage verzugstage

/-- Die Hausdurchsuchung braucht immer das Kartellgericht, das Auskunftsverlangen nie. -/
theorem entscheidet_beispiele :
    entscheidet .hausdurchsuchung = .kartellgericht ∧ entscheidet .auskunftsverlangen = .behoerde ∧
    entscheidet .zusammenschlusspruefung = .kartellgericht ∧ entscheidet .geldbussenantrag = .kartellgericht ∧
    entscheidet .auskunftsbescheid = .behoerde := by
  decide

/-- Rechtsmittel nach dem Wortlaut: Gegen den Bescheid nach Abs 3 und die Geldstrafe Beschwerde an das Bundesverwaltungsgericht, gegen die Anordnung der Hausdurchsuchung Rekurs; gegen das bloße Auskunftsverlangen
    nennt das Gesetz keines. Aufschiebende Wirkung schließt das Gesetz nur bei Auskunftsbescheid und Hausdurchsuchung aus. -/
theorem rechtsmittel_beispiele :
    rechtsmittel .auskunftsbescheid = .beschwerdeBvwg ∧ rechtsmittel .geldstrafe = .beschwerdeBvwg ∧
    rechtsmittel .hausdurchsuchung = .rekurs ∧ rechtsmittel .auskunftsverlangen = .keines ∧
    gesetzlichOhneAufschub .auskunftsbescheid = true ∧ gesetzlichOhneAufschub .hausdurchsuchung = true ∧
    gesetzlichOhneAufschub .geldstrafe = false := by
  decide

/-- Beispiele zur Hausdurchsuchung: Alle Voraussetzungen erfüllt: anzuordnen. Fehlt der Antrag, der begründete Verdacht oder die Erforderlichkeit, oder ist die Verdachtsnorm nicht genannt (hier: Vergeltung):
    nicht. Der Befehl wird nach 24 Stunden gerade noch rechtzeitig zugestellt, nach 25 nicht; zehn Tage Frist zur Bezeichnung sind zu kurz, 14 genügen. -/
theorem hausdurchsuchung_beispiele :
    hausdurchsuchungAnzuordnen true .kartellverbot true true = true ∧
    hausdurchsuchungAnzuordnen true .art102 true true = true ∧
    hausdurchsuchungAnzuordnen false .kartellverbot true true = false ∧
    hausdurchsuchungAnzuordnen true .kartellverbot false true = false ∧
    hausdurchsuchungAnzuordnen true .kartellverbot true false = false ∧
    hausdurchsuchungAnzuordnen true .andere true true = false ∧
    zustellungRechtzeitig 24 = true ∧ zustellungRechtzeitig 25 = false ∧
    bezeichnungsfristZulaessig 13 = false ∧ bezeichnungsfristZulaessig 14 = true := by
  decide

/-- Beispiele zu den Höchstbeträgen (Gesamtumsatz 40 Millionen Euro = 4 000 000 000 Cent): falsche Auskunft höchstens 200 000 Euro, Verstoß gegen den Bescheid höchstens 400 000 Euro; Zwangsmittel bei einem Jahresumsatz
    von 73 Millionen Euro und 365 Tagen höchstens 10 000 Euro je Tag, bei zehn Tagen Verzug 100 000 Euro. -/
theorem geldstrafe_beispiele :
    hoechstGeldstrafeCent .unrichtigeAuskunft 4000000000 = 20000000 ∧
    hoechstGeldstrafeCent .verstossGegenBescheid 4000000000 = 40000000 ∧
    hoechstGeldstrafeCent .ladungsbescheidNichtBefolgt 4000000000 = 40000000 ∧
    zwangsmittelHoechstCent 7300000000 365 10 = 10000000 := by
  decide

/-- Die Geldstrafe bei Verstoß gegen den Bescheid ist nie niedriger als bei falscher Auskunft (1 % gegen 0,5 %): `umsatz / 200 ≤ umsatz / 100`. -/
theorem bescheid_nie_milder (u : Nat) : hoechstGeldstrafeCent .unrichtigeAuskunft u ≤ hoechstGeldstrafeCent .verstossGegenBescheid u := by
  simp only [hoechstGeldstrafeCent]
  omega

/-- Die Hausdurchsuchung wird nie ohne begründeten Verdacht angeordnet (der Verdacht ist immer Voraussetzung). -/
theorem hausdurchsuchung_braucht_verdacht (a : Bool) (v : Verdacht) (e : Bool) :
    hausdurchsuchungAnzuordnen a v false e = false := by
  simp [hausdurchsuchungAnzuordnen]

end AustrianLawLean.WettbG.Ermittlung
