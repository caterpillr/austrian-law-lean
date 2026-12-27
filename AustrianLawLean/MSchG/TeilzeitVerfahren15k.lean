import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mutterschutzgesetz 1979: Verfahren zur Elternteilzeit (§§ 15k, 15l)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 15k (`NOR40178141`), § 15l (`NOR40255817`).

§ 15l gilt in dieser Fassung seit dem 1. 11. 2023. Die frühere Fassung von § 15k, NOR40052562, stimmt in Abs 2 bis 6 wörtlich
überein; die von § 15l, NOR40178142, kennt die schriftliche Begründung nicht.

§ 15k gilt für den Anspruch auf Elternteilzeit (§ 15h), § 15l für die vereinbarte (§ 15i).

Zitate:
* **§ 15k Abs 1 MSchG:** „In Betrieben, in denen ein für die Dienstnehmerin zuständiger Betriebsrat errichtet ist, ist
  dieser auf Verlangen der Dienstnehmerin den Verhandlungen über Beginn, Dauer, Ausmaß oder Lage der Teilzeitbeschäftigung
  nach § 15h Abs. 1 beizuziehen.“ „Kommt binnen zwei Wochen ab Bekanntgabe keine Einigung zu Stande, können im
  Einvernehmen zwischen Dienstnehmerin und Dienstgeber Vertreter der gesetzlichen Interessenvertretungen der Dienstnehmer
  und der Dienstgeber den Verhandlungen beigezogen werden.“ „Der Dienstgeber hat das Ergebnis der Verhandlungen schriftlich
  aufzuzeichnen.“ „Diese Ausfertigung ist sowohl vom Dienstgeber als auch von der Dienstnehmerin zu unterzeichnen; eine
  Ablichtung ist der Dienstnehmerin auszuhändigen.“
* **§ 15k Abs 2 MSchG:** „Kommt binnen vier Wochen ab Bekanntgabe keine Einigung über Beginn, Dauer, Ausmaß oder Lage der
  Teilzeitbeschäftigung zu Stande, kann die Dienstnehmerin die Teilzeitbeschäftigung zu den von ihr bekannt gegebenen
  Bedingungen antreten, sofern der Dienstgeber nicht binnen weiterer zwei Wochen beim zuständigen Arbeits- und
  Sozialgericht einen Antrag nach § 433 Abs. 1 ZPO zur gütlichen Einigung gegebenenfalls im Rahmen eines Gerichtstages
  stellt.“ „Dem Antrag ist das Ergebnis der Verhandlungen nach Abs. 1 anzuschließen.“
* **§ 15k Abs 3 MSchG:** „Kommt binnen vier Wochen ab Einlangen des Antrags beim Arbeits- und Sozialgericht keine
  gütliche Einigung zu Stande, hat der Dienstgeber binnen einer weiteren Woche die Dienstnehmerin auf Einwilligung in die
  von ihm vorgeschlagenen Bedingungen der Teilzeitbeschäftigung beim zuständigen Arbeits- und Sozialgericht zu klagen,
  andernfalls kann die Dienstnehmerin die Teilzeitbeschäftigung zu den von ihr bekannt gegebenen Bedingungen antreten.“
  „Findet der Vergleichsversuch erst nach Ablauf von vier Wochen statt, beginnt die Frist für die Klagseinbringung mit dem
  auf den Vergleichsversuch folgenden Tag.“ „Das Arbeits- und Sozialgericht hat der Klage des Dienstgebers dann
  stattzugeben, wenn die betrieblichen Erfordernisse die Interessen der Dienstnehmerin überwiegen.“ „Gibt das Arbeits- und
  Sozialgericht der Klage des Dienstgebers nicht statt, wird die von der Dienstnehmerin beabsichtigte
  Teilzeitbeschäftigung mit der Rechtskraft des Urteils wirksam.“
* **§ 15k Abs 4 und 5 MSchG:** „Beabsichtigt die Dienstnehmerin eine Änderung oder vorzeitige Beendigung der
  Teilzeitbeschäftigung, ist Abs. 1 anzuwenden.“ „Kommt binnen vier Wochen ab Bekanntgabe keine Einigung zu Stande, kann
  der Dienstgeber binnen einer weiteren Woche dagegen Klage beim zuständigen Arbeits- und Sozialgericht erheben.“ „Bringt
  der Dienstgeber keine Klage ein, wird die von der Dienstnehmerin bekannt gegebene Änderung oder vorzeitige Beendigung der
  Teilzeitbeschäftigung wirksam.“ „Das Arbeits- und Sozialgericht hat der Klage dann stattzugeben, wenn die betrieblichen
  Erfordernisse gegenüber den Interessen der Dienstnehmerin im Hinblick auf die beabsichtigte Änderung oder vorzeitige
  Beendigung überwiegen.“ „Beabsichtigt der Dienstgeber eine Änderung der Teilzeitbeschäftigung oder eine vorzeitige
  Beendigung, ist Abs. 1 anzuwenden.“ „Kommt binnen vier Wochen ab Bekanntgabe keine Einigung zu Stande, kann der
  Dienstgeber binnen einer weiteren Woche Klage auf die Änderung oder vorzeitige Beendigung beim Arbeits- und Sozialgericht
  erheben, andernfalls die Teilzeitbeschäftigung unverändert bleibt.“ „Das Arbeits- und Sozialgericht hat der Klage dann
  stattzugeben, wenn die betrieblichen Erfordernisse gegenüber den Interessen der Dienstnehmerin im Hinblick auf die
  beabsichtigte Änderung oder vorzeitige Beendigung überwiegen.“
