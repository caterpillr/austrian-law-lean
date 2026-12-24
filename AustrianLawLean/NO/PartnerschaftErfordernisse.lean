import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.NO.NotarPartnerschaft

/-!
# Notare: Erfordernisse der Notar-Partnerschaft und der Gesellschaft bürgerlichen Rechts (§§ 25 bis 29 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 25 (`NOR40263737`), § 26 (`NOR40015675`), § 27 (`NOR40015676`), § 28 (`NOR40015677`), § 29 (`NOR40015678`)

Zitate:
* **§ 25 NO:**
  * § 25 Satz 1: „Bei einer Notar-Partnerschaft müssen ferner jederzeit folgende Erfordernisse erfüllt sein:“
  * § 25 Z 1 Satz 1: „Gesellschafter dürfen nur sein“
  * § 25 Z 1 lit a: „Notare, die in Kanzleigemeinschaft stehen oder deren Amtssitze sich im selben oder in benachbarten Bezirksgerichtssprengeln innerhalb desselben Landesgerichtssprengels befinden;“
  * § 25 Z 1 lit b: „die im § 22 Abs. 1 genannten Notariatskandidaten, wenn sie zumindest bei einem der Partnerschaft angehörenden Notar in praktischer Verwendung im Sinn des § 117 Abs. 2 stehen und nicht zusätzlich bei einem nicht der Partnerschaft angehörenden Notar verwendet werden.“
  * § 25 Z 2: „Ist an der Partnerschaft nur ein Notar beteiligt, so muß zumindest ein der Partnerschaft angehörender Notariatskandidat zum Dauersubstituten des Notars bestellt sein.“
  * § 25 Z 3 Satz 1: „Notare dürfen der Partnerschaft nur als persönlich haftende Gesellschafter, Notariatskandidaten können der Partnerschaft auch als Kommanditisten angehören.“
  * § 25 Z 3 Satz 2: „Notariatskandidaten, die der Partnerschaft als persönlich haftende Gesellschafter angehören und zum Dauersubstituten eines der Partnerschaft angehörenden Notars bestellt sind, sind berechtigt, sich als Notar-Partner zu bezeichnen.“
  * § 25 Z 4: „Alle der Partnerschaft angehörenden Notare müssen allein zur Vertretung und Geschäftsführung befugt sein.“
  * § 25 Z 5: „Die Suspension eines an der Partnerschaft beteiligten Notars nach § 158 Abs. 1 Z 3 oder die Entziehung der Substitutionsberechtigung eines Notariatskandidaten nach § 158 Abs. 3 hindern nicht die Zugehörigkeit zur Partnerschaft, wohl aber die Vertretung, Geschäftsführung und das Recht der Teilnahme am Ergebnis der Berufsausübung der anderen Gesellschafter.“
  * § 25 Z 6: „Alle Gesellschafter müssen ihre Rechte im eigenen Namen und für eigene Rechnung innehaben; die treuhändige Übertragung und Ausübung von Gesellschafterrechten ist unzulässig und nichtig.“
  * § 25 Z 7: „Notare und Notariatskandidaten dürfen im Rahmen der Partnerschaft ausschließlich ihren Beruf einschließlich der erforderlichen Hilfstätigkeiten und der Verwaltung des Gesellschaftsvermögens ausüben.“
  * § 25 Z 8 Satz 1: „Notare und Notariatskandidaten dürfen nur einer einzigen Gesellschaft angehören.“
  * § 25 Z 8 Satz 2: „Die Ausübung des Notariats außerhalb der Gesellschaft ist nur in den Fällen der §§ 119 ff zulässig.“
  * § 25 Z 9: „Bei der Willensbildung der Gesellschaft muß Notaren ein bestimmender Einfluß zukommen.“
  * § 25 Z 10: „Prokura und Handlungsvollmacht können nicht wirksam erteilt werden.“
* **§ 26 NO:**
  * § 26: „Wird mit Ausnahme der Fälle des Urlaubs und der Krankheit des Notars seine Substituierung notwendig und ist der als Substitut tätige Notariatskandidat Gesellschafter der betreffenden Partnerschaft oder tritt er mit Zustimmung der anderen Gesellschafter in die Partnerschaft ein, so gelten während der Substitution für ihn die Bestimmungen dieses Hauptstücks für Notare mit Ausnahme der Bestimmungen über die Firma.“
* **§ 27 NO:**
  * § 27 Satz 1: „Jeder der Partnerschaft angehörende Notar und Notariatskandidat ist für die Erfüllung seiner Berufs- und Standespflichten persönlich verantwortlich.“
  * § 27 Satz 2: „Diese Verantwortung kann weder durch den Gesellschaftsvertrag noch durch Beschlüsse der Gesellschafter oder durch Geschäftsführungsmaßnahmen eingeschränkt oder aufgehoben werden.“
