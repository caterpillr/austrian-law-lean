import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MSchG.AdoptionKarenzRechte15c
import AustrianLawLean.MSchG.Mutterschutz
import AustrianLawLean.MSchG.Schutzfristen
import AustrianLawLean.MSchG.TeilzeitVerfahren15k

/-!
# Mutterschutzgesetz 1979: Karenz statt Teilzeit, Adoptivmütter, Lage der Arbeitszeit, Austritt (§§ 15m, 15o bis 15r)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 15m (`NOR40255818`), § 15o (`NOR40154095`), § 15p (`NOR40052567`), § 15q (`NOR40255820`), § 15r (`NOR40111599`).

§ 15m und § 15q gelten in dieser Fassung seit dem 1. 11. 2023. Frühere Fassungen, NOR40052564 (zu § 15m) und
NOR40154096 (zu § 15q), reichen beide „bis zum Ablauf des zweiten Lebensjahres“.

Übergang (§ 40 MSchG): § 15m Abs 1 und 2 und § 15q Abs 1 in der heutigen Fassung nach Geburten und Adoptionen ab
1. 11. 2023 (Abs 32); § 15o und § 15q seit 1. 8. 2013 nach Adoptionen und Übernahmen nach dem 31. 7. 2013 (Abs 21).
§ 23 Abs 15 schließt § 15r für öffentlich-rechtliche Dienstnehmerinnen und für Vertragsbedienstete aus, deren
Dienstverhältnis vor dem 1. 1. 2003 begann (soweit eine Verordnung nach § 46 Abs 1 BMSVG nichts anderes anordnet).

Zitate:
* **§ 15m MSchG:** „Kommt zwischen der Dienstnehmerin und dem Dienstgeber keine Einigung über eine Teilzeitbeschäftigung
  nach den §§ 15h und 15i zu Stande, kann die Dienstnehmerin dem Dienstgeber binnen einer Woche bekannt geben, dass sie“
  „an Stelle der Teilzeitbeschäftigung oder“ „bis zur Entscheidung des Arbeits- und Sozialgerichtes Karenz, längstens
  jedoch bis zu den in § 15 Abs. 1, 1a und 3a und § 15a Abs. 1 genannten Zeitpunkten, in Anspruch nimmt.“ „Gibt das
  Gericht der Klage des Dienstgebers in einem Rechtsstreit nach § 15k Abs. 3 statt oder der Klage der Dienstnehmerin nach
  § 15l Abs. 2 nicht statt, kann die Dienstnehmerin binnen einer Woche nach Zugang des Urteils dem Dienstgeber bekannt
  geben, dass sie Karenz längstens bis zu den in § 15 Abs. 1, 1a und 3a und § 15a Abs. 1 genannten Zeitpunkten in Anspruch
  nimmt.“
* **§ 23 Abs 15 MSchG** (`NOR40274675`): „§ 15r ist nicht anzuwenden auf“ „öffentlich-rechtliche Dienstnehmerinnen und“
  „Vertragsbedienstete, deren Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat, soweit nicht durch Verordnung gemäß
  § 46 Abs. 1 letzter Satz des Betrieblichen Mitarbeiter- und Selbständigenvorsorgegesetzes (BMSVG), BGBl. I Nr. 100/2002,
  etwas anderes angeordnet wird.“
* **§ 15o MSchG:** „Die §§ 15h bis 15n gelten auch für eine Adoptiv- oder Pflegemutter mit der Maßgabe, dass die
  Teilzeitbeschäftigung frühestens mit der Annahme oder der Übernahme des Kindes beginnen kann.“ „Beabsichtigt die
  Dienstnehmerin die Teilzeitbeschäftigung zum frühest möglichen Zeitpunkt, hat sie dies dem Dienstgeber einschließlich
  Beginn, Dauer, Ausmaß und Lage unverzüglich bekannt zu geben.“
* **§ 15p MSchG:** „Die §§ 15h bis 15o sind auch für eine von der Dienstnehmerin beabsichtigte Änderung der Lage der
  Arbeitszeit mit der Maßgabe anzuwenden, dass das Ausmaß der Arbeitszeit außer Betracht bleibt.“
