import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.AktG.GruenderFirma
import AustrianLawLean.AktG.FormKonzern
import AustrianLawLean.AktG.Grundzuege

/-!
# Aktiengesellschaft: Abstimmungsergebnis und Vorzugsaktionäre (§§ 128, 129 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 128 (`NOR40216752`), § 129 (`NOR40109321`). Geltungsbeginn: § 128 10. Juni 2019, § 129 1. August 2009. Die Fassungen des § 128 ab 2009, 2011 und 2014 wurden nicht gerechnet; die Funktionen liefern vor dem Geltungsbeginn kein Ergebnis.

Übergang (§ 262 AktG, gelesen am 24. Dezember 2026): Nach Abs 16 gelten §§ 102 bis 136, § 150 Abs 1, § 153 Abs 4, § 159 Abs 2 und 5 und § 161 Abs 1 nicht für Hauptversammlungen, die vor dem 1. August 2009 einberufen wurden; die Funktionen dieser Paragraphen nehmen den Tag der Einberufung (`einberufen`) und liefern dann nichts (`seitHV`). Nach Abs 41 gilt § 128 Abs 4 nur für Hauptversammlungen, deren Einberufung nach dem 9. Juni 2019 bekannt gemacht wurde (`bestaetigungsrecht128`, `bestaetigungRechtzeitig128`).

Zitate:
* **§ 128 AktG:**
  * § 128 Abs 1 Satz 1: „Nach jeder Abstimmung verkündet der Vorsitzende“
  * § 128 Abs 1 Z 1: „die Zahl der Aktien, für die gültige Stimmen abgegeben wurden,“
  * § 128 Abs 1 Z 2: „den Anteil des durch diese Stimmen vertretenen Grundkapitals,“
  * § 128 Abs 1 Z 3: „die Gesamtzahl der abgegebenen gültigen Stimmen,“
  * § 128 Abs 1 Z 4: „die Zahl der für einen Beschlussantrag oder für jeden Wahlkandidaten abgegebenen Stimmen sowie der Gegenstimmen“
  * § 128 Abs 1 Schlussteil: „und stellt den Inhalt des gefassten Beschlusses fest.“
  * § 128 Abs 2 Satz 1: „Eine börsenotierte Gesellschaft muss die in der Hauptversammlung gefassten Beschlüsse und die Angaben gemäß Abs. 1 Z 1 bis 4 spätestens am zweiten Werktag nach der Versammlung auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich machen.“
  * § 128 Abs 2 Satz 2: „§ 108 Abs. 4 letzter Satz gilt sinngemäß.“
  * § 128 Abs 3 Satz 1: „Bei einer nicht börsenotierten Gesellschaft kann jeder Aktionär verlangen, dass ihm die gefassten Beschlüsse und die Angaben gemäß Abs. 1 Z 1 bis 4 innerhalb von 15 Tagen nach der Hauptversammlung durch eingeschriebenen Brief oder im Weg der elektronischen Post an die der Gesellschaft bekannt gegebene Adresse übersendet werden.“
  * § 128 Abs 3 Satz 2: „Diese Verpflichtung entfällt, wenn die Gesellschaft diese Angaben auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich macht.“
  * § 128 Abs 3 Satz 3: „Die Dauer des Zugänglichmachens richtet sich nach Abs. 2.“
  * § 128 Abs 4 Satz 1: „Die Satzung einer börsenotierten Gesellschaft kann vorsehen, dass das individuelle Stimmverhalten der Aktionäre veröffentlicht wird.“
  * § 128 Abs 4 Satz 2: „Ist dies nicht der Fall, so kann jeder Aktionär innerhalb von 14 Tagen nach der Abstimmung von der Gesellschaft eine Bestätigung über die korrekte Erfassung und Zählung der von ihm abgegebenen Stimmen verlangen.“
  * § 128 Abs 5 Satz 1: „Wird den Aktionären ein in der Hauptversammlung zu fassender Beschluss in einer anderen als der deutschen Sprache vorgelegt, so ist jedenfalls auch eine deutsche Sprachfassung vorzulegen; für die Beurteilung von Inhalt und Gültigkeit des Beschlusses ist stets die deutsche Sprachfassung maßgeblich.“
  * § 128 Abs 5 Satz 2: „Gleiches gilt für Bekanntmachungen, Berichte oder sonstige Unterlagen der Gesellschaft, soweit die Gültigkeit eines Beschlusses von deren Inhalt abhängt.“
