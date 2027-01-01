import AustrianLawLean.ASVG.Leistungen116
import AustrianLawLean.ASVG.Leistungszustaendigkeit126
import AustrianLawLean.ASVG.Ruhen89

/-!
# Beamten-Kranken- und Unfallversicherung: Leistungen, Versicherungsfall und Anspruch in der Krankenversicherung (§§ 51 bis 55a, 57 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 51 (`NOR40150980`), § 52 (`NOR40264448`), § 53 (`NOR40196078`), § 53a (`NOR40178550`), § 54 (`NOR12095525`), § 55 (`NOR40125164`), § 55a (`NOR40211589`), § 57 (`NOR40062246`).
Abs 1a des § 55 rechnet `BKUVG.Leistungen`.

Zitate:
* **§ 51 Abs 5 Satz 2:** „bis zur Höhe von 436,04 € gezahlt werden.“
* **§ 53 Z 3 Satz 1:** „mit dem Beginn der achten Woche vor der voraussichtlichen Entbindung; wenn aber die Entbindung vor diesem Zeitpunkt erfolgt, mit der Entbindung;“
* **§ 55 Abs 1 Satz 1:** „wenn der Versicherungsfall während der Versicherung eingetreten ist oder die Krankheit im Zeitpunkt des Beginnes der Versicherung bereits bestanden hat.“
* **§ 55 Abs 3 Satz 1:** „ruht der Anspruch des/der Versicherten auf Leistungen der Krankenversicherung für die eigene Person.“
* **§ 55 Abs 4:** „Für die Zeit der Aufrechterhaltung der Krankenversicherung gemäß § 7 Abs. 2 Z 3 besteht kein Anspruch auf Kranken- oder Wochengeld.“
* **§ 55a Abs 2:** „so bleibt der frühere Versicherungsträger für den betreffenden Versicherungsfall weiter leistungszuständig.“
* **§ 57 Satz 2:** „Die Barleistungen gebühren aus jeder der in Betracht kommenden Versicherungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §51"` beim OGH (keine Treffer); §§ 52 bis 55a und 57 nicht abgefragt. Zu § 55 Abs 1 siehe RS0086022 im Kopf von `BKUVG.Angehoerige`.

## Befunde

* **Wer schon vor Beginn der Versicherung krank war, hat Anspruch (`bkuvg_anspruch_vorbestehende_krankheit`).**
* **Der Zuschuss zu den Bestattungskosten ist freiwillig und höchstens 436,04 € (`bkuvg_bestattung`).**
* **Der Versicherungsfall der Mutterschaft beginnt acht Wochen vor der voraussichtlichen Entbindung oder, wenn das Kind früher kommt, mit der Entbindung (`bkuvg_mutterschaft_acht_wochen`).**

## Annahmen

* „Mit dem Beginn der achten Woche vor der voraussichtlichen Entbindung“ sind 56 Tage vor dem Tag der voraussichtlichen Entbindung (Lesart).
* Das Fenster des § 55a Abs 3 reicht von diesem Tag bis zur tatsächlichen Entbindung, beide eingeschlossen; ist der voraussichtliche Tag unbekannt, ist die Frage offen.
* Ob der Versicherungsfall während der Versicherung eingetreten ist und ob eine Krankheit schon bestand, sind Eingaben (§ 55 Abs 1).

## Nicht modelliert

* Aufgaben und Verwendung der Mittel der Krankenversicherung (§ 51 Abs 1 bis 4): Programm und Ermessen ohne Anspruch.
* Welche Leistungen die Satzung als freiwillige vorsieht.

## Mutationsprüfung

50 gültige Mutanten, 49 getötet. Der Überlebende vertauscht die Glieder eines Und in `istKrankheit` und ist gleichbedeutend.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 55a, 57 B-KUVG (Leistungen, Versicherungsfall, Anspruch, Zuständigkeitswechsel, Doppelversicherung) | `bkuvg_anspruch_vorbestehende_krankheit`, `bkuvg_bestattung`, `bkuvg_mutterschaft_acht_wochen`, `bkuvg_wechsel_kranken_wochengeld`

namespace AustrianLawLean.BKUVG.Krankenversicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Aufgaben (§ 51 Abs 5) -/

