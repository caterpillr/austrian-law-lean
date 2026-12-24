import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kündigungs- und Entlassungsschutz bei Karenz und Elternteilzeit (§§ 15, 15a, 15d, 15n MSchG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (MSchG, Gesetzesnummer 10008464) § 15
(`NOR40255811`), § 15a (`NOR40255812`), § 15d (`NOR40154093`), § 15n (`NOR40255819`) und § 40. Zum Vergleich frühere Fassungen:
§ 15 (`NOR40178136`, `NOR40111596`, `NOR40057690`), § 15n (`NOR40052565`, bis 31. Oktober 2023). Rest von Issue #983.

Zitate:
* **§ 15 Abs 4 MSchG:** „Wird Karenz nach Abs. 1 und 3 in Anspruch genommen, so erstreckt sich der Kündigungs- und
  Entlassungsschutz nach den §§ 10 und 12 bis zum Ablauf von vier Wochen nach Beendigung der Karenz. Hat der andere Elternteil
  keinen Anspruch auf Karenz und nimmt die Dienstnehmerin Karenz zu einem späteren Zeitpunkt in Anspruch, so beginnt der
  Kündigungs- und Entlassungsschutz mit der Bekanntgabe, frühestens jedoch vier Monate vor Antritt der Karenz.“
* **§ 15a Abs 4 und 5 MSchG:** „Der Kündigungs- und Entlassungsschutz gemäß den §§ 10 und 12 beginnt im Falle des Abs. 3 mit
  der Bekanntgabe, frühestens jedoch vier Monate vor Antritt des Karenzteiles.“ und „Der Kündigungs- und Entlassungsschutz gemäß
  den §§ 10 und 12 endet vier Wochen nach dem Ende ihres jeweiligen Karenzteiles.“
* **§ 15d Abs 5 MSchG:** „Besteht Kündigungs- und Entlassungsschutz gemäß den §§ 10 und 12 nicht bereits auf Grund anderer
  Bestimmungen dieses Bundesgesetzes, so beginnt der Kündigungs- und Entlassungsschutz bei Inanspruchnahme einer Karenz oder
  einer Teilzeitbeschäftigung wegen Verhinderung des anderen Elternteils, Adoptiv- oder Pflegeelternteils mit der Meldung und
  endet vier Wochen nach Beendigung der Karenz oder der Teilzeitbeschäftigung.“
* **§ 15n Abs 1 MSchG:** „Der Kündigungs- und Entlassungsschutz gemäß den §§ 10 und 12 beginnt grundsätzlich mit der
  Bekanntgabe, frühestens jedoch vier Monate vor dem beabsichtigten Antritt der Teilzeitbeschäftigung. Er dauert bis vier Wochen
  nach dem Ende der Teilzeitbeschäftigung, längstens jedoch bis vier Wochen nach dem Ablauf des vierten Lebensjahres des Kindes.
  Die Bestimmungen über den Kündigungs- und Entlassungsschutz gelten auch während eines Verfahrens nach den §§ 15k und 15l.“
* **§ 15n Abs 2 MSchG:** „Dauert die Teilzeitbeschäftigung länger als bis zum Ablauf des vierten Lebensjahres des Kindes oder
  beginnt sie nach dem Ablauf des vierten Lebensjahres des Kindes, kann eine Kündigung wegen einer beabsichtigten oder
  tatsächlich in Anspruch genommenen Teilzeitbeschäftigung bei Gericht angefochten werden.“ und „Die Dienstnehmerin muss die
  schriftliche Begründung bei sonstigem Ausschluss des Rechts auf Ausstellung binnen fünf Kalendertagen ab dem Zugang der
  Kündigung verlangen.“
* **§ 15n Abs 3 MSchG:** „Wird während der Teilzeitbeschäftigung ohne Zustimmung des Dienstgebers eine weitere Erwerbstätigkeit
  aufgenommen, kann der Dienstgeber binnen acht Wochen ab Kenntnis entgegen Abs. 1 und 2 eine Kündigung wegen dieser
  Erwerbstätigkeit aussprechen.“

## Geltungsbeginn

Jede Funktion bekommt das Datum, an dem die Übergangsbestimmungen hängen, und antwortet davor nicht (`none`). Ebenso
antwortet sie nicht bei unmöglicher Reihenfolge (Antritt, Verfahrensbeginn oder Kenntnis vor der Geburt, Zugang der Kündigung
vor der Bekanntgabe):

* § 40 Abs 16: §§ 15d Abs 5 und 15h bis 15r in der Fassung BGBl. I Nr. 64/2004 gelten für Geburten nach dem 30. Juni 2004. Die
  Funktionen zur Teilzeit und zu § 15d rechnen erst ab einer Geburt am 1. Juli 2004, die zur Karenz (§ 15 Abs 4, § 15a) ebenso
  (Vorsicht des Modells: frühere Fassungen sind nicht gelesen).
* § 40 Abs 25: § 15 Abs 3 und 4 in der Fassung BGBl. I Nr. 149/2015 (spätere Karenz, § 15 Abs 4 Satz 2) seit 1. Jänner 2016;
  maßgeblich ist im Modell der Tag der Bekanntgabe (Lesart).
* § 40 Abs 33: § 15n Abs 2 in der Fassung BGBl. I Nr. 115/2023 (Begründung auf Verlangen) für Teilzeit, deren Absicht ab dem
  1. November 2023 bekannt gegeben wird. Die Anfechtung nach Abs 2 Satz 1 stand schon in der Fassung davor (`NOR40052565`).

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (Justiz, Rechtssätze): Norm `MSchG §15n` (2 Treffer), `MSchG §15` und `MSchG §15a` (0),
`MSchG §10` (109, die ersten 100 nach „Karenz“ und „Teilzeit“ durchsucht), `VKG §8f` (1); Suchworte ‚Karenz Kündigungsschutz‘
(2), ‚Teilzeit Kündigungsschutz‘ (1), ‚Teilzeitbeschäftigung Entlassungsschutz‘ (2), ‚Karenz Entlassungsschutz‘ (0). In den
Entscheidungstexten: ‚15n UND MSchG UND Kündigungsschutz‘ (12, die Stellen zu § 15n gelesen).

* **OGH RS0124516** (`ECLI:AT:OGH0002:2009:RS0124516`, 8 ObA 2/09s, 23. 2. 2009): »Der gesetzliche Kündigungsschutz endet im Fall
  einer Karenz zum in § 15 Abs 4 MuttSchG genannten Zeitpunkt und gilt nicht während einer - wenn auch im Anschluss an die
  gesetzliche Karenz - vereinbarten Karenzierung außerhalb der gesetzlichen Karenz.«
* **OGH RS0130879** (`ECLI:AT:OGH0002:2016:RS0130879`, 8 ObA 1/16d, 26. 2. 2016): »Der Kündigungs‑ und Entlassungsschutz läuft
  vier Wochen (Nachfrist) nach dem Ende des Verfahrens ab.«
* **OGH RS0131787** (`ECLI:AT:OGH0002:2017:RS0131787`, 8 ObS 7/17p, 28. 9. 2017): »Tritt ein Kündigungs- und Entlassungsschutz
  nicht aufgrund anderer Bestimmungen ein, so läuft der Kündigungs- und Entlassunngsschutz vier Wochen nach dem Ende des
  Verfahrens ab.«
* **OGH 8 ObA 1/16d** (26. 2. 2016, `ECLI:AT:OGH0002:2018:E114060`, Volltext, zu § 8d und § 8f VKG, nach dem OGH im Wesentlichen
  ident mit § 15n MSchG): Zum Schutz bis vier Wochen nach dem Ende der Teilzeit: »Diese Regelung setzt somit unmissverständlich
  voraus, dass eine Teilzeitbeschäftigung besteht, also angetreten wurde.« Das Verfahren umfasst schon die innerbetrieblichen
  Verhandlungen; scheitern sie und wird nicht geklagt, endet der Schutz vier Wochen danach.
* **OGH 8 ObS 7/17p** (28. 9. 2017, `ECLI:AT:OGH0002:2019:E119778`, Volltext, zu § 15l und § 15n MSchG): ebenso; der Schutz
  während des Verfahrens ist »(unter Berücksichtigung des frühestmöglichen Beginns) für den gesamten Zeitraum ab Meldung der
  Teilzeitbeschäftigung gegeben«. Spricht der Arbeitgeber eine Kündigung aus, die vor dem gewünschten Antritt wirken soll, sind
  die Verhandlungen damit gescheitert.
* **OGH RS0123841** (zuletzt 9 ObA 158/16z): Ein mündliches Teilzeitbegehren kann trotz der Schriftform des § 15j zum
  Kündigungsschutz führen, wenn sich der Arbeitgeber darauf einlässt, es zur Vereinbarung kommt und am objektiven Erklärungswillen
  kein ernster Zweifel besteht. Das Modell prüft die
  Form nicht; „Bekanntgabe“ ist eine Eingabe.

## Lesarten

1. ‚Ablauf von vier Wochen nach Beendigung‘: Der letzte geschützte Tag ist der 28. Tag nach dem letzten Tag der Karenz oder
   Teilzeit (§ 902 Abs 2 ABGB). Der Zeitraum ist ein bloßer Zeitablauf und wird nicht auf einen Werktag verschoben. Die
   Gegenlesart (Verschiebung eines Endes an einem freien Tag, § 903 ABGB) folgt das Modell nicht, weil am Ende keine Handlung
   hängt.
2. „frühestens jedoch vier Monate vor Antritt“: derselbe Tag vier Monate davor zählt schon. Ist der Antritt ein Monatsletzter, ist bis
   zum Monatsletzten des Zielmonats offen (gleiche Tageszahl wie in § 902 Abs 2 ABGB gegen Zählung von Monatsende zu
   Monatsende).
3. „Ablauf des vierten Lebensjahres“: der Vortag des vierten Geburtstags oder der Geburtstag selbst; dazwischen offen.
4. Beginnt die Teilzeit erst nach dem Ablauf des vierten Lebensjahres, ist offen, ob Abs 1 vor dem Ende seiner Höchstdauer
   schon mit der Bekanntgabe schützt: Abs 1 schließt es nicht aus, Abs 2 regelt diesen Fall gesondert.
5. § 15n Abs 3 sagt ‚eine Kündigung … aussprechen‘: Das Modell verlangt den Zugang binnen der acht Wochen und verschiebt das
   Ende wie bei einer Erklärungsfrist.
6. Steht die Teilzeit fest (vereinbart, durch Urteil oder nach § 15k), ist sie aber noch nicht angetreten, schützt Abs 1 Satz 1 im
   Modell schon ab der Bekanntgabe, frühestens vier Monate vor dem beabsichtigten Antritt („beabsichtigten“ setzt keinen Antritt voraus). 8 ObA 1/16d verlangt
   den Antritt für den Schutz bis nach dem Ende der Teilzeit; dort war keine Einigung zustande gekommen. Kommt sie nie zustande, gilt nur die
   Nachfrist nach dem Verfahren (`nachVerfahrenSchutz`).

## Spannungen

### Scheitert die Teilzeit, endet der Schutz vier Wochen nach den Verhandlungen, nicht nach der gewünschten Teilzeit
**Art:** Einschränkung

**Wortlaut:** § 15n Abs 1 MSchG: „Er dauert bis vier Wochen nach dem Ende der Teilzeitbeschäftigung, längstens jedoch bis vier
Wochen nach dem Ablauf des vierten Lebensjahres des Kindes.“ (`NOR40255819`) Für das Verfahren selbst
sagt Satz 3 nur, dass der Schutz währenddessen gilt; ein Ende nach dem Scheitern nennt er nicht.

**Rechtsprechung:** OGH 8 ObA 1/16d, RS0130879: »Der Kündigungs‑ und Entlassungsschutz läuft vier Wochen (Nachfrist) nach dem
Ende des Verfahrens ab.« Ebenso RS0131787 (8 ObS 7/17p) zu § 15n MSchG.

**Modell:** folgt dem OGH: `teilzeitSchutz` antwortet nach dem Scheitern nicht, `nachVerfahrenSchutz` rechnet die Nachfrist.
`gescheitert_anders_als_fenster` zeigt den Unterschied an den Daten von 8 ObS 7/17p.

## Befunde

* **Teilzeit bis acht, Sonderschutz nur bis vier (`teilzeit_nach_viertem_jahr_kein_schutz`):** Vom 29. Tag nach dem vierten
  Geburtstag an geben Abs 1 Sätze 1 und 2 ohne laufendes Verfahren keinen Schutz, wie lange die Teilzeit auch dauert. Abs 2 gibt
  dann eine Anfechtung, die ein Motiv verlangt. Andere Schutzgründe bleiben unberührt.
* **Vereinbarte Karenz verlängert nicht (`karenzSchutz`, RS0124516).**
* **Kündigung wegen Zuverdiensts (`nebentaetigkeit_binnen_acht_wochen`):** Wer während der Teilzeit ohne Zustimmung eine weitere
  Erwerbstätigkeit aufnimmt, kann wegen dieser Tätigkeit binnen acht Wochen ab Kenntnis entgegen Abs 1 und 2 gekündigt werden.
  Im Übrigen bleibt der Schutz; die Entlassung nennt Abs 3 nicht.

## Nicht modelliert

* Der Schutz während Schwangerschaft und nach der Entbindung (§§ 10, 12; siehe `MSchG/Mutterschutz`, `MSchG/Entlassungsschutz`),
  die Folgen einer Kündigung oder Entlassung trotz Schutzes, das Verfahren nach § 105 ArbVG (§ 15n Abs 2 Satz 2) und die
  Ausstellung der Begründung durch den Dienstgeber (Abs 2 Satz 5; ihr Fehlen ist nach Satz 6 ohne Belang für die Wirksamkeit).
* § 15c Abs 4 (Adoption und Pflege: Mitteilung statt Bekanntgabe der Schwangerschaft), § 15e (geringfügige Beschäftigung),
  § 15q (spätere Geltendmachung), Anspruch, Dauer und Meldefristen der Karenz und Teilzeit selbst (§§ 15 bis 15m), die
  Karenz an Stelle der Teilzeit (§ 15m), die längere Karenz bei Adoption und Pflege (§ 15c Abs 2 Z 3, Abs 3), die
  Kündigungsschutzregeln des VKG (siehe `VKG/Karenz`) und der Länder, befristete Dienstverhältnisse (§ 10a), Teilzeit bei einem
  anderen Dienstgeber (OGH RS0111912, zum früheren § 15c).
* § 15b Abs 7: Die aufgeschobene Karenz hat eine eigene Anfechtung mit derselben Begründungsfrist von fünf Kalendertagen;
  `verlangenRechtzeitig` ist nur für die Teilzeit nach § 15n Abs 2 gemeint.
-/
-- Modultabelle: §§ 15 Abs 4, 15a Abs 4 und 5, 15d Abs 5, 15n MSchG, OGH RS0124516, RS0130879, RS0131787 | `teilzeit_nach_viertem_jahr_kein_schutz`, `gescheitert_anders_als_fenster`, `karenzSchutz_gdw`, `nebentaetigkeit_binnen_acht_wochen`

namespace AustrianLawLean.MSchG.KarenzSchutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- § 40 Abs 16: Geburten ab dem 1. Juli 2004. -/
def geburtAb : Datum := ⟨2004, 7, 1⟩

/-- Liegt die Geburt `geburt` und der Tag `tag` im modellierten Zeitraum? -/
def anwendbar (geburt tag : Datum) : Bool := Datum.le geburtAb geburt && Datum.le geburt tag

/-- „bis zum Ablauf von vier Wochen nach Beendigung“ (Lesart 1): Wird der Tag `tag` noch von der Nachfrist nach dem letzten
    Tag `letzter` erfasst? -/
def innerhalbNachfrist (letzter tag : Datum) : Bool := decide (tag.toTag ≤ letzter.toTag + 28)

/-- „mit der Bekanntgabe, frühestens jedoch vier Monate vor Antritt“ (§ 15 Abs 4 Satz 2, § 15a Abs 4, § 15n Abs 1; Lesart 2):
    Hat der Schutz am Tag `tag` begonnen? -/
def abBeginn (bekanntgabe antritt tag : Datum) : Wertung :=
  let z := monateZurueck antritt 4
  let spaet : Datum :=
    if antritt.tag = Datum.tageImMonat antritt.jahr antritt.monat then ⟨z.jahr, z.monat, Datum.tageImMonat z.jahr z.monat⟩
    else z
  if tag.toTag < bekanntgabe.toTag then .nein
  else if tag.toTag < z.toTag then .nein
  else if tag.toTag < spaet.toTag then .offen
  else .ja

/-- **Vor der Bekanntgabe kein Schutz aus diesen Sätzen**, gleich wie nahe der Antritt ist. -/
theorem vor_bekanntgabe_nein (b a t : Datum) (h : t.toTag < b.toTag) : abBeginn b a t = .nein := by
  unfold abBeginn
  simp [h]

example : abBeginn ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 31⟩ = .nein :=
  vor_bekanntgabe_nein _ _ _ (by decide)

/-- **Höchstens vier Monate voraus:** Vor dem Tag vier Monate vor dem Antritt gibt es keinen Schutz, wie früh auch gemeldet wird. -/
theorem frueher_als_vier_monate_nein (b a t : Datum) (h : t.toTag < (monateZurueck a 4).toTag) : abBeginn b a t = .nein := by
  unfold abBeginn
  simp [h]

example : abBeginn ⟨2027, 1, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 5, 14⟩ = .nein :=
  frueher_als_vier_monate_nein _ _ _ (by decide)

/-- Grenzfälle: Meldung am 1. 2., Antritt am 15. 9. 2027: ab dem 15. 5.; Meldung nach diesem Tag: ab der Meldung; Antritt an
    einem Monatsletzten (30. 9.): 30. 5. offen, 31. 5. sicher. -/
theorem abBeginn_grenzen :
    abBeginn ⟨2027, 2, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 5, 14⟩ = .nein ∧ abBeginn ⟨2027, 2, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 5, 15⟩ = .ja ∧
    abBeginn ⟨2027, 6, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 5, 31⟩ = .nein ∧ abBeginn ⟨2027, 6, 1⟩ ⟨2027, 9, 15⟩ ⟨2027, 6, 1⟩ = .ja ∧
    abBeginn ⟨2027, 2, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 5, 29⟩ = .nein ∧ abBeginn ⟨2027, 2, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 5, 30⟩ = .offen ∧
    abBeginn ⟨2027, 2, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 5, 31⟩ = .ja := by
  decide

/-! ## Karenz (§ 15 Abs 4, § 15a Abs 4 und 5) -/

/-- Wodurch die Dienstnehmerin abwesend ist. -/
inductive Karenzart where
  /-- Karenz nach § 15 Abs 1 und 3 oder ein Karenzteil nach § 15a. -/
  | gesetzlich
  /-- Vereinbarte Karenzierung außerhalb der gesetzlichen Karenz (RS0124516). -/
  | vereinbartAusserhalb
  deriving DecidableEq, Repr

/-- **§ 15 Abs 4 Satz 1, § 15a Abs 5:** Ist der Tag `tag` während oder nach der Karenz vom `antritt` bis zum letzten Tag
    `letzter` noch von der Erstreckung des Schutzes erfasst? Gemeint ist die Karenz nach § 15 Abs 1 und 3 oder ein Karenzteil
    nach § 15a. `none`: Geburt vor dem 1. Juli 2004, Tag vor dem Antritt (dazu sagt diese Funktion nichts), eine vereinbarte
    Karenzierung (RS0124516: sie erstreckt nichts), ein letzter Tag vor dem Antritt oder nach dem zweiten Geburtstag (so lange
    dauert die Karenz der leiblichen Mutter nicht, §§ 15 Abs 1, 1a, 3a, 15a Abs 1; aufgeschobene Karenz nach § 15b und die
    längere Karenz von Adoptiv- und Pflegemüttern nach § 15c Abs 2 Z 3 und Abs 3 sind nicht modelliert). -/
def karenzSchutz (geburt antritt letzter tag : Datum) (art : Karenzart) : Option Wertung :=
  if !anwendbar geburt tag || art == .vereinbartAusserhalb || Datum.lt antritt geburt || Datum.lt tag antritt
      || Datum.lt letzter antritt
      || Datum.lt (geburt.plusJahre 2) letzter then none
  else some (Wertung.ofBool (innerhalbNachfrist letzter tag))

/-- **Vier Wochen, auf den Tag genau**, für jede Geburt ab Juli 2004 und jede solche Karenz. -/
theorem karenzSchutz_gdw (g a l t : Datum) (hg : anwendbar g t = true) (ha : Datum.lt t a = false)
    (hag : Datum.lt a g = false) (hal : Datum.lt l a = false) (hl : Datum.lt (g.plusJahre 2) l = false) :
    karenzSchutz g a l t .gesetzlich = some .ja ↔ t.toTag ≤ l.toTag + 28 := by
  simp only [karenzSchutz, hg, ha, hag, hal, hl, innerhalbNachfrist]
  by_cases h : t.toTag ≤ l.toTag + 28 <;> simp [h, Wertung.ofBool]

example : karenzSchutz ⟨2025, 3, 1⟩ ⟨2025, 5, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ .gesetzlich = some .ja :=
  (karenzSchutz_gdw _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)).2 (by decide)

