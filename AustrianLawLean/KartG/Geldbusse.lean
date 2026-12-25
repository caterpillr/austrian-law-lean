import AustrianLawLean.AVG.Fristen

/-!
# Kartellgesetz 2005: Geldbußen, Bemessung und Zwangsgelder (§§ 29, 30, 35 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 29 (`NOR40236037`), § 30 (`NOR40192499`) und § 35
(`NOR40236041`). Eine Abfrage mit `--datum 2028-01-01` liefert für § 29 dieselbe Dokumentnummer wie die geltende Fassung; eine kundgemachte künftige
Fassung gibt es nicht.

Zitate:
* **§ 29 Abs 1 KartG:** „Das Kartellgericht hat Geldbußen zu verhängen, und zwar 1. bis zu einem Höchstbetrag von 10 % des im vorausgegangenen Geschäftsjahr
  erzielten Gesamtumsatzes gegen einen Unternehmer oder eine Unternehmervereinigung, der oder die vorsätzlich oder fahrlässig a) dem Kartellverbot (§ 1), dem
  Missbrauchsverbot (§ 5), dem Verbot von Vergeltungsmaßnahmen (§ 6) oder dem Durchführungsverbot (§ 17) zuwiderhandelt, b) einem Auftrag nach § 16 nicht
  nachkommt, c) nach § 27 für verbindlich erklärte Verpflichtungszusagen nicht einhält oder d) gegen Art. 101 oder Art. 102 AEUV verstößt; 2. bis zu einem
  Höchstbetrag von 1 % des im vorausgegangenen Geschäftsjahr erzielten Gesamtumsatzes gegen einen Unternehmer oder eine Unternehmervereinigung, der oder die
  vorsätzlich oder fahrlässig a) einer Entscheidung des Kartellgerichts nach § 19 Abs. 3, einer gegen eine Zuwiderhandlung gegen Art. 101 oder Art. 102 AEUV
  gerichteten Abstellungsentscheidung nach § 26 oder einer solchen einstweiligen Verfügung nach § 48 nicht nachkommt; b) in der Anmeldung eines Zusammenschlusses
  nach § 9 unrichtige oder irreführende Angaben macht; c) die im Rahmen einer gegen eine Zuwiderhandlung gegen Art. 101 oder Art. 102 AEUV gerichteten
  Hausdurchsuchung (§ 12 WettbG) vorgesehenen Amtshandlungen der Bundeswettbewerbsbehörde nicht duldet oder ein von ihr dabei angebrachtes Siegel beschädigt oder
  ablöst.“
* **§ 29 Abs 2 KartG:** „Die Geldbuße richtet sich gegen Zuwiderhandlungen, die von Unternehmen begangen wurden. Ein Unternehmen ist jede eine wirtschaftliche
  Tätigkeit ausübende Einheit, unabhängig von ihrer Rechtsform und ihrer Finanzierung.“
* **§ 29 Abs 3 KartG:** „Die Geldbuße ist gegen Unternehmer zu verhängen, die die an der Zuwiderhandlung beteiligten Unternehmen im Zeitpunkt der Zuwiderhandlung
  betrieben haben, als rechtliche Nachfolger danach betreiben oder in wirtschaftlicher Kontinuität fortführen. Sie kann auch gegen Muttergesellschaften verhängt
  werden, die zu derselben wirtschaftlichen Einheit gehören wie ein an der Zuwiderhandlung beteiligtes Unternehmen.“
* **§ 30 Abs 1 KartG:** „Bei der Bemessung der Geldbuße ist insbesondere auf die Schwere und die Dauer der Rechtsverletzung, auf die durch die Rechtsverletzung
  erzielte Bereicherung, auf den Grad des Verschuldens und die wirtschaftliche Leistungsfähigkeit Bedacht zu nehmen.“
* **§ 30 Abs 2 KartG:** „Ein Erschwerungsgrund ist es insbesondere, wenn 1. das Kartellgericht gegen den Unternehmer oder die Unternehmervereinigung schon wegen
  einer gleichartigen oder ähnlichen Zuwiderhandlung eine Geldbuße verhängt oder eine solche Zuwiderhandlung festgestellt hat oder 2. der Unternehmer oder die
  Unternehmervereinigung als Urheber oder Anstifter einer von mehreren begangenen Rechtsverletzung oder an einer solchen Rechtsverletzung führend beteiligt gewesen
  ist.“