* **§ 15k Abs 6 MSchG:** „In Rechtsstreitigkeiten nach Abs. 3 bis 5 steht keiner Partei ein Kostenersatzanspruch an die
  andere zu.“ „Gegen ein Urteil des Gerichtes erster Instanz ist eine Berufung nicht zulässig und sind – unabhängig vom
  Wert des Streitgegenstandes – Beschlüsse des Gerichtes erster Instanz nur aus den Gründen des § 517 Abs. 1 Z 1, 4 und 6
  ZPO anfechtbar.“
* **§ 15l Abs 1 und 2 MSchG:** „In Betrieben, in denen ein für die Dienstnehmerin zuständiger Betriebsrat errichtet ist,
  ist dieser auf Verlangen der Dienstnehmerin den Verhandlungen über die Teilzeitbeschäftigung nach § 15i, deren Beginn,
  Dauer, Lage und Ausmaß beizuziehen.“ „Lehnt der Dienstgeber die begehrte Teilzeitbeschäftigung ab, muss er dies
  schriftlich begründen.“ „Kommt binnen zwei Wochen ab Bekanntgabe keine Einigung zu Stande, so kann die Dienstnehmerin
  den Dienstgeber auf Einwilligung in eine Teilzeitbeschäftigung einschließlich deren Beginn, Dauer, Lage und Ausmaß
  klagen.“ „Das Arbeits- und Sozialgericht hat die Klage insoweit abzuweisen, als der Dienstgeber aus sachlichen Gründen die
  Einwilligung in die begehrte Teilzeitbeschäftigung verweigert hat.“
* **§ 15l Abs 3 bis 5 MSchG:** „Beabsichtigt die Dienstnehmerin eine Änderung oder vorzeitige Beendigung der
  Teilzeitbeschäftigung, ist Abs. 1 anzuwenden.“ „Kommt binnen zwei Wochen ab Bekanntgabe keine Einigung zu Stande, kann
  die Dienstnehmerin binnen einer weiteren Woche Klage auf eine Änderung oder vorzeitige Beendigung der Teilzeitbeschäftigung
  beim zuständigen Arbeits- und Sozialgericht erheben.“ „Das Arbeits- und Sozialgericht hat die Klage dann abzuweisen, wenn
  die betrieblichen Erfordernisse gegenüber den Interessen der Dienstnehmerin im Hinblick auf die beabsichtigte Änderung oder
  vorzeitige Beendigung überwiegen.“ „Beabsichtigt der Dienstgeber eine Änderung der Teilzeitbeschäftigung oder eine
  vorzeitige Beendigung, ist Abs. 1 anzuwenden.“ „Kommt binnen zwei Wochen ab Bekanntgabe keine Einigung zu Stande, kann
  der Dienstgeber binnen einer weiteren Woche Klage auf eine Änderung oder vorzeitige Beendigung beim zuständigen
  Arbeits- und Sozialgericht erheben, andernfalls die Teilzeitbeschäftigung unverändert bleibt.“ „Das Arbeits- und
  Sozialgericht hat der Klage dann stattzugeben, wenn die betrieblichen Erfordernisse gegenüber den Interessen der
  Dienstnehmerin im Hinblick auf die beabsichtigte Änderung oder vorzeitige Beendigung überwiegen.“ „§ 15k Abs. 6 ist
  anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: Rechtssätze mit der Norm `MuttSchG §15k` (1 Treffer) und `MuttSchG §15l` (0 Treffer),
dazu Entscheidungstexte mit den Suchworten ‚Elternteilzeit Klagsfrist‘ (2 Treffer), ‚15k MSchG Klage verspätet‘ (3) und
‚MuttSchG 15k Klagefrist‘ (0). Nicht abgefragt: VwGH und VfGH.

* RS0128188 (ECLI:AT:OGH0002:2012:RS0128188): »Ein Dienstgeber, der meint, eine Teilzeitbeschäftigte nicht zu den von ihr
  bekannt gegebenen Zeiten beschäftigen zu können, kann sich nicht auf die Unzumutbarkeit ihrer Weiterbeschäftigung iSd
  § 10 Abs 4 MuttSchG berufen, wenn er sich nicht des zur Änderung der Teilzeitbeschäftigung (Ausmaß und Lage) vorgesehenen
  Verfahrens nach § 15k Abs 5 MuttSchG bedient hat.«
