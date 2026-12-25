import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Bestellungen54
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Berufsdetektive und Bewachungsgewerbe (§ 130 GewO 1994)

Was darf ein Berufsdetektiv, was ein Bewacher, wie lange ist geheim, was sie erfahren, und welche Regeln gelten für ihre Ausweise (Gewerbelegitimation) und für die Personen, die sie einsetzen.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 130 (`NOR40247753`) seit 1. Jänner 2025. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 130 GewO 1994:**
  * § 130 Abs 1: „Gewerbetreibende, die zur Ausübung des Gewerbes der Berufsdetektive berechtigt sind, sind auch zur Bewachung beweglicher Sachen berechtigt, wenn diese Bewachung im Zusammenhang mit dem Schutz von Personen (§ 129 Abs. 1 Z 7) steht.“
  * § 130 Abs 2 Satz 1: „Gewerbetreibenden, die zur Ausübung des Gewerbes der Berufsdetektive berechtigt sind, steht das Recht zu, sich der Berufsbezeichnung … Berufsdetektiv … zu bedienen.“
  * § 130 Abs 2 Satz 2: „Arbeitnehmern, die zur Ausübung der im § 129 Abs. 1 genannten Tätigkeiten verwendet werden, steht das Recht zu, sich der Berufsbezeichnung … Berufsdetektivassistent … zu bedienen.“
  * § 130 Abs 2 Satz 3: „Andere Berufsbezeichnungen und auch zustehende Amtsbezeichnungen dürfen bei der Gewerbeausübung nicht gebraucht werden.“
  * § 130 Abs 3: „Gewerbetreibende, die zur Ausübung des Bewachungsgewerbes berechtigt sind, sind auch zur Fahrzeug- und Transportbegleitung berechtigt.“
  * § 130 Abs 4 Satz 1: „Die im § 129 Abs. 1 Z 2 und 4 angeführten Tätigkeiten dürfen nur so weit ausgeübt werden, als dadurch behördliche Untersuchungshandlungen nicht beeinträchtigt werden.“
  * § 130 Abs 4 Satz 2: „Den diesbezüglichen Anordnungen der Organe des öffentlichen Sicherheitsdienstes ist hiebei unverzüglich Folge zu leisten.“
  * § 130 Abs 5 Satz 1: „Gewerbetreibende, die zur Ausübung des Gewerbes der Berufsdetektive berechtigt sind, sind zur Verschwiegenheit über die ihnen anvertrauten Angelegenheiten verpflichtet.“
  * § 130 Abs 5 Satz 2: „Diese Verschwiegenheitspflicht besteht nicht, wenn und insoweit der Auftraggeber ausdrücklich von dieser Pflicht entbindet.“
  * § 130 Abs 5 Satz 3: „Inwieweit die Gewerbetreibenden von der Verpflichtung zur Ablegung eines Zeugnisses zur Einsichtgewährung in Geschäftspapiere oder zur Erteilung von Auskünften über die ihnen in Ausübung des Berufes bekannt gewordenen Umstände in gerichtlichen oder verwaltungsbehördlichen Verfahren befreit sind, richtet sich nach den bezüglichen Rechtsvorschriften.“
  * § 130 Abs 5 Satz 4: „Die vorstehend angeführten Bestimmungen gelten sinngemäß auch für die Arbeitnehmer der Gewerbetreibenden.“
  * § 130 Abs 6: „Gewerbetreibende, die zur Ausübung des Gewerbes der Berufsdetektive berechtigt sind, und deren Arbeitnehmer haben bei der Ausübung der im § 129 Abs. 1 genannten Tätigkeiten die Gewerbelegitimation im Sinne des § 62 mitzuführen, diese auf Verlangen der behördlichen und der Organe des öffentlichen Sicherheitsdienstes vorzuweisen und den genannten Organen zur Einsichtnahme auszuhändigen.“
  * § 130 Abs 7: „Abweichend von § 62 Abs. 4 zweiter Satz ist die Ausstellung der Gewerbelegitimation für den Arbeitnehmer zu versagen, wenn gegen den Arbeitnehmer eine dem § 13 Abs. 1 entsprechende strafgerichtliche Verurteilung vorliegt und nach der Eigenart der strafbaren Handlung und der Persönlichkeit des Verurteilten die Begehung der gleichen oder einer ähnlichen Straftat bei der Ausübung der im § 129 Abs. 1 genannten Tätigkeiten zu befürchten ist.“
  * § 130 Abs 8: „Die zur Ausübung des Gewerbes der Berufsdetektive sowie die zur Ausübung des Bewachungsgewerbes berechtigten Gewerbetreibenden dürfen zur Ausübung der ihren Gewerben vorbehaltenen Tätigkeiten (§ 129 Abs. 1 bzw. Abs. 4) nur Arbeitnehmer verwenden, die eigenberechtigt sind und die für diese Verwendung erforderliche Zuverlässigkeit und Eignung besitzen.“
  * § 130 Abs 9 Satz 1: „Die im Abs. 8 genannten Gewerbetreibenden sind verpflichtet, der Bezirksverwaltungsbehörde, im Gebiet einer Gemeinde, für das die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist, der Landespolizeidirektion, als Sicherheitsbehörde ein Verzeichnis aller Personen, die für eine der im § 129 Abs. 1 bzw. Abs. 4 genannten Tätigkeiten herangezogen werden, spätestens zwei Wochen vor dem Beginn ihrer Verwendung vorzulegen; jede Änderung hinsichtlich der für die im § 129 Abs. 1 bzw. Abs. 4 genannten Tätigkeiten herangezogenen Personen ist dieser Behörde binnen zwei Wochen anzuzeigen.“
  * § 130 Abs 9 Satz 2: „Das Verzeichnis oder die Anzeigen von Änderungen dieses Verzeichnisses haben neben dem Vor- und Familiennamen der betreffenden Person auch deren Geburtsdatum, Geburtsort, Staatsangehörigkeit und Unterkunft (Wohnung) zu enthalten.“
  * § 130 Abs 10: „Ist auf Grund bestimmter Tatsachen die Zuverlässigkeit einer gemäß Abs. 9 bekannt gegebenen Person nicht gegeben, so hat die Sicherheitsbehörde dem Gewerbetreibenden ohne unnötigen Aufschub schriftlich mitzuteilen, dass der Betroffene die erforderliche Zuverlässigkeit nicht besitzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 130‘ 12 Treffer.