* **§ 30 Abs 3 KartG:** „Ein Milderungsgrund ist es insbesondere, wenn der Unternehmer oder die Unternehmervereinigung 1. an einer von mehreren begangenen
  Rechtsverletzung nur in untergeordneter Weise beteiligt war, 2. die Rechtsverletzung aus eigenem beendet hat, 3. wesentlich zur Aufklärung der Rechtsverletzung
  beigetragen hat oder 4. den aus der Rechtsverletzung entstandenen Schaden ganz oder teilweise gutgemacht hat.“
* **§ 35 Abs 1 KartG (Anfang):** „Das Kartellgericht hat gegen einen Unternehmer oder eine Unternehmervereinigung Zwangsgelder bis zu einem Höchstbetrag von 5% des
  im vorausgegangenen Geschäftsjahr erzielten durchschnittlichen Tagesumsatzes für jeden Tag des Verzugs von dem in seiner Entscheidung bestimmten Zeitpunkt an
  festzusetzen, um ihn beziehungsweise sie zu zwingen, a) eine Abstellungsentscheidung nach § 26, einen Auftrag nach § 16 oder eine einstweilige Verfügung nach § 48 zu
  befolgen; […]“
* **§ 35 Abs 2 KartG:** „Ist der Unternehmer oder die Unternehmervereinigung der Verpflichtung nachgekommen, zu deren Durchsetzung das Zwangsgeld festgesetzt worden
  war, so kann das Kartellgericht die endgültige Höhe des Zwangsgelds auf einen Betrag festsetzen, der unter dem Betrag liegt, der sich aus der ursprünglichen
  Entscheidung ergeben würde. Die Höhe eines Zwangsgelds kann nicht mehr endgültig festgesetzt werden, wenn fünf Jahre vergangen sind, nachdem der Unternehmer
  oder die Unternehmervereinigung der Verpflichtung nachkam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §29" --gericht Justiz --text` (zehn von 15 Rechtssätzen), `"§30"` (zehn von 23) und `"§35"` (ein Treffer zu Zwangsgeldern im Allgemeinen,
nicht zu § 35 KartG im Besonderen).
* **OGH RS0134925** (zu § 29 Abs 1 KartG 2005): »Es bestehen gewichtige Gründe, unter dem für die Ermittlung des Geldbußenrahmens relevanten ‚vorangegangenen‘
  Geschäftsjahr gemäß § 29 Abs 1 KartG das dem Erlass der Entscheidung vorangegangene Geschäftsjahr zu verstehen.« Das Modell folgt dem (`massgeblichesGeschaeftsjahr`); der
  Rechtssatz sagt „gewichtige Gründe“, entschieden ist das nicht in jeder Hinsicht.
* **OGH RS0124135** (zum KartG 1988, bei der Berechnung des Höchstbetrags): »Bei der Bestimmung der Höchstgrenze einer Geldbuße nach § 142 Z 1 lit d KartG 1988 ist die
  Berechnungsvorschrift des § 2a KartG 1988 anzuwenden. Dies hat zur Folge, dass miteinander im Sinn des § 41 KartG 1988 verbundene Unternehmen als ein einziges
  Unternehmen gelten.« Die Vorschrift des KartG 1988 entspricht § 22 Z 1 KartG 2005 (Anwendung): Das Modell rechnet den Gesamtumsatz des Konzerns (`Anmeldeschwellen.konzernumsatz`).
* **OGH RS0122743:** »Die Festsetzung einer Geldbuße ist eine Ermessensentscheidung, bei der neben den - nicht taxativ aufgezählten - gesetzlichen Bemessungsfaktoren die Umstände
  des Einzelfalls und der Kontext der Zuwiderhandlung zu berücksichtigen sind.« Deshalb rechnet das Modell nur den Höchstbetrag und stellt die Gründe nach § 30 fest, ohne sie zu gewichten.