* ASG Wien 9. 6. 2017, 5Cga55/17v (ECLI:AT:LG00021:2017:005CGA00055.17V.0609.000): »Dies auch deshalb, weil das Gesetz
  keine diesbezügliche Frist enthält.« Der Senat vertritt, »dass im Verfahren nach § 15l Abs 2 MSchG keine Klagsfrist gilt.«
* ASG Wien 29. 6. 2017, 1Cga30/17p (ECLI:AT:LG00021:2017:001CGA00030.17P.0629.000): »§ 15l MSchG sieht für den Fall des
  Scheiterns der Verhandlungen keine Frist für die Klagsführung der Arbeitnehmerin vor«.

## Spannungen

### Eine Klagsfrist bei der vereinbarten Elternteilzeit

**Art:** Gerichte

**Wortlaut:** § 15l Abs 2 nennt für die Klage keine Frist. Abs 3 und 4 sehen eine weitere Woche vor.

**Rechtsprechung:** ASG Wien 5Cga55/17v und 1Cga30/17p: keine Frist. In der Entscheidung 5Cga55/17v werden daneben
Meinungen der Lehre genannt, die eine Frist analog anwenden wollen. Kein Rechtssatz des OGH gefunden (Abfrage oben); gegen
Urteile erster Instanz gibt es keine Berufung (§ 15k Abs 6).

**Modell:** Für Abs 2 keine Endfrist.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob die Klage nach § 15k Abs 3 bis zum Ablauf der Woche bei Gericht einlangen muss oder ob das Absenden genügt. Das
  Modell wertet eine vorher abgeschickte, später eingelangte Klage als offen, ebenso den Antrag nach Abs 2.
* Was gilt, wenn die Dienstnehmerin nach § 15l Abs 3 nicht klagt: Der Text sagt nicht, dass dann etwas wirksam wird.
* Ob ein Vergleichsversuch, der genau am letzten Tag der vier Wochen stattfindet, schon „nach Ablauf“ liegt; das Modell
  zählt erst den Tag danach.

## Befunde

* **Schweigt der Dienstgeber, darf sie anfangen.** Nach vier Wochen ohne Einigung und ohne Antrag binnen weiterer zwei Wochen
  darf sie die Elternteilzeit zu ihren Bedingungen antreten, frühestens am bekannt gegebenen Beginn (`mschg_teilzeit_schweigen`).
* **Wer klagen muss, hängt davon ab, wer ändern will und auf welchem Anspruch die Teilzeit beruht.** Bei der erzwingbaren
  Teilzeit klagt auch bei ihrem Änderungswunsch der Dienstgeber, sonst wird er wirksam; bei der vereinbarten klagt sie selbst
  (`mschg_aenderung_wer_klagt`).
* **Keine Kosten, keine Berufung.** Auch der Gewinner zahlt seine Kosten selbst, und gegen das Urteil erster Instanz gibt es
  keine Berufung (`mschg_verfahren_kosten`).

**Annahmen:**

1. Die Fristen ab Bekanntgabe rechnen in ganzen Tagen; der Tag der Bekanntgabe zählt nicht mit. Ein freier letzter Tag
   rückt für Anträge und Klagen nach der gewählten Regel (Voreinstellung der Aufrufer: `Regel.zivilrecht`), die Lesart ist offen.
2. Der Zeitraum der Verhandlungen selbst endet ohne Verschiebung.
3. Privates Arbeitsverhältnis (§ 23 Abs 16 schließt die §§ 15i, 15j Abs 10, 15k und 15p für öffentlich Bedienstete aus).
4. Es gilt das geltende Recht für Kinder unter acht Jahren (Stichtage des § 40 Abs 16, 21 und 26 erfüllt). Die
   Unterbrechung der Gerichtsfristen im Frühjahr 2020 ist nicht berücksichtigt.

## Nicht modelliert

* @nicht-modelliert p15k/abs1/satz3: Pflicht zur Aufzeichnung; keine Folge genannt.
* @nicht-modelliert p15k/abs1/satz4: Pflicht zur Unterschrift und Ablichtung; keine Folge genannt.
* @nicht-modelliert p15k/abs2/satz2: Beilage zum Antrag; keine Folge genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15k, 15l MSchG, OGH RS0128188 | `mschg_teilzeit_schweigen`, `mschg_aenderung_wer_klagt`

namespace AustrianLawLean.MSchG.TeilzeitVerfahren15k

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)

/-! ## Verhandeln (§ 15k Abs 1, § 15l Abs 1) -/

/-- § 15k Abs 1 Satz 1 und § 15l Abs 1 Satz 1: Muss der Betriebsrat beigezogen werden?
    @key p15k/abs1/satz1, p15l/abs1/satz1 -/
def betriebsratBeizuziehen (betriebsratErrichtet verlangt : Bool) : Bool := betriebsratErrichtet && verlangt

/-- § 15k Abs 1 Satz 2: Dürfen die Interessenvertretungen beigezogen werden? Nach zwei Wochen ohne Einigung und nur im
    Einvernehmen beider.
    @key p15k/abs1/satz2 -/