/-- § 51 Abs 5: Zuschuss zu den Bestattungskosten beim Tod eines Versicherten, eines nach § 55 Anspruchsberechtigten oder Angehörigen (`imKreis`): nur nach Satzung und Leistungsfähigkeit, höchstens
    436,04 € und nicht mehr als getragen.
    @key p51/abs5/satz1
    @key p51/abs5/satz2
    @nicht-modelliert p51/abs1/satz1: Aufgabenbeschreibung ohne Anspruchsvoraussetzung
    @nicht-modelliert p51/abs1/z1: Aufgabe der Früherkennung, Leistungen in § 61a
    @nicht-modelliert p51/abs1/z2: Aufgabe für Krankheit und Mutterschaft, Leistungen in §§ 62 ff
    @nicht-modelliert p51/abs1/z3: Aufgabe für Zahnbehandlung und Zahnersatz, Leistungen in §§ 69 ff
    @nicht-modelliert p51/abs1/z4: Aufgabe der medizinischen Rehabilitation
    @nicht-modelliert p51/abs1/z5: Aufgabe der Gesundheitsförderung und Prävention
    @nicht-modelliert p51/abs2/satz1: Ermessen über Mittelverwendung
    @nicht-modelliert p51/abs2/z1: Maßnahmen der erweiterten Heilbehandlung, Ermessen
    @nicht-modelliert p51/abs2/z2: Maßnahmen zur Krankheitsverhütung, Ermessen
    @nicht-modelliert p51/abs2/s1: Schlussteil des Ermessens
    @nicht-modelliert p51/abs3: Förderung gemeinnütziger Einrichtungen, Ermessen
    @nicht-modelliert p51/abs4: Forschung, Ermessen -/
def bestattungszuschuss (imKreis satzung : Wertung) (getragen : Nat) : ASVG.Leistungen116.Zuschuss :=
  ASVG.Leistungen116.bestattungszuschuss imKreis satzung getragen

/-! ## Leistungen (§ 52) -/

/-- Versicherungsfall und Früherkennung. -/
inductive Fall where
  | frueherkennung
  | krankheit
  | mutterschaft
  deriving DecidableEq, Repr

/-- Leistungsarten des § 52. -/
inductive Leistungsart where
  | vorsorgeuntersuchung
  | krankenbehandlung
  | hauskrankenpflege
  | anstaltspflege
  | beistand
  | heilmittelHeilbehelfe
  | pflegeInKrankenanstalt
  | reiseTransport
  deriving DecidableEq, Repr

/-- § 52: Die Leistungen je Fall; Reise- und Transportkosten gehören zu Krankheit und Mutterschaft (Schlussteil).
    @key p52/t1/satz1
    @key p52/z1
    @key p52/z2
    @key p52/z3/satz1
    @key p52/z3/lita
    @key p52/z3/litb
    @key p52/z3/litc
    @key p52/s1
    @nicht-modelliert p52/z3/s1: Aufhebungsvermerke ohne Regel -/
def leistungen : Fall → List Leistungsart
  | .frueherkennung => [.vorsorgeuntersuchung]
  | .krankheit => [.krankenbehandlung, .hauskrankenpflege, .anstaltspflege, .reiseTransport]
  | .mutterschaft => [.beistand, .heilmittelHeilbehelfe, .pflegeInKrankenanstalt, .reiseTransport]

/-! ## Eintritt des Versicherungsfalls (§§ 53, 53a) -/

/-- § 53 Z 1: Krankheit: regelwidriger Körper- oder Geisteszustand, der die Krankenbehandlung notwendig macht (wie § 120 ASVG).
    @key p53/t1/satz1
    @key p53/z1 -/
def istKrankheit (regelwidrig notwendig : Wertung) : Wertung := ASVG.Leistungen116.istKrankheit regelwidrig notwendig

/-- § 53 Z 2: Eintritt der Arbeitsunfähigkeit infolge Krankheit: Beginn der durch die Krankheit herbeigeführten Arbeitsunfähigkeit.
    @key p53/z2 -/
def arbeitsunfaehigkeitEintritt (krankheit arbeitsunfaehigkeit : Option Datum) : Option Datum :=
  ASVG.Leistungen116.eintritt .arbeitsunfaehigkeit ⟨krankheit, arbeitsunfaehigkeit, none⟩

/-- Beginn der achten Woche vor dem Tag `d` (56 Tage). -/
def achtWochenVor (d : Datum) : Datum := Datum.ofTag (d.toTag - 56)

/-- § 53 Z 3 Satz 1: Eintritt der Mutterschaft. `voraussichtlich`: festgestellter Tag der voraussichtlichen Entbindung, `entbindung`: Tag der Entbindung.
    `none`: weder festgestellt noch entbunden.
    @key p53/z3/satz1 -/
def mutterschaftEintritt (voraussichtlich entbindung : Option Datum) : Option Datum :=
  match voraussichtlich, entbindung with
  | some v, some e => some (if e.lt (achtWochenVor v) then e else achtWochenVor v)
  | some v, none => some (achtWochenVor v)
  | none, some e => some (achtWochenVor e)
  | none, none => none

