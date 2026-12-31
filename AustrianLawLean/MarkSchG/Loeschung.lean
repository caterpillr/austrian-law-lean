import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MarkSchG.Verfall
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Löschung einer Marke aus älteren Rechten und aus Amtsgründen (§§ 29, 30 bis 33 MSchG)

Wann jemand die Löschung einer Marke beantragen kann: aus einer älteren Marke, aus einer Agentenmarke, aus einem nicht registrierten
Zeichen, aus Name oder Firma, aus Herkunftsangaben, Werk oder Muster und aus Amtsgründen. Der Verfall steht in `Verfall`, die
Bösgläubigkeit in `Schutz`.

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 29 (`NOR40113521`), § 30 (`NOR40209574`), § 30a (`NOR40209575`), § 31 (`NOR40209576`), § 32 (`NOR40209577`), § 32a (`NOR40209595`), § 32b (`NOR40209596`), § 32c (`NOR40209597`), § 33 (`NOR40209578`).

Zitate:
* **§ 29 MSchG:**
  * § 29 Abs 1 Satz 1: „Die Marke ist zu löschen“
  * § 29 Abs 1 Z 1: „auf Antrag des Inhabers;“
  * § 29 Abs 1 Z 2: „wenn die Registrierung nicht rechtzeitig erneuert worden ist (§ 19);“
  * § 29 Abs 1 Z 3: „wenn das Markenrecht aus anderen als den unter Z 1 und 2 angeführten Gründen erloschen ist;“
  * § 29 Abs 1 Z 4: „auf Grund einer rechtskräftigen Entscheidung, mit der eine Registrierung wegen eines Widerspruchs aufgehoben wurde;“
  * § 29 Abs 1 Z 5: „auf Grund einer rechtskräftigen Entscheidung, mit der einem bei der Nichtigkeitsabteilung gestellten Löschungsantrag stattgegeben wurde.“
  * § 29 Abs 2: „Die Löschung ist im Markenregister (§ 17) einzutragen und zu veröffentlichen.“
* **§ 30 MSchG:**
  * § 30 Abs 1 Satz 1: „Der Inhaber einer früher angemeldeten Marke kann die Löschung einer Marke beantragen, sofern entweder“
  * § 30 Abs 1 Z 1: „die beiden Marken und die Waren oder Dienstleistungen, für die die Marken eingetragen sind, gleich sind, oder“
  * § 30 Abs 1 Z 2: „die beiden Marken und die Waren oder Dienstleistungen, für die die Marken eingetragen sind, gleich oder ähnlich sind und dadurch für das Publikum die Gefahr von Verwechslungen besteht, die die Gefahr einschließt, dass die Marke mit der älteren Marke gedanklich in Verbindung gebracht würde.“
  * § 30 Abs 2 Satz 1: „Der Inhaber einer früher angemeldeten Marke, die im Inland bekannt ist, kann die Löschung einer Marke auch beantragen, sofern die beiden Marken gleich oder ähnlich sind, unabhängig davon, ob die Waren oder Dienstleistungen gleich oder ähnlich oder nicht ähnlich sind und sofern die Benutzung der jüngeren Marke die Unterscheidungskraft oder die Wertschätzung der bekannten Marke ohne rechtfertigenden Grund in unlauterer Weise ausnutzen oder beeinträchtigen würde.“
  * § 30 Abs 2 Satz 2: „Die Bekanntheit der älteren Marke muss spätestens am Tag der Anmeldung der jüngeren Marke, gegebenenfalls am prioritäts- oder zeitrangbegründenden Tag, vorgelegen sein.“
  * § 30 Abs 2a: „Wenn der Löschungsantrag gemäß Abs. 1 oder 2 auf eine Anmeldung gestützt ist, kann dem Antrag nur vorbehaltlich der Markenregistrierung stattgegeben werden.“
  * § 30 Abs 3 Satz 1: „Anträge nach Abs. 1 oder 2 sind abzuweisen, wenn der Antragsteller die Benutzung der jüngeren eingetragenen Marke während eines Zeitraumes von fünf aufeinanderfolgenden Jahren in Kenntnis dieser Benutzung geduldet hat.“
  * § 30 Abs 3 Satz 2: „Dies gilt nur für die Waren oder Dienstleistungen, für die die jüngere Marke benutzt worden ist, und auch nur dann, wenn die Anmeldung der jüngeren Marke nicht bösgläubig vorgenommen worden ist.“
  * § 30 Abs 4: „Wird ein Löschungsantrag gemäß Abs. 2 auf eine ältere Unionsmarke gestützt, so ist anstelle der Bekanntheit im Inland die Bekanntheit in der Europäischen Union nachzuweisen.“
  * § 30 Abs 5: „Anträge nach Abs. 1 oder 2 sind abzuweisen, wenn die ältere Marke aus den Gründen des § 4 Abs. 1 Z 3, 4 oder 5 bei einer Antragstellung zum Zeitpunkt der Anmeldung oder am Prioritätstag der jüngeren Marke gelöscht bzw. nichtig erklärt werden könnte und nicht bis zu diesem Zeitpunkt Unterscheidungskraft im Sinne des § 33 Abs. 2 erworben hat oder wenn die ältere Marke bis zu diesem Zeitpunkt keine hinreichende Unterscheidungskraft erworben hat, um zu einer Verwechslungsgefahr gemäß Abs. 1 zu führen.“
  * § 30 Abs 6 Satz 1: „Anträge nach Abs. 1 oder 2 sind abzuweisen, wenn die ältere Marke für die jeweiligen Waren oder Dienstleistungen vor dem Tag dieser Antragstellung im Sinne des § 33a Abs. 1 ohne berechtigte Gründe nicht benutzt wurde und bei der Antragstellung die Fünfjahresfrist gemäß § 33a Abs. 1a oder 1b vorüber ist.“
  * § 30 Abs 6 Satz 2: „Wenn diese Fünfjahresfrist bereits am Anmelde- oder Prioritätstag der später angemeldeten Marke vorüber ist, hat der Inhaber der älteren Marke zusätzlich den Nachweis zu erbringen, dass die Marke in den fünf Jahren vor dem Anmelde- oder Prioritätstag der später angemeldeten Marke ernsthaft benutzt worden ist oder berechtigte Gründe für die Nichtbenutzung vorlagen.“
  * § 30 Abs 6 Satz 3: „Hinsichtlich Unionsmarken ist die ernsthafte Benutzung nach Art. 18 Verordnung (EU) 2017/1001 zu beurteilen.“