def vertretungBeiziehbar (bekanntgabe am : Datum) (einig einvernehmen : Bool) : Bool :=
  !einig && einvernehmen && Datum.lt (bekanntgabe.plusTage 14) am

/-- § 15l Abs 1 Satz 2: Muss die Ablehnung schriftlich begründet werden? Nach Bekanntgaben ab dem 1. 11. 2023; `none`: davor
    stand der Satz nicht im Gesetz. `abgelehnt`: Der Dienstgeber lehnt ab.
    @key p15l/abs1/satz2 -/
def schriftlicheBegruendung (bekanntgabe : Datum) (abgelehnt : Bool) : Option Bool :=
  if Datum.lt bekanntgabe ⟨2023, 11, 1⟩ then none else some abgelehnt

theorem mschg_teilzeit_verhandeln :
    betriebsratBeizuziehen true true = true ∧ betriebsratBeizuziehen true false = false ∧ betriebsratBeizuziehen false true = false ∧
    vertretungBeiziehbar ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ false true = true ∧
    vertretungBeiziehbar ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ false true = false ∧
    vertretungBeiziehbar ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false false = false ∧
    vertretungBeiziehbar ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true true = false ∧
    schriftlicheBegruendung ⟨2023, 11, 1⟩ true = some true ∧ schriftlicheBegruendung ⟨2023, 11, 1⟩ false = some false ∧
    schriftlicheBegruendung ⟨2023, 10, 31⟩ true = none := by
  decide +kernel

/-! ## Schweigt der Dienstgeber? (§ 15k Abs 2) -/

/-- Stand des Verfahrens zur Elternteilzeit nach § 15h. -/
inductive Stand where
  | einig
  /-- Es läuft noch eine Frist, oder der bekannt gegebene Beginn ist nicht erreicht. -/
  | warten
  /-- Sie darf die Teilzeit zu ihren Bedingungen antreten. -/
  | antreten
  /-- Das Gericht ist am Zug (Vergleichsversuch oder Urteil). -/
  | gericht
  | offen
  deriving DecidableEq, Repr

/-- § 15k Abs 2: Letzter Tag, an dem der Dienstgeber den Antrag bei Gericht stellen kann: vier Wochen ab Bekanntgabe
    und weitere zwei Wochen. `regel`: Verschiebung an einem freien Tag.
    @key p15k/abs2/satz1 -/
def antragsfristEnde (regel : Regel) (bekanntgabe : Datum) : Ende :=
  regel.ende (argKalender .offen) (bekanntgabe.plusTage 42).toTag

/-- Ein Antrag nach § 433 Abs 1 ZPO: Tag der Aufgabe und, wenn er bei Gericht ist, Tag des Einlangens. -/
structure Antrag where
  aufgabe : Datum
  eingang : Option Datum
  deriving DecidableEq, Repr

/-- § 15k Abs 2: Was gilt am Tag `am`? `antrag`: ein Antrag des Dienstgebers; `beginn`: der von ihr bekannt gegebene
    Beginn. Ein Antrag, der erst nach `am` abgeschickt wird, zählt noch nicht. War er vor dem Fristende abgeschickt und
    langt später ein (oder noch nicht), ist es offen: Ob das Absenden genügt, sagt das Gesetz nicht. `none`: Antrag vor der
    Bekanntgabe, Eingang vor der Aufgabe oder Eingang nach `am`.
    @key p15k/abs2/satz1 -/
def nachBekanntgabe (regel : Regel) (bekanntgabe beginn am : Datum) (einig : Bool) (antrag : Option Antrag) :
    Option Stand :=
  if antrag.any (fun a => Datum.lt a.aufgabe bekanntgabe ||
      a.eingang.any (fun e => Datum.lt e a.aufgabe || Datum.lt am e)) then none
  else some
    (if einig then .einig
     else
       let ende := antragsfristEnde regel bekanntgabe
       let ohne : Stand :=
         if am.toTag ≤ ende.spaet then
           (if am.toTag ≤ ende.frueh then .warten else .offen)
         else if Datum.lt am beginn then .warten else .antreten
       match antrag with
       | none => ohne
       | some a =>
         if Datum.lt am a.aufgabe then ohne
         else
           let abgeschickt : Stand :=
             match ende.rechtzeitig a.aufgabe.toTag with
             | .nein => ohne
             | _ => .offen
           match a.eingang with
           | none => abgeschickt
           | some e =>
             match ende.rechtzeitig e.toTag with
             | .ja => .gericht
             | .offen => .offen
             | .nein => abgeschickt)

/-- Bekanntgabe am 2. 3. 2026 (Montag): Die sechs Wochen enden am Montag 13. 4. Ohne Antrag darf sie ab dem 14. 4. antreten,
    bei späterem Beginn erst dann. Ein am 13. 4. eingelangter Antrag ist rechtzeitig; einer, der erst am 14. 4. abgeschickt
    wird, nicht. Am 13. 4. abgeschickt und noch nicht da: offen. -/