* **§ 28 NO:**
  * § 28: „Jeder der Gesellschaft angehörende Notar und Notariatskandidat hat für die Einhaltung der Bestimmungen dieses Hauptstückes zu sorgen, insbesondere durch eine entsprechende Gestaltung des Gesellschaftsvertrags; er darf auch keine diesen Bestimmungen widersprechende tatsächliche Übung einhalten.“
* **§ 29 NO:**
  * § 29: „Werden zur Berufsausübung im Sinn des § 22 Abs. 1 Gesellschaften bürgerlichen Rechts gebildet, so gelten die §§ 22, 23, 24 Abs. 2 und 25 bis 28 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz unter ‚NO §25‘ bis ‚§29‘: je 0 Treffer. Nicht abgefragt: VwGH, VfGH. Die Volltexte der Entscheidungen wurden nicht durchsucht.

## Spannungen

**Wortlautfragen:**
* § 25 Z 1 lit a nennt ‚im selben oder in benachbarten Bezirksgerichtssprengeln innerhalb desselben Landesgerichtssprengels‘; die Kanzleigemeinschaft steht als eigene Alternative daneben.
* § 25 Z 9 verlangt einen ‚bestimmenden Einfluß‘ der Notare, ohne ihn zu erklären: Wertung.

## Befunde

* **Ein Partner allein ist kein Sonderfall:** § 25 Z 2 rechnet schon `NotarPartnerschaft.partnerschaftMoeglich22`; hier kommt sie mit allen übrigen Erfordernissen zusammen (`no_partnerschaft_erfordernisse_beispiele`).
* **Suspension:** Sie beendet die Zugehörigkeit nicht, nimmt aber Vertretung, Geschäftsführung und Teilhabe am Ergebnis (`no_suspension_beispiele`).

## Annahmen

* ‚jederzeit‘: Die Prüfung ist eine Momentaufnahme; der Aufrufer prüft jeden Zeitpunkt.
* Welche Verwendung nach § 117 Abs 2 gilt (nicht gleichzeitig bei einem Nichtpartner), ist Eingabe.

## Nicht modelliert

* Die Verweisziele §§ 119 ff (Ausübung außerhalb der Gesellschaft) sind Eingabe.
* Die sinngemäße Geltung von §§ 23 und 24 Abs 2 für die Gesellschaft bürgerlichen Rechts (Antrag, Kanzleisitz) ist bei den Modulen zu §§ 22 bis 24 gerechnet und nicht eigens wiederholt.
* Die Bezeichnung als Notar-Partner ist nur als Befugnis gerechnet; das Verbot für andere sagt § 25 Z 3 nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 29 NO (Erfordernisse der Gesellschafter, Verantwortung, Gesellschaft bürgerlichen Rechts) | `no_partnerschaft_erfordernisse_beispiele`, `no_suspension_beispiele`, `no_gesellschafter_beispiele`, `no_gesbr_beispiele`

namespace AustrianLawLean.NO.PartnerschaftErfordernisse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.NotarPartnerschaft (Beteiligte22 Rechtsform22 partnerschaftMoeglich22)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## § 25: Gesellschafter -/

/-- Wer Gesellschafter sein soll. -/
inductive Gesellschafter25 where
  | notar (kanzleigemeinschaft selberOderNachbarBezirk selbesLandesgericht : Bool)
  /-- `qualifiziert`: ein Kandidat im Sinn des § 22 Abs 1; `beiPartner`: in praktischer Verwendung bei mindestens einem Partner-Notar; `auchBeiNichtpartner`: zusätzlich bei einem Nichtpartner. -/
  | kandidat (qualifiziert beiPartner auchBeiNichtpartner : Bool)
  | andere
  deriving DecidableEq, Repr

/-- **§ 25 Z 1:** Darf diese Person Gesellschafter sein? Notare in Kanzleigemeinschaft oder mit Amtssitz im selben oder benachbarten Bezirksgerichtssprengel desselben Landesgerichts, Kandidaten im Sinn des
    § 22 Abs 1 mit Verwendung bei einem Partner-Notar und ohne zusätzliche Verwendung bei einem Nichtpartner.
    * @key p25/z1/satz1
    * @key p25/z1/lita
    * @key p25/z1/litb -/
def gesellschafterZulaessig25 : Gesellschafter25 → Bool
  | .notar kg bez lg => kg || (bez && lg)
  | .kandidat q p n => q && p && !n
  | .andere => false