* **VwGH Ra 2025/11/0065** (28. April 2026) und **Ra 2026/01/0089** (3. August 2026): Die Sicherheitsgewerbe geben keine Befugnis zur Parteienvertretung vor Behörden:
  ECLI:AT:VWGH:2026:RA2026010089.L01 »Mangels ausdrücklicher Regelung einer Befugnis zur Parteienvertretung vor Verwaltungsbehörden und Gerichten ist die Parteienvertretung«
  dort für Auskünfte aus der Zulassungsevidenz nicht vom Berechtigungsumfang erfasst. Nicht gerechnet.
* **VwGH Ro 2025/04/0021** (25. November 2025, § 130 Abs 8 bis 10): ECLI:AT:VWGH:2025:RO2025040021.J03 »zeitigt weder für den Gewerbeinhaber noch für den betreffenden Arbeitnehmer unmittelbare Rechtsfolgen«. Die Ergebnisse ändert das nicht.

## Befunde

* **Berufsdetektive dürfen bewegliche Sachen auch bewachen, wenn das mit dem Schutz von Personen zusammenhängt (`detektiv_bewacht_beim_personenschutz`).** Für andere Fälle folgt aus der Stelle nichts.
* **Für die Gewerbelegitimation gelten andere Versagungsgründe als sonst (`legitimation_abweichend`).** Bei Arbeitnehmern von Berufsdetektiven zählt eine Verurteilung anders als in § 62 Abs 4.

## Annahmen

* § 130 Abs 5 Satz 3 verweist auf eine Zeugnisbefreiung, ohne das Ziel zu bestimmen; nicht gerechnet.
* Ob jemand zuverlässig ist, ist eine Wertung.
* Die Anzeige- und Verzeichnisfristen rechnet `Grundlagen.Fristende` (beide Lesarten an freien Tagen).

## Nicht modelliert

* @nicht-modelliert 10007517/p130/abs5/satz3: Verweis auf eine Zeugnisbefreiung ohne bestimmtes Ziel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 130 GewO | `detektiv_bewacht_beim_personenschutz`, `bezeichnungen130`, `untersuchungsgrenze_nur_z2_z4`, `verschwiegenheit_und_legitimation`, `legitimation_abweichend`, `verwendbare_arbeitnehmer`