* **§ 129 AktG:**
  * § 129 Abs 1: „Ein Beschluss, durch den bei Vorzugsaktien ohne Stimmrecht (§ 12a) der Vorzug aufgehoben oder beschränkt wird, bedarf zu seiner Wirksamkeit der Zustimmung der Vorzugsaktionäre.“
  * § 129 Abs 2 Satz 1: „Ein Beschluss über die Ausgabe neuer Aktien mit vorhergehenden oder gleichstehenden Rechten bedarf gleichfalls der Zustimmung der Vorzugsaktionäre.“
  * § 129 Abs 2 Satz 2: „Der Zustimmung bei Ausgabe neuer Aktien mit gleichstehenden Rechten bedarf es nicht, wenn die Ausgabe bei Einräumung des Vorzugs oder, falls das Stimmrecht später ausgeschlossen ist, bei der Ausschließung ausdrücklich vorbehalten worden ist.“
  * § 129 Abs 2 Satz 3: „Das Recht der Vorzugsaktionäre auf den Bezug solcher Aktien ist unentziehbar.“
  * § 129 Abs 3 Satz 1: „Über die Zustimmung haben die Vorzugsaktionäre in einer gesonderten Versammlung Beschluss zu fassen.“
  * § 129 Abs 3 Satz 2: „Für die Vorbereitung der Versammlung, die Teilnahme an ihr, die innere Ordnung und die Abstimmung der Aktionäre sowie die Anfechtbarkeit und Nichtigkeit der Beschlüsse gelten die Vorschriften über die Hauptversammlung (§§ 102, 105 bis 128) und die Anfechtbarkeit und Nichtigkeit von Hauptversammlungsbeschlüssen (§§ 195 bis 201) sinngemäß.“
  * § 129 Abs 3 Satz 3: „Die Veröffentlichung über die Einberufung der Versammlung darf nicht mit einer Veröffentlichung über die Einberufung einer Hauptversammlung verbunden werden.“
  * § 129 Abs 3 Satz 4: „Der Beschluss der Vorzugsaktionäre bedarf einer Mehrheit, die mindestens drei Viertel der abgegebenen Stimmen umfasst.“
  * § 129 Abs 4: „Ist der Vorzug aufgehoben, so gewähren die Aktien das Stimmrecht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: § 128 (0 Treffer), § 129 (2, beide gelesen). VwGH und VfGH: nicht abgefragt.

* § 129, OGH **RS0049434** (`ECLI:AT:OGH0002:1984:RS0049434`, 6Ob4/84): zur Gewinn- und Verlustrechnung als Teil der Jahresbilanz. Einordnung: zu einer früheren Fassung, nicht zur Zustimmung der Vorzugsaktionäre; nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 128 Abs 4:** Satz 2 beginnt mit ‚Ist dies nicht der Fall‘. Gemeint sein kann die Satzung ohne Klausel oder auch die nicht börsenotierte Gesellschaft; `bestaetigungsrecht128` antwortet für diese offen.
* **§ 128 Abs 3:** Die Fristen sind nach Tagen bemessen; welche Regel ein freies Ende verschiebt, sagt das AktG nicht. Gerechnet mit dem Europäischen Fristenübereinkommen.

## Befunde

* **Zweiter Werktag (`zweiter_werktag_ag128`):** Eine börsennotierte Gesellschaft muss Beschlüsse und Abstimmungszahlen bis zum zweiten Werktag nach der Versammlung ins Internet stellen. Samstag, Sonntag und Feiertag zählen nicht.
* **Vorzugsaktien:** Eine Vorzugsaktie gibt bei der Dividende Vorrang und kann dafür das Stimmrecht nehmen. Wird dieser Vorrang gekürzt, müssen die Vorzugsaktionäre zustimmen. Werden neue gleichrangige Aktien ausgegeben, brauchen sie nicht zuzustimmen, wenn das früher ausdrücklich vorbehalten wurde. Bei Aktien mit höherem Rang hilft der Vorbehalt nicht (`vorbehalt_nur_gleichstehend_ag129`).
* **Stimmen statt Kapital (`sonderbeschluss_stimmen_ag129`):** Für die Zustimmung zählen drei Viertel der abgegebenen Stimmen, nicht des Kapitals.
* **Fristen (`fristen_ag128`):** Nichtbörsennotierte Gesellschaften müssen auf Verlangen die Ergebnisse binnen 15 Tagen zusenden, außer die Ergebnisse stehen mindestens einen Monat lang auf ihrer Internetseite. Eine Stimmbestätigung kann binnen 14 Tagen verlangt werden.

**Annahmen:** (1) Werktag nach § 13 Abs 6 AktG; Karfreitag ist Werktag. (2) Ein freies Ende der 15 und 14 Tage rückt nach Art 5 EuFrÜb (Annahme). (3) Die Monatsfrist des § 108 Abs 4 läuft ab und rückt nicht. (4) Stimmen- und Kapitalzahlen sind Eingaben.