* **OGH RS0120560:** »Von der Verhängung einer Geldbuße ist - in Analogie zu § 42 StGB (nunmehr § 191 Abs 1 StPO) und § 21 Abs 1 VStG - im Fall geringer Schuld und unbedeutender
  Folgen abzusehen, wenn eine Bestrafung weder aus spezial - noch generalpräventiven Gründen erforderlich ist.« Das Absehen ist nicht modelliert.
* **OGH RS0134667** (zu § 29 Abs 3 KartG 2005): »Auch für vor Inkrafttreten des KaWeRÄG 2021 begangene Verstöße ist die Verhängung einer Geldbuße gegen die Muttergesellschaft, die zur selben wirtschaftlichen Einheit wie das zuwiderhandelnde Unternehmen gehört, jedenfalls dann zulässig, wenn die Muttergesellschaft an der Zuwiderhandlung konkret mitwirkte.« Die Haftung der Mutter
  rechnet `KartG.GeldbusseSchuldner`.
* **OGH RS0119698:** »Anwendungsvoraussetzung für § 142 Z 1 KartG ist Verschulden (Vorsatz oder Fahrlässigkeit).« (zum KartG 1988; § 29 Abs 1 KartG 2005 nennt „vorsätzlich oder fahrlässig“ im Wortlaut.)

## Modellannahmen

* Beträge in Cent. Der Höchstbetrag ist ein Hundertsatz des „im vorausgegangenen Geschäftsjahr erzielten Gesamtumsatzes“. Das Modell nimmt den Gesamtumsatz als weltweiten Umsatz des
  Unternehmers samt den mit ihm verbundenen Unternehmen (RS0124135, Anwendung) und das Geschäftsjahr als Kalenderjahr (Lesart). Der Aufrufer gibt den Umsatz des maßgeblichen Jahrs ein;
  welches das ist, rechnet `massgeblichesGeschaeftsjahr` (Jahr vor dem Erlass der Entscheidung).
* Die Höchstbeträge sind **abgerundet** auf ganze Cent (`umsatz / 10`, `umsatz / 100`): Ein ganzzahliger Betrag liegt genau dann bei höchstens 10 % (oder 1 %) des Umsatzes, wenn er nicht
  über dem abgerundeten Wert liegt.
* § 29 verlangt Vorsatz oder Fahrlässigkeit (`Verschulden`); ohne Verschulden ist keine Geldbuße zulässig.
* § 29 Abs 1 Z 1 und Z 2 unterscheiden die Zuwiderhandlungen nach dem Höchstbetrag; der Katalog ist als Aufzählung (`Zuwiderhandlung`) abgebildet. Die Verstöße gegen Art 101 oder 102 AEUV
  stehen in Z 1 lit d; die drei Fälle der Z 2 lit a (Entscheidung nach § 19 Abs 3, Abstellungsentscheidung zum Unionsrecht, einstweilige Verfügung) sind ein einziger Fall.
* Zwangsgeld nach § 35 Abs 1: Der durchschnittliche Tagesumsatz ist Jahresumsatz durch Zahl der Tage des Jahres (365 oder 366, vom Aufrufer gegeben); der Höchstbetrag je Tag ist 5 % davon,
  abgerundet auf Cent, also `umsatz / (20 * tage)`. Das Gesetz sagt nichts zur Rundung und zur Tageszählung (Lesart).
* § 35 Abs 2: Fünf Jahre „vergangen“ sind im Modell am Tag gleicher Zahl fünf Jahre nach dem Nachkommen; die endgültige Festsetzung ist bis einschließlich dieses Tags möglich (Lesart).

## Befunde

* Die Höchstbeträge der beiden Rahmen unterscheiden sich um den Faktor 10: 10 % beim Kartellverbot, Missbrauch und Durchführungsverbot, 1 % bei unrichtiger Anmeldung und Behinderung der
  Hausdurchsuchung (`rahmen_zehnfach`).