namespace AustrianLawLean.GewO.Sicherheitspersonal130

open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.GewO.Gewerbe (Verurteilung Ausschluss)
open AustrianLawLean.GewO.Bestellungen54 (Erlaubnis)

/-- Beginn der gelesenen Fassung des § 130. -/
def fassung130 : Datum := ⟨2025, 1, 1⟩

/-- Wie eine Stelle über eine Tätigkeit oder ein Recht entscheidet. Die Nachbarmodule dieses Pakets benützen diesen Typ mit. -/
inductive Berechtigung where
  /-- Die Stelle gibt das Recht (ein Nebenrecht oder Teil des Gewerbeumfangs). -/
  | nebenrecht
  /-- Die Stelle sagt nur, wer ‚auch‘ darf oder was umfasst ist; für diesen Fall folgt aus ihr nichts. -/
  | ausDieserStelleNicht
  /-- Die Stelle schließt die Rechte aus (‚stehen nicht zu‘). -/
  | stehtNichtZu
  /-- Die Stelle verlangt eine Gewerbeberechtigung. -/
  | brauchtGewerbe
  /-- Die Stelle sagt, dass es insoweit kein reglementiertes Gewerbe ist. -/
  | keinReglementiertes
  /-- Die Stelle verbietet es (‚dürfen nicht‘). -/
  | verboten
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- `ja` gibt das Recht, `nein` folgt nur ‚aus dieser Stelle nicht‘. -/
def ausW (w : Wertung) : Berechtigung :=
  match w with | .ja => .nebenrecht | .nein => .ausDieserStelleNicht | .offen => .offen

/-- **§ 130 Abs 1:** Berufsdetektive dürfen auch bewegliche Sachen bewachen, wenn die Bewachung mit dem Schutz von Personen (§ 129 Abs 1 Z 7) zusammenhängt.
    Mit dem Bewachungsgewerbe (§ 129 Abs 4, Paket 5) wird hier nichts gesagt.
    * @key 10007517/p130/abs1 -/
def bewachungDurchDetektiv (tag : Datum) (berufsdetektivBerechtigt beweglicheSache : Bool) (zusammenhangPersonenschutz : Wertung) : Option Berechtigung :=
  seit fassung130 tag (if berufsdetektivBerechtigt && beweglicheSache then ausW zusammenhangPersonenschutz else .ausDieserStelleNicht)

/-- Wer eine Berufsbezeichnung gebrauchen will. -/
inductive Rolle130 where
  | berufsdetektivGewerbetreibender
  /-- Arbeitnehmer, der für die Tätigkeiten des § 129 Abs 1 verwendet wird. -/
  | detektivArbeitnehmer
  | andere
  deriving DecidableEq, Repr

/-- Die gebrauchte Bezeichnung. -/
inductive Bezeichnung130 where
  | berufsdetektiv
  | berufsdetektivassistent
  | andereBerufsbezeichnung
  | zustehendeAmtsbezeichnung
  deriving DecidableEq, Repr

/-- **§ 130 Abs 2:** Darf die Bezeichnung bei der Gewerbeausübung gebraucht werden? Andere Berufs- und auch zustehende Amtsbezeichnungen dürfen nicht gebraucht werden. Ob ein
    Arbeitnehmer sich ‚Berufsdetektiv‘ nennen darf oder der Gewerbetreibende ‚Berufsdetektivassistent‘, sagt der Satz nicht ausdrücklich (`offen`). Außerhalb der Gewerbeausübung regelt
    der Absatz nichts.
    * @key 10007517/p130/abs2/satz1
    * @key 10007517/p130/abs2/satz2
    * @key 10007517/p130/abs2/satz3 -/
def bezeichnung130 (tag : Datum) (beiGewerbeausuebung : Bool) (r : Rolle130) (b : Bezeichnung130) : Option Erlaubnis :=
  seit fassung130 tag (
    match r, b with
    | .berufsdetektivGewerbetreibender, .berufsdetektiv => .gestattet
    | .detektivArbeitnehmer, .berufsdetektivassistent => .gestattet
    | .andere, _ => .nichtGeregelt
    | _, .andereBerufsbezeichnung => if beiGewerbeausuebung then .verboten else .nichtGeregelt
    | _, .zustehendeAmtsbezeichnung => if beiGewerbeausuebung then .verboten else .nichtGeregelt
    | _, _ => .offen)