/-- **RS0124516: Die vereinbarte Karenzierung trägt kein Schutzende** (ausgewiesen, entfaltet die Definition). -/
theorem vereinbarte_karenz_kein_ende (g a l t : Datum) : karenzSchutz g a l t .vereinbartAusserhalb = none := by
  simp [karenzSchutz]

/-- Grenzfälle: letzter Karenztag 31. 3. 2027, der 28. April ist geschützt, der 29. nicht; Geburt am 30. 6. 2004 ohne
    Antwort; ein Tag vor dem Antritt und ein letzter Karenztag nach dem zweiten Geburtstag ohne Antwort. -/
theorem karenzSchutz_grenzen :
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 28⟩ .gesetzlich = some .ja ∧
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 29⟩ .gesetzlich = some .nein ∧
    karenzSchutz ⟨2004, 6, 30⟩ ⟨2004, 9, 1⟩ ⟨2006, 6, 1⟩ ⟨2006, 6, 2⟩ .gesetzlich = none ∧
    karenzSchutz ⟨2004, 7, 1⟩ ⟨2004, 9, 1⟩ ⟨2006, 6, 1⟩ ⟨2006, 6, 2⟩ .gesetzlich = some .ja ∧
    karenzSchutz ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ ⟨2027, 3, 31⟩ ⟨2025, 7, 31⟩ .gesetzlich = none ∧
    karenzSchutz ⟨2025, 3, 1⟩ ⟨2025, 5, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 3⟩ .gesetzlich = none := by
  decide