theorem mschg_teilzeit_schweigen :
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 13⟩ false none = some .warten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false none = some .antreten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ ⟨2026, 4, 14⟩ false none = some .warten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ false none = some .antreten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ false (some ⟨⟨2026, 4, 13⟩, some ⟨2026, 4, 13⟩⟩) = some .gericht ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ false (some ⟨⟨2026, 4, 14⟩, some ⟨2026, 4, 14⟩⟩) = some .antreten ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ false (some ⟨⟨2026, 4, 13⟩, some ⟨2026, 4, 14⟩⟩) = some .offen ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false (some ⟨⟨2026, 4, 13⟩, none⟩) = some .offen ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 13⟩ false (some ⟨⟨2026, 4, 13⟩, none⟩) = some .offen ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 13⟩ false (some ⟨⟨2026, 4, 13⟩, some ⟨2026, 4, 13⟩⟩) = some .gericht ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ true none = some .einig ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false (some ⟨⟨2026, 3, 1⟩, none⟩) = none ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false (some ⟨⟨2026, 4, 13⟩, some ⟨2026, 4, 12⟩⟩) = none ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 14⟩ false (some ⟨⟨2026, 4, 13⟩, some ⟨2026, 4, 15⟩⟩) = none := by
  decide +kernel

/-! ## Die Klage des Dienstgebers (§ 15k Abs 3) -/

/-- Der Vergleichsversuch nach dem Antrag. -/
inductive Vergleich where
  | fand (am : Datum)
  /-- Er ist noch nicht gewesen, soll aber stattfinden. -/
  | ausstehend
  /-- Es gibt keinen. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 15k Abs 3 Satz 1 und 2: Letzter Tag für die Klage des Dienstgebers: vier Wochen ab Einlangen des Antrags und eine
    weitere Woche; findet der Vergleichsversuch erst nach diesen vier Wochen statt, eine Woche ab dem folgenden Tag.
    `none`: Der Vergleichsversuch steht aus, das Ende ist noch nicht bekannt.
    @key p15k/abs3/satz1, p15k/abs3/satz2 -/
def klagsfristEnde (regel : Regel) (einlangen : Datum) (vergleich : Vergleich) : Option Ende :=
  let vier := einlangen.plusTage 28
  let ab := fun start : Datum => regel.ende (argKalender .offen) (start.plusTage 7).toTag
  match vergleich with
  | .fand v => some (ab (if Datum.lt vier v then v else vier))
  | .keiner => some (ab vier)
  | .ausstehend => none

/-- Ist die Klage rechtzeitig? `aufgabe` und `eingang` der Klage. Langt sie nach dem Fristende ein, war aber vorher
    abgeschickt, ist es offen (ob das Absenden genügt, sagt das Gesetz nicht). `none`: unmögliche Angaben.
    @key p15k/abs3/satz1 -/
def klageRechtzeitig (ende : Ende) (aufgabe eingang : Datum) : Option Wertung :=
  if Datum.lt eingang aufgabe then none
  else some
    (match ende.rechtzeitig eingang.toTag with
     | .ja => .ja
     | .offen => .offen
     | .nein => match ende.rechtzeitig aufgabe.toTag with
       | .nein => .nein
       | _ => .offen)

/-- § 15k Abs 3 Satz 1: Darf sie antreten, weil der Dienstgeber nicht rechtzeitig geklagt hat? `ende`: Ende der
    Klagsfrist (`klagsfristEnde`), `none` solange der Vergleichsversuch aussteht; `klage`: Rechtzeitigkeit der Klage,
    `none` wenn noch keine da ist. Vor dem bekannt gegebenen `beginn` nie.
    @key p15k/abs3/satz1 -/
def nachVergleichsversuch (ende : Option Ende) (beginn am : Datum) (einig : Bool) (klage : Option Wertung) : Stand :=
  if einig then .einig
  else
    let start : Stand := if Datum.lt am beginn then .warten else .antreten
    match klage with
    | some .ja => .gericht
    | some .offen => .offen
    | some .nein => start
    | none =>
      match ende with
      | none => .warten
      | some e =>
        if e.spaet < am.toTag then start
        else if e.frueh < am.toTag then .offen
        else .warten

/-- Antrag eingelangt am 2. 3. 2026: ohne späteren Vergleichsversuch Klage bis 6. 4. (Ostermontag, daher 7. 4.). Vergleichsversuch
    am 30. 3. (letzter Tag der vier Wochen) ändert nichts, am 31. 3. läuft die Woche ab dem 1. 4. bis 7. 4. -/