* **§ 15q MSchG:** „Lehnt der Dienstgeber des anderen Elternteils eine Teilzeitbeschäftigung ab und nimmt der andere
  Elternteil keine Karenz für diese Zeit in Anspruch, so kann die Dienstnehmerin für diese Zeit, längstens bis zu den in
  § 15 Abs. 1, 1a und 3a und § 15a Abs. 1 genannten Zeitpunkten Karenz in Anspruch nehmen.“ „Die Dienstnehmerin hat Beginn
  und Dauer der Karenz unverzüglich nach der Ablehnung der Teilzeitbeschäftigung durch den Dienstgeber des anderen
  Elternteils bekannt zu geben und die anspruchsbegründenden Umstände nachzuweisen.“
* **§ 15r MSchG:** „Die Dienstnehmerin kann“ „nach der Geburt eines lebenden Kindes während der Schutzfrist nach
  § 5 Abs. 1,“ „nach der Annahme eines Kindes, welches das zweite Lebensjahr noch nicht vollendet hat, an Kindes Statt
  (§ 15c Abs. 1 Z 1) oder nach Übernahme eines solchen Kindes in unentgeltliche Pflege (§ 15c Abs. 1 Z 2) innerhalb von
  acht Wochen,“ „bei Inanspruchnahme einer Karenz nach §§ 15, 15a, 15c, 15d oder 15q bis spätestens drei Monate vor Ende
  der Karenz,“ „bei Inanspruchnahme einer Karenz von weniger als drei Monaten bis spätestens zwei Monate vor dem Ende der
  Karenz“ „ihren vorzeitigen Austritt aus dem Dienstverhältnis erklären.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Folgen des Austritts für die Abfertigung stehen in `AngG.Abfertigung23a` und werden hier nicht nachgerechnet.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz: Rechtssätze mit den Normen `MuttSchG §15r` (1 Treffer) und `MSchG §15r`
(2 Treffer), `MuttSchG §15l` (0), `MSchG 1979 §15m`, `§15o`, `§15p`, `§15q` (je 0). Nicht abgefragt: VwGH und VfGH.

* RS0129742 (ECLI:AT:OGH0002:2014:RS0129742): »§ 2d Abs 4 AVRAG (Ausschluss des Ausbildungskostenrückersatzes) stellt in
  den Z 2 und 3 auf die unbegründete Entlassung bzw den begründeten vorzeitigen Austritt im Sinn der traditionellen
  arbeitsrechtlichen Terminologie ab. Z 3 leg cit ist aufgrund eines Analogieschlusses (jedenfalls) um das
  sondergesetzlich vorgesehene besondere Austrittsrecht der Arbeitnehmerin wegen Mutterschaft nach § 15r MSchG zu
  erweitern.«
* RI0100024 (ECLI:AT:OLG0819:2014:RI0100024), OLG Innsbruck: »§ 2d AVRAG regelt auch die Rückforderung von während einer
  Ausbildung bezahltem Entgelt«; er sei auch bei einem Austritt wegen Mutterschaft nach § 15r anzuwenden.
* RS0131874 (ECLI:AT:OGH0002:2017:RS0131874): zur Gleichstellung der Karenz mit der Erwerbstätigkeit nach § 24 Abs 2 KBGG,
  die auch bei Austritt nach § 15r Z 3 nicht verloren geht; der Rechtssatz nennt die Karenz nach §§ 15a, 15c, 15d oder 15q,
  nicht die nach § 15. Hier nicht modelliert (KBGG).

## Spannungen

### Ausbildungskosten nach dem Austritt wegen Mutterschaft

**Art:** Analogie

**Wortlaut:** § 2d Abs 4 AVRAG schließt den Rückersatz bei unbegründeter Entlassung und bei begründetem vorzeitigem
Austritt aus; § 15r nennt keine Folge für Ausbildungskosten.

**Rechtsprechung:** RS0129742 erweitert die Ausnahme auf den Austritt wegen Mutterschaft.

**Modell:** Die Ausbildungskosten rechnet dieses Modul nicht; das AVRAG-Modul bleibt unverändert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ab wann die eine Woche des § 15m Abs 1 läuft: Das Modell nimmt das Ende der Einigungsfrist (vier oder zwei Wochen);
  danach ist es offen.
* Ob Z 3 auch eine Karenz nach § 15m erfasst: Sie ist nicht genannt, das Modell lässt es offen.
* Wie „drei Monate vor Ende der Karenz“ zu zählen ist (vom letzten Tag oder vom Tag danach zurück). OGH RS0028145 und
  RS0028133 (ECLI:AT:OGH0002:1975:RS0028145, ECLI:AT:OGH0002:1975:RS0028133) behandeln das Zählen von Kündigungsfristen
  des AngG nach § 902 ABGB; zum Austritt nach § 15r und zu § 23a AngG wurde keine Entscheidung gefunden.

