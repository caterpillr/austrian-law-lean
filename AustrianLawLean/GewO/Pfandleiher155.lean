import AustrianLawLean.GewO.Holzbau149
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Pfandleiher, Anhängerfahrten, Versteigerer (§§ 155, 156, 158 GewO 1994)

Ein Pfandleiher gibt Geld gegen ein Pfand, das er behält (‚Faustpfand‘), und darf es versteigern, wenn nicht rechtzeitig zurückgezahlt wird. Er braucht eine genehmigte Geschäftsordnung, und er darf
Privaten nicht sagen, wer bei ihm verpfändet hat. Wer Personen in Anhängern befördert, braucht eine Haftpflichtversicherung und muss sie binnen einem Jahr an höhere Höchstbeträge anpassen. Für
öffentliche Versteigerungen braucht man eine eigene Gewerbeberechtigung, auch nebenbei in einem anderen Gewerbe.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 155 (`NOR40032663`) seit 1. August 2002, § 156 (`NOR40096345`) seit
27. Februar 2008, § 158 (`NOR40097946`) seit 1. Jänner 2009. Vor dem Beginn gibt das Modul keine Antwort.

Zitate:
* **§ 155 GewO** (`NOR40032663`):
  * § 155 Abs 1: „Einer Gewerbeberechtigung für das Gewerbe der Pfandleiher bedarf es für die Gewährung von Darlehen gegen Übergabe beweglicher Sachen (Faustpfänder), wobei der Pfandleiher auch ohne Gewerbeberechtigung für die Ausübung des Gewerbes der Versteigerung beweglicher Sachen berechtigt ist, sich durch den Verkauf der Faustpfänder im Wege der Versteigerung schadlos zu halten, wenn das Darlehen nicht zur bestimmten Zeit zurückgezahlt wird.“
  * § 155 Abs 2 Satz 1: „Der Bewerber um eine Gewerbeberechtigung für das Gewerbe der Pfandleiher hat dem Landeshauptmann eine Geschäftsordnung zur Genehmigung vorzulegen, in der die für die Ausübung des Gewerbes aufgestellten Bedingungen und die Grundsätze für die Ermittlung der Höhe des vom Gewerbetreibenden für seine Tätigkeit zu beanspruchenden Entgeltes enthalten sein müssen.“
  * § 155 Abs 2 Satz 2: „Insbesondere hat die Geschäftsordnung Bestimmungen zu enthalten über“
  * § 155 Abs 2 lit a: „verbotene Pfanddarlehen,“
  * § 155 Abs 2 lit b: „Verbot der Weiterverpfändung,“
  * § 155 Abs 2 lit c: „Pfandleihbücher,“
  * § 155 Abs 2 lit d: „Ausstellung von Pfandscheinen,“
  * § 155 Abs 2 lit e: „Verlust des Pfandscheines,“
  * § 155 Abs 2 lit f: „Umsetzen des Pfandes,“
  * § 155 Abs 2 lit g: „Verkauf des Pfandes,“
  * § 155 Abs 2 lit h: „Einstellung oder Ruhen der Gewerbeausübung.“
  * § 155 Abs 2 Schlussteil Satz 1: „Die Geschäftsordnung ist zu genehmigen, wenn ihre Bestimmungen die ordnungsgemäße Ausübung des Gewerbes sicherstellen und die Interessen der Verpfänder wahren.“
  * § 155 Abs 2 Schlussteil Satz 2: „Vor Genehmigung der Geschäftsordnung darf das Gewerbe nicht ausgeübt werden.“
  * § 155 Abs 2 Schlussteil Satz 3: „Die genehmigte Geschäftsordnung ist in den für den Verkehr mit Kunden bestimmten Geschäftsräumen ersichtlich zu machen.“
  * § 155 Abs 2 Schlussteil Satz 4: „Jede Änderung der Geschäftsordnung ist genehmigungspflichtig.“
  * § 155 Abs 3 Satz 1: „Die Pfandleiher sind verpflichtet,“
  * § 155 Abs 3 Z 1: „über die Auskunftspflicht des § 338 hinaus auch den Sicherheitsbehörden während der Geschäftsstunden die Nachschau in den Geschäftslokalen zu ermöglichen, Beweismittel vorzulegen, Einsicht in die Pfandleihbücher zu gewähren und die für die Überprüfung notwendigen Auskünfte zu erteilen,“
  * § 155 Abs 3 Z 2: „die ihnen zugekommenen Mitteilungen über verlorene, vergessene, zurückgelassene oder dem rechtmäßigen Besitzer widerrechtlich entzogene Gegenstände geordnet und nachschaubereit aufzubewahren,“
  * § 155 Abs 3 Z 3: „Privatpersonen gegenüber Stillschweigen über die Personen, mit denen Pfandgeschäfte abgeschlossen wurden, zu wahren.“
  * § 155 Abs 4: „Die Vorschriften über den Ausschluss der Eigentumsklage gegen den gutgläubigen Pfandleiher (§ 4 Abs. 4 des Gesetzes vom 23. März 1885, RGBl. Nr. 48, in der Fassung des Art. 16 der Verordnung GBlÖ Nr. 86/1939) werden durch dieses Bundesgesetz nicht berührt.“