theorem mschg_teilzeit_klage :
    klagsfristEnde .keine ⟨2026, 3, 2⟩ .keiner = some (.am (Datum.toTag ⟨2026, 4, 6⟩)) ∧
    klagsfristEnde .zivilrecht ⟨2026, 3, 2⟩ .keiner = some (.am (Datum.toTag ⟨2026, 4, 7⟩)) ∧
    klagsfristEnde .keine ⟨2026, 3, 2⟩ (.fand ⟨2026, 3, 30⟩) = some (.am (Datum.toTag ⟨2026, 4, 6⟩)) ∧
    klagsfristEnde .keine ⟨2026, 3, 2⟩ (.fand ⟨2026, 3, 31⟩) = some (.am (Datum.toTag ⟨2026, 4, 7⟩)) ∧
    klageRechtzeitig (.am (Datum.toTag ⟨2026, 4, 7⟩)) ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    klageRechtzeitig (.am (Datum.toTag ⟨2026, 4, 7⟩)) ⟨2026, 4, 7⟩ ⟨2026, 4, 9⟩ = some .offen ∧
    klageRechtzeitig (.am (Datum.toTag ⟨2026, 4, 7⟩)) ⟨2026, 4, 8⟩ ⟨2026, 4, 9⟩ = some .nein ∧
    klageRechtzeitig (.am (Datum.toTag ⟨2026, 4, 7⟩)) ⟨2026, 4, 9⟩ ⟨2026, 4, 8⟩ = none ∧
    nachVergleichsversuch (some (.am (Datum.toTag ⟨2026, 4, 7⟩))) ⟨2026, 4, 1⟩ ⟨2026, 4, 8⟩ false none = .antreten ∧
    klagsfristEnde .keine ⟨2026, 3, 2⟩ .ausstehend = none ∧
    nachVergleichsversuch none ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ false none = .warten ∧
    nachVergleichsversuch (some (.am (Datum.toTag ⟨2026, 4, 7⟩))) ⟨2026, 4, 1⟩ ⟨2026, 4, 7⟩ false none = .warten ∧
    nachVergleichsversuch (some (.am (Datum.toTag ⟨2026, 4, 7⟩))) ⟨2026, 5, 1⟩ ⟨2026, 4, 8⟩ false none = .warten ∧
    nachVergleichsversuch (some (.am (Datum.toTag ⟨2026, 4, 7⟩))) ⟨2026, 4, 1⟩ ⟨2026, 4, 8⟩ false (some .ja) = .gericht ∧
    nachVergleichsversuch (some (.am (Datum.toTag ⟨2026, 4, 7⟩))) ⟨2026, 4, 1⟩ ⟨2026, 4, 8⟩ true none = .einig := by
  decide +kernel

/-- § 15k Abs 3 Satz 3 und 4: Was wird aus der Klage des Dienstgebers? Überwiegen die betrieblichen Erfordernisse, ist ihr
    stattzugeben; sonst wird die beabsichtigte Teilzeit erst mit Rechtskraft wirksam.
    @key p15k/abs3/satz3, p15k/abs3/satz4 -/
def teilzeitWirksam (ueberwiegen : Wertung) (rechtskraft : Bool) : Wertung :=
  Wertung.und (Wertung.nicht ueberwiegen) (Wertung.ofBool rechtskraft)

theorem mschg_teilzeit_urteil :
    teilzeitWirksam .nein true = .ja ∧ teilzeitWirksam .nein false = .nein ∧ teilzeitWirksam .ja true = .nein ∧
    teilzeitWirksam .offen true = .offen := by decide

/-! ## Die Klage der Dienstnehmerin bei der vereinbarten Teilzeit (§ 15l Abs 2) -/

/-- Ergebnis der Klage nach § 15l Abs 2. -/
inductive Klage where
  /-- Noch nicht zwei Wochen ab Bekanntgabe. -/
  | zuFrueh
  | einig
  /-- Die Voraussetzungen der vereinbarten Elternteilzeit fehlen; die Klage nach § 15l steht dafür nicht offen. -/
  | keineGrundlage
  | abgewiesen
  | stattgegeben
  | offen
  deriving DecidableEq, Repr

/-- § 15l Abs 2: Klage der Dienstnehmerin. Sie kann nach zwei Wochen ohne Einigung klagen; eine Endfrist nennt das Gesetz
    nicht. `voraussetzungen`: die Voraussetzungen der Teilzeit nach § 15i samt Bandbreite
    (`Mutterschutz.voraussetzungenVereinbart`). Abgewiesen wird, soweit der Dienstgeber aus sachlichen Gründen verweigert
    hat (für jeden Teil des Begehrens eigens zu prüfen).
    @key p15l/abs2/satz1, p15l/abs2/satz2 -/
def klageVereinbart (bekanntgabe am : Datum) (einig : Bool) (voraussetzungen sachlicheGruende : Wertung) : Klage :=
  if einig then .einig
  else if Datum.le am (bekanntgabe.plusTage 14) then .zuFrueh
  else match voraussetzungen, sachlicheGruende with
    | .nein, _ => .keineGrundlage
    | _, .ja => .abgewiesen
    | .ja, .nein => .stattgegeben
    | _, _ => .offen

theorem mschg_teilzeit_klage_vereinbart :
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ false .ja .nein = .zuFrueh ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .ja .nein = .stattgegeben ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2027, 3, 17⟩ false .ja .ja = .abgewiesen ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .ja .offen = .offen ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .nein .nein = .keineGrundlage ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .offen .nein = .offen ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false .offen .ja = .abgewiesen ∧
    klageVereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ true .nein .ja = .einig := by
  decide +kernel