## Befunde

* **Wer nach dem Urteil Karenz will, hat genau eine Woche.** Ab dem Zugang, nicht ab der Rechtskraft
  (`mschg_karenz_nach_urteil`).
* **Bei der Änderung der Lage der Arbeitszeit zählt das Stundenausmaß nicht.** Die übrigen Voraussetzungen der
  Elternteilzeit bleiben (`mschg_lage_ohne_ausmass`).
* **Zwei Monate statt drei bei kurzer Karenz.** Wer weniger als drei Monate Karenz hat, kann noch bis zwei Monate vor
  deren Ende austreten (`mschg_austritt_karenz`).

**Annahmen:**

1. Ein freier letzter Tag rückt bei Erklärungen nach `Regel.zivilrecht`; rückwärts laufende Fristen stehen zwischen dem
   Werktag davor und dem Tag selbst (`Fristfunktion.rueckwaerts`).
2. „Drei Monate vor Ende“: beide Zählungen, dazwischen offen (`Mutterschutz.vorEndeRechtzeitig`, ebenso in
   `AngG.Abfertigung23a`).
3. Es gilt das geltende Recht für Kinder unter acht Jahren; die Stichtage des § 40 Abs 16 und 21 sind für sie erfüllt.
   Die Unterbrechung der Gerichtsfristen im Frühjahr 2020 ist nicht berücksichtigt.

## Nicht modelliert

* @nicht-modelliert p15o/t1/satz3: Wortersetzung (Vater durch anderen Elternteil).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15m, 15o, 15p, 15q, 15r MSchG, OGH RS0129742 | `mschg_austritt_karenz`, `mschg_karenz_nach_urteil`

namespace AustrianLawLean.MSchG.KarenzErsatzAustritt15m

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende Fristfunktion argKalender)
open AustrianLawLean.MSchG.TeilzeitVerfahren15k (Grundlage einigungsTage)
open AustrianLawLean.MSchG.AdoptionKarenzRechte15c (Karenzfall)

/-! ## Karenz statt Teilzeit (§ 15m) -/

/-- § 15m Abs 1: Kann sie mit dieser Meldung Karenz statt oder bis zur Entscheidung verlangen? Nur ohne Einigung (`einig`)
    und nur, wenn am begehrten `beginn` noch eine Karenz möglich ist (`Karenzfall.reichtBis`). Binnen einer Woche nach Ende
    der Einigungsfrist (`Regel` für einen freien letzten Tag); davor oder später ist offen, weil das Gesetz den Beginn der
    Woche nicht nennt. `none`: Meldung vor der Bekanntgabe.
    @key p15m/abs1/satz1 -/
def meldungStattTeilzeit (regel : Regel) (g : Grundlage) (bekanntgabe meldung : Datum) (einig : Bool)
    (kind : Karenzfall) (beginn : Datum) : Option Wertung :=
  if Datum.lt meldung bekanntgabe then none
  else
    let ende := bekanntgabe.plusTage (einigungsTage g)
    let frist : Wertung :=
      if Datum.le meldung ende then .offen
      else match (regel.ende (argKalender .offen) (ende.plusTage 7).toTag).rechtzeitig meldung.toTag with
        | .ja => .ja
        | _ => .offen
    some (Wertung.und (Wertung.und (Wertung.ofBool (!einig)) (kind.reichtBis beginn)) frist)

/-- Die zwei Wege des § 15m Abs 1. -/
inductive Wahl where
  /-- Z 1: an Stelle der Teilzeit. -/
  | anStelle
  /-- Z 2: bis zur Entscheidung des Gerichts. -/
  | bisEntscheidung
  deriving DecidableEq, Repr

/-- § 15m Abs 1 Z 1 und 2: Letzter Tag der Karenz statt Teilzeit: nach Z 2 endet sie mit der Entscheidung (`urteil`), wenn
    diese vorher kommt, sonst spätestens am Höchstende.
    @key p15m/abs1/z1, p15m/abs1/z2 -/