/-- **§ 15 Abs 4 Satz 2** (spätere Karenz) und **§ 15a Abs 4** (Karenzteil im Anschluss an den Vater): Hat der Schutz vor dem
    Antritt am Tag `tag` begonnen? `voraussetzung`: ob einer der beiden Fälle vorliegt (der andere Elternteil hat keinen Anspruch
    auf Karenz und die Karenz wird später genommen, oder der Karenzteil schließt nach § 15a Abs 3 an den des Vaters an). `nein`
    heißt ‚nicht aus diesen Sätzen‘. `none`: Geburt vor dem 1. Juli 2004, Tag vor der Geburt oder ab dem Antritt (dann
    `karenzSchutz`), Antritt vor der Geburt oder nach dem zweiten Geburtstag, Bekanntgabe vor dem 1. Jänner 2016. -/
def karenzVorAntritt (voraussetzung : Wertung) (geburt bekanntgabe antritt tag : Datum) : Option Wertung :=
  if !anwendbar geburt tag || Datum.lt bekanntgabe ⟨2016, 1, 1⟩ || Datum.lt antritt geburt
      || Datum.lt (geburt.plusJahre 2) antritt || Datum.le antritt tag then none
  else some (Wertung.und voraussetzung (abBeginn bekanntgabe antritt tag))