/-- § 53 Z 3 Satz 2: Darüber hinaus gilt die Mutterschaft für die Dauer eines Beschäftigungsverbots nach fachärztlichem, arbeitsinspektions- oder amtsärztlichem Zeugnis bei Gefahr für Mutter oder Kind
    als eingetreten, bei Dienstnehmerinnen.
    @key p53/z3/satz2 -/
def mutterschaftVerbot (dienstnehmerin beschaeftigungsverbotNachZeugnis gefaehrdet : Wertung) : Wertung :=
  und dienstnehmerin (und beschaeftigungsverbotNachZeugnis gefaehrdet)

/-- § 53a Abs 1 Satz 1: Die Organspende in nicht auf Gewinn gerichteter Absicht steht einer Krankheit gleich.
    @key p53a/abs1/satz1 -/
def spendeGleichKrankheit (teilUebertragung : Bool) (nichtAufGewinn : Wertung) : Wertung :=
  ASVG.Leistungen116.spendeGleichKrankheit teilUebertragung nichtAufGewinn

/-- § 53a Abs 1 Satz 2 und 3: Der Fall beginnt mit der ersten ärztlichen Maßnahme vor der Entnahme und umfasst die Nachkontrolle nach § 9 OTPG.
    @key p53a/abs1/satz2
    @key p53a/abs1/satz3 -/
def spendeUmfasst (ersteMassnahme tag : Datum) (m : ASVG.Leistungen116.Massnahme) : Bool := ASVG.Leistungen116.spendeUmfasst ersteMassnahme tag m

/-- § 53a Abs 2: Ist eine Erstattung durch den ausländischen Träger nirgends vorgesehen, erbringt der Träger der Empfängerin oder des Empfängers die Sachleistungen für die Spenderin oder den Spender.
    `some true`: er erbringt sie; `none`: dieser Absatz verpflichtet nicht (Erstattung nach Unionsrecht, Abkommen oder ausländischem Recht vorgesehen, oder kein grenzüberschreitender Fall).
    @key p53a/abs2 -/
def traegerDesEmpfaengers (grenzueberschreitend unionsrecht abkommen auslaendischesRecht : Bool) : Option Bool :=
  ASVG.Leistungen116.traegerDesEmpfaengers grenzueberschreitend unionsrecht abkommen auslaendischesRecht

/-! ## Arten der Leistungen (§ 54) -/

/-- § 54: Besteht ein Rechtsanspruch? Pflichtleistungen ja, freiwillige Leistungen nein.
    @key p54/abs1/satz1
    @key p54/abs1/z1
    @key p54/abs1/z2
    @key p54/abs2/satz1
    @key p54/abs2/satz2 -/
def rechtsanspruch (pflichtleistung : Bool) : Bool := ASVG.Leistungen116.rechtsanspruch (if pflichtleistung then .mindestleistung else .freiwillig)

/-! ## Anspruch (§ 55) -/

/-- Leistung, um die es geht (für § 55 Abs 4). -/
inductive Geldart where
  | krankengeld
  | wochengeld
  | sonstige
  deriving DecidableEq, Repr

/-- § 55 Abs 1 Satz 1, Abs 3 und 4: Besteht Anspruch auf die Leistung? `versichertOderAngehoeriger`: Versicherte oder Angehörige nach § 56; `waehrendVersicherung`: der Fall trat während der
    Versicherung ein; `krankheitBeiBeginn`: die Krankheit bestand bei ihrem Beginn schon; `imWehrdienst`, `eigenePerson`, `teilversichertLitE`: Präsenz- oder Ausbildungsdienst; `aufrechterhaltenNach7Abs2Z3`:
    Zeit der Aufrechterhaltung nach § 7 Abs 2 Z 3.
    @key p55/abs1/satz1
    @key p55/abs3/satz1
    @key p55/abs3/satz2
    @key p55/abs4
    @nicht-modelliert p55/abs2: Begriffsbestimmung für „Versicherte“ in den folgenden Paragrafen -/
def anspruch (versichertOderAngehoeriger waehrendVersicherung krankheitBeiBeginn : Wertung) (geld : Geldart) (imWehrdienst eigenePerson teilversichertLitE aufrechterhaltenNach7Abs2Z3 : Bool) : Wertung :=
  let ruht := ASVG.Ruhen89.wehrdienstRuht .kv eigenePerson imWehrdienst teilversichertLitE || (aufrechterhaltenNach7Abs2Z3 && geld != .sonstige)
  und (und versichertOderAngehoeriger (oder waehrendVersicherung krankheitBeiBeginn)) (ofBool (!ruht))