* **§ 30a MSchG:**
  * § 30a Abs 1: „Bewirkt der Agent oder Vertreter dessen, der im Inland oder im Ausland durch Registrierung oder Benutzung ein Markenrecht erworben hat, ohne dessen Zustimmung die Eintragung dieser Marke auf seinen eigenen Namen, so kann der Inhaber die Löschung dieser Marke beantragen, es sei denn, der Agent oder Vertreter rechtfertigt seine Handlungsweise.“
  * § 30a Abs 2: „Anstelle der Löschung der Marke nach Abs. 1 kann der Antragsteller die Übertragung auf ihn beantragen.“
  * § 30a Abs 3: „Wenn der Antrag auf eine registrierte Marke gestützt ist, gilt § 30 Abs. 6 sinngemäß.“
* **§ 31 MSchG:**
  * § 31 Abs 1: „Die Löschung einer Marke kann begehren, wer nachweist, daß das von ihm für dieselben oder für ähnliche Waren oder Dienstleistungen geführte nichtregistrierte Zeichen bereits zur Zeit der Anmeldung der angefochtenen, seinem nichtregistrierten Zeichen gleichen oder ähnlichen Marke innerhalb beteiligter Verkehrskreise als Kennzeichen der Waren oder Dienstleistungen seines Unternehmens gegolten hat, es sei denn, die Marke wurde vom Markeninhaber mindestens ebenso lange unregistriert geführt, wie vom Unternehmen des Antragstellers.“
  * § 31 Abs 2 Satz 1: „Der Antrag ist abzuweisen, wenn der Antragsteller die Benutzung der eingetragenen Marke während eines Zeitraumes von fünf aufeinanderfolgenden Jahren in Kenntnis dieser Benutzung geduldet hat.“
  * § 31 Abs 2 Satz 2: „Dies gilt nur für die Waren und Dienstleistungen, für die die eingetragene Marke benutzt worden ist, und auch nur dann, wenn die Anmeldung der eingetragenen Marke nicht bösgläubig vorgenommen worden ist.“
* **§ 32 MSchG:**
  * § 32 Abs 1: „Ein Unternehmer kann die Löschung einer Marke begehren, wenn sein Name, seine Firma oder die besondere Bezeichnung seines Unternehmens oder eine diesen Bezeichnungen ähnliche Bezeichnung ohne seine Zustimmung als Marke oder als Bestandteil einer Marke registriert worden ist (§ 12) und wenn die Benutzung der Marke geeignet wäre, im geschäftlichen Verkehr die Gefahr von Verwechslungen mit einem der vorerwähnten Unternehmenskennzeichen des Antragstellers hervorzurufen.“
  * § 32 Abs 2 Satz 1: „Der Antrag ist abzuweisen, wenn der Antragsteller die Benutzung der eingetragenen Marke während eines Zeitraumes von fünf aufeinanderfolgenden Jahren in Kenntnis dieser Benutzung geduldet hat.“
  * § 32 Abs 2 Satz 2: „Dies gilt nur für die Waren und Dienstleistungen, für die die eingetragene Marke benutzt worden ist, und auch nur dann, wenn die Anmeldung der eingetragenen Marke nicht bösgläubig vorgenommen worden ist.“
* **§ 32a MSchG:**
  * § 32a: „Wer nach Maßgabe von Unionsvorschriften zum Schutz von Ursprungsbezeichnungen und geografischen Angaben oder nach österreichischen Rechtsvorschriften einschließlich internationaler Übereinkünfte, denen die Union oder die Republik Österreich angehört, berechtigt ist, aufgrund einer Ursprungsbezeichnung oder geografischen Angabe die Benutzung einer jüngeren Marke zu untersagen, kann die Löschung der Marke beantragen, sofern der Antrag auf Eintragung der Ursprungsbezeichnung oder geografischen Angabe vorbehaltlich deren späterer Eintragung bereits vor dem Anmelde- oder Prioritätstag der Marke gestellt wurde.“
* **§ 32b MSchG:**
  * § 32b Satz 1: „Wer nach §§ 81 oder 84 Abs. 2 des Urheberrechtsgesetzes, BGBl. Nr. 111/1936, einen Unterlassungsanspruch aufgrund fehlender Zustimmung des Urhebers zur Nutzung des Werkes als Marke hat, kann die Löschung der Marke beantragen.“
  * § 32b Satz 2: „§ 31 Abs. 2 gilt sinngemäß.“
* **§ 32c MSchG:**
  * § 32c Satz 1: „Wer nach § 34 des Musterschutzgesetzes 1990, BGBl. Nr. 497, einen Unterlassungsanspruch gegen die Benutzung einer Marke hat, kann die Löschung der Marke beantragen.“
  * § 32c Satz 2: „§ 31 Abs. 2 gilt sinngemäß.“
* **§ 33 MSchG:**
  * § 33 Abs 1: „Aus einem von Amts wegen wahrzunehmenden Grund kann die Löschung einer Marke von jedermann begehrt werden.“
  * § 33 Abs 2: „Eine Marke wird in den Fällen des § 4 Abs. 1 Z 3, 4 oder 5 nicht gelöscht, wenn sie vor der Antragstellung nach Abs. 1 infolge ihrer Benutzung Unterscheidungskraft im Sinne des § 4 Abs. 2 erworben hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Justiz, abgefragt am 31. Dezember 2026 (je Paragraph die ersten 10 Treffer). Die Rechtssätze sind im Wortlaut; Entscheidungen im Volltext