def karenzStattEnde (w : Wahl) (urteil : Option Datum) (hoechst : Datum) : Datum :=
  match w, urteil with
  | .bisEntscheidung, some u => if Datum.lt u hoechst then u else hoechst
  | _, _ => hoechst

/-- Geburt am 10. 3. 2025: Die Karenz reicht bis 9. 1. 2027. Ein Beginn am 10. 1. 2027 ist zu spät, ebenso eine Meldung
    nach einer Einigung. -/
theorem mschg_karenz_statt_teilzeit :
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 3, 2⟩ ⟨2026, 4, 7⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 3, 2⟩ ⟨2026, 4, 8⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 9⟩ = some .offen ∧
    meldungStattTeilzeit .zivilrecht .vereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 18⟩ = some .ja ∧
    meldungStattTeilzeit .zivilrecht .vereinbart ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 18⟩ = none ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 7⟩ = some .nein ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ false ⟨⟨2022, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 7⟩ = some .nein ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2027, 1, 9⟩ = some .ja ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2027, 1, 10⟩ = some .nein ∧
    karenzStattEnde .anStelle (some ⟨2026, 6, 1⟩) ⟨2027, 1, 9⟩ = ⟨2027, 1, 9⟩ ∧
    karenzStattEnde .bisEntscheidung (some ⟨2026, 6, 1⟩) ⟨2027, 1, 9⟩ = ⟨2026, 6, 1⟩ ∧
    karenzStattEnde .bisEntscheidung none ⟨2027, 1, 9⟩ = ⟨2027, 1, 9⟩ ∧
    karenzStattEnde .bisEntscheidung (some ⟨2027, 2, 1⟩) ⟨2027, 1, 9⟩ = ⟨2027, 1, 9⟩ := by
  decide +kernel

/-- § 15m Abs 2: Karenz nach dem Urteil? `verloren`: Der Klage des Dienstgebers (§ 15k Abs 3) wurde stattgegeben oder die
    Klage der Dienstnehmerin (§ 15l Abs 2) nicht. Dann binnen einer Woche nach Zugang, für eine Karenz ab `beginn`, wenn
    dann noch eine möglich ist. `none`: Meldung vor dem Zugang.
    @key p15m/abs2 -/
def meldungNachUrteil (regel : Regel) (verloren : Wertung) (zugang meldung : Datum) (kind : Karenzfall) (beginn : Datum) :
    Option Wertung :=
  if Datum.lt meldung zugang then none
  else some (Wertung.und (Wertung.und verloren (kind.reichtBis beginn))
    ((regel.ende (argKalender .offen) (zugang.plusTage 7).toTag).rechtzeitig meldung.toTag))

theorem mschg_karenz_nach_urteil :
    meldungNachUrteil .zivilrecht .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    meldungNachUrteil .zivilrecht .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 11⟩ = some .nein ∧
    meldungNachUrteil .zivilrecht .nein ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    meldungNachUrteil .zivilrecht .offen ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 10⟩ = some .offen ∧
    meldungNachUrteil .zivilrecht .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨⟨2022, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    meldungNachUrteil .zivilrecht .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 10⟩ = none := by
  decide +kernel

/-! ## Adoptiv- und Pflegemütter, Lage der Arbeitszeit (§§ 15o, 15p) -/

/-- § 15o Satz 1: Darf die Teilzeit an diesem Tag beginnen? Frühestens mit der Annahme oder Übernahme.
    @key p15o/t1/satz1 -/
def teilzeitBeginnErlaubt (aufnahme beginn : Datum) : Bool := Datum.le aufnahme beginn

/-- § 15o Satz 2: Zum frühest möglichen Zeitpunkt beginnen heißt unverzüglich bekannt geben (Beginn, Dauer, Ausmaß, Lage).
    `none`: kein früheststmöglicher Beginn.
    @key p15o/t1/satz2 -/
def bekanntgabeTeilzeitSofort (beginntFruehestens : Bool) (unverzueglich : Wertung) : Option Wertung :=
  if beginntFruehestens then some unverzueglich else none

/-- § 15p: Anspruch auf die Änderung der Lage der Arbeitszeit: wie die Elternteilzeit, aber ohne Rücksicht auf das
    Stundenausmaß; in Betrieben bis zu 20 Beschäftigten kann eine Betriebsvereinbarung den Anspruch geben (§ 15h Abs 4).
    @key p15p/t1 -/