## Nicht modelliert

* @nicht-modelliert p129/abs3/satz2: Vorbereitung, Teilnahme, Ordnung, Abstimmung, Anfechtbarkeit und Nichtigkeit richten sich sinngemäß nach den §§ 102, 105 bis 128 und 195 bis 201; diese Verweisung wird nicht durchgerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 128, 129 AktG | `vorbehalt_nur_gleichstehend_ag129`, `vorbehalt_zeitpunkt_ag129`, `sonderbeschluss_stimmen_ag129`

namespace AustrianLawLean.AktG.Abstimmungsergebnis128

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender vorangehenderWerktag)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)
open AustrianLawLean.AktG.FormKonzern (werktag13)
open AustrianLawLean.AktG.Grundzuege (dreiViertelKapital)

/-- Erster Tag der gelesenen Fassung des § 128 (BGBl. I Nr. 63/2019). -/
def ab128 : Datum := ⟨2019, 6, 10⟩

/-- **§ 262 Abs 16:** Regeln, die ab dem 1. August 2009 gelten, finden auf vorher einberufene Hauptversammlungen keine Anwendung (`none`: altes Recht,
    nicht gerechnet). `einberufen`: Tag der Einberufung; `tag`: der Stichtag der Regel.
    * @key p262/abs16 -/
def seitHV {α : Type} (einberufen tag : Datum) (x : α) : Option α :=
  if Datum.lt einberufen fassung2009 then none else seit fassung2009 tag x

/-! ## Verkündung (§ 128 Abs 1) -/

/-- Was der Vorsitzende nach jeder Abstimmung zu verkünden oder festzustellen hat. -/
inductive Verkuendung128 where
  /-- Z 1: Zahl der Aktien mit gültigen Stimmen. -/
  | aktien
  /-- Z 2: Anteil des vertretenen Grundkapitals. -/
  | kapitalanteil
  /-- Z 3: Gesamtzahl der gültigen Stimmen. -/
  | gesamtstimmen
  /-- Z 4: Stimmen je Antrag oder Wahlkandidat und Gegenstimmen. -/
  | jaUndGegen
  /-- Schlussteil: Inhalt des Beschlusses. -/
  | inhalt
  deriving DecidableEq, Repr

/-- **§ 128 Abs 1:** Was fehlt bei der Verkündung? Die Eingaben sagen, was verkündet (bei `inhalt`: festgestellt) wurde.
    * @key p128/abs1/satz1
    * @key p128/abs1/z1
    * @key p128/abs1/z2
    * @key p128/abs1/z3
    * @key p128/abs1/z4
    * @key p128/abs1/s1 -/
def fehlendeVerkuendung128 (versammlung : Datum) (aktien kapitalanteil gesamtstimmen jaUndGegen inhalt : Bool) : Option (List Verkuendung128) :=
  seit ab128 versammlung ((if aktien then [] else [.aktien]) ++ (if kapitalanteil then [] else [.kapitalanteil]) ++
    (if gesamtstimmen then [] else [.gesamtstimmen]) ++ (if jaUndGegen then [] else [.jaUndGegen]) ++ (if inhalt then [] else [.inhalt]))

/-! ## Veröffentlichung (§ 128 Abs 2) -/

/-- Der `n`-te Werktag nach dem Tag `d` im Sinn des § 13 Abs 6 (höchstens `fuel` Tage weit gesucht). -/
def werktagNach (k : Fristkalender) (d : Datum) : Nat → Nat → Option Datum
  | _, 0 => some d
  | 0, _ + 1 => none
  | fuel + 1, n + 1 =>
      let t := Datum.plusTage d 1
      match werktag13 k t with
      | none => none
      | some true => werktagNach k t fuel n
      | some false => werktagNach k t fuel (n + 1)

/-- **§ 128 Abs 2 Satz 1:** Der zweite Werktag nach der Versammlung, bis zu dem eine börsenotierte Gesellschaft Beschlüsse und Angaben zugänglich machen
    muss. `none` vor der gelesenen Fassung.
    * @key p128/abs2/satz1 -/
def zweiterWerktag128 (k : Fristkalender) (versammlung : Datum) : Option Datum :=
  (seit ab128 versammlung (werktagNach k versammlung 30 2)).join

/-- **§ 128 Abs 2 Satz 1:** Ist die Veröffentlichungspflicht erfüllt? Nur für die börsenotierte Gesellschaft; für die andere sagt der Satz nichts.
    `zugaenglichAm`: erster Tag, an dem Beschlüsse und Angaben auf der im Firmenbuch eingetragenen Internetseite stehen (`none`: nicht).
    * @key p128/abs2/satz1 -/