sind als solche genannt. Nicht abgefragt: VwGH und VfGH.
* **RS0116295:** »Bei der Prüfung der Warengleichartigkeit ist bei eingetragenen Marken das Verzeichnis der Waren/Dienstleistungen maßgeblich. Die im Warenverzeichnis verwendeten Gattungsbezeichnungen sind entsprechend dem allgemeinen Sprachgebrauch und objektiven Verkehrsverständnis auszulegen. Im Übrigen ist anhand objektiver, auf die Waren selbst bezogener Kriterien zu beurteilen, ob die Waren oder Dienstleistungen ähnlich sind. Als relevante Faktoren kommen dabei insbesondere die Gemeinsamkeit der Waren nach ihrer stofflichen Beschaffenheit, ihrem Verwendungszweck, ihrer Vertriebsstätte und Nutzung sowie ihre Eigenart als miteinander konkurrierende oder einander ergänzende Waren in Betracht.«
* **RS0066782:** »Bei einer bloß örtlich beschränkten Verkehrsgeltung besteht nach herrschender Anschauung der Markenbehörden kein Löschungsanspruch.«
* **RS0105391:** »Ein Antrag nach § 30 a MSchG auf Übertragung oder Löschung einer Marke, die unter Verstoß gegen die Pflicht zur Wahrung der geschäftlichen Interessen des Antragstellers angemeldet worden ist, kann nur auf im Ausland durch Registrierung oder Gebrauch erworbene Warenbezeichnungen oder Dienstleistungsbezeichnungen, nicht auf ältere Firmenrechte gestützt werden. Die Frage des Erwerbs dieser älteren Rechte ist dabei nach den Vorschriften des betreffenden Staates zu prüfen. Veröff: GRURInt 1990,870«
* **RS0131158:** »Bei einem auf § 33 MSchG gestützten Löschungsantrag kann der Inhaber der angegriffenen Marke nicht einwenden, dass das Eintragungshindernis mittlerweile weggefallen ist.«
* **RW0000814:** »Die Beweispflicht für das Fehlen der Registrierungsvoraussetzungen nach § 33 MSchG trifft den Antragsteller. Die Eintragung auf Grund des Nachweises der Verkehrsgeltung hat den Anschein für sich, dass dieser Nachweis auch erbracht wurde; dieser Umstand ist nach § 17 Abs 1 Z 7 MSchG auch im Markenregister einzutragen. Dass Verkehrsgeltungsnachweise in Verstoß geraten sind, kehrt die Beweislast für das Fehlen der seinerzeitigen Verkehrsgeltung nicht um.«
* **RS0105390:** »In einem Löschungsverfahren nach dieser Gesetzesstelle ist bei der Beurteilung der tatsächlichen und rechtlichen Eintragungsvoraussetzung immer auf den Prioritätszeitpunkt der angefochtenen Marke abzustellen. Veröff: ÖBl 1981,40 (mit Anmerkung von Barger)«
* **RS0105420:** »Im Löschungsverfahren ist bei der Frage der Täuschungsgefahr ebenso wie bei der Frage der Verkehrsgeltung auf den Zeitpunkt der Entscheidung erster Instanz abzustellen. Veröff: ÖBl 1972,147 (zustimmend Schönherr)«
* **RS0115896:** »Dass ein Markeninhaber bei Anmeldung seiner Marke allenfalls gegen einen Vertrag verstoßen hat, kann nur von seinem Vertragspartner, nicht aber von einem Dritten geltend gemacht werden.«
* Im Volltext gelesen: **34R145/15s** (OLG Wien, § 32: Führte der Markeninhaber das Zeichen früher als der Antragsteller als
  Unternehmenskennzeichen, wird der Antrag abgewiesen; Verkehrsbekanntheit ist dafür nicht nötig; OGH 4 Ob 103/16z hat den
  außerordentlichen Revisionsrekurs zurückgewiesen) und **33R105/25s** (OLG Wien 2025, § 32: ein ausländisches Unternehmen muss seine
  Bezeichnung vor dem Prioritätstag in Österreich in Gebrauch genommen haben).
* EuGH **C-482/09** (Budějovický Budvar), Rn 54 und 58: Die Frist der Duldung beginnt nicht vor der Eintragung der jüngeren Marke; der
  Inhaber der älteren Marke muss von Eintragung und Benutzung wissen (zur Richtlinie 89/104; Rn 54 bis 59 gelesen).

## Geltung

§§ 30, 30a, 32a bis 32c und 33 Abs 2 gelten in der heutigen Fassung seit dem 14. Jänner 2019 (§ 81c Abs 1); vorher eingereichte Anträge
richten sich nach dem alten Recht (§ 77f Abs 1). `ausgang30`, `duldungsEinwand`, `nichtbenutzungsEinwand` und `mitGegenschrift` prüfen
den Antragstag und antworten dort offen; die übrigen Funktionen haben keinen Antragstag, rechnen nur die heutige Fassung und sind für
ältere Anträge nicht zu verwenden. Ein Antrag aus § 33 gegen eine früher registrierte Marke kann nur auf §§ 1 und 4 in der heutigen
Fassung gestützt werden (§ 77f Abs 2).

## Spannungen

* § 29b Abs 3 (Widerspruch) misst die fünf Jahre ab der Registrierung, § 30 Abs 6 ab der Schonfrist des § 33a, die drei Monate später
  beginnt. Dieselbe ältere Marke kann also im Widerspruch schon nachweispflichtig sein, im Löschungsverfahren noch nicht.

* § 30 Abs 5 sagt „Anträge nach Abs. 1 oder 2 sind abzuweisen“, auch für den zweiten Fall (zu schwach für eine Verwechslungsgefahr).
  Art 8 Buchst b Richtlinie (EU) 2015/2436 beschränkt diesen Fall auf Anträge wegen Verwechslungsgefahr. Das Modell folgt der Richtlinie.

## Zweifel

* „Nur örtlich beschränkte“ Verkehrsgeltung (RS0066782) stammt aus altem Recht: hier offen, nicht nein.
* Am fünften Jahrestag der Duldung offen.

## Nicht modelliert

* @nicht-modelliert 10002180/p29/abs2: Eintragung und Veröffentlichung der Löschung im Register, ohne eigene Voraussetzung
* @nicht-modelliert 10002180/p31/abs2/satz3: Anmerkung zur Aufhebung des früheren Abs 3, ohne Regel
* @nicht-modelliert 10002180/p32/abs2/satz3: Anmerkung zur Aufhebung des früheren Abs 3, ohne Regel

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30, 30a, 31, 32, 32a bis 32c, 33 MSchG 1970, EuGH C-482/09 | `ausgang30_beispiele`, `duldung_nie_vor_fuenf_jahren_ab_eintragung`, `nichtbenutzung_beispiele`, `uebrige_loeschungsgruende_beispiele`