/-- § 55 Abs 1 Satz 2: Über das Ende der Versicherung oder Angehörigeneigenschaft hinaus wird weitergewährt, solange es derselbe Versicherungsfall ist.
    @key p55/abs1/satz2 -/
def weiterzugewaehren (gleicherVersicherungsfall : Wertung) : Wertung := gleicherVersicherungsfall

/-! ## Wechsel der Zuständigkeit (§ 55a) -/

/-- Welche Leistung beim Wechsel läuft. -/
inductive Laufend where
  /-- Krankheit bei Weitergewährung nach § 55 Abs 1 Satz 2. -/
  | krankheit
  /-- Kranken- oder Wochengeld (auch ruhend). -/
  | krankenOderWochengeld
  /-- § 134 Abs 2 und 3 ASVG (über § 84 B-KUVG). -/
  | krankheit134
  deriving DecidableEq, Repr

/-- § 55a Abs 1, 2 und 4: Wer ist nach dem Wechsel zuständig? `andererRechtsbereich`: der neue Träger nach einem anderen Bundesgesetz (Abs 4 Satz 2).
    @key p55a/abs1/satz1
    @key p55a/abs1/satz2
    @key p55a/abs2
    @key p55a/abs4/satz1
    @key p55a/abs4/satz2 -/
def zustaendig (l : Laufend) (andererRechtsbereich : Bool) : ASVG.Leistungszustaendigkeit126.Traeger :=
  match l with
  | .krankheit => .neuerNachEigenemRecht
  | .krankenOderWochengeld => .frueherer
  | .krankheit134 => if andererRechtsbereich then .neuerNachEigenemRecht else .neuer

/-- § 55a Abs 3: Wechsel zwischen der BVAEB und einem anderen Träger zwischen acht Wochen vor der voraussichtlichen und der tatsächlichen Entbindung: Ab dann erbringt der neue Träger die
    Mutterschaftsleistungen, ohne Wochengeld (Abs 2). `bvaebBeteiligt`: ein Träger ist die BVAEB. `none`: für diesen Wechsel nichts geregelt.
    @key p55a/abs3 -/
def neuerTraegerBeiMutterschaft (bvaebBeteiligt : Bool) (voraussichtlich entbindung wechsel : Datum) (wochengeld : Bool) : Option Bool :=
  if bvaebBeteiligt && (achtWochenVor voraussichtlich).le wechsel && wechsel.le entbindung then some (!wochengeld) else none

/-! ## Mehrfache Versicherung (§ 57) -/

/-- § 57 Satz 1: Sachleistungen und Erstattungen nur einmal, vom zuerst in Anspruch genommenen Träger (wie § 128 ASVG).
    @key p57/t1/satz1 -/
def sachleistungVon {α : Type} (inanspruchnahmen : List α) : Option α := ASVG.Leistungszustaendigkeit126.sachleistungVon inanspruchnahmen

/-- § 57 Satz 2: Barleistungen gebühren aus jeder Versicherung.
    @key p57/t1/satz2 -/
def barleistung (jeVersicherung : List Nat) : Nat := ASVG.Leistungszustaendigkeit126.barleistung jeVersicherung

/-! ## Sätze und Beispiele -/

/-- Anspruch hat auch, wer schon bei Beginn der Versicherung krank war; ohne beides und ohne Versicherung nicht. -/
theorem bkuvg_anspruch_vorbestehende_krankheit :
    anspruch ja nein ja .sonstige false true false false = ja ∧ anspruch ja ja nein .sonstige false true false false = ja ∧
    anspruch ja nein nein .sonstige false true false false = nein ∧ anspruch nein ja ja .sonstige false true false false = nein ∧
    anspruch ja offen nein .sonstige false true false false = offen := by decide

theorem bkuvg_anspruch_ruhen_beispiele :
    anspruch ja ja nein .sonstige true true false false = nein ∧ anspruch ja ja nein .sonstige true false false false = ja ∧
    anspruch ja ja nein .sonstige true true true false = ja ∧ anspruch ja ja nein .krankengeld false true false true = nein ∧
    anspruch ja ja nein .wochengeld false true false true = nein ∧ anspruch ja ja nein .sonstige false true false true = ja ∧
    weiterzugewaehren ja = ja ∧ weiterzugewaehren nein = nein ∧ weiterzugewaehren offen = offen ∧
    rechtsanspruch true = true ∧ rechtsanspruch false = false := by decide

