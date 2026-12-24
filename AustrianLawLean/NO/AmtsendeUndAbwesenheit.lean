import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Erlöschen des Amtes und Abwesenheit (§§ 19 bis 21 NO)

Wann erlischt das Amt, wer spricht die Enthebung aus, wer muss weiterarbeiten, und wann braucht eine Abwesenheit eine Bewilligung oder Anzeige?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 19 (`NOR40221767`), § 20 (`NOR40072129`), § 21 (`NOR40156004`).

Zitate:
* **§ 19 NO** (`NOR40221767`):
  * § 19 Abs 1 Satz 1: „Das Amt eines Notars erlischt:“
  * § 19 Abs 1 lit a: „der dem Bundesministerium für Justiz und der Notariatskammer anzuzeigenden, unwiderruflichen und unbedingten Zurücklegung zu einem bestimmten Zeitpunkt;“
  * § 19 Abs 1 lit b: „durch den Übertritt zur Rechtsanwaltschaft oder zu einem nach § 7 Abs. 1 Z 2 und 3 mit dem Notariat nicht vereinbaren Amt;“
  * § 19 Abs 1 lit c: „durch den Verlust der Staatsangehörigkeit zu einem der in § 6 Abs. 1 Z 1 genannten Staaten;“
  * § 19 Abs 1 lit d: „durch die rechtskräftige Eröffnung eines Insolvenzverfahrens oder dessen rechtskräftige Nichteröffnung mangels kostendeckenden Vermögens;“
  * § 19 Abs 1 lit e: „mit Ablauf des 31. Jänner nach dem Kalenderjahr, in dem der Notar das 70. Lebensjahr vollendet hat;“
  * § 19 Abs 1 lit f: „durch eine von einem inländischen Gericht ausgesprochene Verurteilung wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe;“
  * § 19 Abs 1 lit g: „infolge der bleibenden Unfähigkeit zur Führung des Notariats wegen körperlicher oder geistiger Gebrechen (§ 183);“
  * § 19 Abs 1 lit h: „infolge eines auf Entsetzung vom Amte lautenden Disziplinarerkenntnisses;“
  * § 19 Abs 1 lit i: „durch den Tod des Notars.“
  * § 19 Abs 1a: „Die mit dem Verlust der Staatsangehörigkeit verbundenen Rechtsfolgen treten nicht ein, wenn der Notar Staatsangehöriger eines der in § 6 Abs. 1 Z 1 genannten Staaten bleibt.“
  * § 19 Abs 2: „Das Bundesministerium für Justiz hat in den in Abs. 1 lit. b bis d und lit. f genannten Fällen nach Anhörung der Notariatskammer die Enthebung des Notars vom Amt auszusprechen; die Notariatskammer hat die unter lit. b bis i genannten Fälle dem Bundesministerium für Justiz unverzüglich anzuzeigen.“
  * § 19 Abs 3: „Das Bundesministerium für Justiz hat die Enthebung in den Fällen des Abs. 1 lit. b bis d und f sowie das Erlöschen des Amtes in den Fällen des Abs. 1 lit. a, e und i den Präsidenten des Oberlandesgerichts sowie der diesem unterstellten Landesgerichte, die Enthebung überdies der Notariatskammer, mitzuteilen.“
  * § 19 Abs 4: „Das Verfahren wegen Unfähigkeit (Abs. 1 lit. g) und bei der Entsetzung eines Notars im Disziplinarwege (Abs. 1 lit. h) ist im X. Hauptstück geregelt.“
* **§ 20 NO** (`NOR40072129`):
  * § 20: „Jeder Notar, der sein Amt zurücklegt (§ 19 Abs. 1 lit. a) oder nach Versetzung seine Kanzlei an seinem neuen Amtssitz nicht rechtzeitig eröffnet hat (§ 18), hat sein bisheriges Amt im ersten Fall bis zu dem in seiner Resignationsanzeige genannten Zeitpunkt und im zweiten Fall solange, bis ihm der Bescheid des Bundesministeriums für Justiz über seine Enthebung zugestellt worden ist, fortzusetzen.“