def lageAnspruch (t : Mutterschutz.Teilzeit) (betriebsvereinbarung : Bool) : Mutterschutz.Anspruch :=
  if !Mutterschutz.gemeinsameVoraussetzungen t then .ausgeschlossen
  else if 36 ≤ t.dienstverhaeltnisMonate && (20 < t.dienstnehmerImBetrieb || betriebsvereinbarung) && !t.lehrling then
    .rechtsanspruch
  else .nurVereinbarung

/-- **Satz:** Das Stundenausmaß ändert am Ergebnis nichts. -/
theorem mschg_lage_ohne_ausmass (t : Mutterschutz.Teilzeit) (bv : Bool) (a b : Nat) :
    lageAnspruch { t with stundenAlt := a, stundenNeu := b } bv = lageAnspruch t bv := rfl

theorem mschg_adoptiv_teilzeit :
    teilzeitBeginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ teilzeitBeginnErlaubt ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false ∧
    bekanntgabeTeilzeitSofort true .offen = some .offen ∧ bekanntgabeTeilzeitSofort false .ja = none ∧
    lageAnspruch { dienstverhaeltnisMonate := 36, dienstnehmerImBetrieb := 21, stundenAlt := 40, stundenNeu := 40,
                   kindAlter := 3, lehrling := false, haushaltOderObsorge := true, vaterInKarenz := false } false = .rechtsanspruch ∧
    lageAnspruch { dienstverhaeltnisMonate := 36, dienstnehmerImBetrieb := 20, stundenAlt := 40, stundenNeu := 40,
                   kindAlter := 3, lehrling := false, haushaltOderObsorge := true, vaterInKarenz := false } false = .nurVereinbarung ∧
    lageAnspruch { dienstverhaeltnisMonate := 36, dienstnehmerImBetrieb := 20, stundenAlt := 40, stundenNeu := 40,
                   kindAlter := 3, lehrling := false, haushaltOderObsorge := true, vaterInKarenz := false } true = .rechtsanspruch := by
  decide +kernel

/-! ## Wenn der andere Elternteil abgelehnt wird (§ 15q) -/

/-- Was die Karenz nach § 15q ergibt. -/
inductive Ersatz where
  | keine
  /-- Karenz möglich, längstens bis zu diesem Tag. -/
  | bis (letzter : Datum)
  /-- Aufnahme nach dem 18. Lebensmonat: Ob die Karenz länger dauern kann, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 15q Abs 1: Bis wann reicht die Karenz ab `beginn`, wenn der Dienstgeber des anderen Elternteils die Teilzeit ablehnt
    und dieser keine Karenz für die Zeit nimmt? Bis zum Ende der beantragten Zeit, längstens bis zum Höchstende; danach
    gibt es keine mehr.
    @key p15q/abs1 -/
def karenzErsatz (abgelehnt andererNimmtKarenz : Bool) (beginn ende : Datum) (kind : Karenzfall) : Ersatz :=
  if !abgelehnt || andererNimmtKarenz || Datum.lt ende beginn then .keine
  else match kind.reichtBis beginn with
    | .ja => .bis (if Datum.lt ende kind.hoechstEnde then ende else kind.hoechstEnde)
    | .nein => .keine
    | .offen => .offen

/-- § 15q Abs 2: Bekannt geben unverzüglich nach der Ablehnung und die Umstände nachweisen.
    @key p15q/abs2 -/
def bekanntgabeErsatz (unverzueglich : Wertung) (nachgewiesen : Bool) : Wertung :=
  Wertung.und unverzueglich (Wertung.ofBool nachgewiesen)

theorem mschg_karenz_ersatz :
    karenzErsatz true false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .bis ⟨2026, 6, 1⟩ ∧
    karenzErsatz true false ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .bis ⟨2027, 1, 9⟩ ∧
    karenzErsatz true false ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .keine ∧
    karenzErsatz true false ⟨2027, 1, 9⟩ ⟨2027, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .bis ⟨2027, 1, 9⟩ ∧
    karenzErsatz true false ⟨2027, 6, 1⟩ ⟨2027, 9, 1⟩ ⟨⟨2025, 1, 1⟩, some ⟨2026, 8, 1⟩, false, false, false⟩ = .offen ∧
    karenzErsatz true true ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .keine ∧
    karenzErsatz false false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .keine ∧
    karenzErsatz true false ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .bis ⟨2026, 6, 1⟩ ∧
    karenzErsatz true false ⟨2026, 7, 1⟩ ⟨2026, 6, 1⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ = .keine ∧
    bekanntgabeErsatz .ja true = .ja ∧ bekanntgabeErsatz .ja false = .nein ∧ bekanntgabeErsatz .offen true = .offen := by
  decide +kernel