namespace AustrianLawLean.MarkSchG.Loeschung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Verfall (schonfristVorbei neueLoeschungAb)

/-- § 29 Abs 1: Die Marke ist zu löschen, wenn einer der fünf Gründe vorliegt; sonst sagt § 29 nichts.
    @key 10002180/p29/abs1/satz1
    @key 10002180/p29/abs1/z1
    @key 10002180/p29/abs1/z2
    @key 10002180/p29/abs1/z3
    @key 10002180/p29/abs1/z4
    @key 10002180/p29/abs1/z5 -/
def loeschungNach29 (antragDesInhabers nichtRechtzeitigErneuert sonstErloschen widerspruchRechtskraeftig nichtigkeitRechtskraeftig : Bool) :
    Wertung :=
  if antragDesInhabers || nichtRechtzeitigErneuert || sonstErloschen || widerspruchRechtskraeftig || nichtigkeitRechtskraeftig
  then .ja else .offen

/-- Der spätere der beiden Tage. -/
def spaeter (a b : Datum) : Datum := if Datum.lt a b then b else a

/-- §§ 30 Abs 3, 31 Abs 2, 32 Abs 2 (sinngemäß §§ 32b, 32c): Greift der Einwand der fünfjährigen Duldung? Er gilt der Benutzung der
    jüngeren eingetragenen Marke. `kenntnisSeit`: seit wann der Antragsteller von Eintragung und Benutzung dieser Marke wusste und die
    Benutzung hinnahm (`none`: nie). Die fünf Jahre beginnen frühestens mit dem Tag der Eintragung `eintragungJuengere` (EuGH C-482/09,
    Rn 54 und 58). Er gilt nur für die benutzten Waren und nicht bei bösgläubiger Anmeldung. Am fünften Jahrestag selbst offen; Anträge
    vor dem 14. Jänner 2019 offen (altes Recht).
    @key 10002180/p30/abs3/satz1
    @key 10002180/p30/abs3/satz2 -/
def duldungsEinwand (kenntnisSeit : Option Datum) (eintragungJuengere antrag : Datum) (boesglaeubig : Wertung) : Wertung :=
  if Datum.lt antrag neueLoeschungAb then .offen
  else match kenntnisSeit with
  | none => .nein
  | some s => und (schonfristVorbei (spaeter s eintragungJuengere) antrag) (nicht boesglaeubig)

/-- § 30 Abs 6: Greift der Einwand der Nichtbenutzung der älteren Marke? Erst wenn bei Antragstellung die Schonfrist der älteren Marke
    (`beginn` nach `Verfall.schonfristBeginn`, §§ 33a Abs 1a und 1b) vorbei ist; läuft ihr Widerspruchsverfahren noch (`none`), nicht.
    War sie schon am Anmelde- oder Prioritätstag der jüngeren Marke (`prioJuengere`) vorbei, muss die ältere Marke auch in den fünf Jahren
    davor benutzt worden sein. „Benutzt“ umfasst hier auch berechtigte Gründe für die Nichtbenutzung. Am Jahrestag der Schonfrist offen;
    Anträge vor dem 14. Jänner 2019 offen.
    @key 10002180/p30/abs6/satz1
    @key 10002180/p30/abs6/satz2
    @key 10002180/p30/abs6/satz3 -/
def nichtbenutzungsEinwand (beginn : Option Datum) (prioJuengere antrag : Datum) (benutztVorAntrag benutztVorPriorität : Wertung) :
    Wertung :=
  if Datum.lt antrag neueLoeschungAb then .offen
  else match beginn with
  | none => .nein
  | some b => und (schonfristVorbei b antrag)
      (oder (nicht benutztVorAntrag) (und (schonfristVorbei b prioJuengere) (nicht benutztVorPriorität)))

/-- Die Voraussetzungen eines Löschungsantrags nach § 30 aus einer älteren Marke. -/
structure Antrag30 where
  /-- Tag der Antragstellung. -/
  antrag : Datum
  /-- § 30 Abs 1 und 2: Die Antragsmarke wurde früher angemeldet. -/
  frueherAngemeldet : Wertung
  /-- § 30 Abs 1 Z 1: Marken und Waren oder Dienstleistungen sind gleich. -/
  doppelteIdentitaet : Wertung
  /-- § 30 Abs 1 Z 2: Marken und Waren gleich oder ähnlich und dadurch Verwechslungsgefahr (samt gedanklichem Verbinden). -/
  verwechslungsgefahr : Wertung
  /-- § 30 Abs 2 und 4: Die ältere Marke war spätestens am Anmelde- oder Prioritätstag der jüngeren im Inland bekannt (bei einer
      Unionsmarke: in der Union). -/
  bekannt : Wertung
  /-- § 30 Abs 2: Die Marken sind gleich oder ähnlich und die jüngere würde Unterscheidungskraft oder Wertschätzung ohne
      rechtfertigenden Grund unlauter ausnutzen oder beeinträchtigen. -/
  unlautereAusnutzung : Wertung
  /-- § 30 Abs 3: Ergebnis von `duldungsEinwand`. -/
  duldung : Wertung
  /-- § 30 Abs 5, erster Fall: Die ältere Marke wäre am Anmelde- oder Prioritätstag der jüngeren nach § 4 Abs 1 Z 3 bis 5 löschbar
      gewesen **und** hatte bis zu diesem Tag keine Unterscheidungskraft nach § 33 Abs 2 erworben. -/
  ohneUnterscheidungskraft : Wertung
  /-- § 30 Abs 5, zweiter Fall: Die ältere Marke hatte bis zu diesem Tag keine hinreichende Unterscheidungskraft erworben, um zu einer
      Verwechslungsgefahr zu führen. Wirkt nur gegen diesen Grund. -/
  zuSchwachFuerVerwechslung : Wertung
  /-- § 30 Abs 6: Ergebnis von `nichtbenutzungsEinwand`. -/
  unbenutzt : Wertung
  /-- § 39 Abs 1a: Der Markeninhaber hat die Einwände ausdrücklich und in der Frist für die Gegenschrift erhoben. -/
  einwaendeRechtzeitig : Bool
  /-- § 34a Abs 2: Der Inhaber der älteren Marke hat der Eintragung der jüngeren zugestimmt. -/
  zugestimmt : Wertung
  /-- § 30 Abs 2a: Der Antrag stützt sich auf eine bloße Anmeldung. -/
  nurAnmeldung : Bool
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und 2: Besteht ein Löschungsgrund aus der älteren Marke?
    @key 10002180/p30/abs1/satz1
    @key 10002180/p30/abs1/z1
    @key 10002180/p30/abs1/z2
    @key 10002180/p30/abs2/satz1
    @key 10002180/p30/abs2/satz2
    @key 10002180/p30/abs4 -/