def veroeffentlichung128 (k : Fristkalender) (versammlung : Datum) (boersennotiert : Bool) (zugaenglichAm : Option Datum) : Option Ausgang :=
  if !boersennotiert then seit ab128 versammlung .nichtGeregelt
  else (zweiterWerktag128 k versammlung).map (fun f =>
    notwendigeBedingung (Wertung.ofBool (match zugaenglichAm with | some z => Datum.le z f | none => false)))

/-- **§ 128 Abs 2 Satz 2 mit § 108 Abs 4 letzter Satz:** Die Angaben müssen bis zum Ablauf eines Monats nach der Versammlung durchgehend zugänglich
    sein; `bis` ist der letzte Tag, an dem sie noch auf der Seite stehen. Zeitablauf: kein Rücken an freien Tagen.
    * @key p128/abs2/satz2 -/
def dauerErfuellt128 (versammlung bis : Datum) : Option Bool :=
  seit ab128 versammlung (Datum.le (Datum.plusMonate versammlung 1) bis)

/-! ## Übersendung an Aktionäre nicht börsenotierter Gesellschaften (§ 128 Abs 3) -/

/-- **§ 128 Abs 3 Satz 1 bis 3:** Muss die Gesellschaft übersenden? Nur die nicht börsenotierte auf Verlangen eines Aktionärs; die Pflicht entfällt, wenn
    sie die Angaben auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich macht, und zwar so lange, wie Abs 2 es verlangt
    (`dauerErfuellt128`). `aufSeiteBis`: letzter Tag, an dem die Angaben dort stehen (`none`: sie stehen nicht dort).
    * @key p128/abs3/satz1
    * @key p128/abs3/satz2
    * @key p128/abs3/satz3 -/
def uebersendungspflicht128 (versammlung : Datum) (boersennotiert verlangt : Bool) (aufSeiteBis : Option Datum) : Option Ausgang :=
  seit ab128 versammlung
    (if boersennotiert then .nichtGeregelt
     else if (match aufSeiteBis with | some b => (dauerErfuellt128 versammlung b).getD false | none => false) then .ausgeschlossen
     else if verlangt then .besteht else .nichtGeregelt)

/-- **§ 128 Abs 3 Satz 1:** Sind die 15 Tage nach der Versammlung eingehalten (Art 5 EuFrÜb: ein freies Ende rückt auf den nächsten Werktag)?
    * @key p128/abs3/satz1 -/
def uebersendungRechtzeitig128 (k : Fristkalender) (versammlung absendung : Datum) : Option Wertung :=
  seit ab128 versammlung ((Regel.zivilrecht.ende k (Datum.plusTage versammlung 15).toTag).rechtzeitig absendung.toTag)

/-- Wie übersendet wird. -/
inductive Versandweg128 where
  /-- Eingeschriebener Brief. -/
  | eingeschrieben
  /-- Elektronische Post an die bekannt gegebene Adresse. -/
  | elektronischeAdresse
  /-- Ein anderer Weg. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 128 Abs 3 Satz 1:** Genügt der Weg? Der Satz nennt zwei Wege; ein anderer erfüllt die Pflicht nicht.
    * @key p128/abs3/satz1 -/
def wegGenuegt128 (versammlung : Datum) (w : Versandweg128) : Option Ausgang :=
  seit ab128 versammlung (notwendigeBedingung (Wertung.ofBool (decide (w ≠ .anderer))))

/-! ## Bestätigung der Stimmen (§ 128 Abs 4) -/

/-- **§ 128 Abs 4:** Kann ein Aktionär die Bestätigung über die Erfassung und Zählung seiner Stimmen verlangen? Bei der börsenotierten Gesellschaft ohne
    Satzungsklausel: ja; mit Klausel sagt Satz 2 nichts. Bei der nicht börsenotierten Gesellschaft ist offen, ob ‚dies nicht der Fall‘ auch sie meint
    (Satz 1 spricht nur von der börsenotierten). `satzungVeroeffentlicht`: Die Satzung sieht die Veröffentlichung des Stimmverhaltens vor.
    Nach § 262 Abs 41 nur, wenn die Einberufung nach dem 9. Juni 2019 bekannt gemacht wurde (`bekanntgemacht`).
    * @key p128/abs4/satz1
    * @key p128/abs4/satz2
    * @key p262/abs41/satz6 -/
def bestaetigungsrecht128 (bekanntgemacht versammlung : Datum) (boersennotiert satzungVeroeffentlicht : Bool) : Option Ausgang :=
  if Datum.lt bekanntgemacht ab128 then none
  else seit ab128 versammlung
    (if !boersennotiert then .offen else if satzungVeroeffentlicht then .nichtGeregelt else .besteht)