/-- **§ 130 Abs 3:** Das Bewachungsgewerbe darf auch Fahrzeuge und Transporte begleiten.
    * @key 10007517/p130/abs3 -/
def fahrzeugbegleitung (tag : Datum) (bewachungsBerechtigt : Bool) : Option Berechtigung :=
  seit fassung130 tag (if bewachungsBerechtigt then .nebenrecht else .ausDieserStelleNicht)

/-- Die Tätigkeiten des § 129 Abs 1, an die § 130 Abs 4 anknüpft. -/
inductive Taetigkeit129 where
  | z2
  | z4
  | andere
  deriving DecidableEq, Repr

/-- **§ 130 Abs 4 Satz 1:** Die Tätigkeiten nach § 129 Abs 1 Z 2 und 4 sind nur so weit zulässig, als behördliche Untersuchungshandlungen nicht beeinträchtigt werden. Für die
    anderen Ziffern sagt der Satz nichts.
    * @key 10007517/p130/abs4/satz1 -/
def untersuchungsgrenze (tag : Datum) (t : Taetigkeit129) (beeintraechtigt : Wertung) : Option Erlaubnis :=
  seit fassung130 tag (
    match t with
    | .andere => .nichtGeregelt
    | _ => match beeintraechtigt with | .ja => .verboten | .nein => .gestattet | .offen => .offen)

/-- **§ 130 Abs 4 Satz 2:** Anordnungen der Organe des öffentlichen Sicherheitsdienstes zu dieser Grenze ist unverzüglich Folge zu leisten (`true`: Pflicht). Ohne eine solche
    Anordnung und bei anderen Tätigkeiten regelt der Satz nichts.
    * @key 10007517/p130/abs4/satz2 -/
def anordnungZuBefolgen (tag : Datum) (t : Taetigkeit129) (anordnungOrganSicherheitsdienst : Bool) : Option (Aussage Bool) :=
  seit fassung130 tag (if decide (t ≠ .andere) && anordnungOrganSicherheitsdienst then .gilt true else .nichtGeregelt)

/-- Wer über eine Angelegenheit schweigen soll. -/
inductive Geheimnistraeger where
  | berufsdetektivGewerbetreibender
  | arbeitnehmerDesDetektivs
  | andere
  deriving DecidableEq, Repr

/-- Die Lage der Verschwiegenheit. -/
inductive Verschwiegenheit where
  | verschwiegen
  | entbunden
  /-- § 130 Abs 5 verpflichtet diese Person oder diese Angelegenheit nicht. -/
  | keinePflichtNachAbs5
  deriving DecidableEq, Repr

/-- **§ 130 Abs 5 Satz 1, 2 und 4:** Die Pflicht zur Verschwiegenheit über anvertraute Angelegenheiten entfällt, soweit der Auftraggeber ausdrücklich entbindet. Sie gilt
    sinngemäß für Arbeitnehmer.
    * @key 10007517/p130/abs5/satz1
    * @key 10007517/p130/abs5/satz2
    * @key 10007517/p130/abs5/satz4 -/
def verschwiegenheit (tag : Datum) (p : Geheimnistraeger) (anvertraut ausdruecklichEntbundenFuerDiese : Bool) : Option Verschwiegenheit :=
  seit fassung130 tag (
    if decide (p = .andere) || !anvertraut then .keinePflichtNachAbs5
    else if ausdruecklichEntbundenFuerDiese then .entbunden else .verschwiegen)

/-- Die Pflichten rund um die Gewerbelegitimation. -/
structure Legitimationspflicht where
  mitfuehren : Bool
  /-- Auf Verlangen der behördlichen Organe und der Organe des öffentlichen Sicherheitsdienstes vorzuweisen und zur Einsicht auszuhändigen. -/
  vorweisenUndAushaendigen : Bool
  deriving DecidableEq, Repr

/-- **§ 130 Abs 6:** Berufsdetektive und ihre Arbeitnehmer führen bei den Tätigkeiten des § 129 Abs 1 die Legitimation mit (§ 62, Paket 2); auf Verlangen eines Organs weisen sie sie
    vor und händigen sie aus. Privaten gegenüber und außerhalb dieser Tätigkeiten sagt der Absatz nichts.
    * @key 10007517/p130/abs6 -/