* **§ 156 GewO** (`NOR40096345`):
  * § 156 Satz 1: „Die zur Ausübung des Gewerbes der Beförderung von Personen mit Anhängern, bei denen die Zugmaschinen nicht dem Kraftfahrgesetz 1967, BGBl. Nr. 267, unterliegen oder gemäß § 1 Abs. 2 lit. a und b sowie Abs. 3 leg.cit. von dessen Bestimmungen über die Haftpflichtversicherung ausgeschlossen sind (Ziehen von mit Personen besetzten Anhängern), berechtigten Gewerbetreibenden haben eine Haftpflichtversicherung abzuschließen, welche die nach dem Eisenbahn- und Kraftfahrzeughaftpflichtgesetz, BGBl. Nr. 48/1959, in der zum Zeitpunkt des Abschlusses des Versicherungsvertrages jeweils geltenden Fassung vorgesehenen Haftungshöchstbeträge deckt.“
  * § 156 Satz 2: „Werden die nach dem Eisenbahn- und Kraftfahrzeughaftpflichtgesetz vorgesehenen Höchstbeträge erhöht, so haben die im ersten Satz genannten Personen die Haftpflichtversicherung den erhöhten Haftungshöchstbeträgen innerhalb eines Jahres nach dem Inkrafttreten der Erhöhung anzupassen.“
* **§ 158 GewO** (`NOR40097946`):
  * § 158 Abs 1 Satz 1: „Einer Gewerbeberechtigung für die Versteigerung beweglicher Sachen sowie für die Versteigerung von Liegenschaften, Superädifikaten und Baurechten nach § 87c NO bedarf es für den Verkauf beweglicher und unbeweglicher Sachen auf eigene oder fremde Rechnung im Wege öffentlicher Versteigerungen, auch wenn er im Rahmen der Ausübung eines anderen Gewerbes vorgenommen wird.“
  * § 158 Abs 1 Satz 2: „Auf die Versteigerung von Liegenschaften, Superädifikaten und Baurechten sind die §§ 87a bis 87e NO und § 2 NotariatsaktG anzuwenden.“
  * § 158 Abs 2: „Die Vorschriften über Verbote und Beschränkungen der Versteigerung gewisser Gegenstände, über den Wirkungsbereich der Gemeinden hinsichtlich der Vornahme von Versteigerungen, über Befugnisse bestimmter Arten von Unternehmen oder Angehöriger bestimmter Berufe, öffentliche Versteigerungen durchzuführen, über das Erfordernis einer besonderen behördlichen Bewilligung für die Veranstaltung jeder einzelnen öffentlichen Versteigerung, über die Teilnahme eines behördlichen Versteigerungskommissärs und über die Entrichtung gewisser Gebühren für Versteigerungen werden durch dieses Bundesgesetz nicht berührt.“
  * § 158 Abs 3 Satz 1: „Die zur Versteigerung beweglicher und unbeweglicher Sachen berechtigten Gewerbebetreibenden haben sich einer Geschäftsordnung zu bedienen.“
  * § 158 Abs 3 Satz 2: „Die Geschäftsordnung ist in den für den Verkehr mit Kunden bestimmten Geschäftsräumen ersichtlich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026: VwGH zu § 158 kein Rechtssatz; Entscheidungstexte nicht durchsucht. Zu §§ 155 und 156 nicht abgefragt. OGH nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 155 Abs 1 erlaubt dem Pfandleiher das Versteigern des Faustpfands ohne Versteigerergewerbe; § 158 Abs 1 verlangt für öffentliche Versteigerungen die Berechtigung auch im Rahmen eines anderen
  Gewerbes. Gelesen als: § 155 Abs 1 ist die Ausnahme.