/-- **§ 128 Abs 4 Satz 2:** Binnen 14 Tagen nach der Abstimmung (Art 5 EuFrÜb: ein freies Ende rückt).
    * @key p128/abs4/satz2 -/
def bestaetigungRechtzeitig128 (bekanntgemacht : Datum) (k : Fristkalender) (abstimmung verlangt : Datum) : Option Wertung :=
  if Datum.lt bekanntgemacht ab128 then none
  else seit ab128 abstimmung ((Regel.zivilrecht.ende k (Datum.plusTage abstimmung 14).toTag).rechtzeitig verlangt.toTag)

/-! ## Deutsche Sprachfassung (§ 128 Abs 5) -/

/-- Was in einer anderen Sprache vorgelegt wird. -/
inductive Vorlage128 where
  /-- Ein in der Versammlung zu fassender Beschluss (Satz 1). -/
  | beschluss
  /-- Eine Bekanntmachung, ein Bericht oder eine sonstige Unterlage (Satz 2); ob die Gültigkeit eines Beschlusses von ihrem Inhalt abhängt. -/
  | unterlage (gueltigkeitHaengtAb : Wertung)
  deriving DecidableEq, Repr

/-- **§ 128 Abs 5:** Muss auch eine deutsche Fassung vorliegen (und ist sie maßgeblich)? Für den Beschluss immer, für andere Unterlagen, soweit die
    Gültigkeit eines Beschlusses von ihrem Inhalt abhängt. Ist alles auf Deutsch, stellt sich die Frage nicht.
    * @key p128/abs5/satz1
    * @key p128/abs5/satz2 -/
def deutscheFassungMassgeblich128 (versammlung : Datum) (v : Vorlage128) (andereSprache : Bool) : Option Ausgang :=
  seit ab128 versammlung
    (if !andereSprache then .nichtGeregelt
     else match v with
       | .beschluss => .besteht
       | .unterlage w => folgeWenn w)

/-! ## Vorzugsaktien ohne Stimmrecht (§ 129) -/

/-- Womit der Vorzug betroffen wird. -/
inductive Vorzugsfall129 where
  /-- Aufhebung des Vorzugs (Abs 1). -/
  | aufhebung
  /-- Beschränkung des Vorzugs (Abs 1). -/
  | beschraenkung
  /-- Ausgabe neuer Aktien mit vorhergehenden Rechten (Abs 2 Satz 1). -/
  | ausgabeVorgehend
  /-- Ausgabe neuer Aktien mit gleichstehenden Rechten (Abs 2 Satz 1 und 2): Zeitpunkt und Vorbehalt. -/
  | ausgabeGleichstehend (stimmrechtSpaeterAusgeschlossen vorbehaltBeiEinraeumung vorbehaltBeiAusschliessung : Bool)
  deriving DecidableEq, Repr

/-- Ist die Ausgabe gleichstehender Aktien an der maßgebenden Stelle vorbehalten? Bei der Einräumung des Vorzugs oder, ist das Stimmrecht später
    ausgeschlossen worden, bei der Ausschließung. -/
def vorbehalten129 (spaeter beiEinraeumung beiAusschliessung : Bool) : Bool :=
  if spaeter then beiAusschliessung else beiEinraeumung

/-- **§ 129 Abs 1 und 2:** Braucht der Beschluss die Zustimmung der Vorzugsaktionäre? Nur bei Vorzugsaktien ohne Stimmrecht (§ 12a); der Vorbehalt
    erspart die Zustimmung nur für gleichstehende Aktien.
    * @key p129/abs1
    * @key p129/abs2/satz1
    * @key p129/abs2/satz2 -/
def zustimmungNoetig129 (einberufen : Datum) (tag : Datum) (vorzugOhneStimmrecht : Bool) (f : Vorzugsfall129) : Option Ausgang :=
  seitHV einberufen tag
    (if !vorzugOhneStimmrecht then .nichtGeregelt
     else match f with
       | .aufhebung | .beschraenkung | .ausgabeVorgehend => .besteht
       | .ausgabeGleichstehend s e a => if vorbehalten129 s e a then .ausgeschlossen else .besteht)

/-- **§ 129 Abs 2 Satz 3:** Kann den Vorzugsaktionären das Bezugsrecht auf die neuen vorgehenden oder gleichstehenden Aktien entzogen werden? Nein.
    Für andere neue Aktien sagt der Satz nichts.
    * @key p129/abs2/satz3 -/