* **§ 21 NO** (`NOR40156004`):
  * § 21 Abs 1 Satz 1: „Will sich ein Notar auf die Dauer von länger als acht aufeinanderfolgenden Tagen zur Vornahme von Amtshandlungen von seinem Amtssitz entfernen, so hat er um die Bewilligung der Notariatskammer anzusuchen.“
  * § 21 Abs 1 Satz 2: „Die Bewilligung ist ihm zu erteilen, wenn nicht wichtige Gründe die Anwesenheit des Notars an seinem Amtssitz erfordern.“
  * § 21 Abs 2 Satz 1: „Will ein Notar durch mehr als drei aufeinanderfolgende Tage sein Amt nicht ausüben, so hat er dies, unter Angabe des Grundes, und die Wiederaufnahme seiner Amtstätigkeit der Notariatskammer anzuzeigen; Sonntage und gesetzliche Feiertage bleiben außer Betracht.“
  * § 21 Abs 2 Satz 2: „Wird er während dieser Zeit der Nichtausübung nicht durch einen Substituten vertreten, so hat er überdies um die Bewilligung der Nichtausübung anzusuchen.“
  * § 21 Abs 2 Satz 3: „Die Bewilligung ist zu erteilen, wenn nicht wichtige Gründe die Ausübung des Amtes durch den Notar erfordern; sie kann von der Bestellung eines Substituten abhängig gemacht werden.“
  * § 21 Abs 3 Satz 1: „Würde die Dauer der nach Abs. 2 anzeigepflichtigen Nichtausübung des Amtes innerhalb eines Kalenderjahrs insgesamt 60 Tage übersteigen, so hat der Notar bei der Notariatskammer um eine gesonderte Bewilligung anzusuchen.“
  * § 21 Abs 3 Satz 2: „Über das Ansuchen hat die Notariatskammer, soll die Dauer insgesamt 90 Tage innerhalb eines Kalenderjahrs übersteigen, der Bundesminister für Justiz zu entscheiden.“
  * § 21 Abs 3 Satz 3: „Die Bewilligung darf nur aus wichtigen Gründen erteilt werden.“
  * § 21 Abs 3 Satz 4: „Ein wichtiger Grund ist besonders insoweit gegeben, als von der bisherigen Dauer der Nichtausübung des Amtes nicht 60 Tage zu Erholungszwecken bestimmt gewesen sind.“
  * § 21 Abs 4: „Die Notariatskammer hat einen Notar, der diesen Bestimmungen zuwiderhandelt, im Fall des Abs. 1 zur Rückkehr an den Amtssitz, in den Fällen des Abs. 2 zweiter Satz und des Abs. 3 zur Aufnahme der Amtstätigkeit aufzufordern.“
  * § 21 Abs 5: „Die im Abs. 2 erster Satz vorgesehene Anzeigepflicht gilt sinngemäß für die Fälle, in denen der Notar wegen Krankheit, Unfalls oder aus anderen Gründen sein Amt nicht ausüben kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026. Justiz: § 19 1 Treffer (RS0071133, Ds5/79: nach der Enthebung über Resignation wird das Disziplinarverfahren eingestellt; kein Modellsatz), §§ 20 und 21 0. VwGH zu § 19: 2 Treffer, davon gelesen 97/19/1666 (ECLI:AT:VWGH:2000:1997191666.X01): »Die eindeutige Anordnung in den §§ 5 und 19 Abs. 1 lit. e NO in Verbindung mit § 32 Abs. 2 lit. b und Abs. 3 NO sehen eine Differenzierung zwischen der Untersagung und dem Unwirksamwerden hoheitlicher Tätigkeiten nach § 1 NO sowie den übrigen zulässigen Tätigkeiten im Sinne des § 5 NO nicht vor. …«; ferner AW 97/19/1194 (ECLI:AT:VWGH:1998:AW1997191194.A01): aufschiebende Wirkung gegen die Enthebung wegen Alters erlaubt nicht, das Amt weiterzuführen. VfGH 0; BVwG 0 (die 5 Treffer der Suche ‚Notar und Enthebung und § 19‘ sind nicht einschlägig).