* § 155 Abs 2 sagt, wann die Geschäftsordnung zu genehmigen ist, nicht, was geschieht, wenn eine Voraussetzung fehlt.
* Das außergerichtliche Pfandverwerten nach §§ 466a ff ABGB (`AustrianLawLean.ABGB.PfandVerwertungAussergerichtlich`) ist ein anderer Weg.

## Befunde

* **Ein Pfandleiher darf das Pfand nur versteigern, wenn nicht rechtzeitig zurückgezahlt wurde (`versteigern_nur_bei_verzug`).**
* **Vor der Genehmigung der Geschäftsordnung darf das Gewerbe nicht ausgeübt werden (`ohne_genehmigung_keine_ausuebung`).**
* **Wer öffentlich versteigert, braucht die Berechtigung, auch nebenbei in einem anderen Gewerbe (`oeffentlich_versteigern_braucht_gewerbe`).**

## Annahmen

* Die Rückzahlung zur bestimmten Zeit an einem Samstag, Sonn- oder Feiertag ist offen (Art 5 EuFrÜb gegen den rechnerischen Tag).
* ‚Ordnungsgemäße Ausübung sichergestellt‘ und ‚Interessen der Verpfänder gewahrt‘ sind Wertungen.

## Nicht modelliert

* § 4 Abs 4 des Gesetzes vom 23. März 1885, RGBl. Nr. 48 (Ausschluss der Eigentumsklage gegen den gutgläubigen Pfandleiher): Die Vorschrift steht nicht in diesem Gesetz; im RIS nicht gesucht.
* @nicht-modelliert 10007517/p155/abs4: Klarstellung, dass eine andere Vorschrift unberührt bleibt; nichts zu rechnen.
* @nicht-modelliert 10007517/p158/abs2: Unberührte Vorschriften (Verbote, Gemeindebefugnisse, Befugnisse bestimmter Berufe, Einzelbewilligung, Kommissär, Gebühren); nichts zu rechnen.
* Die §§ 87a bis 87e NO und § 2 NotariatsaktG (nur der Verweis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 155, 156, 158 GewO | `versteigern_nur_bei_verzug`, `ohne_genehmigung_keine_ausuebung`, `oeffentlich_versteigern_braucht_gewerbe`

namespace AustrianLawLean.GewO.Pfandleiher155

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Holzbau149 (Befugnis)

/-- Beginn der gelesenen Fassung des § 155. -/
def fassung155 : Datum := ⟨2002, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 156. -/
def fassung156 : Datum := ⟨2008, 2, 27⟩
/-- Beginn der gelesenen Fassung des § 158. -/
def fassung158 : Datum := ⟨2009, 1, 1⟩

/-! ## § 155: Pfandleiher -/

/-- **§ 155 Abs 1 erster Halbsatz:** Darlehen gegen Übergabe beweglicher Sachen braucht die Berechtigung als Pfandleiher.
    * @key 10007517/p155/abs1 -/
def brauchtPfandleiherGewerbe (tag : Datum) (darlehen uebergabeBeweglicherSachen : Bool) : Option (Option Bool) :=
  seit fassung155 tag (if darlehen && uebergabeBeweglicherSachen then some true else none)

/-- **§ 155 Abs 1 zweiter Halbsatz:** Versteigern des Faustpfands ohne Versteigerergewerbe, wenn das Darlehen nicht zur bestimmten Zeit zurückgezahlt wird (`rueckzahlung`: Tag der Zahlung, `none`: noch
    nicht).
    * @key 10007517/p155/abs1 -/
def versteigernErlaubt (tag bestimmteZeit : Datum) (pfandleiher : Bool) (rueckzahlung : Option Datum) : Option Befugnis :=
  seit fassung155 tag (.aus (Wertung.und (.ofBool pfandleiher)
    (match rueckzahlung with
     | some z => (rechtzeitigMitOderOhneVerschiebung bestimmteZeit z).nicht
     | none => (rechtzeitigMitOderOhneVerschiebung bestimmteZeit tag).nicht)))

/-- Die Themen, die die Geschäftsordnung nach Abs 2 jedenfalls regeln muss, und die Bedingungen mit den Grundsätzen für das Entgelt. -/
structure Geschaeftsordnung where
  bedingungen : Bool
  grundsaetzeEntgelt : Bool
  /-- lit a: verbotene Pfanddarlehen. -/
  verbotenePfanddarlehen : Bool
  /-- lit b -/
  verbotWeiterverpfaendung : Bool
  /-- lit c -/
  pfandleihbuecher : Bool
  /-- lit d -/
  pfandscheine : Bool
  /-- lit e -/
  verlustPfandschein : Bool
  /-- lit f -/
  umsetzenPfand : Bool
  /-- lit g -/
  verkaufPfand : Bool
  /-- lit h -/
  einstellungOderRuhen : Bool

/-- **§ 155 Abs 2 Satz 1 und 2:** Enthält die Geschäftsordnung das Verlangte?
    * @key 10007517/p155/abs2/satz1
    * @key 10007517/p155/abs2/satz2
    * @key 10007517/p155/abs2/lita
    * @key 10007517/p155/abs2/litb
    * @key 10007517/p155/abs2/litc
    * @key 10007517/p155/abs2/litd
    * @key 10007517/p155/abs2/lite
    * @key 10007517/p155/abs2/litf
    * @key 10007517/p155/abs2/litg
    * @key 10007517/p155/abs2/lith -/
def inhaltVollstaendig (g : Geschaeftsordnung) : Bool :=
  g.bedingungen && g.grundsaetzeEntgelt && g.verbotenePfanddarlehen && g.verbotWeiterverpfaendung && g.pfandleihbuecher && g.pfandscheine
    && g.verlustPfandschein && g.umsetzenPfand && g.verkaufPfand && g.einstellungOderRuhen

/-- Ob der Landeshauptmann genehmigen muss. -/
inductive Genehmigungsergebnis where
  | zuGenehmigen
  /-- Aus dem Satz folgt kein Anspruch. -/
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- **§ 155 Abs 2 Schlussteil Satz 1:** Zu genehmigen, wenn die Bestimmungen die ordnungsgemäße Ausübung sicherstellen und die Interessen der Verpfänder wahren; die Geschäftsordnung muss das Verlangte
    enthalten.
    * @key 10007517/p155/abs2/s1/satz1 -/
def genehmigung (tag : Datum) (g : Geschaeftsordnung) (ordnungsgemaess interessenGewahrt : Wertung) : Option Genehmigungsergebnis :=
  seit fassung155 tag (match Wertung.und (.ofBool (inhaltVollstaendig g)) (Wertung.und ordnungsgemaess interessenGewahrt) with
    | .ja => .zuGenehmigen
    | .nein => .keinAnspruch
    | .offen => .offen)

/-- **§ 155 Abs 2 Schlussteil Satz 2:** Vor der Genehmigung darf das Gewerbe nicht ausgeübt werden.
    * @key 10007517/p155/abs2/s1/satz2 -/
def ausuebungErlaubt (tag : Datum) (genehmigtSeit : Option Datum) : Option Wertung :=
  seit fassung155 tag (match genehmigtSeit with
    | some g => if Datum.le g tag then .offen else .nein
    | none => .nein)

/-- **§ 155 Abs 2 Schlussteil Satz 3:** Die genehmigte Geschäftsordnung ist in den Kundenräumen ersichtlich zu machen.
    * @key 10007517/p155/abs2/s1/satz3 -/
def aushangErfuellt (tag : Datum) (genehmigt ersichtlichGemacht : Bool) : Option (Option Bool) :=
  seit fassung155 tag (if genehmigt then some ersichtlichGemacht else none)

/-- **§ 155 Abs 2 Schlussteil Satz 4:** Jede Änderung ist genehmigungspflichtig; ohne Änderung sagt der Satz nichts.
    * @key 10007517/p155/abs2/s1/satz4 -/
def aenderungGenehmigungspflichtig (tag : Datum) (geaendert : Bool) : Option (Option Bool) :=
  seit fassung155 tag (if geaendert then some true else none)

/-- Wer eine Auskunft über die Verpfänder verlangt. -/
inductive Frager where
  | privatperson | sicherheitsbehoerde | sonstige
  deriving DecidableEq, Repr

/-- **§ 155 Abs 3 Z 1 und 3:** Privaten gegenüber Stillschweigen über die Vertragspartner; die Sicherheitsbehörden dürfen während der Geschäftsstunden Nachschau halten und Auskünfte verlangen. Über
    andere Frager sagt der Absatz nichts.
    * @key 10007517/p155/abs3/satz1
    * @key 10007517/p155/abs3/z1
    * @key 10007517/p155/abs3/z3 -/
def auskunftUeberVerpfaender (tag : Datum) (f : Frager) (waehrendGeschaeftsstunden : Bool) : Option Wertung :=
  seit fassung155 tag (match f with
    | .privatperson => .nein
    | .sicherheitsbehoerde => if waehrendGeschaeftsstunden then .ja else .offen
    | .sonstige => .offen)

/-- **§ 155 Abs 3 Z 2:** Mitteilungen über verlorene oder entzogene Gegenstände geordnet und nachschaubereit aufbewahren.
    * @key 10007517/p155/abs3/z2 -/
def mitteilungenOrdnung (tag : Datum) (geordnet nachschaubereit : Bool) : Option Bool := seit fassung155 tag (geordnet && nachschaubereit)

/-! ## § 156: Versicherung für Fahrten mit Personen in Anhängern -/

/-- **§ 156 Satz 1:** Betroffen ist, wer Personen mit Anhängern befördert, deren Zugmaschine nicht dem KFG unterliegt oder von den Haftpflichtbestimmungen nach § 1 Abs 2 lit a, b und Abs 3 KFG
    ausgenommen ist; die Versicherung muss die Höchstbeträge des EKHG decken, die beim Abschluss gelten.
    * @key 10007517/p156/t1/satz1 -/
def versicherungGenuegt (tag : Datum) (personenInAnhaengern nichtNachKfgOderAusgenommen : Bool) (deckungCent hoechstbetragBeimAbschlussCent : Nat) : Option (Option Bool) :=
  seit fassung156 tag (if personenInAnhaengern && nichtNachKfgOderAusgenommen then some (decide (hoechstbetragBeimAbschlussCent ≤ deckungCent)) else none)

/-- **§ 156 Satz 2:** Nach einer Erhöhung ist die Versicherung innerhalb eines Jahres nach deren Inkrafttreten anzupassen.
    * @key 10007517/p156/t1/satz2 -/
def anpassungRechtzeitig (tag inkrafttretenDerErhoehung angepasst : Datum) : Option Wertung :=
  seit fassung156 tag (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre inkrafttretenDerErhoehung 1) angepasst)