theorem no_gesellschafter_beispiele :
    gesellschafterZulaessig25 (.notar true false false) = true ∧ gesellschafterZulaessig25 (.notar false true true) = true ∧ gesellschafterZulaessig25 (.notar false true false) = false ∧
    gesellschafterZulaessig25 (.notar false false true) = false ∧ gesellschafterZulaessig25 (.kandidat true true false) = true ∧ gesellschafterZulaessig25 (.kandidat false true false) = false ∧
    gesellschafterZulaessig25 (.kandidat true false false) = false ∧ gesellschafterZulaessig25 (.kandidat true true true) = false ∧ gesellschafterZulaessig25 .andere = false := by decide

/-- **§ 25 Z 3 Satz 1:** Notare dürfen nur persönlich haften; Kandidaten können auch Kommanditisten sein.
    * @key p25/z3/satz1 -/
def stellungZulaessig25 (istNotar kommanditist : Bool) : Bool := !(istNotar && kommanditist)

/-- **§ 25 Z 3 Satz 2:** Darf sich die Person als ‚Notar-Partner‘ bezeichnen? Sagt das Gesetz nur für den persönlich haftenden, zum Dauersubstituten eines Partner-Notars bestellten Kandidaten.
    * @key p25/z3/satz2 -/
def notarPartnerBezeichnung25 (kandidat persoenlichHaftend dauersubstitut : Bool) : Ausgang :=
  if kandidat && persoenlichHaftend && dauersubstitut then .besteht else .nichtGeregelt

/-- Die Rechte eines Gesellschafters. -/
structure Rechte25 where
  zugehoerigkeit : Ausgang
  vertretung : Ausgang
  geschaeftsfuehrung : Ausgang
  ergebnisteilnahme : Ausgang
  deriving DecidableEq, Repr

/-- **§ 25 Z 5:** Die Suspension eines Notars (§ 158 Abs 1 Z 3) oder die Entziehung der Substitutionsberechtigung eines Kandidaten (§ 158 Abs 3) hindert nicht die Zugehörigkeit, wohl aber Vertretung,
    Geschäftsführung und die Teilnahme am Ergebnis der anderen. Ohne eine solche Maßnahme sagt die Ziffer nichts.
    * @key p25/z5 -/
def rechteWaehrend25 (suspendiert entzogen : Bool) : Rechte25 :=
  if suspendiert || entzogen then ⟨.besteht, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen⟩
  else ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩

theorem no_suspension_beispiele :
    rechteWaehrend25 true false = ⟨.besteht, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen⟩ ∧ rechteWaehrend25 false true = ⟨.besteht, .ausgeschlossen, .ausgeschlossen, .ausgeschlossen⟩ ∧
    (rechteWaehrend25 false false).vertretung = .nichtGeregelt := by decide

/-- Die Erfordernisse des § 25 Z 2 bis 10, soweit sie nicht schon die Beteiligten beschreiben. -/
structure Partnerschaft25 where
  dauersubstitutBestellt : Wertung
  /-- Z 3: Kein Notar ist nur Kommanditist. -/
  keinNotarKommanditist : Bool
  /-- Z 4: Alle Notare sind allein vertretungs- und geschäftsführungsbefugt. -/
  notareAlleinVertretungsbefugt : Bool
  /-- Z 6: Alle halten ihre Rechte im eigenen Namen und auf eigene Rechnung (keine Treuhand). -/
  keineTreuhand : Bool
  /-- Z 7: Die Berufsangehörigen üben nur ihren Beruf samt Hilfstätigkeiten und Vermögensverwaltung aus. -/
  nurBerufUndVermoegen : Bool
  /-- Z 8 Satz 1: Jeder gehört nur einer Gesellschaft an. -/
  nurEineGesellschaft : Bool
  /-- Z 8 Satz 2: Das Notariat wird außerhalb der Gesellschaft nur in den Fällen der §§ 119 ff ausgeübt. -/
  ausserhalbNurSubstitution : Bool
  /-- Z 9 (unbestimmt). -/
  bestimmenderEinflussNotare : Wertung
  deriving DecidableEq, Repr

/-- Die Art einer Vertretungsmacht. -/
inductive Vollmacht25 where
  | prokura
  | handlungsvollmacht
  | andere
  deriving DecidableEq, Repr

/-- **§ 25 Z 10:** Kann diese Vertretungsmacht wirksam erteilt werden? Prokura und Handlungsvollmacht nicht; zu anderen Vollmachten sagt die Ziffer nichts.
    * @key p25/z10 -/