## Spannungen

**Wortlautfragen:**
* lit a beginnt mit ‚der dem Bundesministerium für Justiz …‘, offenbar ein Schreibfehler im RIS; die Kundmachung BGBl. I Nr. 164/2005 liest ‚infolge der dem Bundesministerium für Justiz …‘.
* lit b nennt seit der Novelle BGBl. I Nr. 19/2020 nur ‚§ 7 Abs. 1 Z 2 und 3‘; davor verwies sie auf den ganzen § 7 Abs 1. Die Erläuterungen (ErläutRV 19 BlgNR 27. GP, zu Art. 2 Z 2, 3 und 31) sagen: ‚Kein Erlöschen des Amts hat dagegen die Übernahme eines der in § 7 Abs. 1 Z 1 NO angeführten Ämter zur Folge.‘ Gerechnet als `ausgeschlossen`; nach § 119 Abs 1 ist ein Notariatssubstitut zu bestellen (`amtErloschen19`).
* § 19 Abs 1 lit e knüpft an die Vollendung des 70. Lebensjahres im Kalenderjahr an; für am 1. Jänner Geborene gehen die Lesarten der Vollendung auseinander. Gerechnet werden beide Enden, dazwischen `offen` (`amtErloschen19`, `altersende19`).
* § 19 lässt das Amt ‚erlöschen‘, § 32 Abs 2 lit. a bis c knüpfen an die Zustellung des Enthebungsbescheids oder die Rechtskraft an; wie beides zeitlich zusammenwirkt, rechnet dieses Modul nicht.
* § 21 Abs 3: ob Sonn- und Feiertage in die 60 und 90 Tage zählen, sagt der Text nicht; die Jahressumme ist Eingabe.

## Befunde

* **Ein Regierungsamt beendet das Notaramt nicht:** Wer etwa Minister wird, bleibt Notar; ein Vertreter führt die Kanzlei (`no_uebertritt_beispiele`).
* **Erlöschen ohne Enthebung:** lit a, e und i; **mit Enthebung:** lit b bis d und f; lit g und h gehen in das X. Hauptstück (`no_enthebung_und_mitteilungen`).
* **Verhinderung ist kein Wollen:** Wer krank ist, hat anzuzeigen (Abs 5); die zusätzliche Bewilligung ohne Substituten nach Abs 2 Satz 2 erfasst Abs 5 nicht (`no_nichtausuebung_beispiele`).

## Annahmen

* Am Tag der Zustellung des Enthebungsbescheids ist die Pflicht zur Fortsetzung nach § 20 offen.
* Als gesetzliche Feiertage gelten die des § 7 Abs 2 ARG.
* Wichtige Gründe und bleibende Unfähigkeit sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p19/abs4: Verweis auf das X. Hauptstück.
* Ob eine bedingte Nachsicht der Freiheitsstrafe für lit f etwas ändert, ist nicht geprüft.
* § 32 (Untersagung), §§ 119 ff. (Substitution) und das X. Hauptstück.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 bis 21 NO (Erlöschen des Amtes, Fortsetzung, Abwesenheit) | `no_uebertritt_beispiele`, `no_alter_grenzen`, `no_enthebung_und_mitteilungen`, `no_fortsetzung_beispiele`, `no_nichtausuebung_beispiele`, `no_urlaub_beispiele`, `no_zeitpunkt_und_zustellung`, `no_amtsende_stichtage`

namespace AustrianLawLean.NO.AmtsendeUndAbwesenheit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 19: Erlöschen des Amtes -/

/-- Die Ziffer des § 7 Abs 1 eines mit dem Notariat nicht vereinbaren Amtes. -/
inductive AmtNach7 where
  | ziffer1
  | ziffer2
  | ziffer3
  deriving DecidableEq, Repr