def Antrag30.grund (a : Antrag30) : Wertung :=
  und a.frueherAngemeldet (oder (oder a.doppelteIdentitaet a.verwechslungsgefahr) (und a.bekannt a.unlautereAusnutzung))

/-- § 30 Abs 3, 5 (erster Fall) und 6 mit § 39 Abs 1a: Greift ein rechtzeitig erhobener Einwand gegen den ganzen Antrag?
    @key 10002180/p39/abs1a/satz2 -/
def Antrag30.einwand (a : Antrag30) : Wertung :=
  if a.einwaendeRechtzeitig then oder a.duldung (oder a.ohneUnterscheidungskraft a.unbenutzt) else .nein

/-- § 30 Abs 5, zweiter Fall: Was vom Löschungsgrund bleibt. Der Einwand der zu schwachen älteren Marke nimmt nur die Verwechslungsgefahr
    weg; Doppelidentität und Bekanntheitsschutz bleiben (Art 8 Buchst b Richtlinie (EU) 2015/2436).
    @key 10002180/p30/abs5 -/
def Antrag30.grundNachEinwand (a : Antrag30) : Wertung :=
  let schwach : Wertung := if a.einwaendeRechtzeitig then a.zuSchwachFuerVerwechslung else .nein
  und a.frueherAngemeldet
    (oder (oder a.doppelteIdentitaet (und a.verwechslungsgefahr (nicht schwach))) (und a.bekannt a.unlautereAusnutzung))

/-- Ausgang eines Löschungsantrags. -/
inductive Ausgang where
  | stattgeben
  /-- Nur vorbehaltlich der Registrierung der Antragsmarke. -/
  | stattgebenVorbehaltlich
  | abweisen
  | offen
  deriving DecidableEq, Repr

/-- § 30: Ausgang. Ein Grund ohne Einwand führt zum Erfolg, außer der Antragsteller hat der jüngeren Marke zugestimmt (dann „kann“
    abgewiesen werden, § 34a Abs 2: offen). Anträge vor dem 14. Jänner 2019 bleiben offen (§ 77f Abs 1).
    @key 10002180/p30/abs2a
    @key 10002180/p34a/abs2 -/
def ausgang30 (a : Antrag30) : Ausgang :=
  if Datum.lt a.antrag neueLoeschungAb then .offen
  else match a.grundNachEinwand, a.einwand, a.zugestimmt with
  | .nein, _, _ => .abweisen
  | _, .ja, _ => .abweisen
  | .ja, .nein, .nein => if a.nurAnmeldung then .stattgebenVorbehaltlich else .stattgeben
  | _, _, _ => .offen

/-- § 39 Abs 3 Satz 1 und 2: Ohne Gegenschrift in der Frist wird antragsgemäß gelöscht, übertragen oder die Ungültigkeit festgestellt,
    auch wenn die Antragsmarke noch nicht registriert ist. Mit Gegenschrift gilt die Prüfung in der Sache (`sachausgang`). Auf vor dem
    14. Jänner 2019 eingereichte Anträge ist § 39 in der früheren Fassung anzuwenden (§ 77f Abs 1 Satz 2): offen.
    @key 10002180/p39/abs3/satz1
    @key 10002180/p39/abs3/satz2 -/
def mitGegenschrift (antrag : Datum) (gegenschriftInDerFrist : Bool) (sachausgang : Ausgang) : Ausgang :=
  if Datum.lt antrag neueLoeschungAb then .offen
  else if gegenschriftInDerFrist then sachausgang else .stattgeben

/-- Was bei einer Agentenmarke verfügt wird. -/
inductive Verfuegung where
  | loeschung
  | uebertragung
  | nichts
  | offen
  deriving DecidableEq, Repr

/-- § 30a Abs 1: Der Agent oder Vertreter hat die Marke ohne Zustimmung auf seinen Namen eingetragen, der Antragsteller hat das
    Markenrecht durch Registrierung oder Benutzung erworben, und der Agent rechtfertigt sich nicht. Ältere Firmenrechte genügen nicht
    (RS0105391). Bei registrierter Antragsmarke kommt nach § 30a Abs 3 der Einwand der Nichtbenutzung (`nichtbenutzungsEinwand`) hinzu.
    @key 10002180/p30a/abs1
    @key 10002180/p30a/abs3 -/
def agentenGrund (istAgent ohneZustimmung markenrechtErworben gerechtfertigt nichtbenutztEingewandt : Wertung) : Wertung :=
  und istAgent (und ohneZustimmung (und markenrechtErworben (und (nicht gerechtfertigt) (nicht nichtbenutztEingewandt))))

/-- § 30a Abs 2 und § 39 Abs 3 Satz 3: Löschung oder Übertragung; sind beide beantragt und steht im Antrag nichts Gegenteiliges, wird
    übertragen.
    @key 10002180/p30a/abs2
    @key 10002180/p39/abs3/satz3 -/
def agentenVerfuegung (grund : Wertung) (loeschungBeantragt uebertragungBeantragt antragWillLoeschungVorziehen : Bool) : Verfuegung :=
  match grund with
  | .nein => .nichts
  | .offen => .offen
  | .ja =>
    if uebertragungBeantragt && !(loeschungBeantragt && antragWillLoeschungVorziehen) then .uebertragung
    else if loeschungBeantragt then .loeschung else .nichts