def legitimationspflicht (tag : Datum) (p : Geheimnistraeger) (beiTaetigkeit129Abs1 verlangtVonOrgan : Bool) : Option (Aussage Legitimationspflicht) :=
  seit fassung130 tag (
    if decide (p = .andere) || !beiTaetigkeit129Abs1 then .nichtGeregelt else .gilt ⟨true, verlangtVonOrgan⟩)

/-- **§ 130 Abs 7:** ‚Abweichend von § 62 Abs. 4 zweiter Satz‘ ist die Legitimation eines Arbeitnehmers zu versagen, wenn eine dem § 13 Abs 1 entsprechende Verurteilung
    vorliegt (die Schwellen des § 13 Abs 1, nicht die drei Monate des § 62) und die gleiche oder eine ähnliche Straftat bei den Tätigkeiten des § 129 Abs 1 zu befürchten ist. Dieselben
    Eingaben wie in Paket 2 (`Bestellungen54.zuVersagen`), andere Gründe (`legitimation_abweichend`). Die Verurteilung mit Tilgung und Vergleichbarkeit ist die des
    Moduls `Gewerbe`.
    * @key 10007517/p130/abs7 -/
def versagen130 (tag : Datum) (v : Gewerbe.Verurteilung) (wiederholungZuBefuerchten : Wertung) : Option Wertung :=
  seit fassung130 tag (
    Wertung.und (if Gewerbe.schliesstAus v then .ja else if Gewerbe.schliesstAusOffen v then .offen else .nein) wiederholungZuBefuerchten)

/-- Das Gewerbe, das Arbeitnehmer für vorbehaltene Tätigkeiten verwendet. -/
inductive Gewerbe130 where
  | berufsdetektiv
  | bewachung
  | andere
  deriving DecidableEq, Repr

/-- **§ 130 Abs 8:** Vorbehaltene Tätigkeiten dürfen nur Arbeitnehmer ausführen, die eigenberechtigt, zuverlässig und geeignet sind. Ein fehlendes Merkmal schlägt eine offene
    Wertung. Sind alle drei Merkmale erfüllt, erlaubt dieser Satz die Verwendung (andere Hindernisse prüft er nicht).
    * @key 10007517/p130/abs8 -/
def verwendbar (tag : Datum) (g : Gewerbe130) (vorbehalteneTaetigkeit eigenberechtigt : Bool) (zuverlaessig geeignet : Wertung) : Option Erlaubnis :=
  seit fassung130 tag (
    if decide (g = .andere) || !vorbehalteneTaetigkeit then .nichtGeregelt
    else match Wertung.und (.ofBool eigenberechtigt) (Wertung.und zuverlaessig geeignet) with
      | .ja => .gestattet | .nein => .verboten | .offen => .offen)

/-- Die Behörde, an die §§ 130 Abs 9, 144 Abs 4, 146 und 147 verweisen. -/
inductive Behoerde130 where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- **§ 130 Abs 9 Satz 1:** die Sicherheitsbehörde: in Gemeinden, für die die Landespolizeidirektion Sicherheitsbehörde erster Instanz ist, die Landespolizeidirektion, sonst die
    Bezirksverwaltungsbehörde. §§ 144 Abs 4, 146 und 147 benützen dieselbe Funktion. -/
def sicherheitsbehoerde (lpdSicherheitsbehoerdeErsterInstanz : Bool) : Behoerde130 :=
  if lpdSicherheitsbehoerdeErsterInstanz then .landespolizeidirektion else .bezirksverwaltungsbehoerde

/-- **§ 130 Abs 9 Satz 1, Halbsatz 1:** Ist das Verzeichnis rechtzeitig vorgelegt? Spätestens zwei Wochen vor dem Beginn der Verwendung (zurückberechnete Frist gegenüber einer
    Behörde): Fällt der letzte Tag auf einen freien Tag, ist offen, ob schon der Werktag davor gilt (`Grundlagen.Fristende`, Lesarten für Rückwärtsfristen).
    * @key 10007517/p130/abs9/satz1 -/
def verzeichnisRechtzeitig (tag beginnVerwendung vorlage : Datum) : Option Wertung :=
  seit fassung130 tag ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginnVerwendung.toTag - 14)).rechtzeitig vorlage.toTag)