/-! ## Ändern oder früher beenden (§ 15k Abs 4 und 5, § 15l Abs 3 und 4) -/

/-- Worauf die Teilzeit beruht. -/
inductive Grundlage where
  /-- Anspruch nach § 15h (Verfahren § 15k). -/
  | anspruch
  /-- Vereinbarung nach § 15i (Verfahren § 15l). -/
  | vereinbart
  deriving DecidableEq, Repr

/-- Wer ändern oder früher beenden will. -/
inductive Antragsteller where
  | dienstnehmerin
  | dienstgeber
  deriving DecidableEq, Repr

/-- § 15k Abs 4 und 5, § 15l Abs 3 und 4: Wer muss klagen, wenn keine Einigung zustande kommt?
    @key p15k/abs4/satz2, p15k/abs5/satz2, p15l/abs3/satz2, p15l/abs4/satz2 -/
def klagender : Grundlage → Antragsteller → Antragsteller
  | .vereinbart, .dienstnehmerin => .dienstnehmerin
  | _, _ => .dienstgeber

/-- Die Wochen für die Einigung: vier beim Anspruch, zwei bei der Vereinbarung. -/
def einigungsTage : Grundlage → Nat
  | .anspruch => 28
  | .vereinbart => 14

/-- Letzter Tag für die Klage (weitere Woche nach der Einigungsfrist). -/
def aenderungsKlageEnde (regel : Regel) (g : Grundlage) (bekanntgabe : Datum) : Ende :=
  regel.ende (argKalender .offen) (bekanntgabe.plusTage (einigungsTage g + 7)).toTag

/-- Was gilt, wenn bis zum Ende der Klagsfrist niemand klagt. -/
inductive OhneKlage where
  | aenderungWirksam
  | unveraendert
  /-- Der Text sagt es nicht (§ 15l Abs 3). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 15k Abs 4 Satz 3, Abs 5 Satz 2, § 15l Abs 4 Satz 2: Was folgt, wenn keine Klage kommt?
    @key p15k/abs4/satz3, p15k/abs5/satz2, p15l/abs4/satz2 -/
def ohneKlage : Grundlage → Antragsteller → OhneKlage
  | .anspruch, .dienstnehmerin => .aenderungWirksam
  | .vereinbart, .dienstnehmerin => .nichtGeregelt
  | _, .dienstgeber => .unveraendert

/-- § 15k Abs 4 Satz 1 und Abs 5 Satz 1, § 15l Abs 3 Satz 1 und Abs 4 Satz 1: Für Änderung und vorzeitige Beendigung gilt
    Abs 1. Wer ist bei den Verhandlungen dabei? Erstes Ergebnis: Der Betriebsrat ist beizuziehen; zweites: Die
    Interessenvertretungen dürfen beigezogen werden.
    @key p15k/abs4/satz1, p15k/abs5/satz1, p15l/abs3/satz1, p15l/abs4/satz1 -/
def aenderungVerhandlungsrechte (errichtet verlangt : Bool) (bekanntgabe am : Datum) (einig einvernehmen : Bool) : Bool × Bool :=
  (betriebsratBeizuziehen errichtet verlangt, vertretungBeiziehbar bekanntgabe am einig einvernehmen)

theorem mschg_aenderung_verhandeln :
    aenderungVerhandlungsrechte true true ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ false true = (true, true) ∧
    aenderungVerhandlungsrechte true false ⟨2026, 3, 1⟩ ⟨2026, 3, 15⟩ false true = (false, false) := by
  decide +kernel

/-- § 15k Abs 4 Satz 4, Abs 5 Satz 3, § 15l Abs 3 Satz 3 und Abs 4 Satz 3: Kommt die Änderung nach dem Urteil? Will sie
    ändern, dann nur, wenn die betrieblichen Erfordernisse nicht überwiegen; will er ändern, nur, wenn sie überwiegen.
    @key p15k/abs4/satz4, p15k/abs5/satz3, p15l/abs3/satz3, p15l/abs4/satz3 -/
def aenderungNachUrteil (wer : Antragsteller) (ueberwiegen : Wertung) : Wertung :=
  match wer with
  | .dienstnehmerin => Wertung.nicht ueberwiegen
  | .dienstgeber => ueberwiegen