/-! ## Austritt (§ 15r) -/

/-- Art des Dienstverhältnisses für § 23 Abs 15. -/
inductive Dienst where
  /-- Privates Arbeitsverhältnis. -/
  | privat
  /-- Öffentlich-rechtlich (Beamtin). -/
  | oeffentlichRechtlich
  /-- Vertragsbedienstete, Dienstverhältnis seit `beginn`. -/
  | vertragsbedienstet (beginn : Datum)
  | unbekannt
  deriving DecidableEq, Repr

/-- § 23 Abs 15: Gilt das besondere Austrittsrecht des § 15r? Für Vertragsbedienstete mit Beginn vor dem 1. 1. 2003 offen,
    weil eine Verordnung nach § 46 Abs 1 BMSVG anderes anordnen kann.
 -/
def austrittsrecht : Dienst → Wertung
  | .privat => .ja
  | .oeffentlichRechtlich => .nein
  | .vertragsbedienstet b => if Datum.lt b ⟨2003, 1, 1⟩ then .offen else .ja
  | .unbekannt => .offen

/-- § 15r Z 1: Austritt nach der Geburt eines lebenden Kindes während der Schutzfrist (`Schutzfristen.endeSchutzfristNach`),
    für das Dienstverhältnis `d`. Nur an einem freien letzten Tag hängt es an der Verschiebung.
    @key p15r/t1/satz1, p15r/z1, p15r/s1 -/
def austrittSchutzfrist (regel : Regel) (d : Dienst) (g : Schutzfristen.Geburt) (lebend : Bool) (erklaerung : Datum) :
    Wertung :=
  Wertung.und (austrittsrecht d)
    (if !lebend || Datum.lt erklaerung g.tatsaechlich then .nein
     else
       let letzter := Schutzfristen.endeSchutzfristNach g
       if Datum.le erklaerung letzter then .ja
       else match (regel.ende (argKalender .offen) letzter.toTag).rechtzeitig erklaerung.toTag with
         | .nein => .nein
         | _ => .offen)

/-- § 15r Z 2: Austritt nach Annahme oder unentgeltlicher Pflege eines Kindes, das das zweite Lebensjahr noch nicht
    vollendet hat, innerhalb von acht Wochen. Am zweiten Geburtstag offen. `none`: Erklärung vor der Aufnahme.
    @key p15r/z2 -/
def austrittAdoption (regel : Regel) (d : Dienst) (geburt aufnahme erklaerung : Datum)
    (art : AdoptionKarenzRechte15c.Aufnahme) : Option Wertung :=
  if Datum.lt erklaerung aufnahme then none
  else
    let j2 := Datum.geburtstag geburt 2
    let alter : Wertung := if Datum.lt aufnahme j2 then .ja else if aufnahme = j2 then .offen else .nein
    let artOk := Wertung.ofBool (art != .pflegeEntgeltlich)
    let frist := (regel.ende (argKalender .offen) (aufnahme.plusTage 56).toTag).rechtzeitig erklaerung.toTag
    some (Wertung.und (austrittsrecht d) (Wertung.und (Wertung.und alter artOk) frist))

/-- Art der Karenz für § 15r Z 3 und 4. -/
inductive KarenzArt where
  /-- § 15 oder § 15a. -/
  | elternkarenz
  /-- § 15c. -/
  | adoption
  /-- § 15d (Verhinderung des anderen). -/
  | verhinderung
  /-- § 15q. -/
  | ersatz
  /-- § 15m: in Z 3 nicht genannt. -/
  | stattTeilzeit
  deriving DecidableEq, Repr

/-- § 15r Z 3 und 4: Ist die Erklärung bei Karenz von `beginn` bis `letzterTag` rechtzeitig? Spätestens drei Monate, bei einer
    Karenz von weniger als drei Monaten zwei Monate vor dem Ende (`Mutterschutz.vorEndeRechtzeitig`). Vor Beginn der Karenz
    offen; eine Karenz nach § 15m ist nicht genannt (offen). `none`: Ende vor Beginn.
    @key p15r/z3, p15r/z4, p15r/s1 -/