/-- Ein Sachverhalt zu § 19 Abs 1 lit a bis i. -/
inductive Endgrund where
  /-- lit a: Anzeige an Bundesministerium und Kammer, Widerrufbarkeit, Bedingung und bestimmter Zeitpunkt. -/
  | zuruecklegung (anBMJ anKammer unwiderruflich unbedingt : Bool) (zeitpunkt : Option Datum)
  | uebertrittRechtsanwalt
  | uebertrittAmt (ziffer : AmtNach7)
  /-- lit c mit Abs 1a: eine Staatsangehörigkeit eines § 6 Abs 1 Z 1 Staates verloren; bleibt er Angehöriger eines anderen solchen Staates? -/
  | staatsangehoerigkeit (verloren bleibtAnderer : Bool)
  /-- lit d: rechtskräftige Eröffnung bzw. Nichteröffnung mangels kostendeckenden Vermögens. -/
  | insolvenz (eroeffnetRechtskraeftig nichtEroeffnetRechtskraeftig : Bool)
  /-- lit e. -/
  | alter (geburt : Datum)
  /-- lit f: Strafmaß in Monaten. -/
  | verurteilung (inlaendischesGericht vorsatz : Bool) (monate : Nat)
  /-- lit g. -/
  | unfaehigkeit (bleibendWegenGebrechens : Wertung)
  /-- lit h. -/
  | entsetzung (disziplinarerkenntnis : Bool)
  /-- lit i. -/
  | tod (verstorben : Bool)
  deriving DecidableEq, Repr

/-- Das Ende nach § 19 Abs 1 lit e unter einer Lesart der Vollendung. -/
def altersendeNach19 (l : Vollendung.Lesart) (geburt : Datum) : Datum := ⟨(Vollendung.tag l geburt 70).jahr + 1, 1, 31⟩

/-- **§ 19 Abs 1 lit e:** Mit Ablauf welchen Tages das Amt wegen Alters erlischt: 31. Jänner nach dem Kalenderjahr der Vollendung des 70. Lebensjahres. `none`, wenn die Lesarten der Vollendung
    auseinandergehen (Geburt am 1. Jänner).
    * @key p19/abs1/lite -/
def altersende19 (geburt : Datum) : Option Datum :=
  Vollendung.eindeutig (fun l => altersendeNach19 l geburt)

/-- **§ 19 Abs 1 mit Abs 1a:** Erlischt das Amt aus diesem Sachverhalt, am `stichtag` betrachtet? `besteht`: erloschen; `ausgeschlossen`: nicht; `offen`. Ein Amt nach § 7 Abs 1 Z 1 beendet das Notaramt nicht
    (ErläutRV 19 BlgNR 27. GP). Beim Alter werden beide Lesarten der Vollendung gerechnet. `none` vor dem 1. April 2020.
    * @key p19/abs1/satz1
    * @key p19/abs1/lita
    * @key p19/abs1/litb
    * @key p19/abs1/litc
    * @key p19/abs1/litd
    * @key p19/abs1/litf
    * @key p19/abs1/litg
    * @key p19/abs1/lith
    * @key p19/abs1/liti
    * @key p19/abs1a -/
def amtErloschen19 (stichtag : Datum) (g : Endgrund) : Option Ausgang :=
  if Datum.lt stichtag ⟨2020, 4, 1⟩ then none else some <|
    let ja (b : Bool) : Ausgang := if b then .besteht else .ausgeschlossen
    match g with
    | .zuruecklegung bmj k unw unb z =>
      ja (bmj && k && unw && unb && (match z with | some d => Datum.le d stichtag | none => false))
    | .uebertrittRechtsanwalt => .besteht
    | .uebertrittAmt .ziffer1 => .ausgeschlossen
    | .uebertrittAmt _ => .besteht
    | .staatsangehoerigkeit verloren bleibt => ja (verloren && !bleibt)
    | .insolvenz e n => ja (e || n)
    | .alter geburt =>
      let frueh := Datum.lt (altersendeNach19 .ablaufVortag geburt) stichtag
      let spaet := Datum.lt (altersendeNach19 .geburtstag geburt) stichtag
      if frueh && spaet then .besteht else if !frueh && !spaet then .ausgeschlossen else .offen
    | .verurteilung i v m => ja (i && v && 12 < m)
    | .unfaehigkeit w =>
      match w with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
    | .entsetzung e => ja e
    | .tod t => ja t