/-! ## § 158: Versteigerung -/

/-- Was versteigert wird. -/
inductive Gegenstand where
  | beweglicheSache | liegenschaftSuperaedifikatBaurecht
  deriving DecidableEq, Repr

/-- **§ 158 Abs 1 Satz 1:** Öffentliche Versteigerung auf eigene oder fremde Rechnung braucht die Berechtigung, auch im Rahmen eines anderen Gewerbes. Ausgenommen ist das eigene Faustpfand des
    Pfandleihers (§ 155 Abs 1). Für nichtöffentliche Verkäufe sagt der Satz nichts.
    * @key 10007517/p158/abs1/satz1 -/
def brauchtVersteigererGewerbe (tag : Datum) (oeffentlicheVersteigerung eigenesFaustpfandDesPfandleihers : Bool) : Option (Option Bool) :=
  seit fassung158 tag (if oeffentlicheVersteigerung then some (!eigenesFaustpfandDesPfandleihers) else none)

/-- **§ 158 Abs 1 Satz 2:** Für Liegenschaften, Superädifikate und Baurechte gelten die §§ 87a bis 87e NO und § 2 NotariatsaktG.
    * @key 10007517/p158/abs1/satz2 -/
def notariatsregelnGelten (tag : Datum) (g : Gegenstand) : Option (Option Bool) :=
  seit fassung158 tag (match g with | .liegenschaftSuperaedifikatBaurecht => some true | .beweglicheSache => none)