theorem mschg_aenderung_wer_klagt :
    klagender .anspruch .dienstnehmerin = .dienstgeber ∧ klagender .anspruch .dienstgeber = .dienstgeber ∧
    klagender .vereinbart .dienstnehmerin = .dienstnehmerin ∧ klagender .vereinbart .dienstgeber = .dienstgeber ∧
    ohneKlage .anspruch .dienstnehmerin = .aenderungWirksam ∧ ohneKlage .anspruch .dienstgeber = .unveraendert ∧
    ohneKlage .vereinbart .dienstnehmerin = .nichtGeregelt ∧ ohneKlage .vereinbart .dienstgeber = .unveraendert ∧
    aenderungNachUrteil .dienstnehmerin .ja = .nein ∧ aenderungNachUrteil .dienstnehmerin .nein = .ja ∧
    aenderungNachUrteil .dienstgeber .ja = .ja ∧ aenderungNachUrteil .dienstgeber .nein = .nein ∧
    aenderungNachUrteil .dienstgeber .offen = .offen ∧
    aenderungsKlageEnde .keine .anspruch ⟨2026, 3, 2⟩ = .am (Datum.toTag ⟨2026, 4, 6⟩) ∧
    aenderungsKlageEnde .keine .vereinbart ⟨2026, 3, 2⟩ = .am (Datum.toTag ⟨2026, 3, 23⟩) ∧
    aenderungsKlageEnde .zivilrecht .anspruch ⟨2026, 3, 2⟩ = .am (Datum.toTag ⟨2026, 4, 7⟩) := by
  decide +kernel

/-! ## Kosten und Rechtsmittel (§ 15k Abs 6, § 15l Abs 5) -/

/-- § 15k Abs 6 und § 15l Abs 5: Gelten die Sonderregeln für Kosten und Rechtsmittel? Bei § 15k für Streitigkeiten nach
    Abs 3 bis 5, bei § 15l (über Abs 5) für Abs 2 bis 4.
    @key p15k/abs6/satz1, p15l/abs5 -/
def sonderregeln (g : Grundlage) (absatz : Nat) : Bool :=
  match g with
  | .anspruch => decide (3 ≤ absatz ∧ absatz ≤ 5)
  | .vereinbart => decide (2 ≤ absatz ∧ absatz ≤ 4)

/-- Eine Entscheidung des Gerichts erster Instanz. -/
inductive Entscheidung where
  | urteil
  /-- Beschluss, mit der Ziffer des § 517 Abs 1 ZPO, die man geltend macht. -/
  | beschluss (ziffer : Nat)
  deriving DecidableEq, Repr

/-- § 15k Abs 6 Satz 2: Anfechtbar? Urteile nicht, Beschlüsse nur aus § 517 Abs 1 Z 1, 4 und 6 ZPO.
    @key p15k/abs6/satz2 -/
def anfechtbarErsterInstanz : Entscheidung → Bool
  | .urteil => false
  | .beschluss z => z == 1 || z == 4 || z == 6

theorem mschg_verfahren_kosten :
    sonderregeln .anspruch 2 = false ∧ sonderregeln .anspruch 3 = true ∧ sonderregeln .anspruch 5 = true ∧
    sonderregeln .anspruch 6 = false ∧ sonderregeln .vereinbart 2 = true ∧ sonderregeln .vereinbart 4 = true ∧
    sonderregeln .vereinbart 1 = false ∧ sonderregeln .vereinbart 5 = false ∧
    anfechtbarErsterInstanz .urteil = false ∧ anfechtbarErsterInstanz (.beschluss 1) = true ∧
    anfechtbarErsterInstanz (.beschluss 2) = false ∧ anfechtbarErsterInstanz (.beschluss 4) = true ∧
    anfechtbarErsterInstanz (.beschluss 6) = true ∧ anfechtbarErsterInstanz (.beschluss 5) = false := by
  decide

/-- Ränder: letzter Tag ohne Verschiebung; Antrag am Tag der Bekanntgabe; Aufgabe und Eingang am selben Tag; Antritt am
    bekannt gegebenen Beginn; Karfreitag 2026 (3. 4.) als letzter Tag bleibt offen. -/
theorem mschg_teilzeit_raender :
    antragsfristEnde .keine ⟨2026, 3, 2⟩ = .am (Datum.toTag ⟨2026, 4, 13⟩) ∧
    nachBekanntgabe .zivilrecht ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ ⟨2026, 3, 9⟩ false (some ⟨⟨2026, 3, 2⟩, some ⟨2026, 3, 2⟩⟩) = some .gericht ∧
    klageRechtzeitig (.am (Datum.toTag ⟨2026, 4, 7⟩)) ⟨2026, 4, 7⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    klageRechtzeitig (.offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩)) ⟨2026, 4, 1⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    nachVergleichsversuch (some (.am (Datum.toTag ⟨2026, 4, 7⟩))) ⟨2026, 4, 8⟩ ⟨2026, 4, 8⟩ false none = .antreten ∧
    antragsfristEnde .zivilrecht ⟨2026, 2, 20⟩ = .offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩) ∧
    klagsfristEnde .zivilrecht ⟨2026, 2, 27⟩ .keiner = some (.offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩)) ∧
    aenderungsKlageEnde .zivilrecht .anspruch ⟨2026, 2, 27⟩ =
      .offen (Datum.toTag ⟨2026, 4, 3⟩) (Datum.toTag ⟨2026, 4, 7⟩) := by
  decide +kernel

end AustrianLawLean.MSchG.TeilzeitVerfahren15k