* Ein Verstoß gegen das Durchführungsverbot (§ 17) wird wie ein Kartell mit bis zu 10 % bedroht, die falsche Angabe in der Anmeldung nur mit 1 % (`rahmen_beispiele`).
* Der Rahmen hängt vom Gesamtumsatz des Geschäftsjahrs vor der Entscheidung ab, nicht vor dem Verstoß (`massgeblichesGeschaeftsjahr`, OGH RS0134925): Wer 2027 vollzieht und 2029 verurteilt wird, hat den Umsatz von 2028 als Grundlage.
* **Ausgewiesen:** `ohne_verschulden_unzulaessig` entfaltet die erste Zeile von `pruefe`; `rahmen_beispiele` und `geldbusse_beispiele` sind Beispiele. Inhalt haben `rahmen_zehnfach`, `hoechstbetrag_monoton` und `kleinere_buss_im_rahmen`.
* Erschwerungs- und Milderungsgründe heben einander im Gesetz nicht auf: Beide können vorliegen (`gruende_nebeneinander`); wie sie gewichtet werden, ist Ermessen (RS0122743).
* Ein Unternehmer mit 50 Millionen Euro Konzernumsatz kann bei einem Kartellverstoß mit bis zu 5 Millionen Euro bestraft werden, bei unrichtiger Anmeldung mit bis zu 500 000 Euro
  (`geldbusse_beispiele`).

## Nicht modelliert