theorem no_uebertritt_beispiele :
    amtErloschen19 ⟨2026, 12, 24⟩ (.uebertrittAmt .ziffer1) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.uebertrittAmt .ziffer2) = some .besteht ∧
    amtErloschen19 ⟨2026, 12, 24⟩ .uebertrittRechtsanwalt = some .besteht ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.staatsangehoerigkeit true true) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.staatsangehoerigkeit true false) = some .besteht ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.insolvenz false true) = some .besteht ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.insolvenz false false) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.verurteilung true true 12) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.verurteilung true true 13) = some .besteht ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.verurteilung false true 24) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.verurteilung true false 24) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.zuruecklegung true true true true (some ⟨2026, 12, 24⟩)) = some .besteht ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.zuruecklegung true true true true (some ⟨2027, 1, 1⟩)) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.zuruecklegung true false true true (some ⟨2026, 1, 1⟩)) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 12, 24⟩ (.unfaehigkeit .offen) = some .offen ∧
    amtErloschen19 ⟨2020, 3, 31⟩ (.tod true) = none := by decide

/-- Geburt am 15. Juni 1956 (70. Geburtstag 2026): Ende mit Ablauf des 31. Jänner 2027. -/
theorem no_alter_grenzen :
    altersende19 ⟨1956, 6, 15⟩ = some ⟨2027, 1, 31⟩ ∧ altersende19 ⟨1956, 1, 1⟩ = none ∧ altersende19 ⟨1956, 1, 2⟩ = some ⟨2027, 1, 31⟩ ∧
    amtErloschen19 ⟨2027, 1, 31⟩ (.alter ⟨1956, 6, 15⟩) = some .ausgeschlossen ∧ amtErloschen19 ⟨2027, 2, 1⟩ (.alter ⟨1956, 6, 15⟩) = some .besteht ∧
    amtErloschen19 ⟨2026, 1, 30⟩ (.alter ⟨1956, 1, 1⟩) = some .ausgeschlossen ∧ amtErloschen19 ⟨2026, 1, 31⟩ (.alter ⟨1956, 1, 1⟩) = some .ausgeschlossen ∧
    amtErloschen19 ⟨2026, 2, 1⟩ (.alter ⟨1956, 1, 1⟩) = some .offen ∧ amtErloschen19 ⟨2027, 1, 30⟩ (.alter ⟨1956, 1, 1⟩) = some .offen ∧
    amtErloschen19 ⟨2027, 1, 31⟩ (.alter ⟨1956, 1, 1⟩) = some .offen ∧ amtErloschen19 ⟨2027, 2, 1⟩ (.alter ⟨1956, 1, 1⟩) = some .besteht := by decide

/-- Die Fälle des Abs 1 als Buchstaben. -/
inductive Buchstabe19 where
  | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- **§ 19 Abs 2 erster Halbsatz:** In welchen Fällen das Bundesministerium die Enthebung auszusprechen hat.
    * @key p19/abs2 -/
def enthebungAuszusprechen19 : Buchstabe19 → Bool
  | .b | .c | .d | .f => true
  | _ => false

/-- **§ 19 Abs 2 zweiter Halbsatz:** Welche Fälle die Kammer dem Bundesministerium unverzüglich anzuzeigen hat.
    * @key p19/abs2 -/
def anzeigeDerKammer19 : Buchstabe19 → Bool
  | .a => false
  | _ => true

/-- Wem das Bundesministerium mitteilt. -/
inductive Empfaenger19 where
  | praesidentOLG
  | praesidentenLandesgerichte
  | notariatskammer
  deriving DecidableEq, Repr