example :
    karenzVorAntritt .ja ⟨2025, 10, 10⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 5, 1⟩ = some .ja ∧
    karenzVorAntritt .ja ⟨2025, 10, 10⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 4, 30⟩ = some .nein ∧
    karenzVorAntritt .offen ⟨2025, 10, 10⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 5, 1⟩ = some .offen ∧
    karenzVorAntritt .ja ⟨2025, 10, 10⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = none ∧
    karenzVorAntritt .ja ⟨2025, 1, 10⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 1⟩ ⟨2027, 5, 1⟩ = none ∧
    karenzVorAntritt .ja ⟨2014, 1, 10⟩ ⟨2015, 12, 31⟩ ⟨2016, 1, 5⟩ ⟨2016, 1, 1⟩ = none := by
  decide

/-- **§ 15d Abs 5:** Karenz oder Teilzeit wegen Verhinderung des anderen Elternteils: Schutz aus diesem Absatz von der Meldung
    bis vier Wochen nach dem Ende. `nein` heißt nur ‚nicht aus § 15d Abs 5‘. `none`: Geburt vor dem 1. Juli 2004, Tag vor der
    Geburt, Meldung vor dem Jahr 2000, ein Ende vor der Meldung oder nach dem
    zweiten Geburtstag (Höchstdauer der Karenz, § 15d Abs 1 Satz 1; die Ausnahme in Satz 2 und eine längere Teilzeit sind nicht
    modelliert). -/