def erteilbar25 : Vollmacht25 → Ausgang
  | .prokura | .handlungsvollmacht => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- **§ 25 Z 6:** Die treuhändige Übertragung oder Ausübung von Gesellschafterrechten ist unzulässig und nichtig; im eigenen Namen auf eigene Rechnung sagt die Ziffer nichts weiter.
    * @key p25/z6 -/
def treuhandUebertragung25 (treuhaendig : Bool) : Ausgang := if treuhaendig then .ausgeschlossen else .nichtGeregelt

/-- **§ 22 Abs 1:** Die Anzahlen der Beteiligten aus der Gesellschafterliste: Notare, Kandidaten mit allen Erfordernissen zur Erlangung einer Notarstelle, sonstige (andere Personen und Kandidaten ohne diese Erfordernisse). -/
def beteiligte25 (gs : List Gesellschafter25) : Beteiligte22 :=
  ⟨(gs.filter (fun g => match g with | .notar .. => true | _ => false)).length,
   (gs.filter (fun g => match g with | .kandidat q _ _ => q | _ => false)).length,
   (gs.filter (fun g => match g with | .kandidat q _ _ => !q | .andere => true | _ => false)).length⟩

/-- **§ 25:** Müssen die Erfordernisse jederzeit erfüllt sein, liegen sie alle vor? Z 1 und 3 je Gesellschafter, Z 2 über `partnerschaftMoeglich22` mit den aus der Liste gezählten Beteiligten; `none` vor dem 1. August 2024.
    * @key p25/t1/satz1
    * @key p25/z2
    * @key p25/z4
    * @key p25/z7
    * @key p25/z8/satz1
    * @key p25/z8/satz2
    * @key p25/z9 -/
def erfordernisseErfuellt25 (stichtag : Datum) (r : Rechtsform22) (gs : List Gesellschafter25) (p : Partnerschaft25) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 8, 1⟩ then none else
  (partnerschaftMoeglich22 stichtag (beteiligte25 gs) p.dauersubstitutBestellt r).map fun moeglich =>
    let fest := gs.all gesellschafterZulaessig25 && p.keinNotarKommanditist && p.notareAlleinVertretungsbefugt && p.keineTreuhand && p.nurBerufUndVermoegen &&
      p.nurEineGesellschaft && p.ausserhalbNurSubstitution
    let m : Wertung := match moeglich with
      | .besteht => .ja
      | .offen => .offen
      | _ => .nein
    Wertung.und (Wertung.und (Wertung.ofBool fest) m) p.bestimmenderEinflussNotare

/-- **§ 29:** Für die Gesellschaft bürgerlichen Rechts zur Berufsausübung gelten §§ 22, 23, 24 Abs 2 und 25 bis 28 sinngemäß: Die Erfordernisse des § 25 werden geprüft, wobei die Gesellschaft bürgerlichen Rechts an die Stelle der in § 22 Abs 1
    genannten Rechtsformen tritt (sinngemäß). Die Firma (§ 24 Abs 1) ist nicht genannt.
    * @key p29/t1 -/
def erfordernisseGesbr29 (stichtag : Datum) (gs : List Gesellschafter25) (p : Partnerschaft25) : Option Wertung := erfordernisseErfuellt25 stichtag .og gs p

/-- Eine Partnerschaft, in der alles erfüllt ist. -/
def musterPartnerschaft25 : Partnerschaft25 := ⟨.ja, true, true, true, true, true, true, .ja⟩

/-- Zwei Notare in Kanzleigemeinschaft. -/
def musterZweiNotare25 : List Gesellschafter25 := [.notar true false false, .notar true false false]