/-- § 31: Löschung aus einem nicht registrierten Zeichen. `geltung`: Schon bei der Anmeldung der angefochtenen Marke galt das Zeichen in
    den beteiligten Verkehrskreisen als Kennzeichen des Unternehmens des Antragstellers. `gleichOderAehnlich`: Zeichen und Waren gleich
    oder ähnlich. `inhaberMindestensSoLange`: Der Markeninhaber führte die Marke mindestens ebenso lange unregistriert. `nurOertlich`: Die
    Geltung ist nur örtlich beschränkt; nach alter Praxis gibt es dann keinen Anspruch (RS0066782), das Gesetz sagt dazu nichts, daher
    offen. `duldung`: `duldungsEinwand`. `zugestimmt`: § 34a Abs 2.
    @key 10002180/p31/abs1
    @key 10002180/p31/abs2/satz1
    @key 10002180/p31/abs2/satz2 -/
def loeschung31 (geltung gleichOderAehnlich inhaberMindestensSoLange nurOertlich duldung zugestimmt : Wertung) : Wertung :=
  let e := und geltung (und gleichOderAehnlich (und (nicht inhaberMindestensSoLange) (nicht duldung)))
  if e = .ja ∧ (nurOertlich ≠ .nein ∨ zugestimmt ≠ .nein) then .offen else e

/-- § 32: Löschung aus Name, Firma oder besonderer Bezeichnung eines Unternehmens. `kennzeichenVorPriorität`: Der Antragsteller hat die
    Bezeichnung schon vor dem Prioritätstag der Marke in Österreich geschäftlich in Gebrauch genommen (OLG Wien 33R105/25s, zu einem
    ausländischen Unternehmen). `ohneZustimmung`: Die Bezeichnung (oder eine ähnliche) wurde ohne Zustimmung als Marke oder Bestandteil
    registriert. `inhaberFruehereBenutzung`: Der Markeninhaber führte das Zeichen selbst früher als der Antragsteller als
    Unternehmenskennzeichen; dann wird der Antrag abgewiesen (OLG Wien 34R145/15s, ohne Verkehrsbekanntheit).
    @key 10002180/p32/abs1
    @key 10002180/p32/abs2/satz1
    @key 10002180/p32/abs2/satz2 -/
def loeschung32 (unternehmer kennzeichenVorPriorität ohneZustimmung verwechslungsgefahr inhaberFruehereBenutzung duldung : Wertung) :
    Wertung :=
  und unternehmer (und kennzeichenVorPriorität
    (und ohneZustimmung (und verwechslungsgefahr (und (nicht inhaberFruehereBenutzung) (nicht duldung)))))

/-- Stand des Antrags auf Eintragung der Ursprungsbezeichnung oder geografischen Angabe (§ 32a). -/
inductive Angabestand where
  | eingetragen
  /-- Der Antrag läuft noch. -/
  | beantragt
  | abgelehnt
  deriving DecidableEq, Repr

/-- § 32a: Löschung aus einer Ursprungsbezeichnung oder geografischen Angabe: Der Antragsteller darf die jüngere Marke untersagen, und
    der Antrag auf Eintragung der Angabe wurde vor dem Anmelde- oder Prioritätstag der Marke gestellt, „vorbehaltlich deren späterer
    Eintragung“. Ohne Eintragung wird nur vorbehaltlich stattgegeben, nach Ablehnung nicht.
    @key 10002180/p32a/t1 -/
def loeschung32a (darfUntersagen : Wertung) (antragDerAngabe prioMarke : Datum) (stand : Angabestand) (zugestimmt : Wertung) : Ausgang :=
  if Datum.lt antragDerAngabe prioMarke then
    match darfUntersagen, stand with
    | .nein, _ => .abweisen
    | _, .abgelehnt => .abweisen
    | .offen, _ => .offen
    | .ja, s => if zugestimmt ≠ .nein then .offen else if s = .beantragt then .stattgebenVorbehaltlich else .stattgeben
  else .abweisen

/-- §§ 32b und 32c: Wer aus dem Urheberrecht (§§ 81, 84 Abs 2 UrhG) oder dem Musterschutz (§ 34 MuSchG) die Benutzung der Marke
    untersagen kann, kann die Löschung beantragen; die Duldung nach § 31 Abs 2 gilt sinngemäß.
    @key 10002180/p32b/t1/satz1
    @key 10002180/p32b/t1/satz2
    @key 10002180/p32c/t1/satz1
    @key 10002180/p32c/t1/satz2 -/
def loeschungAusUnterlassungsanspruch (unterlassungsanspruch duldung zugestimmt : Wertung) : Wertung :=
  let e := und unterlassungsanspruch (nicht duldung)
  if e = .ja ∧ zugestimmt ≠ .nein then .offen else e

/-- Die Amtsgründe des § 33: ob sie durch Benutzung geheilt werden können. -/
inductive Amtsgrund where
  /-- § 4 Abs 1 Z 3, 4 oder 5 (fehlende Unterscheidungskraft, beschreibend, üblich). -/
  | heilbar
  /-- Alle anderen Gründe, die von Amts wegen wahrzunehmen sind. -/
  | sonstig
  deriving DecidableEq, Repr

/-- § 33: Löschung aus einem Amtsgrund, Antrag von jedermann. `liegtVor`: Der Grund bestand (nach dem am 14. Jänner 2019 geltenden Recht,
    § 77f Abs 2; Zeitpunkt nach RS0105390 der Prioritätstag, bei Täuschung nach RS0105420 die Entscheidung erster Instanz).
    `durchsetzungVorAntrag`: Die Marke hat vor dem Antrag durch Benutzung Unterscheidungskraft erworben. Dass ein Hindernis sonst
    weggefallen ist, hilft nicht (RS0131158). Die Beweislast trägt der Antragsteller (RW0000814).
    @key 10002180/p33/abs1
    @key 10002180/p33/abs2 -/
def loeschung33 (grund : Amtsgrund) (liegtVor durchsetzungVorAntrag : Wertung) : Wertung :=
  match grund with
  | .heilbar => und liegtVor (nicht durchsetzungVorAntrag)
  | .sonstig => liegtVor