def verhinderungSchutz (geburt meldung letzter tag : Datum) : Option Wertung :=
  if !anwendbar geburt tag || meldung.jahr < 2000 || Datum.lt letzter meldung || Datum.lt (geburt.plusJahre 2) letzter then none
  else some (Wertung.ofBool (decide (meldung.toTag ≤ tag.toTag) && innerhalbNachfrist letzter tag))

example :
    verhinderungSchutz ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 2, 28⟩ = some .nein ∧
    verhinderungSchutz ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    verhinderungSchutz ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 28⟩ = some .ja ∧
    verhinderungSchutz ⟨2026, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 29⟩ = some .nein := by
  decide

/-! ## Teilzeit (§ 15n) -/

/-- Eine Teilzeitbeschäftigung: Geburt des Kindes, Bekanntgabe, (beabsichtigter) Antritt und letzter Tag. -/
structure Teilzeit where
  geburt : Datum
  bekanntgabe : Datum
  antritt : Datum
  letzter : Datum
  deriving DecidableEq, Repr

/-- Der vierte Geburtstag. -/
def Teilzeit.vierter (z : Teilzeit) : Datum := z.geburt.plusJahre 4

/-- **§ 15n Abs 1 Satz 2, Ende des Schutzes:** vier Wochen nach dem Ende der Teilzeit, längstens vier Wochen nach dem Ablauf
    des vierten Lebensjahres. `frueh` und `spaet` sind die beiden Lesarten 3 (Ablauf am Vortag des Geburtstags oder am
    Geburtstag), als Tageszahlen. -/
def Teilzeit.endeFrueh (z : Teilzeit) : Nat := min (z.letzter.toTag + 28) (z.vierter.toTag + 27)
def Teilzeit.endeSpaet (z : Teilzeit) : Nat := min (z.letzter.toTag + 28) (z.vierter.toTag + 28)

/-- **Die beiden Lesarten liegen höchstens einen Tag auseinander.** -/
theorem ende_abstand (z : Teilzeit) : z.endeFrueh ≤ z.endeSpaet ∧ z.endeSpaet ≤ z.endeFrueh + 1 := by
  unfold Teilzeit.endeFrueh Teilzeit.endeSpaet
  omega

/-- **§ 15n Abs 1 Sätze 1 und 2** ohne die Frage des Verfahrens (Lesarten 2 bis 4). -/
def Teilzeit.fensterSchutz (z : Teilzeit) (tag : Datum) : Wertung :=
  let dauer : Wertung :=
    if tag.toTag ≤ z.endeFrueh then .ja else if z.endeSpaet < tag.toTag then .nein else .offen
  let beginn := Wertung.und (abBeginn z.bekanntgabe z.antritt tag)
    (if Datum.le z.vierter z.antritt then .offen else .ja)
  Wertung.und beginn dauer

/-- Wie es am betrachteten Tag um die Teilzeit steht (OGH 8 ObA 1/16d, 8 ObS 7/17p). -/
inductive Stand where
  /-- Die Teilzeit steht fest: vereinbart, durch Urteil oder nach § 15k, angetreten oder noch nicht (Lesart 6). -/
  | steht
  /-- Ein Verfahren nach §§ 15k und 15l läuft; dazu gehören schon die innerbetrieblichen Verhandlungen. -/
  | verfahren
  /-- Das Verfahren ist zu Ende, ohne dass eine Teilzeit zustande kam. -/
  | gescheitert
  deriving DecidableEq, Repr

/-- **§ 15n Abs 1:** Schützt die Teilzeit am Tag `tag`? `stand`: wie es an diesem Tag um sie steht. Während eines
    Verfahrens (Abs 1 Satz 3) gilt derselbe früheste Beginn (8 ObS 7/17p); nach der Höchstdauer des Satzes 2 oder nach dem Ende
    der begehrten Teilzeit ist das Ergebnis dann offen. `none`: Geburt vor dem 1. Juli 2004, Tag vor der Geburt, Antritt vor der Geburt, Bekanntgabe vor dem
    Jahr 2000 oder ein letzter Tag vor dem Antritt, oder die Teilzeit ist gescheitert (dann `nachVerfahrenSchutz`). `nein`
    heißt ‚nicht aus § 15n Abs 1‘ (andere Schutzgründe bleiben unberührt). -/
def teilzeitSchutz (z : Teilzeit) (tag : Datum) (stand : Stand) : Option Wertung :=
  if !anwendbar z.geburt tag || z.bekanntgabe.jahr < 2000 || Datum.lt z.antritt z.geburt || Datum.lt z.letzter z.antritt then none
  else match stand with
    | .steht => some (z.fensterSchutz tag)
    | .verfahren =>
      some (Wertung.und (abBeginn z.bekanntgabe z.antritt tag) (if z.fensterSchutz tag = .ja then .ja else .offen))
    | .gescheitert => none