* @nicht-modelliert 20004174/p29/abs2: Das Gesetz umschreibt das Unternehmen als wirtschaftliche Einheit; wer für sie haftet, rechnet `KartG.GeldbusseSchuldner`.
* @nicht-modelliert 20004174/p30/abs1: Wie schwer die Umstände wiegen, bestimmt das Gericht.
* @nicht-modelliert 20004174/p35/abs3: Zwangsgelder werden wie Geldbußen eingetrieben, siehe `KartG.GeldbusseSchuldner`.
* Die Gewichtung der Bemessungsgründe, die Höhe im Einzelfall, das Absehen wegen geringer Schuld, die Haftung der Muttergesellschaft und der Rechtsnachfolger, die Geldbuße gegen Verbände und die Einbringung
  (§ 29 Abs 3, §§ 31, 32: siehe `KartG.GeldbusseSchuldner`), die Anrechnung der Kronzeugenbehandlung (siehe `WettbG.Kronzeuge`), Verjährung (siehe `KartG.Verjaehrung`), Geldbußen im Verfahren vor
  der Bundeswettbewerbsbehörde (WettbG § 11a Abs 5: siehe `WettbG.Ermittlung`), die Feststellung der Zuwiderhandlung (§ 28: siehe `KartG.Abstellung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30, 35 KartG, OGH RS0134925, RS0124135, RS0122743, RS0120560, RS0134667, RS0119698 | `rahmen_zehnfach`, `hoechstbetrag_monoton`, `ohne_verschulden_unzulaessig`, `kleinere_buss_im_rahmen`, `gruende_nebeneinander`, `zwangsgeld_beispiele`

namespace AustrianLawLean.KartG.Geldbusse

open AustrianLawLean.AVG.Fristen

/-- § 29 Abs 1 KartG: Die Zuwiderhandlungen, für die das Kartellgericht Geldbußen verhängt. -/
inductive Zuwiderhandlung where
  /-- Z 1 lit a: Kartellverbot (§ 1). -/
  | kartellverbot
  /-- Z 1 lit a: Missbrauchsverbot (§ 5). -/
  | missbrauch
  /-- Z 1 lit a: Verbot von Vergeltungsmaßnahmen (§ 6). -/
  | vergeltung
  /-- Z 1 lit a: Durchführungsverbot (§ 17). -/
  | durchfuehrungsverbot
  /-- Z 1 lit b: Ein Auftrag nach § 16 wird nicht befolgt. -/
  | auftragNichtBefolgt
  /-- Z 1 lit c: Verpflichtungszusagen nach § 27 werden nicht eingehalten. -/
  | zusageNichtEingehalten
  /-- Z 1 lit d: Verstoß gegen Art 101 oder Art 102 AEUV. -/
  | unionsrecht
  /-- Z 2 lit a: Entscheidung (§ 19 Abs 3), Abstellungsentscheidung (§ 26, Unionsrecht) oder einstweilige Verfügung (§ 48) nicht befolgt. -/
  | entscheidungNichtBefolgt
  /-- Z 2 lit b: Unrichtige oder irreführende Angaben in der Anmeldung eines Zusammenschlusses (§ 9). -/
  | unrichtigeAnmeldung
  /-- Z 2 lit c: Amtshandlungen bei der Hausdurchsuchung nicht geduldet oder ein Siegel beschädigt oder abgelöst. -/
  | hausdurchsuchungBehindert
  deriving DecidableEq, Repr

/-- Der Rahmen der Geldbuße. -/
inductive Rahmen where
  /-- Höchstens 10 % des Gesamtumsatzes (§ 29 Abs 1 Z 1). -/
  | zehnProzent
  /-- Höchstens 1 % des Gesamtumsatzes (§ 29 Abs 1 Z 2). -/
  | einProzent
  deriving DecidableEq, Repr

/-- § 29 Abs 1 KartG: Der Rahmen je Zuwiderhandlung.
    * @key 20004174/p29/abs1 -/def rahmen : Zuwiderhandlung → Rahmen
  | .kartellverbot => .zehnProzent
  | .missbrauch => .zehnProzent
  | .vergeltung => .zehnProzent
  | .durchfuehrungsverbot => .zehnProzent
  | .auftragNichtBefolgt => .zehnProzent
  | .zusageNichtEingehalten => .zehnProzent
  | .unionsrecht => .zehnProzent
  | .entscheidungNichtBefolgt => .einProzent
  | .unrichtigeAnmeldung => .einProzent
  | .hausdurchsuchungBehindert => .einProzent

/-- § 29 Abs 1 KartG: Das Verschulden: Die Geldbuße setzt Vorsatz oder Fahrlässigkeit voraus. -/
inductive Verschulden where
  /-- Vorsätzlich. -/
  | vorsatz
  /-- Fahrlässig. -/
  | fahrlaessig
  /-- Weder vorsätzlich noch fahrlässig. -/
  | keines
  deriving DecidableEq, Repr

/-- § 29 Abs 1 KartG: Der Höchstbetrag der Geldbuße in Cent: 10 % oder 1 % des Gesamtumsatzes des vorausgegangenen Geschäftsjahrs, auf ganze Cent abgerundet.
    * @key 20004174/p29/abs1 -/def hoechstbetragCent (z : Zuwiderhandlung) (gesamtumsatzCent : Nat) : Nat :=
  match rahmen z with
  | .zehnProzent => gesamtumsatzCent / 10
  | .einProzent => gesamtumsatzCent / 100

/-- OGH RS0134925: Das für den Rahmen maßgebliche „vorangegangene“ Geschäftsjahr ist das dem Erlass der Entscheidung vorangegangene Geschäftsjahr (hier das Kalenderjahr vor dem Jahr der
    Entscheidung; Lesart). -/
def massgeblichesGeschaeftsjahr (entscheidungsjahr : Nat) : Nat := entscheidungsjahr - 1

/-- Das Ergebnis der Prüfung einer Geldbuße nach § 29 Abs 1 KartG. -/
inductive Ergebnis where
  /-- Keine Geldbuße zulässig: Es fehlt das Verschulden. -/
  | unzulaessig
  /-- Die Geldbuße liegt im Rahmen (höchstens der Höchstbetrag). -/
  | imRahmen
  /-- Die Geldbuße überschreitet den Höchstbetrag. -/
  | ueberHoechstbetrag
  deriving DecidableEq, Repr

/-- § 29 Abs 1 KartG: Prüfung einer Geldbuße von betragCent für die Zuwiderhandlung z bei Verschulden v und Gesamtumsatz gesamtumsatzCent. -/
def pruefe (z : Zuwiderhandlung) (v : Verschulden) (gesamtumsatzCent betragCent : Nat) : Ergebnis :=
  if v = .keines then .unzulaessig
  else if betragCent ≤ hoechstbetragCent z gesamtumsatzCent then .imRahmen
  else .ueberHoechstbetrag

/-- § 30 Abs 2 und 3 KartG: Die Umstände, die das Gesetz als Erschwerungs- und Milderungsgründe nennt (Aufzählung „insbesondere“; Eingabe des Aufrufers). -/
structure Umstaende where
  /-- Abs 2 Z 1: Schon früher wegen gleichartiger oder ähnlicher Zuwiderhandlung Geldbuße verhängt oder Zuwiderhandlung festgestellt. -/
  vorahndung : Bool := false
  /-- Abs 2 Z 2: Urheber, Anstifter oder führend beteiligt. -/
  urheberOderFuehrend : Bool := false
  /-- Abs 3 Z 1: Nur in untergeordneter Weise beteiligt. -/
  untergeordnet : Bool := false
  /-- Abs 3 Z 2: Die Rechtsverletzung aus eigenem beendet. -/
  ausEigenemBeendet : Bool := false
  /-- Abs 3 Z 3: Wesentlich zur Aufklärung beigetragen. -/
  aufklaerung : Bool := false
  /-- Abs 3 Z 4: Schaden ganz oder teilweise gutgemacht. -/
  schadensgutmachung : Bool := false
  deriving DecidableEq, Repr

/-- § 30 Abs 2 KartG: Ein Erschwerungsgrund liegt vor.
    * @key 20004174/p30/abs2 -/def Umstaende.erschwerend (u : Umstaende) : Bool := u.vorahndung || u.urheberOderFuehrend

/-- § 30 Abs 3 KartG: Ein Milderungsgrund liegt vor.
    * @key 20004174/p30/abs3 -/def Umstaende.mildernd (u : Umstaende) : Bool :=
  u.untergeordnet || u.ausEigenemBeendet || u.aufklaerung || u.schadensgutmachung

/-- § 35 Abs 1 KartG: Der Höchstbetrag des Zwangsgelds je Tag des Verzugs in Cent: 5 % des durchschnittlichen Tagesumsatzes (Jahresumsatz durch Zahl der Tage des Jahres), abgerundet. `tage` muss
    positiv sein (365 oder 366).
    * @key 20004174/p35/abs1/satz1 -/def zwangsgeldProTagCent (jahresumsatzCent tage : Nat) : Nat := jahresumsatzCent / (20 * tage)

/-- § 35 Abs 1 KartG: Der Höchstbetrag des Zwangsgelds für `verzugstage` Tage des Verzugs. -/
def zwangsgeldHoechstCent (jahresumsatzCent tage verzugstage : Nat) : Nat :=
  zwangsgeldProTagCent jahresumsatzCent tage * verzugstage

/-- § 35 Abs 2 KartG: Die endgültige Festsetzung ist noch möglich, solange nicht fünf Jahre seit dem Nachkommen vergangen sind (Lesart: bis einschließlich des Tags gleicher Zahl fünf Jahre
    danach).
    * @key 20004174/p35/abs2/satz2 -/def endgueltigFestsetzbar (nachgekommenAm heute : Tag) : Bool :=
  decide (heute ≤ (plusJahre (Datum.ofTag nachgekommenAm) 5).toTag)

/-- Die zwei Rahmen unterscheiden sich um den Faktor 10 (bis auf Rundung): Der Höchstbetrag bei 10 % ist mindestens das Zehnfache des Höchstbetrags bei 1 %, und höchstens um 9 Cent mehr. -/
theorem rahmen_zehnfach (u : Nat) : 10 * (u / 100) ≤ u / 10 ∧ u / 10 ≤ 10 * (u / 100) + 9 := by
  omega

/-- Monotonie: Je höher der Gesamtumsatz, desto höher der Höchstbetrag (bei gleicher Zuwiderhandlung). -/
theorem hoechstbetrag_monoton (z : Zuwiderhandlung) (u u' : Nat) (h : u ≤ u') : hoechstbetragCent z u ≤ hoechstbetragCent z u' := by
  cases z <;> simp only [hoechstbetragCent, rahmen] <;> omega

/-- Ohne Verschulden gibt es keine Geldbuße, wie hoch auch der Rahmen ist. -/
theorem ohne_verschulden_unzulaessig (z : Zuwiderhandlung) (u b : Nat) : pruefe z .keines u b = .unzulaessig := by
  simp [pruefe]

/-- Eine Geldbuße im Rahmen bleibt im Rahmen, wenn sie sinkt: Ist die Geldbuße `b` im Rahmen und `b' ≤ b`, so ist es auch `b'` (bei gleichem Verschulden). -/
theorem kleinere_buss_im_rahmen (z : Zuwiderhandlung) (v : Verschulden) (u b b' : Nat) (h : pruefe z v u b = .imRahmen) (hb : b' ≤ b) :
    pruefe z v u b' = .imRahmen := by
  unfold pruefe at h ⊢
  by_cases hv : v = .keines
  · simp [hv] at h
  · by_cases hh : b ≤ hoechstbetragCent z u
    · have : b' ≤ hoechstbetragCent z u := Nat.le_trans hb hh
      simp [hv, this]
    · simp [hv, hh] at h

/-- Beispiele für die Höchstbeträge: 50 Millionen Euro Gesamtumsatz (5 000 000 000 Cent): Kartellverbot höchstens 5 Millionen Euro, unrichtige Anmeldung höchstens 500 000 Euro. Eine
    Geldbuße von genau dem Höchstbetrag ist im Rahmen, ein Cent mehr nicht; ohne Verschulden unzulässig. -/
theorem geldbusse_beispiele :
    hoechstbetragCent .kartellverbot 5000000000 = 500000000 ∧
    hoechstbetragCent .unrichtigeAnmeldung 5000000000 = 50000000 ∧
    pruefe .kartellverbot .vorsatz 5000000000 500000000 = .imRahmen ∧
    pruefe .kartellverbot .fahrlaessig 5000000000 500000001 = .ueberHoechstbetrag ∧
    pruefe .unrichtigeAnmeldung .vorsatz 5000000000 500000000 = .ueberHoechstbetrag ∧
    pruefe .kartellverbot .keines 5000000000 1 = .unzulaessig ∧
    massgeblichesGeschaeftsjahr 2027 = 2026 := by
  decide

/-- Jeder Zuwiderhandlung ist ein Rahmen zugeordnet; beide Rahmen kommen vor, und die Zuordnung folgt § 29 Abs 1: Durchführungsverbot und Kartellverbot 10 %, unrichtige Anmeldung 1 %. -/
theorem rahmen_beispiele :
    rahmen .durchfuehrungsverbot = .zehnProzent ∧ rahmen .kartellverbot = .zehnProzent ∧ rahmen .unionsrecht = .zehnProzent ∧
    rahmen .unrichtigeAnmeldung = .einProzent ∧ rahmen .hausdurchsuchungBehindert = .einProzent ∧ rahmen .entscheidungNichtBefolgt = .einProzent := by
  decide

/-- Beispiel zu § 30: Ein führend beteiligtes Unternehmen, das den Schaden gutmacht, hat einen Erschwerungs- und einen Milderungsgrund zugleich; das Gesetz verrechnet sie nicht. -/
theorem gruende_nebeneinander :
    ({ urheberOderFuehrend := true, schadensgutmachung := true } : Umstaende).erschwerend = true ∧
    ({ urheberOderFuehrend := true, schadensgutmachung := true } : Umstaende).mildernd = true ∧
    ({} : Umstaende).erschwerend = false ∧ ({} : Umstaende).mildernd = false := by
  decide

/-- Beispiele zum Zwangsgeld (§ 35): Jahresumsatz 73 Millionen Euro (7 300 000 000 Cent) bei 365 Tagen: 200 000 Euro Tagesumsatz, 5 % davon sind 10 000 Euro je Tag (1 000 000 Cent); für 30 Tage
    Verzug höchstens 300 000 Euro. Die endgültige Festsetzung ist bis fünf Jahre nach dem Nachkommen möglich: Nachkommen am 15. März 2027, bis 15. März 2032. -/
theorem zwangsgeld_beispiele :
    zwangsgeldProTagCent 7300000000 365 = 1000000 ∧
    zwangsgeldHoechstCent 7300000000 365 30 = 30000000 ∧
    endgueltigFestsetzbar (tagNr 2027 3 15) (tagNr 2032 3 15) = true ∧
    endgueltigFestsetzbar (tagNr 2027 3 15) (tagNr 2032 3 16) = false := by
  decide

end AustrianLawLean.KartG.Geldbusse