/-- **§ 158 Abs 3:** Versteigerer bedienen sich einer Geschäftsordnung und machen sie in den Kundenräumen ersichtlich.
    * @key 10007517/p158/abs3/satz1
    * @key 10007517/p158/abs3/satz2 -/
def versteigererPflichtenErfuellt (tag : Datum) (hatGeschaeftsordnung ersichtlichGemacht : Bool) : Option Bool :=
  seit fassung158 tag (hatGeschaeftsordnung && ersichtlichGemacht)

/-! ## Sätze -/

/-- Zur bestimmten Zeit 1. Juni 2026 (Montag) bezahlt: nicht versteigern; am Tag danach nicht bezahlt: versteigern. -/
theorem versteigern_nur_bei_verzug :
    versteigernErlaubt ⟨2026, 6, 10⟩ ⟨2026, 6, 1⟩ true (some ⟨2026, 6, 1⟩) = some .ausDieserStelleNicht ∧
    versteigernErlaubt ⟨2026, 6, 10⟩ ⟨2026, 6, 1⟩ true (some ⟨2026, 6, 2⟩) = some .ja ∧
    versteigernErlaubt ⟨2026, 6, 2⟩ ⟨2026, 6, 1⟩ true none = some .ja ∧
    versteigernErlaubt ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ true none = some .ausDieserStelleNicht := by
  decide