/-- **§ 130 Abs 9 Satz 1, Halbsatz 2:** Eine Änderung der verwendeten Personen ist binnen zwei Wochen anzuzeigen. Die Frist ist eine der Gewerbeordnung (kein Verfahrensrecht): an einem
    freien letzten Tag ist offen, ob sie auf den nächsten Werktag rückt.
    * @key 10007517/p130/abs9/satz1 -/
def aenderungAnzeigeRechtzeitig (tag aenderung anzeige : Datum) : Option Wertung :=
  seit fassung130 tag (rechtzeitigMitOderOhneVerschiebung (aenderung.plusTage 14) anzeige)

/-- Die Angaben in Verzeichnis und Änderungsanzeige. -/
structure Personenangaben where
  vorname : Bool
  familienname : Bool
  geburtsdatum : Bool
  geburtsort : Bool
  staatsangehoerigkeit : Bool
  unterkunft : Bool
  deriving DecidableEq, Repr

/-- **§ 130 Abs 9 Satz 2:** Sind alle Angaben da?
    * @key 10007517/p130/abs9/satz2 -/
def angabenVollstaendig (tag : Datum) (a : Personenangaben) : Option Bool :=
  seit fassung130 tag (a.vorname && a.familienname && a.geburtsdatum && a.geburtsort && a.staatsangehoerigkeit && a.unterkunft)

/-- **§ 130 Abs 10:** Ist auf Grund bestimmter Tatsachen die Zuverlässigkeit einer gemeldeten Person nicht gegeben, teilt die Sicherheitsbehörde das dem Gewerbetreibenden ohne
    unnötigen Aufschub schriftlich mit. `ja` heißt: Pflicht zur Mitteilung.
    * @key 10007517/p130/abs10 -/
def mitteilungUnzuverlaessig (tag : Datum) (nachAbs9BekanntGegeben : Bool) (unzuverlaessigAufGrundTatsachen : Wertung) : Option Wertung :=
  seit fassung130 tag (Wertung.und (.ofBool nachAbs9BekanntGegeben) unzuverlaessigAufGrundTatsachen)

/-! ## Sätze -/

def tag0 : Datum := ⟨2026, 12, 25⟩

theorem detektiv_bewacht_beim_personenschutz :
    bewachungDurchDetektiv tag0 true true .ja = some .nebenrecht ∧ bewachungDurchDetektiv tag0 true true .nein = some .ausDieserStelleNicht ∧
    bewachungDurchDetektiv tag0 true false .ja = some .ausDieserStelleNicht ∧ bewachungDurchDetektiv tag0 false true .ja = some .ausDieserStelleNicht ∧
    bewachungDurchDetektiv tag0 true true .offen = some .offen ∧ fahrzeugbegleitung tag0 true = some .nebenrecht ∧
    fahrzeugbegleitung tag0 false = some .ausDieserStelleNicht := by decide

theorem bezeichnungen130 :
    bezeichnung130 tag0 true .berufsdetektivGewerbetreibender .berufsdetektiv = some .gestattet ∧
    bezeichnung130 tag0 true .detektivArbeitnehmer .berufsdetektivassistent = some .gestattet ∧
    bezeichnung130 tag0 true .detektivArbeitnehmer .berufsdetektiv = some .offen ∧
    bezeichnung130 tag0 true .berufsdetektivGewerbetreibender .zustehendeAmtsbezeichnung = some .verboten ∧
    bezeichnung130 tag0 true .detektivArbeitnehmer .andereBerufsbezeichnung = some .verboten ∧
    bezeichnung130 tag0 false .berufsdetektivGewerbetreibender .andereBerufsbezeichnung = some .nichtGeregelt := by decide

theorem untersuchungsgrenze_nur_z2_z4 :
    untersuchungsgrenze tag0 .z2 .ja = some .verboten ∧ untersuchungsgrenze tag0 .z4 .nein = some .gestattet ∧
    untersuchungsgrenze tag0 .andere .ja = some .nichtGeregelt ∧ anordnungZuBefolgen tag0 .z2 true = some (.gilt true) ∧
    anordnungZuBefolgen tag0 .andere true = some .nichtGeregelt ∧ anordnungZuBefolgen tag0 .z4 false = some .nichtGeregelt := by decide