/-- **§ 19 Abs 3:** Mitteilungen: bei Enthebung an die Präsidenten und die Kammer, beim Erlöschen (lit a, e, i) nur an die Präsidenten; zu lit g und h sagt Abs 3 nichts.
    * @key p19/abs3 -/
def mitteilungen19 : Buchstabe19 → Option (List Empfaenger19)
  | .b | .c | .d | .f => some [.praesidentOLG, .praesidentenLandesgerichte, .notariatskammer]
  | .a | .e | .i => some [.praesidentOLG, .praesidentenLandesgerichte]
  | .g | .h => none

theorem no_enthebung_und_mitteilungen :
    [Buchstabe19.a, .b, .c, .d, .e, .f, .g, .h, .i].filter enthebungAuszusprechen19 = [.b, .c, .d, .f] ∧
    anzeigeDerKammer19 .a = false ∧ anzeigeDerKammer19 .i = true ∧ mitteilungen19 .g = none ∧
    mitteilungen19 .b = some [.praesidentOLG, .praesidentenLandesgerichte, .notariatskammer] ∧
    mitteilungen19 .e = some [.praesidentOLG, .praesidentenLandesgerichte] := by decide

/-! ## § 20: Fortsetzung des Amtes -/

/-- Die zwei Fälle des § 20. -/
inductive Fortsetzungsfall where
  /-- Zurücklegung (lit a): der in der Resignationsanzeige genannte Zeitpunkt. -/
  | zurueckgelegt (zeitpunkt : Datum)
  /-- Nach Versetzung nicht rechtzeitig eröffnet (§ 18): Tag der Zustellung des Enthebungsbescheids, falls schon zugestellt. -/
  | nichtEroeffnet (zugestellt : Option Datum)
  deriving DecidableEq, Repr

/-- **§ 20:** Ist das bisherige Amt am `stichtag` fortzusetzen?
    * @key p20/t1 -/
def fortzusetzen20 (stichtag : Datum) : Fortsetzungsfall → Option Wertung
  | .zurueckgelegt z => if Datum.lt stichtag ⟨2006, 1, 1⟩ then none else some (Wertung.ofBool (Datum.le stichtag z))
  | .nichtEroeffnet zug =>
    if Datum.lt stichtag ⟨2006, 1, 1⟩ then none else some <|
      match zug with
      | none => .ja
      | some d => if Datum.lt stichtag d then .ja else if stichtag = d then .offen else .nein

theorem no_fortsetzung_beispiele :
    fortzusetzen20 ⟨2026, 12, 31⟩ (.zurueckgelegt ⟨2026, 12, 31⟩) = some .ja ∧ fortzusetzen20 ⟨2027, 1, 1⟩ (.zurueckgelegt ⟨2026, 12, 31⟩) = some .nein ∧
    fortzusetzen20 ⟨2027, 1, 1⟩ (.nichtEroeffnet none) = some .ja ∧ fortzusetzen20 ⟨2027, 1, 1⟩ (.nichtEroeffnet (some ⟨2027, 1, 1⟩)) = some .offen ∧
    fortzusetzen20 ⟨2027, 1, 2⟩ (.nichtEroeffnet (some ⟨2027, 1, 1⟩)) = some .nein ∧ fortzusetzen20 ⟨2005, 12, 31⟩ (.nichtEroeffnet none) = none := by decide

/-! ## § 21: Abwesenheit und Nichtausübung -/

/-- **§ 21 Abs 1:** Bewilligung nötig, wenn sich der Notar länger als acht aufeinanderfolgende Tage zur Vornahme von Amtshandlungen vom Amtssitz entfernen will.
    * @key p21/abs1/satz1 -/
def bewilligungEntfernung21 (tage : Nat) (zurVornahmeVonAmtshandlungen : Bool) : Bool := zurVornahmeVonAmtshandlungen && 8 < tage

/-- **§ 21 Abs 1 Satz 2:** Sie ist zu erteilen, wenn nicht wichtige Gründe die Anwesenheit erfordern.
    * @key p21/abs1/satz2 -/