/-- Ohne Genehmigung keine Ausübung, am Tag davor nicht. -/
theorem ohne_genehmigung_keine_ausuebung :
    ausuebungErlaubt ⟨2026, 6, 1⟩ none = some .nein ∧ ausuebungErlaubt ⟨2026, 6, 1⟩ (some ⟨2026, 6, 2⟩) = some .nein ∧
    ausuebungErlaubt ⟨2026, 6, 2⟩ (some ⟨2026, 6, 2⟩) = some .offen := by
  decide

/-- Öffentlich versteigern braucht die Berechtigung; nur das Faustpfand des Pfandleihers nicht. -/
theorem oeffentlich_versteigern_braucht_gewerbe :
    brauchtVersteigererGewerbe ⟨2026, 12, 25⟩ true false = some (some true) ∧
    brauchtVersteigererGewerbe ⟨2026, 12, 25⟩ true true = some (some false) := by
  decide

/-! ## Grenzfälle -/

/-- Eine vollständige Geschäftsordnung. -/
def vollstaendigeOrdnung : Geschaeftsordnung := ⟨true, true, true, true, true, true, true, true, true, true⟩

theorem grenze_pfandleiher :
    let t : Datum := ⟨2002, 8, 1⟩
    let v : Datum := ⟨2002, 7, 31⟩
    brauchtPfandleiherGewerbe t true true = some (some true) ∧ brauchtPfandleiherGewerbe t false true = some none ∧
    brauchtPfandleiherGewerbe t true false = some none ∧ brauchtPfandleiherGewerbe v true true = none ∧
    versteigernErlaubt ⟨2026, 6, 10⟩ ⟨2026, 6, 1⟩ false none = some .ausDieserStelleNicht ∧ versteigernErlaubt v ⟨2002, 1, 1⟩ true none = none ∧
    versteigernErlaubt ⟨2026, 6, 10⟩ ⟨2026, 6, 6⟩ true (some ⟨2026, 6, 8⟩) = some .offen ∧
    inhaltVollstaendig vollstaendigeOrdnung = true ∧
    inhaltVollstaendig { vollstaendigeOrdnung with bedingungen := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with grundsaetzeEntgelt := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with verbotenePfanddarlehen := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with verbotWeiterverpfaendung := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with pfandleihbuecher := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with pfandscheine := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with verlustPfandschein := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with umsetzenPfand := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with verkaufPfand := false } = false ∧
    inhaltVollstaendig { vollstaendigeOrdnung with einstellungOderRuhen := false } = false := by decide