theorem von_amts_und_duldung_beispiele :
    loeschungNach29 false false false false false = .offen ∧ loeschungNach29 true false false false false = .ja ∧
    loeschungNach29 false true false false false = .ja ∧ loeschungNach29 false false true false false = .ja ∧
    loeschungNach29 false false false true false = .ja ∧ loeschungNach29 false false false false true = .ja ∧
    duldungsEinwand none ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .nein ∧
    duldungsEinwand (some ⟨2022, 1, 3⟩) ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .ja ∧
    duldungsEinwand (some ⟨2022, 1, 4⟩) ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .offen ∧
    duldungsEinwand (some ⟨2022, 1, 5⟩) ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .nein ∧
    duldungsEinwand (some ⟨2015, 1, 1⟩) ⟨2025, 1, 1⟩ ⟨2027, 1, 4⟩ .nein = .nein ∧
    duldungsEinwand (some ⟨2015, 1, 1⟩) ⟨2022, 1, 3⟩ ⟨2027, 1, 4⟩ .nein = .ja ∧
    duldungsEinwand (some ⟨2015, 1, 1⟩) ⟨2022, 1, 4⟩ ⟨2027, 1, 4⟩ .nein = .offen ∧
    duldungsEinwand (some ⟨2010, 1, 1⟩) ⟨2010, 1, 1⟩ ⟨2019, 1, 13⟩ .nein = .offen ∧
    duldungsEinwand (some ⟨2010, 1, 1⟩) ⟨2010, 1, 1⟩ ⟨2019, 1, 14⟩ .nein = .ja ∧
    duldungsEinwand (some ⟨2020, 1, 1⟩) ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .ja = .nein := by decide

/-- § 30 Abs 3: Vor dem Ablauf von fünf Jahren ab der Eintragung der jüngeren Marke greift der Einwand nie, gleich seit wann der
    Antragsteller Kenntnis hat. -/
theorem duldung_nie_vor_fuenf_jahren_ab_eintragung (s : Option Datum) (e antrag : Datum) (b : Wertung) (he : e.gueltig = true)
    (hs : ∀ d, s = some d → d.gueltig = true) (ha : antrag.gueltig = true) (h1600 : 1600 ≤ e.jahr)
    (h : antrag.toTag < (e.plusJahre 5).toTag) : duldungsEinwand s e antrag b ≠ .ja := by
  unfold duldungsEinwand
  split
  · simp
  cases s with
  | none => simp
  | some d =>
    have hd := hs d rfl
    have hsp : (spaeter d e).gueltig = true ∧ Datum.le e (spaeter d e) = true := by
      unfold spaeter
      split
      · exact ⟨he, by simp [Datum.le]⟩
      · rename_i hlt
        refine ⟨hd, ?_⟩
        simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt ⊢
        omega
    have hm : (e.plusJahre 5).toTag ≤ ((spaeter d e).plusJahre 5).toTag :=
      Datum.plusMonate_mono e (spaeter d e) 60 he hsp.1 h1600 hsp.2
    have hg : ((spaeter d e).plusJahre 5).gueltig = true := (Datum.plusMonate_klemmt _ 60 hsp.1).1
    have hjahr : 1600 ≤ ((spaeter d e).plusJahre 5).jahr := by
      have hle := hsp.2
      simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle
      simp only [Datum.plusJahre, Datum.plusMonate]
      omega
    have h1 : Datum.lt ((spaeter d e).plusJahre 5) antrag = false := by
      cases hl : Datum.lt ((spaeter d e).plusJahre 5) antrag
      · rfl
      · have := Datum.toTag_lt _ _ hg ha hjahr hl
        omega
    have h2 : antrag ≠ (spaeter d e).plusJahre 5 := by
      intro heq
      rw [heq] at h
      omega
    simp only [schonfristVorbei, h1, h2, Bool.false_eq_true, ite_false]
    cases b <;> simp [und]

/-- § 30 Abs 6: War die Schonfrist der älteren Marke schon am Prioritätstag der jüngeren vorbei, braucht es auch die Benutzung davor. -/
theorem nichtbenutzung_beispiele :
    nichtbenutzungsEinwand (some ⟨2015, 1, 1⟩) ⟨2024, 1, 1⟩ ⟨2027, 1, 4⟩ .ja .ja = .nein ∧
    nichtbenutzungsEinwand (some ⟨2015, 1, 1⟩) ⟨2024, 1, 1⟩ ⟨2027, 1, 4⟩ .ja .nein = .ja ∧
    nichtbenutzungsEinwand (some ⟨2015, 1, 1⟩) ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .ja .nein = .nein ∧
    nichtbenutzungsEinwand (some ⟨2015, 1, 1⟩) ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = .ja ∧
    nichtbenutzungsEinwand (some ⟨2024, 1, 1⟩) ⟨2025, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = .nein ∧
    nichtbenutzungsEinwand none ⟨2024, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = .nein ∧
    nichtbenutzungsEinwand (some ⟨2010, 1, 1⟩) ⟨2018, 1, 1⟩ ⟨2019, 1, 13⟩ .nein .nein = .offen ∧
    nichtbenutzungsEinwand (some ⟨2010, 1, 1⟩) ⟨2018, 1, 1⟩ ⟨2019, 1, 14⟩ .nein .nein = .ja := by decide

private def klar : Antrag30 where
  antrag := ⟨2027, 1, 4⟩
  frueherAngemeldet := .ja
  doppelteIdentitaet := .ja
  verwechslungsgefahr := .nein
  bekannt := .nein
  unlautereAusnutzung := .nein
  duldung := .nein
  ohneUnterscheidungskraft := .nein
  zuSchwachFuerVerwechslung := .nein
  unbenutzt := .nein
  einwaendeRechtzeitig := true
  zugestimmt := .nein
  nurAnmeldung := false