def entfernungZuBewilligen21 (wichtigeGruende : Wertung) : Wertung := Wertung.nicht wichtigeGruende

/-- **§ 21 Abs 2 Satz 1:** Die Tage, die zählen: von `beginn` an `kalendertage` Tage ohne Sonntage und gesetzliche Feiertage (Samstage zählen). `none` vor 2000 und vor dem 1. Jänner 2014.
    * @key p21/abs2/satz1 -/
def zaehlendeTage21 (beginn : Datum) (kalendertage : Nat) : Option Nat :=
  if Datum.lt beginn ⟨2014, 1, 1⟩ then none
  else some ((List.range kalendertage).filter (fun i =>
    let t := beginn.toTag + i
    !(AVG.Fristen.wtNr t == 6 || (Fristende.argKalender .offen).feiertagPraedikat t))).length

/-- Ob der Notar das Amt nicht ausüben will oder nicht ausüben kann. -/
inductive Anlass21 where
  | gewollt
  /-- Abs 5: Krankheit, Unfall oder andere Gründe. -/
  | verhindert
  deriving DecidableEq, Repr

/-- Die Pflichten bei Nichtausübung. -/
inductive Pflicht21 where
  | anzeigeMitGrundUndWiederaufnahme
  /-- Abs 2 Satz 2. -/
  | bewilligungOhneSubstitut
  deriving DecidableEq, Repr

/-- **§ 21 Abs 2 und 5:** Die Pflichten bei `zaehlend` zählenden Tagen (mehr als drei aufeinanderfolgende); ohne Substitut zusätzlich die Bewilligung, aber nur beim Wollen (Abs 5 verweist nur auf die Anzeige).
    * @key p21/abs2/satz1
    * @key p21/abs2/satz2
    * @key p21/abs5 -/
def pflichtenNichtausuebung21 (anlass : Anlass21) (zaehlend : Nat) (mitSubstitut : Bool) : List Pflicht21 :=
  if zaehlend ≤ 3 then []
  else .anzeigeMitGrundUndWiederaufnahme :: (if anlass = .gewollt && !mitSubstitut then [.bewilligungOhneSubstitut] else [])

/-- **§ 21 Abs 2 Satz 3:** Die Bewilligung der Nichtausübung ist zu erteilen, wenn nicht wichtige Gründe die Ausübung durch den Notar erfordern (sie kann von der Bestellung eines Substituten abhängen).
    * @key p21/abs2/satz3 -/
def nichtausuebungZuBewilligen21 (wichtigeGruende : Wertung) : Wertung := Wertung.nicht wichtigeGruende

theorem no_nichtausuebung_beispiele :
    zaehlendeTage21 ⟨2026, 12, 24⟩ 4 = some 1 ∧ zaehlendeTage21 ⟨2027, 1, 11⟩ 7 = some 6 ∧ zaehlendeTage21 ⟨2013, 12, 31⟩ 5 = none ∧
    pflichtenNichtausuebung21 .gewollt 3 false = [] ∧ pflichtenNichtausuebung21 .gewollt 4 true = [.anzeigeMitGrundUndWiederaufnahme] ∧
    pflichtenNichtausuebung21 .gewollt 4 false = [.anzeigeMitGrundUndWiederaufnahme, .bewilligungOhneSubstitut] ∧
    pflichtenNichtausuebung21 .verhindert 4 false = [.anzeigeMitGrundUndWiederaufnahme] ∧
    bewilligungEntfernung21 8 true = false ∧ bewilligungEntfernung21 9 true = true ∧ bewilligungEntfernung21 30 false = false ∧
    entfernungZuBewilligen21 .nein = .ja ∧ entfernungZuBewilligen21 .ja = .nein ∧ nichtausuebungZuBewilligen21 .offen = .offen := by decide

/-- Wer über die gesonderte Bewilligung entscheidet. -/
inductive Entscheidet21 where
  | keineGesonderte
  | notariatskammer
  | bundesminister
  deriving DecidableEq, Repr