theorem grenze_pfandleiher_ordnung :
    let t : Datum := ⟨2002, 8, 1⟩
    let v : Datum := ⟨2002, 7, 31⟩
    let g := vollstaendigeOrdnung
    genehmigung t g .ja .ja = some .zuGenehmigen ∧ genehmigung t g .nein .ja = some .keinAnspruch ∧ genehmigung t g .ja .nein = some .keinAnspruch ∧
    genehmigung t g .offen .ja = some .offen ∧ genehmigung t { g with pfandscheine := false } .ja .ja = some .keinAnspruch ∧ genehmigung v g .ja .ja = none ∧
    ausuebungErlaubt v none = none ∧ aushangErfuellt t true true = some (some true) ∧ aushangErfuellt t true false = some (some false) ∧
    aushangErfuellt t false true = some none ∧ aushangErfuellt v true true = none ∧
    aenderungGenehmigungspflichtig t true = some (some true) ∧ aenderungGenehmigungspflichtig t false = some none ∧ aenderungGenehmigungspflichtig v true = none ∧
    auskunftUeberVerpfaender t .privatperson true = some .nein ∧ auskunftUeberVerpfaender t .sicherheitsbehoerde true = some .ja ∧
    auskunftUeberVerpfaender t .sicherheitsbehoerde false = some .offen ∧ auskunftUeberVerpfaender t .sonstige true = some .offen ∧ auskunftUeberVerpfaender v .privatperson true = none ∧
    mitteilungenOrdnung t true true = some true ∧ mitteilungenOrdnung t false true = some false ∧ mitteilungenOrdnung t true false = some false ∧ mitteilungenOrdnung v true true = none := by decide

theorem grenze_versicherung_versteigerung :
    let t : Datum := ⟨2009, 1, 1⟩
    versicherungGenuegt t true true 100 100 = some (some true) ∧ versicherungGenuegt t true true 99 100 = some (some false) ∧
    versicherungGenuegt t false true 99 100 = some none ∧ versicherungGenuegt t true false 99 100 = some none ∧ versicherungGenuegt ⟨2008, 2, 26⟩ true true 100 100 = none ∧
    anpassungRechtzeitig t ⟨2026, 1, 1⟩ ⟨2027, 1, 4⟩ = some .offen ∧ anpassungRechtzeitig t ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    anpassungRechtzeitig t ⟨2026, 6, 1⟩ ⟨2027, 6, 2⟩ = some .nein ∧ anpassungRechtzeitig ⟨2008, 2, 26⟩ ⟨2007, 1, 1⟩ ⟨2007, 2, 1⟩ = none ∧
    brauchtVersteigererGewerbe t false false = some none ∧ brauchtVersteigererGewerbe t true true = some (some false) ∧
    brauchtVersteigererGewerbe ⟨2008, 12, 31⟩ true false = none ∧
    notariatsregelnGelten t .liegenschaftSuperaedifikatBaurecht = some (some true) ∧ notariatsregelnGelten t .beweglicheSache = some none ∧
    notariatsregelnGelten ⟨2008, 12, 31⟩ .beweglicheSache = none ∧
    versteigererPflichtenErfuellt t true true = some true ∧ versteigererPflichtenErfuellt t false true = some false ∧ versteigererPflichtenErfuellt t true false = some false ∧
    versteigererPflichtenErfuellt ⟨2008, 12, 31⟩ true true = none := by decide

/-- Am ersten Tag der jeweiligen Fassung wird schon gerechnet. -/
theorem grenze_pfandleiher_beginn :
    versteigernErlaubt ⟨2002, 8, 1⟩ ⟨2002, 8, 1⟩ true none = some .ausDieserStelleNicht ∧ ausuebungErlaubt ⟨2002, 8, 1⟩ none = some .nein ∧
    versicherungGenuegt ⟨2008, 2, 27⟩ true true 100 100 = some (some true) ∧ anpassungRechtzeitig ⟨2008, 2, 27⟩ ⟨2008, 2, 27⟩ ⟨2008, 3, 3⟩ = some .ja := by decide

end AustrianLawLean.GewO.Pfandleiher155