/-- Der Zuschuss zu den Bestattungskosten ist nie höher als 436,04 € und ohne Satzung nicht vorgesehen. -/
theorem bkuvg_bestattung :
    bestattungszuschuss ja ja 100000 = .kann 43604 ∧ bestattungszuschuss ja ja 30000 = .kann 30000 ∧
    bestattungszuschuss ja nein 30000 = .nichtVorgesehen ∧ bestattungszuschuss nein ja 30000 = .nichtVorgesehen ∧
    bestattungszuschuss ja offen 30000 = .offen := by decide

/-- Bei voraussichtlicher Entbindung am 1. Mai 2027 beginnt der Fall am 6. März; früher nur, wenn das Kind vorher kommt. -/
theorem bkuvg_mutterschaft_acht_wochen :
    mutterschaftEintritt (some ⟨2027, 5, 1⟩) none = some ⟨2027, 3, 6⟩ ∧
    mutterschaftEintritt (some ⟨2027, 5, 1⟩) (some ⟨2027, 3, 5⟩) = some ⟨2027, 3, 5⟩ ∧
    mutterschaftEintritt (some ⟨2027, 5, 1⟩) (some ⟨2027, 4, 20⟩) = some ⟨2027, 3, 6⟩ ∧
    mutterschaftEintritt none (some ⟨2027, 5, 1⟩) = some ⟨2027, 3, 6⟩ ∧ mutterschaftEintritt none none = none ∧
    mutterschaftVerbot ja ja ja = ja ∧ mutterschaftVerbot nein ja ja = nein ∧ mutterschaftVerbot ja offen ja = offen ∧ mutterschaftVerbot ja ja nein = nein := by decide +kernel

theorem bkuvg_eintritt_beispiele :
    istKrankheit ja ja = ja ∧ istKrankheit nein ja = nein ∧ istKrankheit ja nein = nein ∧ istKrankheit offen ja = offen ∧
    arbeitsunfaehigkeitEintritt (some ⟨2027, 2, 1⟩) (some ⟨2027, 2, 3⟩) = some ⟨2027, 2, 3⟩ ∧
    arbeitsunfaehigkeitEintritt (some ⟨2027, 2, 3⟩) (some ⟨2027, 2, 1⟩) = none ∧ arbeitsunfaehigkeitEintritt none (some ⟨2027, 2, 1⟩) = none ∧
    spendeGleichKrankheit true ja = ja ∧ spendeGleichKrankheit true nein = nein ∧ spendeGleichKrankheit false ja = nein ∧
    spendeUmfasst ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ .nachkontrolleOTPG = true ∧ spendeUmfasst ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ .entnahme = false ∧
    traegerDesEmpfaengers true false false false = some true ∧ traegerDesEmpfaengers true true false false = none ∧
    traegerDesEmpfaengers false false false false = none ∧
    (leistungen .krankheit).contains .reiseTransport = true ∧ (leistungen .mutterschaft).contains .beistand = true ∧
    (leistungen .frueherkennung).contains .reiseTransport = false := by decide +kernel

/-- Bei Kranken- und Wochengeld bleibt der frühere Träger zuständig, bei anderen Leistungen aus der Krankheit geht die Zuständigkeit über. -/
theorem bkuvg_wechsel_kranken_wochengeld :
    zustaendig .krankenOderWochengeld false = .frueherer ∧ zustaendig .krankheit false = .neuerNachEigenemRecht ∧
    zustaendig .krankheit134 false = .neuer ∧ zustaendig .krankheit134 true = .neuerNachEigenemRecht ∧
    neuerTraegerBeiMutterschaft true ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 3, 6⟩ false = some true ∧
    neuerTraegerBeiMutterschaft true ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 3, 5⟩ false = none ∧
    neuerTraegerBeiMutterschaft true ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ true = some false ∧
    neuerTraegerBeiMutterschaft true ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 5, 4⟩ false = none ∧
    neuerTraegerBeiMutterschaft false ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ ⟨2027, 4, 1⟩ false = none := by decide +kernel

theorem bkuvg_mehrfach_beispiele : sachleistungVon [1, 2] = some 1 ∧ sachleistungVon ([] : List Nat) = none ∧ barleistung [100, 200] = 300 := by decide

/-- Die Leistungen je Fall nach § 52. -/
theorem bkuvg_leistungen_je_fall :
    leistungen .frueherkennung = [.vorsorgeuntersuchung] ∧
    leistungen .krankheit = [.krankenbehandlung, .hauskrankenpflege, .anstaltspflege, .reiseTransport] ∧
    leistungen .mutterschaft = [.beistand, .heilmittelHeilbehelfe, .pflegeInKrankenanstalt, .reiseTransport] := by decide

end AustrianLawLean.BKUVG.Krankenversicherung