def austrittKarenz (d : Dienst) (art : KarenzArt) (beginn letzterTag erklaerung : Datum) : Option Wertung :=
  if Datum.lt letzterTag beginn then none
  else
    let kurz := Datum.lt letzterTag (Datum.vortag (Datum.plusMonate beginn 3))
    let rechtzeitig := Mutterschutz.vorEndeRechtzeitig (if kurz then 2 else 3) letzterTag erklaerung
    some (Wertung.und (austrittsrecht d)
      (if art = .stattTeilzeit then .offen
       else match rechtzeitig with
         | .nein => .nein
         | w => if Datum.lt erklaerung beginn then .offen else w))

/-- Karenz vom 1. 2. 2026 bis 31. 12. 2026: drei Monate davor ist der 30. 9. (Mittwoch) oder 1. 10.; bis 30. 9. ja, am
    1. 10. offen, ab 2. 10. nein. Karenz von zwei Monaten (1. 3. bis 30. 4.): zwei Monate vor dem Ende. Genau drei Monate
    sind nicht „weniger“. -/
theorem mschg_austritt_karenz :
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 30⟩ = some .ja ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 10, 1⟩ = some .offen ∧
    austrittKarenz .privat .adoption ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 10, 2⟩ = some .nein ∧
    austrittKarenz .privat .verhinderung ⟨2026, 3, 1⟩ ⟨2026, 4, 30⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    austrittKarenz .privat .ersatz ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ ⟨2026, 3, 2⟩ = some .nein ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩ ⟨2026, 3, 13⟩ = some .ja ∧
    austrittKarenz .privat .stattTeilzeit ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 1⟩ = some .offen ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 1, 15⟩ = some .offen ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 1, 31⟩ ⟨2026, 1, 1⟩ = none := by
  decide +kernel

/-- Geburt am 1. 3. 2026, Schutzfrist bis 26. 4. (Sonntag). Austritt am 26. 4. ja, am 27. 4. offen (Verschiebung), ab
    28. 4. nein; vor der Geburt oder ohne lebendes Kind nein. Adoption am 1. 3. 2026: bis 26. 4. und wegen des Sonntags
    bis 27. 4.; das Kind muss noch unter zwei sein. -/
theorem mschg_austritt_geburt_adoption :
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } true ⟨2026, 4, 26⟩ = .ja ∧
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } true ⟨2026, 4, 27⟩ = .offen ∧
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } true ⟨2026, 4, 28⟩ = .nein ∧
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } false ⟨2026, 3, 2⟩ = .nein ∧
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } true ⟨2026, 2, 28⟩ = .nein ∧
    austrittAdoption .zivilrecht .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩ .adoption = some .ja ∧
    austrittAdoption .zivilrecht .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 28⟩ .adoption = some .nein ∧
    austrittAdoption .zivilrecht .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .pflegeEntgeltlich = some .nein ∧
    austrittAdoption .zivilrecht .privat ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .pflegeUnentgeltlich = some .offen ∧
    austrittAdoption .zivilrecht .privat ⟨2024, 2, 28⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .adoption = some .nein ∧
    austrittAdoption .zivilrecht .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ .adoption = none := by
  decide +kernel

/-- Ränder bei der Änderung der Lage: 36 Monate und 21 Beschäftigte reichen, 35 Monate, ein Lehrverhältnis oder ein acht
    Jahre altes Kind nicht. -/
theorem mschg_lage_raender :
    lageAnspruch ⟨36, 21, 40, 40, 7, false, true, false⟩ false = .rechtsanspruch ∧
    lageAnspruch ⟨35, 21, 40, 40, 7, false, true, false⟩ false = .nurVereinbarung ∧
    lageAnspruch ⟨36, 21, 40, 40, 7, true, true, false⟩ false = .nurVereinbarung ∧
    lageAnspruch ⟨36, 21, 40, 40, 8, false, true, false⟩ false = .ausgeschlossen ∧
    lageAnspruch ⟨36, 20, 40, 40, 7, false, true, false⟩ true = .rechtsanspruch ∧
    lageAnspruch ⟨36, 20, 40, 40, 7, false, true, false⟩ false = .nurVereinbarung := by
  decide

/-- Ränder: Meldung am ersten möglichen Tag; letzter Tag ohne Verschiebung; Karfreitag 2026 (3. 4.) als letzter Tag;
    Erklärung am Tag der Geburt, der Aufnahme oder des Karenzbeginns; eintägige Karenz. -/