theorem verschwiegenheit_und_legitimation :
    verschwiegenheit tag0 .arbeitnehmerDesDetektivs true false = some .verschwiegen ∧
    verschwiegenheit tag0 .berufsdetektivGewerbetreibender true true = some .entbunden ∧
    verschwiegenheit tag0 .berufsdetektivGewerbetreibender false false = some .keinePflichtNachAbs5 ∧
    verschwiegenheit tag0 .andere true false = some .keinePflichtNachAbs5 ∧
    legitimationspflicht tag0 .arbeitnehmerDesDetektivs true true = some (.gilt ⟨true, true⟩) ∧
    legitimationspflicht tag0 .berufsdetektivGewerbetreibender true false = some (.gilt ⟨true, false⟩) ∧
    legitimationspflicht tag0 .berufsdetektivGewerbetreibender false true = some .nichtGeregelt ∧
    legitimationspflicht tag0 .andere true true = some .nichtGeregelt := by decide

/-- Ein Listendelikt mit einem Tag Freiheitsstrafe: Nach § 62 Abs 4 (Paket 2) kein Versagungsgrund, nach § 130 Abs 7 bei Wiederholungsgefahr sehr wohl. -/
theorem legitimation_abweichend :
    versagen130 tag0 { listendelikt := true, freiheitsstrafeTage := 1 } .ja = some .ja ∧
    Bestellungen54.zuVersagen tag0 true (some ⟨0, 1, 0, false, .ja⟩) = some .nein ∧
    versagen130 tag0 { freiheitsstrafeTage := 90 } .ja = some .nein ∧
    versagen130 tag0 { freiheitsstrafeTage := 91, ausland := some .offen } .ja = some .offen ∧
    versagen130 tag0 { freiheitsstrafeTage := 91 } .nein = some .nein ∧
    versagen130 tag0 { freiheitsstrafeTage := 91, getilgt := true } .ja = some .nein := by decide

theorem verwendbare_arbeitnehmer :
    verwendbar tag0 .bewachung true true .ja .ja = some .gestattet ∧ verwendbar tag0 .berufsdetektiv true false .offen .offen = some .verboten ∧
    verwendbar tag0 .berufsdetektiv true true .offen .ja = some .offen ∧ verwendbar tag0 .andere true true .ja .ja = some .nichtGeregelt ∧
    verwendbar tag0 .bewachung false true .nein .nein = some .nichtGeregelt ∧
    sicherheitsbehoerde true = .landespolizeidirektion ∧ sicherheitsbehoerde false = .bezirksverwaltungsbehoerde := by decide

/-- Beginn der Verwendung am 18. Jänner 2027 (Montag): vorgelegt bis Montag, 4. Jänner, rechtzeitig, am 5. zu spät. Beginn am 16. Jänner (Samstag): der rechnerisch letzte Tag ist
    Samstag, 2. Jänner; ob schon Donnerstag, 31. Dezember, galt, ist offen. -/
theorem verzeichnis_und_aenderung :
    verzeichnisRechtzeitig tag0 ⟨2027, 1, 18⟩ ⟨2027, 1, 4⟩ = some .ja ∧ verzeichnisRechtzeitig tag0 ⟨2027, 1, 18⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    verzeichnisRechtzeitig tag0 ⟨2027, 1, 16⟩ ⟨2027, 1, 1⟩ = some .offen ∧ verzeichnisRechtzeitig tag0 ⟨2027, 1, 16⟩ ⟨2027, 1, 3⟩ = some .nein ∧
    aenderungAnzeigeRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    aenderungAnzeigeRechtzeitig tag0 ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

theorem angaben_und_mitteilung :
    angabenVollstaendig tag0 ⟨true, true, true, true, true, true⟩ = some true ∧ angabenVollstaendig tag0 ⟨true, true, true, false, true, true⟩ = some false ∧
    mitteilungUnzuverlaessig tag0 true .ja = some .ja ∧ mitteilungUnzuverlaessig tag0 false .ja = some .nein ∧
    mitteilungUnzuverlaessig tag0 true .offen = some .offen := by decide

theorem fassungsgrenzen_130 :
    fahrzeugbegleitung ⟨2024, 12, 31⟩ true = none ∧ (fahrzeugbegleitung ⟨2025, 1, 1⟩ true).isSome = true := by decide

end AustrianLawLean.GewO.Sicherheitspersonal130
