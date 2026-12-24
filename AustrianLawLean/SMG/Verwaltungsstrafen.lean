import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Register
import AustrianLawLean.SMG.Drogenausgangsstoffe
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungsstrafbestimmungen (§§ 44, 44a SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 44 (`NOR40193989`),
§ 44a (`NOR40193991`); beide in diesem Wortlaut seit dem 1. August 2017 (§ 47 Abs 17). Frühere Fassungen (`NOR40103154`,
`NOR40176838`) sind nicht modelliert.

Zitate:
* **§ 44 SMG:**
  * § 44 Abs 1 Z 1: „den §§ 5 bis 7 oder 9 Abs. 1 oder einer nach § 10 erlassenen Verordnung, oder“
  * § 44 Abs 1 Z 2: „den §§ 15 Abs. 5 erster Satz oder 16 Abs. 5 hinsichtlich der Verschwiegenheitspflicht, oder“
  * § 44 Abs 1 Z 3: „den §§ 18 oder 20 oder 25 Abs. 8 oder 26 Abs. 5 zuwiderhandelt,“
  * § 44 Abs 1 Schlussteil: „begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung.“
  * § 44 Abs 2 Satz 1: „Wer der Verordnung (EG) Nr. 273/2004 zuwiderhandelt, indem er“
  * § 44 Abs 2 Z 1: „entgegen Art. 3 Abs. 1 dem Bundesministerium für Gesundheit keinen Verantwortlichen benennt, obwohl er beabsichtigt, einen Drogenausgangsstoff der Kategorie 1 des Anhangs I in Verkehr zu bringen,“
  * § 44 Abs 2 Z 2: „ohne dass die Voraussetzungen gemäß Art. 6 vorliegen, entgegen Art. 3 Abs. 1 dem Bundesministerium für Gesundheit keinen Verantwortlichen benennt, obwohl er beabsichtigt, einen Drogenausgangsstoff der Kategorie 2 des Anhangs I in Verkehr zu bringen,“
  * § 44 Abs 2 Z 3: „entgegen Art. 3 Abs. 2 einen Drogenausgangsstoff der Kategorie 1 des Anhangs I ohne Erlaubnis oder ohne Sondererlaubnis besitzt oder in Verkehr bringt,“
  * § 44 Abs 2 Z 4: „entgegen Art. 3 Abs. 3 einen Drogenausgangsstoff der Kategorie 1 des Anhangs I an eine Person abgibt, die nicht über eine Erlaubnis zum Besitz dieses Drogenausgangsstoffes verfügt oder keine Kundenerklärung nach Art. 4 Abs. 1 unterzeichnet hat,“
  * § 44 Abs 2 Z 5: „entgegen Art. 3 Abs. 6 ohne vorherige Registrierung oder Sonderregistrierung einen Drogenausgangsstoff der Kategorie 2 des Anhangs I in Verkehr bringt,“
  * § 44 Abs 2 Z 6: „entgegen Art. 3 Abs. 6 ohne vorherige Registrierung oder Sonderregistrierung einen Drogenausgangsstoff der Unterkategorie 2A des Anhangs I zur Verwendung in Besitz nimmt,“
  * § 44 Abs 2 Z 7: „entgegen Art. 3 Abs. 6a einen Drogenausgangsstoff der Unterkategorie 2A des Abhangs I an eine Person abgibt, die nicht beim Bundesministerium für Gesundheit registriert ist oder die keine Kundenerklärung nach Art. 4 Abs. 1 unterzeichnet hat,“
  * § 44 Abs 2 Z 8 Satz 1: „bei der Belieferung mit einem Drogenausgangsstoff der Kategorie 1 oder 2 des Anhangs I“
  * § 44 Abs 2 Z 8 lit a: „keine Kundenerklärung gemäß Art. 4 Abs. 1 oder 2 einholt oder“
  * § 44 Abs 2 Z 8 lit b: „eine Kundenerklärung gemäß Art. 4 Abs. 2 akzeptiert, ohne dass die Voraussetzungen dafür vorliegen,“
  * § 44 Abs 2 Z 9: „hinsichtlich Drogenausgangsstoffen der Kategorie 1 des Anhangs 1 Transportvorgänge entgegen Art. 4 Abs. 3 veranlasst“
  * § 44 Abs 2 Z 10: „die Dokumentationspflicht gemäß Art. 5 hinsichtlich eines Vorgangs, der zum Inverkehrbringen eines Drogenausgangsstoffes der Kategorie 1 oder 2 des Anhangs I führt, verletzt,“
  * § 44 Abs 2 Z 11: „die Kennzeichnungspflicht gemäß Art. 7 hinsichtlich eines Drogenausgangsstoffes der Kategorie 1 oder 2 des Anhangs I verletzt,“
  * § 44 Abs 2 Z 12: „die Meldepflicht hinsichtlich ungewöhnlicher Bestellungen von Drogenausgangsstoffen gemäß Art. 8 Abs. 1 verletzt,“
  * § 44 Abs 2 Z 13: „die Auskunftspflicht über die Vorgänge mit Drogenausgangsstoffen gemäß Art. 8 Abs. 2 in Verbindung mit Art. 9 Abs. 1 der Delegierten Verordnung (EU) 2015/1011 verletzt oder dieser Auskunftspflicht entgegen Art. 10 Abs. 1 oder 3 der Durchführungsverordnung (EU) 2015/1013 nicht fristgerecht nachkommt,“
  * § 44 Abs 2 Z 14: „personenbezogene Daten entgegen Art. 8 Abs. 4 offenlegt,“
  * § 44 Abs 2 Schlussteil: „begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung.“
  * § 44 Abs 3 Satz 1: „Wer der Verordnung (EG) Nr. 111/2005 zuwiderhandelt, indem er“
  * § 44 Abs 3 Z 1: „die Dokumentationspflicht gemäß Art. 3 oder 4 im Zusammenhang mit der Einfuhr oder Ausfuhr eines Drogenausgangsstoffes oder einem Vermittlungsgeschäft mit einem solchen verletzt,“
  * § 44 Abs 3 Z 2: „die Kennzeichnungspflicht gemäß Art. 5 hinsichtlich eines Drogenausgangsstoffes verletzt,“
  * § 44 Abs 3 Z 3: „entgegen Art. 6 Abs. 1 einen Drogenausgangsstoff der Kategorie 1 des Anhangs ohne Erlaubnis ein- oder ausführt oder damit ein Vermittlungsgeschäft betreibt,“
  * § 44 Abs 3 Z 4: „entgegen Art. 7 Abs. 1 einen Drogenausgangsstoff der Kategorie 2 des Anhangs ohne Registrierung ein- oder ausführt oder damit ein Vermittlungsgeschäft betreibt,“
  * § 44 Abs 3 Z 5: „entgegen Art. 7 Abs. 1 einen Drogenausgangsstoff der Kategorie 3 des Anhangs ohne Registrierung ausführt,“
  * § 44 Abs 3 Z 6: „der Nachweispflicht gemäß Art. 8 Abs. 1 oder der Auskunftspflicht gemäß Art. 8 Abs. 1 der Delegierten Verordnung (EU) 2015/1011 im Zusammenhang mit der Durchfuhrkontrolle eines Drogenausgangsstoffes nicht nachkommt,“
  * § 44 Abs 3 Z 7: „die Meldepflicht hinsichtlich ungewöhnlicher Bestellungen oder Vorgänge gemäß Art. 9 Abs. 1 verletzt,“
  * § 44 Abs 3 Z 8: „die Auskunftspflicht betreffend die Ausfuhr und Einfuhr von Drogenausgangsstoffen sowie Vermittlungsgeschäfte mit solchen gemäß Art. 9 Abs. 2 in Verbindung mit Art. 9 Abs. 2 bis 5 der Delegierten Verordnung (EU) 2015/1011 verletzt oder dieser Auskunftspflicht entgegen Art. 10 Abs. 2 oder 3 der Durchführungsverordnung (EU) 2015/1013 nicht fristgerecht nachkommt,“
  * § 44 Abs 3 Z 9: „einen Drogenausgangsstoff entgegen Art. 12 ohne Ausfuhrgenehmigung ausführt,“
  * § 44 Abs 3 Z 10: „einen Drogenausgangsstoff der Kategorie 1 des Anhangs entgegen Art. 20 ohne Einfuhrgenehmigung einführt,“
  * § 44 Abs 3 Schlussteil: „begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung.“
  * § 44 Abs 4 Satz 1: „Wer der Delegierten Verordnung (EU) 2015/1011 zuwiderhandelt, indem er“
  * § 44 Abs 4 Z 1 Satz 1: „als Wirtschaftsbeteiligter entgegen Art. 3 Abs. 1 oder Art. 5 Abs. 1“
  * § 44 Abs 4 Z 1 lit a: „der Verpflichtung zur Änderungsmeldung in Bezug auf den verantwortlichen Beauftragten nicht nachkommt oder“
  * § 44 Abs 4 Z 1 lit b: „den verantwortlichen Beauftragten nicht mit der zur Erfüllung seiner Aufgaben erforderlichen Befugnis zur Vertretung und Entscheidung betraut,“
  * § 44 Abs 4 Z 2: „als verantwortlicher Beauftragter seinen Aufgaben gemäß Art. 3 oder Abs. 5 nicht nachkommt,“
  * § 44 Abs 4 Schlussteil: „begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung.“
  * § 44 Abs 4a Satz 1: „Wer der Durchführungsverordnung (EU) 2015/1013 zuwiderhandelt, indem er“
  * § 44 Abs 4a Z 1: „entgegen Art. 6 als Inhaber einer Erlaubnis gemäß Art. 6 Abs. 1 der Verordnung (EG) Nr. 111/2005 im Falle nachträglicher Änderungen hinsichtlich der im Erlaubnisantrag genannten Informationen seiner Verpflichtung zur Meldung der Änderungen nicht fristgerecht nachkommt,“
  * § 44 Abs 4a Z 2: „als Inhaber einer Erlaubnis gemäß Art. 6 Abs. 1 der Verordnung (EG) Nr. 111/2005 nach Ablauf ihrer Gültigkeit oder nach ihrem Widerruf entgegen Art. 7 Abs. 1 der Verpflichtung zur Rückgabe der Erlaubnis an das Bundesministerium für Gesundheit nicht nachkommt,“
  * § 44 Abs 4a Z 3: „als Ausführer von Drogenausgangsstoffen, für die eine Ausfuhrgenehmigung erforderlich ist, seiner Verpflichtung zur Aufbewahrung der Ausfuhrgenehmigung gemäß Art. 11 Abs. 2 oder seiner Verpflichtung zur Rückübermittlung der Ausfuhrgenehmigung gemäß Art. 11 Abs. 10 nicht nachkommt,“
  * § 44 Abs 4a Z 4: „als Einführer von Drogenausgangsstoffen, für die eine Einfuhrgenehmigung erforderlich ist, seiner Verpflichtung zur Rückübermittlung oder zur Aufbewahrung der Einfuhrgenehmigung gemäß Art. 11 Abs. 3 nicht nachkommt,“
  * § 44 Abs 4a Schlussteil: „begeht, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung.“
  * § 44 Abs 5 Satz 1: „Wer eine Verwaltungsübertretung gemäß Abs. 1 bis 4a begeht, ist von der Bezirksverwaltungsbehörde, ausgenommen in den Fällen des § 44a, mit Geldstrafe bis zu 36 300 Euro, im Nichteinbringungsfall mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
  * § 44 Abs 5 Satz 2: „Im Straferkenntnis gemäß Abs. 1 Z 1 kann auf den Verfall der den Gegenstand der strafbaren Handlung bildenden Sachen erkannt werden.“
  * § 44 Abs 5 Satz 3: „In berücksichtigungswürdigen Fällen ist der Erlös der für verfallen erklärten Sachen dem Eigentümer auszufolgen.“
* **§ 44a SMG:**
  * § 44a: „Wer in Ausübung des ärztlichen Berufes gegen eine nach § 10 erlassene Verordnung verstößt, indem er einer im Rahmen der Opioid-Substitutionsbehandlung bestehenden Dokumentationspflicht oder Auskunftspflicht gegenüber dem amtsärztlichen Dienst der Gesundheitsbehörde nicht nachkommt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 3600 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: Rechtssätze zu § 44 (0 Treffer), § 44a (0 Treffer). VwGH, VfGH und
Landesverwaltungsgerichte nicht abgefragt.

## Spannungen

Keine. § 21 Abs 1 nennt Ziffern des § 44 Abs 2 in alter Zählung; das ist ein Verweisfehler im Text (Fehlerseite zu § 21
Abs 1), keine Spannung zur Rechtsprechung. Dieses Modul modelliert § 44 nach dem heutigen Wortlaut.

## Befunde

* **Ein Tatbestandstyp mit einer Tabelle (`smg44Ziffern`):** Abs 1 hat drei Ziffern, Abs 2 vierzehn, Abs 3 zehn, Abs 4
  zwei und Abs 4a vier. Was jede Ziffer beschreibt, steht in den Zitaten; ob eine Tat sie erfüllt, ist Eingabewert (die
  Verordnungen und Unionsakte sind nicht modelliert).
* **Keine Verwaltungsübertretung neben einem Gerichtsdelikt (`smg44Subsidiaritaet`).** § 44a enthält diese Klausel nicht.
* **§ 44a (`smg44aAusnahme`):** Nur bei Ausübung des ärztlichen Berufs, nur für Dokumentations- und Auskunftspflichten in
  der Opioid-Substitutionsbehandlung; dafür höchstens 3 600 Euro. Eine Ersatzfreiheitsstrafe nennt § 44a nicht (dafür
  gilt das VStG, § 16).
* **Verfall nur bei Abs 1 Z 1 (`smg44Verfall`):** als Kann-Bestimmung; der Erlös geht „in berücksichtigungswürdigen Fällen“
  an den Eigentümer.

**Annahmen:** Die Meldung an das Suchtmittelregister richtet sich nach § 24a Abs 2a (`Register.straferkenntnisMelden`).

## Nicht modelliert

* @nicht-modelliert p44/abs1/satz1: Einleitung des Tatbestands
* @nicht-modelliert p44/abs1/z1: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs1/z2: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs1/z3: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/satz1: Einleitung des Tatbestands (Unionsakt); welche Tat die Ziffer erfüllt, ist Eingabewert
* @nicht-modelliert p44/abs2/z1: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z2: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z3: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z4: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z5: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z6: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z7: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z8/satz1: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z8/lita: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z8/litb: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z9: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z10: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z11: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z12: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z13: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs2/z14: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/satz1: Einleitung des Tatbestands (Unionsakt); welche Tat die Ziffer erfüllt, ist Eingabewert
* @nicht-modelliert p44/abs3/z1: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z2: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z3: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z4: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z5: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z6: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z7: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z8: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z9: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs3/z10: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4/satz1: Einleitung des Tatbestands (Unionsakt); welche Tat die Ziffer erfüllt, ist Eingabewert
* @nicht-modelliert p44/abs4/z1/satz1: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4/z1/lita: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4/z1/litb: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4/z2: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4a/satz1: Einleitung des Tatbestands (Unionsakt); welche Tat die Ziffer erfüllt, ist Eingabewert
* @nicht-modelliert p44/abs4a/z1: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4a/z2: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4a/z3: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* @nicht-modelliert p44/abs4a/z4: Tatbild; ob es erfüllt ist, ist Eingabewert, die Ziffer zählt `ziffern`
* Die Pflichten, gegen die verstoßen wird, soweit sie in Verordnungen und Unionsakten stehen; das Verwaltungsstrafverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 44a SMG | `smg44Subsidiaritaet`, `smg44aAusnahme`

namespace AustrianLawLean.SMG.Verwaltungsstrafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SMG.Register (Absatz44 straferkenntnisMelden)

/-- Eine Ziffer des § 44 (Abs 1 bis 4a). -/
structure Stelle where
  absatz : Absatz44
  ziffer : Nat
  deriving DecidableEq, Repr

/-- Die höchste Ziffer je Absatz. -/
def ziffern : Absatz44 → Nat
  | .abs1 => 3
  | .abs2 => 14
  | .abs3 => 10
  | .abs4 => 2
  | .abs4a => 4
  | .andere => 0

/-- Steht die Ziffer in § 44? -/
def gibtEs (s : Stelle) : Bool := decide (1 ≤ s.ziffer) && decide (s.ziffer ≤ ziffern s.absatz)

/-- Begeht, wer den Verstoß der Stelle setzt, eine Verwaltungsübertretung? Nur wenn die Tat keinen Tatbestand einer
    gerichtlich strafbaren Handlung bildet. `erfuellt` ist die Wertung, dass die Tat unter die Ziffer fällt.

    * @key p44/abs1/s1
    * @key p44/abs2/s1
    * @key p44/abs3/s1
    * @key p44/abs4/s1
    * @key p44/abs4a/s1 -/
def uebertretung (s : Stelle) (erfuellt : Wertung) (gerichtlichStrafbar : Wertung) : Wertung :=
  if gibtEs s then erfuellt.und gerichtlichStrafbar.nicht else .nein

/-- Die Rahmenfolgen für eine Übertretung. -/
structure Rahmen where
  /-- Höchste Geldstrafe in Euro. -/
  hoechsteGeldstrafeEuro : Nat
  /-- Im SMG bestimmte höchste Ersatzfreiheitsstrafe in Tagen; `none`: das SMG nennt keine. -/
  ersatzfreiheitsstrafeTage : Option Nat
  deriving DecidableEq, Repr

/-- § 44a: Verstoß gegen Dokumentations- oder Auskunftspflichten der Opioid-Substitution beim Arzt.

    * @key p44a/t1 -/
def faellt44a (aerztlicherBeruf substitutionsDokumentationOderAuskunft gegenueberAmtsarzt : Bool) : Bool :=
  aerztlicherBeruf && substitutionsDokumentationOderAuskunft && gegenueberAmtsarzt

/-- § 44 Abs 5 Satz 1 und § 44a: die Höchststrafe. Sechs Wochen sind 42 Tage.

    * @key p44/abs5/satz1
    * @key p44a/t1 -/
def rahmen (faellt44a : Bool) : Rahmen :=
  if faellt44a then ⟨3600, none⟩ else ⟨36300, some 42⟩

/-- § 44 Abs 5 Satz 2: Kann auf Verfall erkannt werden? Nur im Straferkenntnis nach Abs 1 Z 1.

    * @key p44/abs5/satz2 -/
def verfallMoeglich (s : Stelle) : Bool := s.absatz == .abs1 && s.ziffer == 1

/-- § 44 Abs 5 Satz 3: Ist der Erlös der verfallenen Sachen dem Eigentümer auszufolgen?

    * @key p44/abs5/satz3 -/
def erloesAnEigentuemer (verfallen : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  if verfallen then beruecksichtigungswuerdig else .nein

/-- § 24a Abs 2a: Ist das rechtskräftige Straferkenntnis dem Suchtmittelregister zu melden? -/
def meldung (tag : Datum) (s : Stelle) (rechtskraeftig : Bool) : Option Bool :=
  straferkenntnisMelden tag s.absatz s.ziffer rechtskraeftig

/-- Anlass für eine Sicherstellung nach § 21 Abs 1: nur Ziffern der Abs 2 und 3. -/
def anlass (s : Stelle) : Option Drogenausgangsstoffe.Anlass :=
  match s.absatz with
  | .abs2 => some (.paragraf44Abs2 s.ziffer)
  | .abs3 => some (.paragraf44Abs3 s.ziffer)
  | _ => none

/-- § 44 am Tag der Tat: vor dem 1. August 2017 keine Antwort. -/
def ergebnis (tag : Datum) (s : Stelle) (erfuellt gerichtlich : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2017 tag (uebertretung s erfuellt gerichtlich)

/-! ## Sätze -/

/-- Die Zahl der Ziffern je Absatz und die Grenzen. -/
theorem smg44Ziffern :
    [Absatz44.abs1, .abs2, .abs3, .abs4, .abs4a].map ziffern = [3, 14, 10, 2, 4] ∧
    gibtEs ⟨.abs1, 0⟩ = false ∧ gibtEs ⟨.abs1, 3⟩ = true ∧ gibtEs ⟨.abs1, 4⟩ = false ∧
    gibtEs ⟨.andere, 1⟩ = false := by decide

/-- Ein Gerichtsdelikt verdrängt die Übertretung. -/
theorem smg44Subsidiaritaet :
    uebertretung ⟨.abs2, 3⟩ .ja .ja = .nein ∧ uebertretung ⟨.abs2, 3⟩ .ja .nein = .ja ∧
    uebertretung ⟨.abs2, 3⟩ .ja .offen = .offen ∧ uebertretung ⟨.abs2, 15⟩ .ja .nein = .nein ∧
    ergebnis ⟨2017, 7, 31⟩ ⟨.abs1, 1⟩ .ja .nein = none ∧
    ergebnis ⟨2017, 8, 1⟩ ⟨.abs1, 1⟩ .ja .nein = some .ja := by decide

/-- Der niedrigere Rahmen nur für den Arzt mit diesen Pflichten. -/
theorem smg44aAusnahme :
    faellt44a true true true = true ∧ faellt44a false true true = false ∧
    faellt44a true false true = false ∧ faellt44a true true false = false ∧
    rahmen true = ⟨3600, none⟩ ∧ rahmen false = ⟨36300, some 42⟩ := by decide

/-- Verfall nur bei Abs 1 Z 1. -/
theorem smg44Verfall :
    verfallMoeglich ⟨.abs1, 1⟩ = true ∧ verfallMoeglich ⟨.abs1, 2⟩ = false ∧ verfallMoeglich ⟨.abs2, 1⟩ = false ∧
    erloesAnEigentuemer true .ja = .ja ∧ erloesAnEigentuemer false .ja = .nein ∧
    erloesAnEigentuemer true .nein = .nein := by decide

/-- Meldung und Sicherstellungsanlass folgen der Stelle. -/
theorem smg44Folgen :
    meldung ⟨2026, 12, 24⟩ ⟨.abs1, 1⟩ true = some true ∧ meldung ⟨2026, 12, 24⟩ ⟨.abs1, 2⟩ true = some false ∧
    meldung ⟨2026, 12, 24⟩ ⟨.abs4a, 1⟩ true = some false ∧ anlass ⟨.abs2, 3⟩ = some (.paragraf44Abs2 3) ∧
    anlass ⟨.abs3, 9⟩ = some (.paragraf44Abs3 9) ∧ anlass ⟨.abs1, 1⟩ = none := by decide

/-- Die Höchststrafe am Tag der Tat; vor dem 1. August 2017 keine Antwort. -/
def rahmenAm (tag : Datum) (faellt44a : Bool) : Option Rahmen := Geltung.ab Geltung.ab2017 tag (rahmen faellt44a)

/-- Stichtag des Strafrahmens. -/
theorem smg44RahmenStichtag :
    rahmenAm ⟨2017, 7, 31⟩ false = none ∧ rahmenAm ⟨2017, 8, 1⟩ false = some ⟨36300, some 42⟩ := by decide

end AustrianLawLean.SMG.Verwaltungsstrafen