theorem mschg_ersatz_raender :
    meldungStattTeilzeit .keine .anspruch ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    meldungStattTeilzeit .keine .anspruch ⟨2026, 3, 2⟩ ⟨2026, 4, 6⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 7⟩ = some .ja ∧
    meldungStattTeilzeit .keine .anspruch ⟨2026, 3, 2⟩ ⟨2026, 4, 7⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 8⟩ = some .offen ∧
    meldungStattTeilzeit .zivilrecht .anspruch ⟨2026, 2, 27⟩ ⟨2026, 4, 7⟩ false ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 8⟩ = some .offen ∧
    meldungNachUrteil .keine .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 3⟩ = some .ja ∧
    meldungNachUrteil .keine .ja ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    meldungNachUrteil .zivilrecht .ja ⟨2026, 3, 27⟩ ⟨2026, 4, 7⟩ ⟨⟨2025, 3, 10⟩, none, false, false, false⟩ ⟨2026, 4, 8⟩ = some .offen ∧
    austrittSchutzfrist .keine .privat { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } true ⟨2026, 3, 1⟩ = .ja ∧
    austrittAdoption .keine .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ .adoption = some .ja ∧
    austrittAdoption .keine .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ .adoption = some .ja ∧
    austrittAdoption .keine .privat ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩ .adoption = some .nein ∧
    austrittAdoption .zivilrecht .privat ⟨2025, 1, 1⟩ ⟨2026, 2, 6⟩ ⟨2026, 4, 7⟩ .adoption = some .offen ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 2, 1⟩ = some .ja ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .nein := by
  decide +kernel

/-- **Satz (§ 23 Abs 15):** Beamtinnen haben das Austrittsrecht nicht, Vertragsbedienstete ab 2003 und Angestellte schon;
    bei älteren Verträgen und unbekanntem Dienstverhältnis ist es offen. -/
theorem mschg_austritt_oeffentlich :
    austrittsrecht .privat = .ja ∧ austrittsrecht .oeffentlichRechtlich = .nein ∧
    austrittsrecht (.vertragsbedienstet ⟨2002, 12, 31⟩) = .offen ∧ austrittsrecht (.vertragsbedienstet ⟨2003, 1, 1⟩) = .ja ∧
    austrittsrecht .unbekannt = .offen ∧
    austrittKarenz .oeffentlichRechtlich .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 30⟩ = some .nein ∧
    austrittKarenz (.vertragsbedienstet ⟨2000, 5, 1⟩) .elternkarenz ⟨2026, 2, 1⟩ ⟨2026, 12, 31⟩ ⟨2026, 9, 30⟩ = some .offen ∧
    austrittSchutzfrist .zivilrecht .oeffentlichRechtlich { voraussichtlich := ⟨2026, 3, 1⟩, tatsaechlich := ⟨2026, 3, 1⟩ } true ⟨2026, 3, 2⟩ = .nein ∧
    austrittAdoption .zivilrecht .oeffentlichRechtlich ⟨2025, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .adoption = some .nein := by
  decide +kernel

/-- **Satz:** Karfreitag 2026 (3. 4.) als Ende der Schutzfrist nach einer Geburt am 6. 2.: Eine Erklärung am 7. 4. ist offen.
    Bei den rückwärts gerechneten Fristen der Karenz spielt der Karfreitag keine Rolle: Bei einem Ende am 3. 7. ist der 3. 4.
    der frühere Stichtag, der 4. 4. liegt zwischen beiden. -/
theorem mschg_austritt_karfreitag :
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 2, 6⟩, tatsaechlich := ⟨2026, 2, 6⟩ } true ⟨2026, 4, 7⟩ = .offen ∧
    austrittSchutzfrist .zivilrecht .privat { voraussichtlich := ⟨2026, 2, 6⟩, tatsaechlich := ⟨2026, 2, 6⟩ } true ⟨2026, 4, 8⟩ = .nein ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 1, 1⟩ ⟨2026, 7, 3⟩ ⟨2026, 4, 3⟩ = some .ja ∧
    austrittKarenz .privat .elternkarenz ⟨2026, 1, 1⟩ ⟨2026, 7, 3⟩ ⟨2026, 4, 4⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.MSchG.KarenzErsatzAustritt15m
