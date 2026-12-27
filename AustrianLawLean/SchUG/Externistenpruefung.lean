import AustrianLawLean.SchUG.AbschliessendePruefung
import AustrianLawLean.SchUG.Wiederholungspruefung
import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Prüfung ohne Schulbesuch: Externistenprüfung und häuslicher Unterricht (§ 42 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 42 (`NOR40281999`).

Mit einer Externistenprüfung kann man eine Schulstufe, eine Schulart oder die Matura nachholen, ohne die Schule zu besuchen. Auch Kinder im häuslichen Unterricht legen jedes Jahr so eine Prüfung ab (§ 11 Abs 4 SchPflG, `SchPflG.Schulpflicht`). Die Fristen für den Widerspruch rechnet `SchUG.Widerspruch`.

* **Alter:** Man darf nicht jünger sein als jemand, der die Schule ohne Wiederholen und Überspringen besucht.
* **Nach einer nicht geschafften Klasse:** frühestens zwölf Monate später, wenn die Prüfung dieselbe Schulart betrifft.
* **Nicht bestanden:** Zulassungs- und Vorprüfungen kann man zweimal wiederholen, das erste Mal zwei bis vier Monate später. Für die Hauptprüfung gelten die drei Wiederholungen der Matura. Ob unentschuldigtes Fehlen eine davon kostet, ist offen.
* **Häuslicher Unterricht:** Wer die Jahresprüfung nicht besteht, muss in die Schule. Bis zum Ende der zweiten Schulwoche kann er die Prüfung einmal wiederholen und so lange in der nächsten Klasse sitzen. In die Schule muss er trotzdem. Gegen das Ergebnis hilft nur der Widerspruch binnen fünf Tagen.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §42` und `SchUG 1986 §42` beim VwGH, `SchulunterrichtsG §42` beim VfGH, `SchUG §42` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen): beim VwGH je 32 Treffer, beim VfGH 5, beim BVwG 110, davon 100 gesehen. Gelesen sind die Rechtssätze zu den hier genannten Punkten.

* **VwGH 2010/10/0040, 26. 4. 2010** (`ECLI:AT:VWGH:2010:2010100040.X01`): Bei der Matura zählt das Alter »zum Zeitpunkt der Zulassung zur Hauptprüfung«. Die Behörde darf schon bei den Zulassungsprüfungen einen frühesten Termin der Hauptprüfung festlegen. Gegen die Altersgrenze hat der VwGH »keine verfassungsrechtlichen Bedenken« (`ECLI:AT:VWGH:2010:2010100040.X02`).
* **VwGH Ro 2020/10/0007, 29. 5. 2020** (`ECLI:AT:VWGH:2020:RO2020100007.J01`): Die Prüfung nach häuslichem Unterricht unterliegt »ohne Einschränkung« dem § 42. Die zwölf Monate nach einer nicht geschafften Klasse gelten auch hier. Die Prüfung darf dann »gar nicht vor Schulschluss dieses Schuljahres abgelegt werden« (`ECLI:AT:VWGH:2020:RO2020100007.J02`).
* **VwGH Ro 2022/10/0029, 21. 11. 2023** (`ECLI:AT:VWGH:2023:RO2022100029.J03`): Die einmalige Wiederholung nach häuslichem Unterricht gibt es »erst mit der Novelle des SchUG 1986 BGBl. I Nr. 37/2023«. Davor fehlte die gesetzliche Grundlage. Ebenso VwGH Ro 2023/10/0017, 13. 2. 2026 (`ECLI:AT:VWGH:2026:RO2023100017.J02`).
* **BVwG W277 2348271-1, 29. 7. 2026** (`ECLI:AT:BVWG:2026:W277.2348271.1.00`): Wurde gegen das Nichtbestehen kein Widerspruch erhoben, ist dem Gericht »eine Überprüfung der Prüfungsentscheidung im vorliegenden Verfahren verwehrt«. Der Nachweis des Erfolgs muss vor dem Ende des Unterrichtsjahres da sein. Eine »bloße Zulassung zur Wiederholungsprüfung« ändert daran nichts.
* **VfGH G 3494/2023, 25. 6. 2024** (`ECLI:AT:VFGH:2024:G3494.2023`): Dass ein Kind ohne Nachweis des Erfolgs in die Schule muss, verstößt nicht gegen die Verfassung.

## Zweifel

* **Alter (Abs 6 Satz 1):** Das Gesetz sagt nicht, mit welchem Schüler zu vergleichen ist. Vorzeitig aufgenommene Kinder sind bis zu einem halben Jahr jünger, und auch sie wiederholen und überspringen nicht. Sicher ist die Zulassung, sobald die eigene Altersgruppe so weit ist. Sicher ausgeschlossen ist sie, wenn man jünger ist als das jüngste vorzeitig aufgenommene Kind. Dazwischen ist sie `offen`.
* **Zwölf Monate (Abs 6 Satz 3):** Eine Schulstufe kann mit dem letzten Unterrichtstag oder mit dem Schuljahr enden. Zwischen Ferienbeginn und Schulbeginn ist das Ergebnis `offen`. Der Satz nennt nur Prüfungen über eine Stufe oder die ganze Schulart, die man nicht geschafft hat. Ob man bei einer anderen Schulart, einem einzelnen Fach oder der Matura auch warten muss, sagt er nicht: `offen`.
* **Fernbleiben von der Hauptprüfung (Abs 12 Satz 3):** § 42 verweist nur auf § 40, der Verlust durch Fernbleiben steht in § 36a Abs 3. Ob er auch hier gilt, ist `offen`. Die Externistenprüfungsverordnung ist nicht geprüft.
* **Zweite Wiederholung (Abs 12 Satz 2):** Das Gesetz nennt dafür keinen Termin. Ob es nach ihr noch eine dritte gibt, sagt es nicht.
* **Ende der zweiten Woche (Abs 14 Satz 2):** Sicher ist der Freitag. Ob auch das Wochenende oder der Montag danach (§ 74 Abs 4) noch zählt, ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10009600/p42/abs1: Welche Berechtigungen die Prüfung bringt: dieselben wie das Schulzeugnis.
* @nicht-modelliert 10009600/p42/abs2/satz1: Prüfung über ein einzelnes Fach.
* @nicht-modelliert 10009600/p42/abs2/satz2: Prüfungsgebiete für den Beruf, durch Verordnung.
* @nicht-modelliert 10009600/p42/abs3/satz1: Prüfungsfächer und Anmeldefrist, durch Verordnung.
* @nicht-modelliert 10009600/p42/abs3/satz2: Aufteilung der Matura auf Zulassungsprüfungen und Hauptprüfung, durch Verordnung.
* @nicht-modelliert 10009600/p42/abs3/satz3: Befreiung von Fächern, die ein Zeugnis schon nachweist, durch Verordnung.
* @nicht-modelliert 10009600/p42/abs4/satz1: Prüfung vor einer Kommission.
* @nicht-modelliert 10009600/p42/abs4/satz2: Zusammensetzung der Kommission bei der Matura.
* @nicht-modelliert 10009600/p42/abs4/satz3: Zusammensetzung in den übrigen Fällen.
* @nicht-modelliert 10009600/p42/abs4/satz4: Kommissionen für einen größeren Bereich.
* @nicht-modelliert 10009600/p42/abs4/satz5: Kommissionen für ganz Österreich.
* @nicht-modelliert 10009600/p42/abs4/satz6: Einzelprüfer, durch Verordnung.
* @nicht-modelliert 10009600/p42/abs5: Über die Zulassung entscheidet der Vorsitz der Kommission.
* @nicht-modelliert 10009600/p42/abs6a: Nachweis besonderer Aufnahmsvoraussetzungen.
* @nicht-modelliert 10009600/p42/abs7: Nachweis praktischer Fertigkeiten.
* @nicht-modelliert 10009600/p42/abs8: Einführung in die Praxis bei Elementar- und Sozialpädagogik und Sozialberufen.
* @nicht-modelliert 10009600/p42/abs9/satz1: Aufgaben und Ablauf wie bei der Matura.
* @nicht-modelliert 10009600/p42/abs9/satz2: Beurteilung wie bei der Matura; das rechnet `SchUG.Pruefungsbeurteilung`.
* @nicht-modelliert 10009600/p42/abs10/satz1: Zeugnis über Schulstufe oder Schulart.
* @nicht-modelliert 10009600/p42/abs10/satz2: Zeugnisse bei der Matura.
* @nicht-modelliert 10009600/p42/abs10/satz3: Zeugnis über ein einzelnes Fach.
* @nicht-modelliert 10009600/p42/abs10/satz4: Formular, durch Verordnung.
* @nicht-modelliert 10009600/p42/abs11: Vermerk über fehlende praktische Unterweisung.
* @nicht-modelliert 10009600/p42/abs13: Zusatzprüfungen wie bei der Matura; das rechnet `SchUG.AbschliessendePruefung`.
* @nicht-modelliert 10009600/p42/abs14/satz1: Die Regeln gelten auch für Prüfungen nach dem Schulpflichtgesetz.
* @nicht-modelliert 10009600/p42/abs15: Verordnung zu den Einzelheiten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 42 SchUG: Externistenprüfung und Prüfung nach häuslichem Unterricht: Alter, Wartezeit, Wiederholung | `matura_ohne_schule_alter`, `zwoelf_monate_nach_fuenfer`, `haeuslich_zwei_wochen`, `zwei_bis_vier_monate`

namespace AustrianLawLean.SchUG.Externistenpruefung

open AustrianLawLean.Grundlagen (Datum Bundesland)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende
open AustrianLawLean.SchUG.Jahresbeurteilung (ferienbeginn)
open AustrianLawLean.SchUG.Wiederholungspruefung (schulbeginn)

/-! ### Alter (Abs 6 Satz 1 und 2) -/

/-- Welche Prüfung abgelegt wird. -/
inductive Art where
  /-- Über eine Schulstufe oder einen Bildungsgang, der mit ihr endet. -/
  | schulstufe
  /-- Die jährliche Prüfung nach häuslichem Unterricht (§ 11 Abs 4 SchPflG). -/
  | haeuslicherUnterricht
  /-- Matura, Diplom- oder Abschlussprüfung. Es zählt der Tag der Zulassung zur Hauptprüfung. -/
  | matura
  deriving DecidableEq, Repr

/-- Ab wann jemand, der regulär eingeschult ist und nie wiederholt, die Schulstufe `stufe` geschafft hat: zum Ferienbeginn. Die Prüfung nach häuslichem Unterricht liegt schon ab 1. Juni, der Haupttermin der Matura in den letzten neun Wochen. -/
def altersgruppeSoWeit (bl : Bundesland) (geb : Datum) (stufe : Nat) (art : Art) : Datum :=
  let jahr := (SchPflG.Schulpflicht.beginn geb).jahr + stufe
  match art with
  | .schulstufe => ferienbeginn bl jahr
  | .haeuslicherUnterricht => ⟨jahr, 6, 1⟩
  | .matura => Datum.ofTag ((ferienbeginn bl jahr).toTag - 63)

/-- Abs 6 Satz 1 und 2: Ist der Prüfling am maßgeblichen Tag alt genug? Das jüngste vorzeitig aufgenommene Kind ist zu Schulbeginn fünfeinhalb und am Ende der ersten Klasse gut sechs Jahre und drei Monate alt.
    * @key 10009600/p42/abs6/satz1
    * @key 10009600/p42/abs6/satz2 -/
def altGenug (bl : Bundesland) (geb : Datum) (stufe : Nat) (art : Art) (tag : Datum) : Wertung :=
  if Datum.le (altersgruppeSoWeit bl geb stufe art) tag then .ja
  else if Datum.lt tag (geb.plusMonate (12 * (5 + stufe) + if art = .matura then 1 else 3)) then .nein
  else .offen

/-! ### Nach einer nicht geschafften Klasse (Abs 6 Satz 3) -/

/-- Abs 6 Satz 3: Ist die Wartezeit nach der zuletzt nicht geschafften Schulstufe um? `jahr`: das Jahr, in dem diese Schulstufe im Sommer endete. `dieselbeSchulart`: Die Prüfung geht über eine Schulstufe oder die ganze Schulart (Form, Fachrichtung), in der er gescheitert ist. Für andere Prüfungen nennt der Satz keine Wartezeit, vor Ablauf der zwölf Monate ist es dort offen.
    * @key 10009600/p42/abs6/satz3 -/
def wartezeitVorbei (dieselbeSchulart : Bool) (bl : Bundesland) (jahr : Nat) (tag : Datum) : Wertung :=
  if Datum.le ((schulbeginn bl jahr).plusJahre 1) tag then .ja
  else if dieselbeSchulart && Datum.lt tag ((ferienbeginn bl jahr).plusJahre 1) then .nein
  else .offen

/-! ### Wiederholung (Abs 12) -/

/-- Abs 12 Satz 1 und 2: Darf der Prüfling eine Zulassungs- oder Vorprüfung noch einmal ablegen? `wiederholt`: wie oft er sie schon wiederholt hat. Für die Hauptprüfung gilt § 40 (`AbschliessendePruefung.nochmals`).
    * @key 10009600/p42/abs12/satz2 -/
def zulassungspruefungNochmals (wiederholt : Nat) : Wertung := if wiederholt < 2 then .ja else .offen

/-- Abs 12 Satz 1: Liegt der Termin der ersten Wiederholung richtig, zwischen zwei und vier Monaten nach der nicht bestandenen Prüfung?
    * @key 10009600/p42/abs12/satz1 -/
def terminErsteWiederholung (pruefung termin : Datum) : Wertung :=
  if Datum.lt termin (pruefung.plusMonate 2) then .nein
  else (Rueckwaertsfrist.mitOderOhneVerlaengerung (pruefung.plusMonate 4).toTag).rechtzeitig termin.toTag

/-- Abs 12 Satz 3: Darf der Prüfling die Hauptprüfung oder eine ungeteilte Externistenprüfung noch einmal ablegen? Sinngemäß wie bei der Matura, also höchstens dreimal. Ob Fernbleiben eine Wiederholung kostet, ist hier offen; den Prüfungsteil in `v` setzt die Funktion selbst.
    * @key 10009600/p42/abs12/satz3 -/
def hauptpruefungNochmals (tag : Datum) (v : AbschliessendePruefung.Verlauf) : Wertung :=
  AbschliessendePruefung.nochmals tag { v with teil := .externistenpruefung }

/-! ### Häuslicher Unterricht (Abs 14 Satz 2) -/

/-- Bis wann die Prüfung nach häuslichem Unterricht wiederholt werden kann: Ende der beiden ersten Wochen des Schuljahres. Sicher bis Freitag, sicher nicht mehr ab dem Werktag nach dem Montag. -/
def endeZweiteWoche (bl : Bundesland) (jahr : Nat) : Ende :=
  let montag := (schulbeginn bl jahr).toTag
  Ende.aus (montag + 11) (Regel.art5.verschiebe argKalender true (montag + 13))

/-- Abs 14 Satz 2: Darf ein Kind die nicht bestandene Prüfung nach häuslichem Unterricht am Tag `tag` wiederholen? Nur, wenn die Bildungsdirektion den Schulbesuch angeordnet hat, und nur einmal. Vor 2023 gab es diese Wiederholung nicht (§ 82 Abs 24). `jahr`: das Jahr des Schulbeginns.
    * @key 10009600/p42/abs14/satz2 -/
def haeuslichWiederholen (bl : Bundesland) (jahr : Nat) (schulbesuchAngeordnet schonWiederholt : Bool) (tag : Datum) : Wertung :=
  if schulbesuchAngeordnet && !schonWiederholt && decide (2023 ≤ jahr) then (endeZweiteWoche bl jahr).rechtzeitig tag.toTag else .nein

/-- Wie es mit der Wiederholung steht. -/
inductive Stand where
  /-- Noch nicht abgelegt. -/
  | ausstehend
  | bestanden
  /-- Nicht bestanden. `widerspruchOffen`: Über einen Widerspruch ist noch nicht entschieden. -/
  | nichtBestanden (widerspruchOffen : Bool)
  deriving DecidableEq, Repr

/-- Abs 14 Satz 2: Darf das Kind am Tag `tag` in der nächsthöheren Klasse sitzen? Bis zur Wiederholung und danach bis zur Entscheidung über einen Widerspruch. Mit bestandener Prüfung ohnehin. Vorausgesetzt ist, dass die Bildungsdirektion den Schulbesuch angeordnet hat.
    * @key 10009600/p42/abs14/satz2 -/
def inNaechsterKlasse (bl : Bundesland) (jahr : Nat) (s : Stand) (tag : Datum) : Wertung :=
  match s with
  | .ausstehend => haeuslichWiederholen bl jahr true false tag
  | .bestanden => .ja
  | .nichtBestanden widerspruchOffen => ofBool widerspruchOffen

/-! ### Sätze -/

/-- **Matura ohne Schule:** Wer am 15. März 2009 geboren ist, ist im Haupttermin 2027 alt genug, in Wien ab 1. Mai. Im Februar 2027 ist es offen, im März 2026 geht es sicher nicht. -/
theorem matura_ohne_schule_alter :
    altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2027, 5, 1⟩ = .ja ∧ altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2027, 4, 30⟩ = .offen ∧
    altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2026, 4, 15⟩ = .offen ∧ altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2026, 4, 14⟩ = .nein := by decide +kernel

/-- **Eine Klasse vorziehen:** Ein Kind vom 10. Mai 2016 kann die 5. Schulstufe ab Anfang Juli 2027 ablegen, im häuslichen Unterricht schon ab 1. Juni. Im Sommer davor ist es bis 9. August 2026 sicher zu jung, danach ist es offen. -/
theorem schulstufe_alter :
    altGenug .wien ⟨2016, 5, 10⟩ 5 .schulstufe ⟨2027, 7, 3⟩ = .ja ∧ altGenug .wien ⟨2016, 5, 10⟩ 5 .schulstufe ⟨2027, 7, 2⟩ = .offen ∧
    altGenug .wien ⟨2016, 5, 10⟩ 5 .haeuslicherUnterricht ⟨2027, 6, 1⟩ = .ja ∧ altGenug .wien ⟨2016, 5, 10⟩ 5 .haeuslicherUnterricht ⟨2027, 5, 31⟩ = .offen ∧
    altGenug .wien ⟨2016, 5, 10⟩ 5 .schulstufe ⟨2026, 8, 10⟩ = .offen ∧ altGenug .wien ⟨2016, 5, 10⟩ 5 .schulstufe ⟨2026, 8, 9⟩ = .nein ∧
    altGenug .wien ⟨2016, 5, 10⟩ 5 .haeuslicherUnterricht ⟨2026, 8, 10⟩ = .offen ∧ altGenug .wien ⟨2016, 5, 10⟩ 5 .haeuslicherUnterricht ⟨2026, 8, 9⟩ = .nein := by decide +kernel

/-- **Zwölf Monate Wartezeit:** Endete die nicht geschaffte Klasse in Wien im Sommer 2026, geht es in derselben Schulart vor 4. Juli 2027 nicht und ab 7. September 2027 sicher. Für eine andere Schulart ist es bis dahin offen. -/
theorem zwoelf_monate_nach_fuenfer :
    [⟨2027, 7, 3⟩, ⟨2027, 7, 4⟩, ⟨2027, 9, 6⟩, ⟨2027, 9, 7⟩].map (wartezeitVorbei true .wien 2026) = [.nein, .offen, .offen, .ja] ∧
    [⟨2026, 10, 1⟩, ⟨2027, 9, 6⟩, ⟨2027, 9, 7⟩].map (wartezeitVorbei false .wien 2026) = [.offen, .offen, .ja] := by decide +kernel

/-- **Zwei bis vier Monate:** Nach einer Prüfung am 20. Jänner 2027 liegt die erste Wiederholung zwischen 20. März und 20. Mai. Fällt das Ende auf einen Sonntag, ist der Montag offen. -/
theorem zwei_bis_vier_monate :
    [⟨2027, 3, 19⟩, ⟨2027, 3, 20⟩, ⟨2027, 5, 20⟩, ⟨2027, 5, 21⟩].map (terminErsteWiederholung ⟨2027, 1, 20⟩) = [.nein, .ja, .ja, .nein] ∧
    [⟨2027, 5, 23⟩, ⟨2027, 5, 24⟩, ⟨2027, 5, 25⟩].map (terminErsteWiederholung ⟨2027, 1, 23⟩) = [.ja, .offen, .nein] ∧
    [0, 1, 2].map zulassungspruefungNochmals = [.ja, .ja, .offen] := by decide +kernel

/-- **Häuslicher Unterricht, Prüfung nicht bestanden:** In Wien beginnt die Schule am 6. September 2027. Wiederholen geht einmal, sicher bis Freitag, 17. September, und ab Dienstag, 21. September, nicht mehr. Im Jahr 2022 gab es die Wiederholung noch nicht. -/
theorem haeuslich_zwei_wochen :
    [⟨2027, 9, 17⟩, ⟨2027, 9, 18⟩, ⟨2027, 9, 20⟩, ⟨2027, 9, 21⟩].map (haeuslichWiederholen .wien 2027 true false) = [.ja, .offen, .offen, .nein] ∧
    haeuslichWiederholen .tirol 2027 true false ⟨2027, 9, 24⟩ = .ja ∧ haeuslichWiederholen .wien 2027 true true ⟨2027, 9, 17⟩ = .nein ∧
    haeuslichWiederholen .wien 2027 false false ⟨2027, 9, 17⟩ = .nein ∧ haeuslichWiederholen .wien 2022 true false ⟨2022, 9, 9⟩ = .nein ∧
    haeuslichWiederholen .wien 2023 true false ⟨2023, 9, 8⟩ = .ja := by decide +kernel

/-- **In der nächsten Klasse** sitzt das Kind bis zur Wiederholung und, wenn es Widerspruch erhebt, bis zur Entscheidung darüber. -/
theorem naechste_klasse_bis_zur_entscheidung :
    inNaechsterKlasse .wien 2027 .ausstehend ⟨2027, 9, 10⟩ = .ja ∧ inNaechsterKlasse .wien 2027 .ausstehend ⟨2027, 9, 21⟩ = .nein ∧
    inNaechsterKlasse .wien 2027 .bestanden ⟨2027, 10, 1⟩ = .ja ∧ inNaechsterKlasse .wien 2027 (.nichtBestanden true) ⟨2027, 10, 1⟩ = .ja ∧
    inNaechsterKlasse .wien 2027 (.nichtBestanden false) ⟨2027, 9, 10⟩ = .nein := by decide +kernel

/-- **Hauptprüfung:** drei Wiederholungen wie bei der Matura in der Schule. Ob unentschuldigtes Fehlen zählt, ist hier offen. -/
theorem hauptpruefung_drei_wiederholungen :
    [0, 1, 2, 3].map (fun n => hauptpruefungNochmals ⟨2027, 6, 1⟩ { AbschliessendePruefung.beispielVerlauf with wiederholt := n }) = [.ja, .ja, .ja, .nein] ∧
    [2, 3].map (fun n => hauptpruefungNochmals ⟨2027, 6, 1⟩ { AbschliessendePruefung.beispielVerlauf with gefehlt := n }) = [.ja, .offen] ∧
    AbschliessendePruefung.nochmals ⟨2027, 6, 1⟩ { AbschliessendePruefung.beispielVerlauf with gefehlt := 3 } = .nein := by decide +kernel

end AustrianLawLean.SchUG.Externistenpruefung