def bezugEntziehbar129 (einberufen : Datum) (tag : Datum) (vorzugOhneStimmrecht neueVorgehendOderGleichstehend : Bool) : Option Ausgang :=
  seitHV einberufen tag (ausschlussWenn (Wertung.ofBool (vorzugOhneStimmrecht && neueVorgehendOderGleichstehend)))

/-- **§ 129 Abs 3 Satz 4:** Mindestens drei Viertel der **abgegebenen Stimmen** (nicht des Kapitals). Ohne Stimme kein Beschluss.
    * @key p129/abs3/satz4 -/
def sonderbeschlussAngenommen129 (einberufen : Datum) (tag : Datum) (ja nein : Nat) : Option Bool :=
  seitHV einberufen tag (decide (0 < ja + nein) && decide (3 * (ja + nein) ≤ 4 * ja))

/-- **§ 129 Abs 3 Satz 1 und 3:** Ist das Verfahren eingehalten? Gesonderte Versammlung der Vorzugsaktionäre, und ihre Einberufung wird nicht mit einer
    Veröffentlichung über die Einberufung einer Hauptversammlung verbunden.
    * @key p129/abs3/satz1
    * @key p129/abs3/satz3 -/
def verfahrenEingehalten129 (einberufen : Datum) (tag : Datum) (gesonderteVersammlung einberufungVerbunden : Bool) : Option Ausgang :=
  seitHV einberufen tag (notwendigeBedingung (Wertung.ofBool (gesonderteVersammlung && !einberufungVerbunden)))

/-- **§ 129 Abs 1:** Ist der Beschluss wirksam, soweit es auf die Zustimmung der Vorzugsaktionäre ankommt? Ohne sie nicht; mit ihr folgt aus § 129
    allein nichts (andere Erfordernisse bleiben).
    * @key p129/abs1 -/
def beschlussOhneZustimmung129 (einberufen tag : Datum) (vorzugOhneStimmrecht : Bool) (f : Vorzugsfall129) (zugestimmt : Bool) : Option Ausgang :=
  (zustimmungNoetig129 einberufen tag vorzugOhneStimmrecht f).map (fun z =>
    if z = .besteht ∧ !zugestimmt then .ausgeschlossen else .nichtGeregelt)

/-- **§ 129 Abs 4:** Ist der Vorzug aufgehoben, gewähren die Aktien das Stimmrecht. Sonst sagt der Absatz nichts.
    * @key p129/abs4 -/
def stimmrechtNachAufhebung129 (einberufen : Datum) (tag : Datum) (vorzugAufgehoben : Bool) : Option Ausgang :=
  seitHV einberufen tag (folgeWenn (Wertung.ofBool vorzugAufgehoben))

/-! ## Sätze -/

/-- § 129 Abs 2 Satz 2: Der Vorbehalt wirkt nur bei gleichstehenden Aktien; für vorgehende Aktien bleibt die Zustimmung nötig. -/
theorem vorbehalt_nur_gleichstehend_ag129 (s e a : Bool) :
    zustimmungNoetig129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .ausgabeVorgehend = some .besteht ∧
      (zustimmungNoetig129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true (.ausgabeGleichstehend s e a) = some .ausgeschlossen ↔ vorbehalten129 s e a = true) := by
  cases s <;> cases e <;> cases a <;> decide

/-- § 129 Abs 2 Satz 2: Ist das Stimmrecht später ausgeschlossen worden, zählt nur der Vorbehalt bei der Ausschließung, sonst der bei der Einräumung. -/
theorem vorbehalt_zeitpunkt_ag129 :
    vorbehalten129 true true false = false ∧ vorbehalten129 true false true = true ∧ vorbehalten129 false true false = true ∧
      vorbehalten129 false false true = false := by
  decide

/-- § 129 Abs 3 Satz 4: Gezählt werden Stimmen. 75 von 100 abgegebenen Stimmen genügen, 74 nicht; das Kapital spielt keine Rolle, während die
    Satzungsänderung nach § 146 drei Viertel des Kapitals braucht. -/
theorem sonderbeschluss_stimmen_ag129 :
    sonderbeschlussAngenommen129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 75 25 = some true ∧ sonderbeschlussAngenommen129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 74 26 = some false ∧
      sonderbeschlussAngenommen129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 0 0 = some false ∧ dreiViertelKapital 74 100 = some false := by
  decide

/-- § 129 Abs 1: Ohne Zustimmung keine Wirkung bei Aufhebung; mit Zustimmung nicht schon deshalb Wirkung. -/
theorem ohne_zustimmung_unwirksam_ag129 :
    beschlussOhneZustimmung129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .aufhebung false = some .ausgeschlossen ∧
      beschlussOhneZustimmung129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .aufhebung true = some .nichtGeregelt ∧
      beschlussOhneZustimmung129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false .aufhebung false = some .nichtGeregelt := by
  decide