/-- **§ 21 Abs 3 Satz 1 und 2:** Wer entscheidet, wenn die anzeigepflichtige Nichtausübung im Kalenderjahr insgesamt `tageImJahr` Tage erreichen würde: über 60 eine gesonderte Bewilligung der Kammer,
    über 90 des Bundesministers.
    * @key p21/abs3/satz1
    * @key p21/abs3/satz2 -/
def gesonderteBewilligung21 (tageImJahr : Nat) : Entscheidet21 :=
  if tageImJahr ≤ 60 then .keineGesonderte else if tageImJahr ≤ 90 then .notariatskammer else .bundesminister

/-- **§ 21 Abs 3 Satz 3 und 4:** Die Bewilligung nur aus wichtigen Gründen. Ein wichtiger Grund ist besonders insoweit gegeben, als von der bisherigen Dauer nicht 60 Tage zu Erholungszwecken bestimmt
    waren: die Zahl dieser Tage (ein Beispiel, ‚besonders‘).
    * @key p21/abs3/satz3
    * @key p21/abs3/satz4 -/
def wichtigerGrundInsoweit21 (erholungstage : Nat) : Nat := 60 - erholungstage

/-- **§ 21 Abs 4:** Aufforderung der Kammer bei Zuwiderhandeln. -/
inductive Verstoss21 where
  | abs1
  | abs2Satz2
  | abs3
  /-- Unterlassene Anzeige nach Abs 2 Satz 1. -/
  | nurAnzeige
  deriving DecidableEq, Repr

/-- Die Aufforderung; für die bloß unterlassene Anzeige nennt Abs 4 keine (`none`).
    * @key p21/abs4 -/
def aufforderung21 : Verstoss21 → Option String
  | .abs1 => some "Rückkehr an den Amtssitz"
  | .abs2Satz2 | .abs3 => some "Aufnahme der Amtstätigkeit"
  | .nurAnzeige => none

theorem no_urlaub_beispiele :
    gesonderteBewilligung21 60 = .keineGesonderte ∧ gesonderteBewilligung21 61 = .notariatskammer ∧ gesonderteBewilligung21 90 = .notariatskammer ∧
    gesonderteBewilligung21 91 = .bundesminister ∧ wichtigerGrundInsoweit21 45 = 15 ∧ wichtigerGrundInsoweit21 60 = 0 ∧ wichtigerGrundInsoweit21 70 = 0 ∧
    aufforderung21 .nurAnzeige = none ∧ aufforderung21 .abs1 = some "Rückkehr an den Amtssitz" ∧ aufforderung21 .abs3 = some "Aufnahme der Amtstätigkeit" := by decide

/-- Ohne bestimmten Zeitpunkt erlischt das Amt durch Zurücklegung nicht; vor der Zustellung ist fortzusetzen. -/
theorem no_zeitpunkt_und_zustellung :
    amtErloschen19 ⟨2026, 12, 24⟩ (.zuruecklegung true true true true none) = some .ausgeschlossen ∧
    fortzusetzen20 ⟨2026, 12, 31⟩ (.nichtEroeffnet (some ⟨2027, 1, 1⟩)) = some .ja := by decide

/-- Jede datierte Funktion antwortet ab dem Tag der gelesenen Fassung. -/
theorem no_amtsende_stichtage :
    (amtErloschen19 ⟨2020, 4, 1⟩ (.tod true)).isSome = true ∧
    (fortzusetzen20 ⟨2006, 1, 1⟩ (.zurueckgelegt ⟨2006, 1, 1⟩)).isSome = true ∧
    (fortzusetzen20 ⟨2005, 12, 31⟩ (.zurueckgelegt ⟨2006, 1, 1⟩)).isSome = false ∧
    (fortzusetzen20 ⟨2006, 1, 1⟩ (.nichtEroeffnet none)).isSome = true ∧
    (zaehlendeTage21 ⟨2014, 1, 1⟩ 1).isSome = true := by decide

end AustrianLawLean.NO.AmtsendeUndAbwesenheit