/-- **Nach der Höchstdauer gibt eine feststehende Teilzeit keinen Schutz aus Abs 1**, wie lange die Teilzeit auch dauert. -/
theorem teilzeit_nach_viertem_jahr_kein_schutz (z : Teilzeit) (t : Datum) (hg : anwendbar z.geburt t = true)
    (hb : ¬ z.bekanntgabe.jahr < 2000) (ha : Datum.lt z.antritt z.geburt = false)
    (hz : Datum.lt z.letzter z.antritt = false) (h : z.vierter.toTag + 28 < t.toTag) :
    teilzeitSchutz z t .steht = some .nein := by
  have h2 : z.endeSpaet < t.toTag := by unfold Teilzeit.endeSpaet; omega
  have h1 : ¬ t.toTag ≤ z.endeFrueh := by unfold Teilzeit.endeFrueh; omega
  unfold teilzeitSchutz Teilzeit.fensterSchutz
  simp only [hg, hb, ha, hz, h1, h2, decide_false]
  cases abBeginn z.bekanntgabe z.antritt t <;> cases Datum.le z.vierter z.antritt <;> rfl

/-- Teilzeit bis zum siebten Geburtstag eines am 15. 3. 2024 geborenen Kindes. -/
def beispielLang : Teilzeit := ⟨⟨2024, 3, 15⟩, ⟨2025, 1, 10⟩, ⟨2025, 9, 1⟩, ⟨2031, 3, 14⟩⟩

example : teilzeitSchutz beispielLang ⟨2029, 6, 1⟩ .steht = some .nein :=
  teilzeit_nach_viertem_jahr_kein_schutz _ _ (by decide) (by decide) (by decide) (by decide) (by decide)

/-- **Vor dem Schutzbeginn kein Schutz aus Abs 1, auch nicht während eines Verfahrens** (8 ObS 7/17p): früher als vier Monate
    vor dem Antritt. -/
theorem teilzeit_vor_vier_monaten_nein (z : Teilzeit) (t : Datum) (s : Stand) (hs : s ≠ .gescheitert) (hg : anwendbar z.geburt t = true)
    (hb : ¬ z.bekanntgabe.jahr < 2000) (ha : Datum.lt z.antritt z.geburt = false)
    (hz : Datum.lt z.letzter z.antritt = false) (h : t.toTag < (monateZurueck z.antritt 4).toTag) :
    teilzeitSchutz z t s = some .nein := by
  unfold teilzeitSchutz Teilzeit.fensterSchutz
  simp only [hg, hb, ha, hz, decide_false, frueher_als_vier_monate_nein z.bekanntgabe z.antritt t h]
  cases s with
  | gescheitert => exact absurd rfl hs
  | _ => cases Datum.le z.vierter z.antritt <;> rfl

example : teilzeitSchutz beispielLang ⟨2025, 4, 30⟩ .verfahren = some .nein :=
  teilzeit_vor_vier_monaten_nein _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

/-- Grenzfälle. Lange Teilzeit (vierter Geburtstag 15. 3. 2028): Beginn am 1. 5. 2025 (vier Monate vor dem 1. 9.); Ende
    11. 4. 2028 sicher, 12. 4. offen (Lesart 3), 13. 4. nicht. Kurze Teilzeit bis 31. 8. 2026: geschützt bis 28. 9. 2026. -/
theorem teilzeitSchutz_grenzen :
    teilzeitSchutz beispielLang ⟨2025, 4, 30⟩ .steht = some .nein ∧ teilzeitSchutz beispielLang ⟨2025, 5, 1⟩ .steht = some .ja ∧
    teilzeitSchutz beispielLang ⟨2028, 4, 11⟩ .steht = some .ja ∧ teilzeitSchutz beispielLang ⟨2028, 4, 12⟩ .steht = some .offen ∧
    teilzeitSchutz beispielLang ⟨2028, 4, 13⟩ .steht = some .nein ∧
    teilzeitSchutz { beispielLang with letzter := ⟨2026, 8, 31⟩ } ⟨2026, 9, 28⟩ .steht = some .ja ∧
    teilzeitSchutz { beispielLang with letzter := ⟨2026, 8, 31⟩ } ⟨2026, 9, 29⟩ .steht = some .nein ∧
    teilzeitSchutz { beispielLang with antritt := ⟨2028, 6, 1⟩, bekanntgabe := ⟨2028, 1, 10⟩ } ⟨2028, 2, 1⟩ .steht = some .offen ∧
    teilzeitSchutz beispielLang ⟨2025, 4, 30⟩ .verfahren = some .nein ∧
    teilzeitSchutz beispielLang ⟨2028, 4, 13⟩ .verfahren = some .offen ∧
    teilzeitSchutz beispielLang ⟨2025, 6, 1⟩ .gescheitert = none ∧ teilzeitSchutz beispielLang ⟨2025, 5, 1⟩ .verfahren = some .ja ∧
    teilzeitSchutz beispielLang ⟨2025, 1, 9⟩ .verfahren = some .nein ∧
    teilzeitSchutz { beispielLang with letzter := ⟨2025, 8, 31⟩ } ⟨2025, 6, 1⟩ .steht = none := by
  decide

/-- **§ 15n Abs 1 Satz 3 mit RS0130879 und RS0131787:** Endet das Verfahren über die begehrte Teilzeit `z` am Tag
    `verfahrensende`, ohne dass sie zustande kommt oder anderer Schutz eintritt, läuft der Schutz vier Wochen danach ab. Auch hier
    zählt der früheste Beginn (8 ObS 7/17p). Liegt ein solcher Tag nach der Höchstdauer des Satzes 2 (vierter Geburtstag und vier
    Wochen), ist das offen: Beide Entscheidungen betrafen jüngere Kinder; der Grenztag, an dem die Lesart 3 auseinandergeht, ist
    ebenfalls offen. Offen ist auch, ob ein Schutz, der beim Scheitern wegen der vier Monate noch nicht begonnen hatte, in der
    Nachfrist noch beginnen kann, und der Fall einer Teilzeit erst nach dem vierten Geburtstag (Lesart 4). Entschieden wurde zu § 15l MSchG und § 8d VKG; die Anwendung auf § 15k, den Abs 1 Satz 3 daneben nennt, ist eine
    Analogie. Wann Verhandlungen gescheitert sind, ist eine Eingabe. `nein` heißt nur ‚nicht aus dieser Nachfrist‘. `none`: Tag vor
    dem `verfahrensende` (siehe `teilzeitSchutz`), ein Ende vor der Bekanntgabe oder unmögliche Daten der Teilzeit. -/