/-- § 128 Abs 2: Nach einer Versammlung am Freitag, dem 23. April 2027, ist der zweite Werktag Dienstag, der 27. April; der 26. (Montag) zählt als erster.
    Nach einer Versammlung am Mittwoch, dem 23. Dezember 2026, ist es Montag, der 28. Dezember (der 24. zählt als erster; 25. und 26. sind Feiertage, der 27. ist Sonntag). -/
theorem zweiter_werktag_ag128 :
    zweiterWerktag128 (argKalender .offen) ⟨2027, 4, 23⟩ = some ⟨2027, 4, 27⟩ ∧
      zweiterWerktag128 (argKalender .offen) ⟨2026, 12, 23⟩ = some ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- § 128 Abs 3 und 4: Die Fristen laufen 15 und 14 Tage; ein freies Ende rückt. Versammlung Freitag, 23. April 2027: 15 Tage enden Samstag, 8. Mai, also
    ist Montag, der 10. Mai, noch rechtzeitig, der 11. nicht. 14 Tage enden am Freitag, dem 7. Mai. -/
theorem fristen_ag128 :
    uebersendungRechtzeitig128 (argKalender .offen) ⟨2027, 4, 23⟩ ⟨2027, 5, 10⟩ = some .ja ∧
      uebersendungRechtzeitig128 (argKalender .offen) ⟨2027, 4, 23⟩ ⟨2027, 5, 11⟩ = some .nein ∧
      bestaetigungRechtzeitig128 ⟨2027, 3, 1⟩ (argKalender .offen) ⟨2027, 4, 23⟩ ⟨2027, 5, 7⟩ = some .ja ∧
      bestaetigungRechtzeitig128 ⟨2027, 3, 1⟩ (argKalender .offen) ⟨2027, 4, 23⟩ ⟨2027, 5, 8⟩ = some .nein := by
  decide +kernel

/-- § 128 Abs 2 mit § 108 Abs 4: Bei Versammlung am 31. Jänner 2027 genügt Zugang bis zum 28. Februar, der 27. ist zu wenig. -/
theorem dauer_monat_ag128 :
    dauerErfuellt128 ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some true ∧ dauerErfuellt128 ⟨2027, 1, 31⟩ ⟨2027, 2, 27⟩ = some false := by
  decide

/-- § 128 Abs 1 bis 5 gelten ab 10. Juni 2019, § 129 ab 1. August 2009. -/
theorem geltungstage_ag128 :
    fehlendeVerkuendung128 ⟨2019, 6, 9⟩ true true true true true = none ∧
      fehlendeVerkuendung128 ⟨2019, 6, 10⟩ true true true true true = some [] ∧
      zustimmungNoetig129 ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩ true .aufhebung = none ∧ zustimmungNoetig129 ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩ true .aufhebung = some .besteht := by
  decide

/-- § 262 Abs 41 und Abs 16: Wurde die Einberufung vor dem 10. Juni 2019 bekannt gemacht, gilt § 128 Abs 4 nicht, auch wenn die Versammlung später
    liegt; für vor dem 1. August 2009 einberufene Versammlungen rechnet § 129 nichts. -/
theorem uebergang_ag128 :
    bestaetigungsrecht128 ⟨2019, 6, 9⟩ ⟨2019, 7, 1⟩ true false = none ∧
      bestaetigungsrecht128 ⟨2019, 6, 10⟩ ⟨2019, 7, 1⟩ true false = some .besteht ∧
      bestaetigungRechtzeitig128 ⟨2019, 6, 10⟩ (argKalender .offen) ⟨2019, 7, 1⟩ ⟨2019, 7, 2⟩ = some .ja ∧
      bestaetigungRechtzeitig128 ⟨2019, 6, 9⟩ (argKalender .offen) ⟨2019, 7, 1⟩ ⟨2019, 7, 2⟩ = none ∧
      zustimmungNoetig129 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ true .aufhebung = none ∧
      zustimmungNoetig129 ⟨2009, 8, 1⟩ ⟨2009, 9, 1⟩ true .aufhebung = some .besteht ∧
      sonderbeschlussAngenommen129 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ 100 0 = none := by
  decide +kernel

/-- Je fehlender Angabe ein Punkt (§ 128 Abs 1). -/
theorem verkuendung_vollstaendig_ag128 :
    fehlendeVerkuendung128 ⟨2027, 1, 1⟩ false false false false false =
      some [.aktien, .kapitalanteil, .gesamtstimmen, .jaUndGegen, .inhalt] := by
  decide