theorem ausgang30_beispiele :
    ausgang30 klar = .stattgeben ∧ ausgang30 { klar with nurAnmeldung := true } = .stattgebenVorbehaltlich ∧
    ausgang30 { klar with frueherAngemeldet := .nein } = .abweisen ∧
    ausgang30 { klar with doppelteIdentitaet := .nein } = .abweisen ∧
    ausgang30 { klar with doppelteIdentitaet := .nein, verwechslungsgefahr := .ja } = .stattgeben ∧
    ausgang30 { klar with doppelteIdentitaet := .nein, bekannt := .ja, unlautereAusnutzung := .ja } = .stattgeben ∧
    ausgang30 { klar with doppelteIdentitaet := .nein, bekannt := .ja } = .abweisen ∧
    ausgang30 { klar with duldung := .ja } = .abweisen ∧ ausgang30 { klar with ohneUnterscheidungskraft := .ja } = .abweisen ∧
    ausgang30 { klar with zuSchwachFuerVerwechslung := .ja } = .stattgeben ∧
    ausgang30 { klar with doppelteIdentitaet := .nein, verwechslungsgefahr := .ja, zuSchwachFuerVerwechslung := .ja } = .abweisen ∧
    ausgang30 { klar with
      doppelteIdentitaet := .nein, verwechslungsgefahr := .ja, zuSchwachFuerVerwechslung := .ja, einwaendeRechtzeitig := false } = .stattgeben ∧
    ausgang30 { klar with doppelteIdentitaet := .nein, verwechslungsgefahr := .ja, zuSchwachFuerVerwechslung := .offen } = .offen ∧
    ausgang30 { klar with
      doppelteIdentitaet := .nein, verwechslungsgefahr := .ja, bekannt := .ja, unlautereAusnutzung := .ja, zuSchwachFuerVerwechslung := .ja } = .stattgeben ∧
    ausgang30 { klar with unbenutzt := .ja } = .abweisen ∧
    ausgang30 { klar with unbenutzt := .ja, einwaendeRechtzeitig := false } = .stattgeben ∧
    ausgang30 { klar with duldung := .offen } = .offen ∧ ausgang30 { klar with zugestimmt := .ja } = .offen ∧
    ausgang30 { klar with antrag := ⟨2019, 1, 13⟩ } = .offen ∧ ausgang30 { klar with antrag := ⟨2019, 1, 14⟩ } = .stattgeben ∧
    mitGegenschrift ⟨2027, 1, 4⟩ false .abweisen = .stattgeben ∧ mitGegenschrift ⟨2027, 1, 4⟩ true .abweisen = .abweisen ∧
    mitGegenschrift ⟨2019, 1, 13⟩ false .abweisen = .offen ∧ mitGegenschrift ⟨2019, 1, 14⟩ false .abweisen = .stattgeben := by decide

theorem agentenmarke_beispiele :
    agentenGrund .ja .ja .ja .nein .nein = .ja ∧ agentenGrund .nein .ja .ja .nein .nein = .nein ∧
    agentenGrund .ja .nein .ja .nein .nein = .nein ∧ agentenGrund .ja .ja .nein .nein .nein = .nein ∧
    agentenGrund .ja .ja .ja .ja .nein = .nein ∧ agentenGrund .ja .ja .ja .nein .ja = .nein ∧
    agentenVerfuegung .nein true true false = .nichts ∧ agentenVerfuegung .offen true true false = .offen ∧
    agentenVerfuegung .ja true true false = .uebertragung ∧ agentenVerfuegung .ja true true true = .loeschung ∧
    agentenVerfuegung .ja false true true = .uebertragung ∧ agentenVerfuegung .ja true false false = .loeschung ∧
    agentenVerfuegung .ja false false false = .nichts := by decide

theorem uebrige_loeschungsgruende_beispiele :
    loeschung31 .ja .ja .nein .nein .nein .nein = .ja ∧ loeschung31 .nein .ja .nein .nein .nein .nein = .nein ∧
    loeschung31 .ja .nein .nein .nein .nein .nein = .nein ∧ loeschung31 .ja .ja .ja .nein .nein .nein = .nein ∧
    loeschung31 .ja .ja .nein .nein .ja .nein = .nein ∧ loeschung31 .ja .ja .nein .ja .nein .nein = .offen ∧
    loeschung31 .ja .ja .nein .nein .nein .ja = .offen ∧ loeschung31 .nein .ja .nein .ja .nein .nein = .nein ∧
    loeschung32 .ja .ja .ja .ja .nein .nein = .ja ∧ loeschung32 .nein .ja .ja .ja .nein .nein = .nein ∧
    loeschung32 .ja .nein .ja .ja .nein .nein = .nein ∧ loeschung32 .ja .ja .nein .ja .nein .nein = .nein ∧
    loeschung32 .ja .ja .ja .nein .nein .nein = .nein ∧ loeschung32 .ja .ja .ja .ja .ja .nein = .nein ∧
    loeschung32 .ja .ja .ja .ja .nein .ja = .nein := by decide

theorem herkunft_werk_und_amtsgrund_beispiele :
    loeschung32a .ja ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .eingetragen .nein = .stattgeben ∧
    loeschung32a .ja ⟨2020, 1, 2⟩ ⟨2020, 1, 2⟩ .eingetragen .nein = .abweisen ∧
    loeschung32a .ja ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .beantragt .nein = .stattgebenVorbehaltlich ∧
    loeschung32a .ja ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .abgelehnt .nein = .abweisen ∧
    loeschung32a .nein ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .eingetragen .ja = .abweisen ∧
    loeschung32a .offen ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .eingetragen .nein = .offen ∧
    loeschung32a .offen ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .abgelehnt .nein = .abweisen ∧
    loeschung32a .ja ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .eingetragen .ja = .offen ∧
    loeschung32a .ja ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ .beantragt .offen = .offen ∧
    loeschungAusUnterlassungsanspruch .ja .nein .nein = .ja ∧ loeschungAusUnterlassungsanspruch .ja .ja .nein = .nein ∧
    loeschungAusUnterlassungsanspruch .nein .nein .ja = .nein ∧ loeschungAusUnterlassungsanspruch .ja .nein .ja = .offen ∧
    loeschung33 .heilbar .ja .nein = .ja ∧ loeschung33 .heilbar .ja .ja = .nein ∧ loeschung33 .heilbar .ja .offen = .offen ∧
    loeschung33 .sonstig .ja .ja = .ja ∧ loeschung33 .sonstig .nein .nein = .nein := by decide

end AustrianLawLean.MarkSchG.Loeschung