def nachVerfahrenSchutz (z : Teilzeit) (verfahrensende tag : Datum) : Option Wertung :=
  if !anwendbar z.geburt tag || z.bekanntgabe.jahr < 2000 || Datum.lt z.antritt z.geburt || Datum.lt z.letzter z.antritt
      || Datum.lt verfahrensende z.bekanntgabe || Datum.lt tag verfahrensende then none
  else some (Wertung.und (abBeginn z.bekanntgabe z.antritt tag) (
    if !innerhalbNachfrist verfahrensende tag then .nein
    else if tag.toTag ≤ z.vierter.toTag + 27 && !Datum.le z.vierter z.antritt
        && abBeginn z.bekanntgabe z.antritt verfahrensende == .ja then .ja
    else .offen))

/-- Begehrte Teilzeit: Kind geboren am 1. 1. 2026, Meldung 1. 2. 2027, Antritt 1. 6. 2027 (frühester Schutz ab 1. 2.). -/
def beispielBegehrt : Teilzeit := ⟨⟨2026, 1, 1⟩, ⟨2027, 2, 1⟩, ⟨2027, 6, 1⟩, ⟨2029, 5, 31⟩⟩

/-- Grenzfälle der Nachfrist: Ende der Verhandlungen am 10. 5. 2027, geschützt bis 7. 6.; Antritt erst am 1. 12. 2027: am 10. 5.
    noch kein Schutz; Antritt am 20. 9. 2027: ab dem 20. 5. offen; Antritt nach dem vierten Geburtstag: offen; Ende am 10. 1. 2030 kurz nach dem vierten Geburtstag: 28. 1. sicher, ab 29. 1. offen. -/
theorem nachVerfahren_grenzen :
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 5, 10⟩ ⟨2027, 5, 9⟩ = none ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ = some .ja ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 5, 10⟩ ⟨2027, 6, 7⟩ = some .ja ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 5, 10⟩ ⟨2027, 6, 8⟩ = some .nein ∧
    nachVerfahrenSchutz { beispielBegehrt with antritt := ⟨2027, 12, 1⟩ } ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ = some .nein ∧
    nachVerfahrenSchutz { beispielBegehrt with antritt := ⟨2027, 9, 20⟩ } ⟨2027, 5, 10⟩ ⟨2027, 5, 19⟩ = some .nein ∧
    nachVerfahrenSchutz { beispielBegehrt with antritt := ⟨2027, 9, 20⟩ } ⟨2027, 5, 10⟩ ⟨2027, 5, 20⟩ = some .offen ∧
    nachVerfahrenSchutz ⟨⟨2024, 3, 15⟩, ⟨2028, 1, 10⟩, ⟨2028, 6, 1⟩, ⟨2029, 5, 31⟩⟩ ⟨2028, 2, 10⟩ ⟨2028, 3, 9⟩ = some .offen ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2030, 1, 10⟩ ⟨2030, 1, 28⟩ = some .ja ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2030, 1, 10⟩ ⟨2030, 1, 29⟩ = some .offen ∧
    nachVerfahrenSchutz beispielBegehrt ⟨2027, 1, 31⟩ ⟨2027, 6, 1⟩ = none := by
  decide

/-- Die Daten von OGH 8 ObS 7/17p: Kind geboren am 11. 12. 2012, Teilzeit am 20. 8. 2014 gemeldet, gewünscht vom 11. 12. 2014
    bis 10. 12. 2016. -/
def fall8ObS7_17p : Teilzeit := ⟨⟨2012, 12, 11⟩, ⟨2014, 8, 20⟩, ⟨2014, 12, 11⟩, ⟨2016, 12, 10⟩⟩

/-- **Nachgerechnet, OGH 8 ObS 7/17p:** Mit der Kündigung vom 11. 9. 2014 waren die Verhandlungen gescheitert, geklagt wurde nicht.
    Der Schutz endete am 9. 10. 2014. Das Fenster der Sätze 1 und 2, das eine zustande gekommene Teilzeit voraussetzt, gäbe am
    10. 10. noch Schutz. -/
theorem gescheitert_anders_als_fenster :
    nachVerfahrenSchutz fall8ObS7_17p ⟨2014, 9, 11⟩ ⟨2014, 10, 9⟩ = some .ja ∧
    nachVerfahrenSchutz fall8ObS7_17p ⟨2014, 9, 11⟩ ⟨2014, 10, 10⟩ = some .nein ∧
    fall8ObS7_17p.fensterSchutz ⟨2014, 10, 10⟩ = .ja := by
  decide

/-- **§ 15n Abs 2 Satz 1:** Ist eine Kündigung nach Abs 2 anfechtbar? `wegenTeilzeit`: ob sie wegen der beabsichtigten oder in
    Anspruch genommenen Teilzeit ausgesprochen wurde. `none`: Abs 2 erfasst den Fall nicht (die Teilzeit dauert nicht länger als
    bis zum Ablauf des vierten Lebensjahres), ein letzter Tag vor dem Antritt oder Geburt vor dem 1. Juli 2004. Ein letzter Tag am vierten Geburtstag selbst ist
    nach Lesart 3 offen. -/
def anfechtbarAbs2 (z : Teilzeit) (wegenTeilzeit : Wertung) : Option Wertung :=
  if Datum.lt z.geburt geburtAb || Datum.lt z.antritt z.geburt || Datum.lt z.letzter z.antritt then none
  else if z.vierter.toTag < z.letzter.toTag then some wegenTeilzeit
  else if z.letzter.toTag = z.vierter.toTag then some (Wertung.und .offen wegenTeilzeit)
  else none

example :
    anfechtbarAbs2 beispielLang .ja = some .ja ∧ anfechtbarAbs2 beispielLang .nein = some .nein ∧
    anfechtbarAbs2 beispielLang .offen = some .offen ∧
    anfechtbarAbs2 { beispielLang with letzter := ⟨2028, 3, 15⟩ } .ja = some .offen ∧
    anfechtbarAbs2 { beispielLang with letzter := ⟨2028, 3, 15⟩ } .nein = some .nein ∧
    anfechtbarAbs2 { beispielLang with letzter := ⟨2028, 3, 14⟩ } .ja = none := by
  decide