/-- Beispiele zu § 128 Abs 2 bis 5 und § 129 Abs 2 Satz 3 und Abs 4. -/
theorem faelle_ag128 :
    veroeffentlichung128 (argKalender .offen) ⟨2027, 4, 23⟩ true (some ⟨2027, 4, 27⟩) = some .nichtGeregelt ∧
      veroeffentlichung128 (argKalender .offen) ⟨2027, 4, 23⟩ true (some ⟨2027, 4, 28⟩) = some .ausgeschlossen ∧
      veroeffentlichung128 (argKalender .offen) ⟨2027, 4, 23⟩ true none = some .ausgeschlossen ∧
      veroeffentlichung128 (argKalender .offen) ⟨2027, 4, 23⟩ false none = some .nichtGeregelt ∧
      uebersendungspflicht128 ⟨2027, 4, 23⟩ false true none = some .besteht ∧
      uebersendungspflicht128 ⟨2027, 4, 23⟩ false true (some ⟨2027, 5, 23⟩) = some .ausgeschlossen ∧
      uebersendungspflicht128 ⟨2027, 4, 23⟩ false true (some ⟨2027, 5, 22⟩) = some .besteht ∧
      uebersendungspflicht128 ⟨2027, 4, 23⟩ false false none = some .nichtGeregelt ∧
      uebersendungspflicht128 ⟨2027, 4, 23⟩ true true none = some .nichtGeregelt ∧
      wegGenuegt128 ⟨2027, 4, 23⟩ .anderer = some .ausgeschlossen ∧ wegGenuegt128 ⟨2027, 4, 23⟩ .eingeschrieben = some .nichtGeregelt ∧
      bestaetigungsrecht128 ⟨2027, 3, 1⟩ ⟨2027, 4, 23⟩ true false = some .besteht ∧
      bestaetigungsrecht128 ⟨2027, 3, 1⟩ ⟨2027, 4, 23⟩ true true = some .nichtGeregelt ∧
      bestaetigungsrecht128 ⟨2027, 3, 1⟩ ⟨2027, 4, 23⟩ false false = some .offen ∧
      deutscheFassungMassgeblich128 ⟨2027, 4, 23⟩ .beschluss true = some .besteht ∧
      deutscheFassungMassgeblich128 ⟨2027, 4, 23⟩ .beschluss false = some .nichtGeregelt ∧
      deutscheFassungMassgeblich128 ⟨2027, 4, 23⟩ (.unterlage .nein) true = some .nichtGeregelt ∧
      deutscheFassungMassgeblich128 ⟨2027, 4, 23⟩ (.unterlage .offen) true = some .offen := by
  decide +kernel

theorem vorzug_folgen_ag129 :
    bezugEntziehbar129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true true = some .ausgeschlossen ∧ bezugEntziehbar129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true false = some .nichtGeregelt ∧
      stimmrechtNachAufhebung129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true = some .besteht ∧ stimmrechtNachAufhebung129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false = some .nichtGeregelt ∧
      verfahrenEingehalten129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true false = some .nichtGeregelt ∧
      verfahrenEingehalten129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true true = some .ausgeschlossen ∧
      zustimmungNoetig129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false .aufhebung = some .nichtGeregelt ∧
      zustimmungNoetig129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true .beschraenkung = some .besteht := by
  decide

/-- § 128 Abs 3 und 4: Liegt das Ende auf einem Werktag, rückt nichts. Versammlung Dienstag, 20. April 2027: 15 Tage enden Mittwoch, 5. Mai, 14 Tage
    Dienstag, 4. Mai. -/
theorem fristende_werktag_ag128 :
    uebersendungRechtzeitig128 (argKalender .offen) ⟨2027, 4, 20⟩ ⟨2027, 5, 5⟩ = some .ja ∧
      uebersendungRechtzeitig128 (argKalender .offen) ⟨2027, 4, 20⟩ ⟨2027, 5, 6⟩ = some .nein ∧
      bestaetigungRechtzeitig128 ⟨2027, 3, 1⟩ (argKalender .offen) ⟨2027, 4, 20⟩ ⟨2027, 5, 4⟩ = some .ja ∧
      bestaetigungRechtzeitig128 ⟨2027, 3, 1⟩ (argKalender .offen) ⟨2027, 4, 20⟩ ⟨2027, 5, 5⟩ = some .nein := by
  decide +kernel

/-- § 129 Abs 3 Satz 4: Eine einzige abgegebene Ja-Stimme ist eine Mehrheit von drei Vierteln. -/
theorem sonderbeschluss_eine_stimme_ag129 : sonderbeschlussAngenommen129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 1 0 = some true := by
  decide

end AustrianLawLean.AktG.Abstimmungsergebnis128