theorem no_partnerschaft_erfordernisse_beispiele :
    erfordernisseErfuellt25 ⟨2024, 8, 1⟩ .og musterZweiNotare25 musterPartnerschaft25 = some .ja ∧
    erfordernisseErfuellt25 ⟨2024, 7, 31⟩ .og musterZweiNotare25 musterPartnerschaft25 = none ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og [.notar false true false, .notar true false false] musterPartnerschaft25 = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .andere musterZweiNotare25 musterPartnerschaft25 = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og [] musterPartnerschaft25 = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og [.notar true false false] musterPartnerschaft25 = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og [.notar true false false, .kandidat true true false] musterPartnerschaft25 = some .ja ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og [.notar true false false, .kandidat true true false] { musterPartnerschaft25 with dauersubstitutBestellt := .offen } = some .offen ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with bestimmenderEinflussNotare := .offen } = some .offen ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with keinNotarKommanditist := false } = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with notareAlleinVertretungsbefugt := false } = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with keineTreuhand := false } = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with nurBerufUndVermoegen := false } = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with nurEineGesellschaft := false } = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with ausserhalbNurSubstitution := false } = some .nein ∧
    erfordernisseErfuellt25 ⟨2026, 12, 24⟩ .og musterZweiNotare25 { musterPartnerschaft25 with bestimmenderEinflussNotare := .nein } = some .nein ∧
    beteiligte25 [.notar true false false, .kandidat true true false, .kandidat false true false, .andere] = ⟨1, 1, 2⟩ ∧
    stellungZulaessig25 true true = false ∧ stellungZulaessig25 true false = true ∧ stellungZulaessig25 false true = true ∧
    notarPartnerBezeichnung25 true true true = .besteht ∧ notarPartnerBezeichnung25 false true true = .nichtGeregelt ∧ notarPartnerBezeichnung25 true false true = .nichtGeregelt ∧
    notarPartnerBezeichnung25 true true false = .nichtGeregelt ∧ erteilbar25 .prokura = .ausgeschlossen ∧ erteilbar25 .handlungsvollmacht = .ausgeschlossen ∧ erteilbar25 .andere = .nichtGeregelt ∧ treuhandUebertragung25 true = .ausgeschlossen ∧
    treuhandUebertragung25 false = .nichtGeregelt := by decide

/-! ## §§ 26 bis 29 -/

/-- **§ 26:** Für den Substituten, der Gesellschafter ist oder mit Zustimmung eintritt, gelten während der Substitution die Bestimmungen für Notare (ohne die Firma), wenn die Substituierung nicht Urlaub oder
    Krankheit ist. Bei Urlaub oder Krankheit nimmt § 26 den Fall aus.
    * @key p26/t1 -/
def substitutWieNotar26 (urlaubOderKrankheit kandidatIstGesellschafter trittMitZustimmungEin : Bool) : Ausgang :=
  if urlaubOderKrankheit then .nichtGeregelt else if kandidatIstGesellschafter || trittMitZustimmungEin then .besteht else .nichtGeregelt

/-- Woher eine Einschränkung der Verantwortung stammen soll. -/
inductive Einschraenkung27 where
  | gesellschaftsvertrag
  | gesellschafterbeschluss
  | geschaeftsfuehrung
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 27:** Jeder Notar und Kandidat ist für die Berufs- und Standespflichten persönlich verantwortlich; das lässt sich durch Vertrag, Beschluss oder Geschäftsführung nicht einschränken.
    * @key p27/t1/satz1
    * @key p27/t1/satz2 -/
def verantwortungEinschraenkbar27 : Einschraenkung27 → Ausgang
  | .gesellschaftsvertrag | .gesellschafterbeschluss | .geschaeftsfuehrung => .ausgeschlossen
  | .sonstige => .nichtGeregelt

/-- **§ 28:** Sorgt ein Gesellschafter für die Einhaltung: Der Vertrag entsprechend gestaltet und keine widersprechende Übung?
    * @key p28/t1 -/
def sorgfaltErfuellt28 (vertragEntsprechendGestaltet widersprechendeUebung : Wertung) : Wertung :=
  Wertung.und vertragEntsprechendGestaltet (Wertung.nicht widersprechendeUebung)

theorem no_gesbr_beispiele :
    erfordernisseGesbr29 ⟨2026, 12, 24⟩ musterZweiNotare25 musterPartnerschaft25 = some .ja ∧ erfordernisseGesbr29 ⟨2026, 12, 24⟩ [.notar true false false] musterPartnerschaft25 = some .nein ∧
    erfordernisseGesbr29 ⟨2024, 7, 31⟩ musterZweiNotare25 musterPartnerschaft25 = none ∧ substitutWieNotar26 false true false = .besteht ∧ substitutWieNotar26 false false true = .besteht ∧
    substitutWieNotar26 false false false = .nichtGeregelt ∧ substitutWieNotar26 true true true = .nichtGeregelt ∧
    verantwortungEinschraenkbar27 .gesellschaftsvertrag = .ausgeschlossen ∧ verantwortungEinschraenkbar27 .gesellschafterbeschluss = .ausgeschlossen ∧
    verantwortungEinschraenkbar27 .geschaeftsfuehrung = .ausgeschlossen ∧ verantwortungEinschraenkbar27 .sonstige = .nichtGeregelt ∧
    sorgfaltErfuellt28 .ja .nein = .ja ∧ sorgfaltErfuellt28 .ja .ja = .nein ∧ sorgfaltErfuellt28 .nein .nein = .nein ∧ sorgfaltErfuellt28 .ja .offen = .offen := by decide

end AustrianLawLean.NO.PartnerschaftErfordernisse