/-- **§ 15n Abs 2 Sätze 3 und 4:** Kommt das Verlangen nach der schriftlichen Begründung rechtzeitig und in der Form?
    `schriftlich`: ob schriftlich verlangt wird. Fünf Kalendertage ab Zugang der Kündigung; das Ende rückt wie bei einer
    Erklärungsfrist (`Fristfunktion.zivilrecht`: Art 5 EuFrÜb). `none`: die Teilzeit fällt nicht unter Abs 2
    (`anfechtbarAbs2`), sie wurde vor dem 1. November 2023 bekannt gegeben (§ 40 Abs 33), Zugang vor der Bekanntgabe oder
    Verlangen vor dem Zugang. -/
def verlangenRechtzeitig (z : Teilzeit) (schriftlich : Bool) (zugang verlangen : Datum) : Option Wertung :=
  if (anfechtbarAbs2 z .ja).isNone || Datum.lt z.bekanntgabe ⟨2023, 11, 1⟩ || Datum.lt zugang z.bekanntgabe
      || Datum.lt verlangen zugang then none
  else if !schriftlich then some .nein
  else some ((Fristfunktion.zivilrecht.ende (argKalender .offen) (zugang.toTag + 5)).rechtzeitig verlangen.toTag)

/-- Grenzfälle: Zugang am Dienstag, 1. 6. 2027: fünfter Tag ist der Sonntag, 6. 6., also bis Montag, 7. 6. Zugang am Montag,
    7. 6.: bis Samstag, 12. 6., verschoben auf Montag, 14. 6. Mündlich nicht; eine Teilzeit, die nur Abs 1 erfasst, hat keine
    Antwort. -/
theorem verlangen_grenzen :
    verlangenRechtzeitig beispielLang true ⟨2027, 6, 1⟩ ⟨2027, 6, 7⟩ = some .ja ∧
    verlangenRechtzeitig beispielLang true ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = some .nein ∧
    verlangenRechtzeitig beispielLang true ⟨2027, 6, 7⟩ ⟨2027, 6, 14⟩ = some .ja ∧
    verlangenRechtzeitig beispielLang true ⟨2027, 6, 7⟩ ⟨2027, 6, 15⟩ = some .nein ∧
    verlangenRechtzeitig beispielLang false ⟨2027, 6, 1⟩ ⟨2027, 6, 2⟩ = some .nein ∧
    verlangenRechtzeitig { beispielLang with bekanntgabe := ⟨2023, 10, 31⟩ } true ⟨2027, 6, 1⟩ ⟨2027, 6, 2⟩ = none ∧
    verlangenRechtzeitig { beispielLang with letzter := ⟨2026, 8, 31⟩ } true ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = none := by
  decide

/-- **§ 15n Abs 3:** Erlaubt Abs 3 eine Kündigung wegen der weiteren Erwerbstätigkeit, die der Dienstnehmerin am Tag `zugang`
    zugeht? `aufgenommenWaehrendTeilzeit` und `zustimmung`: ob die Tätigkeit während der Teilzeit ohne Zustimmung aufgenommen
    wurde. Acht Wochen ab Kenntnis, das Ende rückt wie bei einer Erklärungsfrist. `none`: Abs 3 greift nicht (keine solche
    Tätigkeit, Zustimmung, Zugang vor der Kenntnis) oder Geburt vor dem 1. Juli 2004. -/
def nebentaetigkeitKuendigung (geburt : Datum) (aufgenommenWaehrendTeilzeit zustimmung : Bool) (kenntnis zugang : Datum) :
    Option Wertung :=
  if Datum.lt geburt geburtAb || !aufgenommenWaehrendTeilzeit || zustimmung || Datum.lt kenntnis geburt
      || Datum.lt zugang kenntnis then none
  else some ((Fristfunktion.zivilrecht.ende (argKalender .offen) (kenntnis.toTag + 56)).rechtzeitig zugang.toTag)

/-- **Binnen acht Wochen:** bis zum 56. Tag ab Kenntnis erlaubt Abs 3 die Kündigung („entgegen Abs. 1 und 2“). -/
theorem nebentaetigkeit_binnen_acht_wochen (g k z : Datum) (hg : Datum.lt g geburtAb = false) (hkg : Datum.lt k g = false) (hk : Datum.lt z k = false)
    (h : z.toTag ≤ k.toTag + 56) : nebentaetigkeitKuendigung g true false k z = some .ja := by
  have hf : k.toTag + 56 ≤ (Fristfunktion.zivilrecht.ende (argKalender .offen) (k.toTag + 56)).frueh :=
    handlung_nie_frueher _ _ _
  unfold nebentaetigkeitKuendigung
  simp only [hg, hkg, hk, Bool.not_true, Bool.or_self, Bool.false_eq_true, ↓reduceIte, Option.some.injEq]
  revert hf
  cases Fristfunktion.zivilrecht.ende (argKalender .offen) (k.toTag + 56) with
  | am t => intro hf; simp [Ende.frueh] at hf; simp [Ende.rechtzeitig, Wertung.ofBool, show z.toTag ≤ t by omega]
  | offen f s => intro hf; simp [Ende.frueh] at hf; simp [Ende.rechtzeitig, show z.toTag ≤ f by omega]

example : nebentaetigkeitKuendigung ⟨2024, 3, 15⟩ true false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some .ja :=
  nebentaetigkeit_binnen_acht_wochen _ _ _ (by decide) (by decide) (by decide) (by decide)

/-- Grenzfälle: Kenntnis am 1. 3. 2027, der 56. Tag ist Montag, 26. 4.; mit Zustimmung oder ohne neue Tätigkeit greift Abs 3 nicht. -/
theorem nebentaetigkeit_grenzen :
    nebentaetigkeitKuendigung ⟨2024, 3, 15⟩ true false ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = some .ja ∧
    nebentaetigkeitKuendigung ⟨2024, 3, 15⟩ true false ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = some .nein ∧
    nebentaetigkeitKuendigung ⟨2024, 3, 15⟩ true true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none ∧
    nebentaetigkeitKuendigung ⟨2024, 3, 15⟩ false false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = none := by
  decide

end AustrianLawLean.MSchG.KarenzSchutz
