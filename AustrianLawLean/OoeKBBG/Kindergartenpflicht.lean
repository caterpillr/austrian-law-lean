import AustrianLawLean.SchPflG.Schulpflicht
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Allgemeine Kindergartenpflicht in Oberösterreich: Beginn, Ende, Abmeldung, Mindestanwesenheit (§§ 3a, 3b, 3c Oö. KBBG)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). Oö. Kinderbildungs- und
-betreuungsgesetz (Oö. KBBG, Gesetzesnummer 20000460): § 3a (`LOO40019756`, seit 15. März 2019), § 3b (`LOO40024235`, seit
1. September 2023), § 3c (`LOO40019758`, seit 15. März 2019). Eine spätere Fassung dieser Paragraphen ist im RIS nicht
kundgemacht.

Zitate:
* **§ 3a Abs 1:** „Abweichend vom § 3 Abs. 3 sind alle Kinder, die ihren Hauptwohnsitz in Oberösterreich haben und bis zum
  31. August des jeweiligen Jahres das 5. Lebensjahr vollendet haben, zum Besuch eines Kindergartens oder einer bewilligten
  Einrichtung gemäß § 23 verpflichtet (allgemeine Kindergartenpflicht). Die Kindergartenpflicht dauert bis zum 31. August nach
  Vollendung des sechsten Lebensjahres. Kinder, die die Schule vorzeitig besuchen, sind von der Kindergartenpflicht
  ausgenommen.“
* **§ 3a Abs 2:** „Die Kindergartenpflicht gilt während des gesamten Arbeitsjahres mit Ausnahme der gemäß Oö. Schulzeitgesetz
  1976 geregelten schulfreien Tage.“
* **§ 3a Abs 3 Satz 1 und 3:** „Die allgemeine Kindergartenpflicht ist an fünf Werktagen und im Ausmaß von 20 Stunden pro Woche
  grundsätzlich an Vormittagen zu erfüllen. […] Besucht das Kind einen Kindergarten oder eine bewilligte Einrichtung gemäß § 23
  in einer anderen Gemeinde als der Hauptwohnsitzgemeinde oder ist es dazu angemeldet, haben die Eltern die
  Hauptwohnsitzgemeinde darüber bis zum 31. März vor Beginn der Kindergartenpflicht in Kenntnis zu setzen.“
* **§ 3a Abs 4:** „Ein Unterschreiten der Mindestanwesenheit nach Abs. 3 ist nur bei gerechtfertigter Verhinderung des Kindes
  zulässig, insbesondere bei 1. Erkrankung des Kindes oder der Eltern, 2. außergewöhnlichen Ereignissen oder 3. urlaubsbedingter
  Abwesenheit von höchstens fünf Wochen, an denen Kindergartenpflicht nach Abs. 2 besteht.“
* **§ 3b Abs 1 Satz 1:** „Kindergartenpflichtige Kinder können vom Besuch eines Kindergartens oder einer bewilligten Einrichtung
  gemäß § 23 grundsätzlich bis 15. Juli des Kalenderjahres, in dem die Kindergartenpflicht eintritt bei der Bildungsdirektion
  abgemeldet werden, wenn 1. ihnen auf Grund einer schweren Beeinträchtigung, aus medizinischen Gründen oder auf Grund der
  Entfernung bzw. schwieriger Wegverhältnisse zwischen ihrem Wohnort und der nächstgelegenen Kinderbildungs- und
  -betreuungseinrichtung der Besuch einer Kinderbildungs- und -betreuungseinrichtung nicht zugemutet werden kann oder 2. durch
  die häusliche Erziehung oder durch die Betreuung bei Tagesmüttern bzw. Tagesvätern eine den geltenden aktuellen Standards
  entsprechende Erziehung und Betreuung sichergestellt ist und das Kind keiner Förderung in der Bildungssprache Deutsch
  bedarf.“
* **§ 3b Abs 2 Satz 1:** „Die Bildungsdirektion hat innerhalb eines Monats die Abmeldung zu untersagen, wenn die
  Voraussetzungen des Abs. 1 nicht vorliegen.“
* **§ 3c Abs 1 Satz 1:** „Die Hauptwohnsitzgemeinden haben der zuständigen Bezirksverwaltungsbehörde die Namen, Geburtsdaten und
  den jeweiligen Hauptwohnsitz jener Kinder, die trotz bestehender Kindergartenpflicht im laufenden Arbeitsjahr keine
  Kinderbildungs- und -betreuungseinrichtung besuchen, sowie die Namen und den jeweiligen Hauptwohnsitz ihrer Eltern bis zum
  15. Oktober eines jeden Jahres mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Beginn der Schulpflicht kommt aus
`SchPflG/Schulpflicht.lean` (§ 2 Abs 1 SchPflG), das Lebensjahr nach `Grundlagen/Lebensalter.lean`.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Kinderbildungs- und -betreuungsgesetz"` beim Landesverwaltungsgericht (Lvwg),
VwGH und VfGH, ferner `"OöKBBG §3a"` und `"OöKBBG §7"` beim Lvwg und `"OöKBBG"` beim VwGH. Treffer gibt es nur zwei
Rechtssätze des Landesverwaltungsgerichts Oberösterreich (LVwG-250145/2/Gf/RoK vom 27. Mai 2019, ECLI:AT:LVWGOB:2019:LVwG.250145.2.Gf.RoK,
zu §§ 15 und 28 Oö. KBBG; LVwG-250144/2/Gf/RoK vom 21. Mai 2019, ECLI:AT:LVWGOB:2019:LVwG.250144.2.Gf.RoK, zu §§ 12 und 28 sowie der
Elternbeitragsverordnung), beide zum Gastbeitrag und Elternbeitrag und nicht zu den hier modellierten Paragraphen; sie sind nicht
gelesen und stützen nichts in diesem Modul. Zu §§ 3a bis 3c keine Rechtsprechung gefunden; alles hier ist Wortlaut oder Lesart.

## Befunde

* **Genau ein Arbeitsjahr (`ooe_genau_ein_arbeitsjahr`):** Für jedes Geburtsdatum liegt zwischen dem ersten Arbeitsjahr der Pflicht
  und dem Jahr des Pflichtendes genau ein Jahr. **Unter der Lesart** unten (Annahme 2) ist das so für jeden Geburtstag, auch den
  1. September.
* **Nahtlos an die Schule (`pflicht_endet_mit_schulbeginn`):** Das Jahr des Endes der Kindergartenpflicht ist das Jahr, in dem
  nach `SchPflG.Schulpflicht.beginn` die Schulpflicht beginnt: Kindergartenpflicht und Schulpflicht überschneiden sich nicht
  (`kein_zugleich_pflichtig`), solange die Lesart gilt (ohne den Wunsch nach dem Mutter-Kind-Pass-Termin, § 2 Abs 2 SchPflG, und ohne vorzeitigen Schulbesuch). Mit der strengeren Lesart (der 31. August muss nach dem Tag der Vollendung
  liegen) hätte ein am 1. September geborenes Kind ein zweites Pflichtjahr, das mit dem Schulbeginn zusammenfiele (nur
  Wortlaut, keine Rechtsprechung dazu).
* **Fünf Wochen Urlaub (`urlaub_grenze`):** Die Grenze „höchstens fünf Wochen“ ist beidseitig belegt.
* **Abmeldung ist keine Selbstverständlichkeit (`abmeldung_ohne_grund_nein`, `abmeldung_offen_beispiel`):** Die Voraussetzungen des
  § 3b Abs 1 sind unbestimmte Rechtsbegriffe und stehen als `Wertung`; fehlt beides sicher, ist die Abmeldung „nein“, nie „offen“.

**Annahmen:** (1) Arbeitsjahr nach § 8 Abs 1 Oö. KBBG: 1. September bis 31. August; es wird mit dem Kalenderjahr bezeichnet,
in dem es beginnt. (2) „Bis zum 31. August … das 5. Lebensjahr vollendet“ gilt mit der Ablaufregel für „bis zum“-Stichtage
(`Datum.vollendetBisAblauf`, VwGH 95/08/0240, wie bei `NOeKGG.Pflichtjahr`): ein am 1. September geborenes Kind hat bis zum
31. August des Jahres seines fünften Geburtstags das fünfte Lebensjahr vollendet. „Bis zum 31. August nach Vollendung des
sechsten Lebensjahres“ wird als der erste 31. August gelesen, der nicht vor dem Tag liegt, an dessen Ablauf das sechste
Lebensjahr vollendet ist (**Lesart**, der Wortlaut sagt nichts zum Fall, dass die Vollendung auf den 31. August selbst fällt).
(3) Die Meldung nach § 3c an die Bezirksverwaltungsbehörde ist nur als Fristlage modelliert.

## Nicht modelliert

* Hauptwohnsitz in Oberösterreich ist ein Parameter (kein Melderecht).
* Der vorzeitige Schulbesuch (Abs 1 Satz 3) ist ein Parameter; die Bewilligung (§ 7 SchPflG) steht in `SchPflG/`.
* Die Einrichtung nach § 23 und die Wahl des Kindergartens in der Hauptwohnsitzgemeinde.
* Die Rechtsfolgen einer Verletzung (Strafen, § 39) und die Meldung nach § 3c Abs 2 durch die Rechtsträger.
* Dass die Abmeldung „grundsätzlich“ bis 15. Juli erfolgt: eine spätere Abmeldung ist im Gesetz nicht ausdrücklich ausgeschlossen
  („grundsätzlich“); das Modell trifft darüber keine Aussage, es meldet nur, ob die Frist eingehalten ist.
* Die Feststellung der Bildungsdirektion innerhalb eines Monats (§ 3b Abs 2) und die Verordnung zu den Standards (Abs 3).
* Wer eine gerechtfertigte Verhinderung im Sinn des Abs 4 bejaht (Erkrankung, außergewöhnliche Ereignisse): nur die
  urlaubsbedingte Abwesenheit von höchstens fünf Wochen ist als Zahl modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OoeKBBG.Kindergartenpflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3a Abs 1 Satz 1: Hat das Kind mit Ablauf des 31. August des Jahres `y` das 5. Lebensjahr vollendet? (Ablaufregel für
    „bis zum“-Stichtage, `Datum.vollendetBisAblauf`; Annahme 2.) -/
def fuenftesVollendet (geb : Datum) (y : Nat) : Bool :=
  Datum.vollendetBisAblauf geb ⟨y, 8, 31⟩ 5

/-- § 3a Abs 1 Satz 1: Das erste Arbeitsjahr (mit dem Jahr bezeichnet, in dem es am 1. September beginnt), in dem das Kind bis zum
    31. August das 5. Lebensjahr vollendet hat: Geburt bis einschließlich 1. September heißt Jahr des fünften Geburtstags, sonst
    das Folgejahr. -/
def ersterPflichtjahr (geb : Datum) : Nat :=
  if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1) then geb.jahr + 5 else geb.jahr + 6

/-- Hilfssatz: Das `n`-te Lebensjahr ist bis zum 31. August des Jahres `y` vollendet (Ablaufregel, `Datum.vollendetBisAblauf`) genau dann,
    wenn der `n`-te Geburtstag am oder vor dem 1. September `y` liegt: bei Geburt bis zum 1. September im Jahr `geb.jahr + n`, sonst
    ein Jahr später. -/
theorem vollendetBisAblauf_31_8 (geb : Datum) (y n : Nat) :
    Datum.vollendetBisAblauf geb ⟨y, 8, 31⟩ n = true ↔
      (if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1) then geb.jahr + n ≤ y else geb.jahr + n + 1 ≤ y) := by
  have hf : Datum.folgetag ⟨y, 8, 31⟩ = ⟨y, 9, 1⟩ := by simp [Datum.folgetag, Datum.tageImMonat]
  have h9 : Datum.tageImMonat (geb.jahr + n) 9 = 30 := by simp [Datum.tageImMonat]
  unfold Datum.vollendetBisAblauf Datum.le Datum.geburtstag
  rw [hf]
  by_cases hc : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1)
  · simp only [hc, ↓reduceIte, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  · simp only [hc, ↓reduceIte, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    by_cases h9' : geb.monat = 9
    · rw [h9', h9]; omega
    · omega

/-- Hilfssatz: Die Bedingung des Gesetzestextes (5. Lebensjahr bis zum 31. August des Jahres `y` vollendet) ist gleichwertig damit,
    dass `y` nicht vor dem ersten Pflichtjahr liegt. -/
theorem fuenftesVollendet_iff (geb : Datum) (y : Nat) (ht : 1 ≤ geb.tag) :
    fuenftesVollendet geb y = true ↔ ersterPflichtjahr geb ≤ y := by
  unfold fuenftesVollendet ersterPflichtjahr
  rw [vollendetBisAblauf_31_8]
  by_cases hc : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1)
  · have : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1) := by omega
    simp only [hc, this, ↓reduceIte]
  · have : ¬ (geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1)) := by omega
    simp only [hc, this, ↓reduceIte]

/-- § 3a Abs 1 Satz 2: Das Jahr, in dem die Kindergartenpflicht am 31. August endet (Lesart, Annahme 2): der erste
    31. August, bis zu dessen Ablauf das sechste Lebensjahr vollendet ist. -/
def pflichtEndeJahr (geb : Datum) : Nat :=
  if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1) then geb.jahr + 6 else geb.jahr + 7

/-- Hilfssatz: Das Ende nach der Lesart ist gleichwertig damit, dass das sechste Lebensjahr bis zum 31. August des Jahres `y`
    vollendet ist (`vollendetBisAblauf`). -/
theorem sechstesVollendet_iff (geb : Datum) (y : Nat) (ht : 1 ≤ geb.tag) :
    Datum.vollendetBisAblauf geb ⟨y, 8, 31⟩ 6 = true ↔ pflichtEndeJahr geb ≤ y := by
  unfold pflichtEndeJahr
  rw [vollendetBisAblauf_31_8]
  by_cases hc : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag = 1)
  · have : geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1) := by omega
    simp only [hc, this, ↓reduceIte]
  · have : ¬ (geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1)) := by omega
    simp only [hc, this, ↓reduceIte]

/-- Das Jahr, in dem die Schulpflicht beginnt (§ 2 Abs 1 SchPflG, aus `SchPflG.Schulpflicht`). -/
def schulbeginnJahr (geb : Datum) : Nat := (SchPflG.Schulpflicht.beginn geb).jahr

/-- Befund: Genau ein Arbeitsjahr zwischen erstem Pflichtjahr und Pflichtende (unter der Lesart von Annahme 2), für jedes
    Geburtsdatum. -/
theorem ooe_genau_ein_arbeitsjahr (geb : Datum) : pflichtEndeJahr geb = ersterPflichtjahr geb + 1 := by
  unfold pflichtEndeJahr ersterPflichtjahr
  split <;> omega

/-- Befund: Das Jahr des Pflichtendes ist das Jahr, in dem die Schulpflicht beginnt. -/
theorem pflicht_endet_mit_schulbeginn (geb : Datum) : pflichtEndeJahr geb = schulbeginnJahr geb := by
  unfold pflichtEndeJahr schulbeginnJahr SchPflG.Schulpflicht.beginn
  split <;> rfl

/-- Die Lage eines Kindes im Arbeitsjahr `y` nach § 3a Abs 1. -/
inductive Lage where
  /-- Kein Hauptwohnsitz in Oberösterreich: § 3a erfasst das Kind nicht (ein anderes Land kann eine eigene Pflicht haben). -/
  | keinHauptwohnsitzOoe
  /-- Das fünfte Lebensjahr ist bis zum 31. August des Jahres noch nicht vollendet. -/
  | nochNichtImPflichtalter
  /-- Die Pflicht ist beendet (Pflichtende am 31. August vor dem Arbeitsjahr). -/
  | pflichtBeendet
  /-- Abs 1 Satz 3: Das Kind besucht die Schule vorzeitig. -/
  | vorzeitigSchule
  /-- Das Kind ist kindergartenpflichtig. -/
  | pflichtig
  deriving DecidableEq, Repr

/-- Ein Kind mit den Tatsachen für § 3a Abs 1. -/
structure Kind where
  geb : Datum
  /-- Hauptwohnsitz in Oberösterreich. -/
  hauptwohnsitzOoe : Bool
  /-- Besucht die Schule vorzeitig (Abs 1 Satz 3). -/
  vorzeitigSchule : Bool
  deriving DecidableEq, Repr

/-- § 3a Abs 1: Die Lage des Kindes im Arbeitsjahr `y` (1. September `y` bis 31. August `y + 1`). Die Reihenfolge: Hauptwohnsitz,
    Alter, Ende, vorzeitiger Schulbesuch. -/
def lage (k : Kind) (y : Nat) : Lage :=
  if k.hauptwohnsitzOoe = false then .keinHauptwohnsitzOoe
  else if y < ersterPflichtjahr k.geb then .nochNichtImPflichtalter
  else if pflichtEndeJahr k.geb ≤ y then .pflichtBeendet
  else if k.vorzeitigSchule then .vorzeitigSchule
  else .pflichtig

/-- Befund: Kindergartenpflichtig im Arbeitsjahr `y` ist man genau im ersten Pflichtjahr (Lesart, Annahme 2), wenn Hauptwohnsitz und
    kein vorzeitiger Schulbesuch gegeben sind. -/
theorem pflichtig_gdw (k : Kind) (y : Nat) :
    lage k y = .pflichtig ↔
      k.hauptwohnsitzOoe = true ∧ k.vorzeitigSchule = false ∧ y = ersterPflichtjahr k.geb := by
  have h := ooe_genau_ein_arbeitsjahr k.geb
  unfold lage
  cases hw : k.hauptwohnsitzOoe <;> cases hv : k.vorzeitigSchule <;> simp <;>
    by_cases h1 : y < ersterPflichtjahr k.geb <;> by_cases h2 : pflichtEndeJahr k.geb ≤ y <;> simp [h1, h2] <;> omega

/-- Befund: Wer im Arbeitsjahr `y` kindergartenpflichtig ist, ist in diesem Jahr noch nicht schulpflichtig (nach
    `SchPflG.Schulpflicht.beginn`): Kindergartenpflicht und Schulpflicht überschneiden sich nicht. -/
theorem kein_zugleich_pflichtig (k : Kind) (y : Nat) (h : lage k y = .pflichtig) : y < schulbeginnJahr k.geb := by
  have h1 := (pflichtig_gdw k y).1 h
  have h2 := pflicht_endet_mit_schulbeginn k.geb
  have h3 := ooe_genau_ein_arbeitsjahr k.geb
  omega

/-- Beispiel: Ein Kind vom 15. März 2021 mit Hauptwohnsitz in Oberösterreich ist im Arbeitsjahr 2026 (ab 1. September 2026)
    pflichtig, 2025 noch nicht, 2027 nicht mehr. -/
example : lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2025 = .nochNichtImPflichtalter ∧
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2026 = .pflichtig ∧
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2027 = .pflichtBeendet := by decide

/-- Beispiel (Grenze beidseitig): Geboren am 1. September 2021 ist pflichtig im Arbeitsjahr 2026 (das 5. Lebensjahr ist mit Ablauf des
    31. August 2026 vollendet), geboren am 2. September 2021 erst 2027. -/
example : lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2026 = .pflichtig ∧
    lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2026 = .nochNichtImPflichtalter ∧
    lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2027 = .pflichtig := by decide

/-- Beispiel: Alle übrigen Ausgänge: ohne Hauptwohnsitz in Oberösterreich, bei vorzeitigem Schulbesuch. -/
example : lage ⟨⟨2021, 3, 15⟩, false, false⟩ 2026 = .keinHauptwohnsitzOoe ∧
    lage ⟨⟨2021, 3, 15⟩, true, true⟩ 2026 = .vorzeitigSchule := by decide

/-! ## Mindestanwesenheit und Urlaub (Abs 2 bis 4) -/

/-- § 3a Abs 4 Z 3: Urlaubsbedingte Abwesenheit von „höchstens fünf Wochen“, an denen Kindergartenpflicht besteht. -/
def urlaubZulaessig (wochen : Nat) : Bool := decide (wochen ≤ 5)

/-- § 3a Abs 4 Z 3 beidseitig: Fünf Wochen sind zulässig, sechs nicht. -/
theorem urlaub_grenze : urlaubZulaessig 5 = true ∧ urlaubZulaessig 6 = false := by decide

/-- § 3a Abs 3 Satz 1: Das Ausmaß der Mindestanwesenheit, 20 Stunden pro Woche. -/
def mindestStundenProWoche : Nat := 20

/-- § 3a Abs 3 Satz 1: Ist die Mindestanwesenheit in einer Woche erfüllt (an mindestens fünf Werktagen und mindestens 20 Stunden; mehr Werktage schaden nicht)? Die
    Verteilung auf Vormittage („grundsätzlich“) ist nicht modelliert. -/
def mindestanwesenheit (stunden : Nat) (werktage : Nat) : Bool :=
  decide (mindestStundenProWoche ≤ stunden) && decide (5 ≤ werktage)

/-- § 3a Abs 3 beidseitig: 20 Stunden an fünf Werktagen genügen, 19 Stunden nicht; vier Werktage genügen nicht, sechs schon. -/
theorem mindestanwesenheit_grenze :
    mindestanwesenheit 20 5 = true ∧ mindestanwesenheit 19 5 = false ∧ mindestanwesenheit 20 4 = false ∧
    mindestanwesenheit 20 6 = true := by decide

/-- § 3a Abs 3: Wer mehr als 20 Stunden besucht, bleibt über der Mindestanwesenheit; weniger Stunden nie darüber (Monotonie in den
    Stunden). -/
theorem mindestanwesenheit_monoton (s t : Nat) (w : Nat) (h : s ≤ t) :
    mindestanwesenheit s w = true → mindestanwesenheit t w = true := by
  unfold mindestanwesenheit mindestStundenProWoche
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-! ## Fristen (§ 3a Abs 3 Satz 3, § 3b Abs 1, § 3c Abs 1) -/

/-- § 3b Abs 1 Satz 1: Ist die Abmeldung am Tag `eingang` bis zum 15. Juli des Kalenderjahres eingegangen, in dem die
    Kindergartenpflicht eintritt (`jahr`)? Nur die Frist, „grundsätzlich“ (Dateikopf, „Nicht modelliert“). -/
def abmeldungFristgerecht (eingang : Datum) (jahr : Nat) : Bool := Datum.le eingang ⟨jahr, 7, 15⟩

/-- § 3b Abs 1 beidseitig: Am 15. Juli 2026 noch fristgerecht, am 16. Juli 2026 nicht. -/
theorem abmeldung_frist_grenze :
    abmeldungFristgerecht ⟨2026, 7, 15⟩ 2026 = true ∧ abmeldungFristgerecht ⟨2026, 7, 16⟩ 2026 = false := by decide

/-- § 3a Abs 3 Satz 3: Ist die Meldung an die Hauptwohnsitzgemeinde über den Kindergarten in einer anderen Gemeinde bis zum
    31. März vor Beginn der Kindergartenpflicht eingegangen? `jahr` ist das erste Pflichtjahr, die Frist der 31. März dieses
    Jahres. -/
def meldungAndereGemeindeRechtzeitig (eingang : Datum) (jahr : Nat) : Bool := Datum.le eingang ⟨jahr, 3, 31⟩

/-- Beidseitig: 31. März 2026 rechtzeitig, 1. April 2026 verspätet. -/
theorem meldung_gemeinde_grenze :
    meldungAndereGemeindeRechtzeitig ⟨2026, 3, 31⟩ 2026 = true ∧
    meldungAndereGemeindeRechtzeitig ⟨2026, 4, 1⟩ 2026 = false := by decide

/-- § 3c Abs 1 Satz 1: Die Frist der Hauptwohnsitzgemeinde für die Meldung an die Bezirksverwaltungsbehörde ist der 15. Oktober
    des Jahres. -/
def gemeindeMeldungRechtzeitig (eingang : Datum) (jahr : Nat) : Bool := Datum.le eingang ⟨jahr, 10, 15⟩

/-- Beidseitig: 15. Oktober rechtzeitig, 16. Oktober nicht. -/
theorem gemeindemeldung_grenze :
    gemeindeMeldungRechtzeitig ⟨2026, 10, 15⟩ 2026 = true ∧ gemeindeMeldungRechtzeitig ⟨2026, 10, 16⟩ 2026 = false := by decide

/-! ## Voraussetzungen der Abmeldung (§ 3b Abs 1 Z 1 und 2) -/

/-- Die Tatsachen und Wertungen für die Abmeldung nach § 3b Abs 1. Alles, was unbestimmt ist, ist eine `Wertung` mit
    Voreinstellung `offen`. -/
structure Abmeldung where
  /-- Z 1: Der Besuch ist wegen schwerer Beeinträchtigung, aus medizinischen Gründen oder wegen Entfernung bzw. schwieriger Wegverhältnisse
      „nicht zumutbar“ (Wertung). -/
  besuchUnzumutbar : Wertung := .offen
  /-- Z 2 erster Teil: Eine „den geltenden aktuellen Standards entsprechende Erziehung und Betreuung“ durch häusliche Erziehung oder
      Tagesmutter bzw. Tagesvater ist sichergestellt (Wertung). -/
  standardsSichergestellt : Wertung := .offen
  /-- Z 2 zweiter Teil: Das Kind bedarf einer Förderung in der Bildungssprache Deutsch (Wertung). -/
  deutschfoerderbedarf : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 3b Abs 1: Liegen die Voraussetzungen für die Abmeldung vor? Z 1 oder (Z 2: Standards sichergestellt und kein Förderbedarf in der
    Bildungssprache Deutsch). `ja`: sicher gegeben, `nein`: sicher nicht (die Bildungsdirektion hat die Abmeldung nach Abs 2 zu
    untersagen), `offen`: nicht entschieden. -/
def Abmeldung.voraussetzungen (a : Abmeldung) : Wertung :=
  Wertung.oder a.besuchUnzumutbar (Wertung.und a.standardsSichergestellt (Wertung.nicht a.deutschfoerderbedarf))

/-- Befund: Steht fest, dass Z 1 nicht vorliegt und dass entweder die Standards fehlen oder ein Förderbedarf besteht, ist die Antwort
    „nein“, nie „offen“ (Feststehendes schlägt Offenes, AGENTS.md 3.2). -/
theorem abmeldung_ohne_grund_nein (a : Abmeldung) (h1 : a.besuchUnzumutbar = .nein)
    (h2 : a.standardsSichergestellt = .nein ∨ a.deutschfoerderbedarf = .ja) :
    a.voraussetzungen = .nein := by
  unfold Abmeldung.voraussetzungen
  rcases h2 with h | h <;> simp [h1, h, Wertung.oder, Wertung.und, Wertung.nicht] <;> cases a.standardsSichergestellt <;> rfl

/-- Beispiel: Die Voraussetzungen sind offen, solange nichts entschieden ist (Voreinstellung); eine sichere Z 1 genügt für „ja“; ohne
    beide Gründe „nein“. -/
theorem abmeldung_offen_beispiel :
    ({} : Abmeldung).voraussetzungen = .offen ∧
    ({ besuchUnzumutbar := .ja } : Abmeldung).voraussetzungen = .ja ∧
    ({ besuchUnzumutbar := .nein, standardsSichergestellt := .ja, deutschfoerderbedarf := .ja } : Abmeldung).voraussetzungen
      = .nein ∧
    ({ besuchUnzumutbar := .nein, standardsSichergestellt := .ja, deutschfoerderbedarf := .nein } : Abmeldung).voraussetzungen
      = .ja := by decide

open WertungSchnittstelle in
/-- Die Voraussetzungen sind monoton in den drei Wertungen: Wird eine offene Wertung entschieden, ändert sich ein bereits
    bestimmtes Ergebnis nicht (`Wertung.Verfeinert`, `Grundlagen.WertungSchnittstelle`). -/
theorem voraussetzungen_monoton (a b : Abmeldung)
    (h1 : Wertung.Verfeinert a.besuchUnzumutbar b.besuchUnzumutbar)
    (h2 : Wertung.Verfeinert a.standardsSichergestellt b.standardsSichergestellt)
    (h3 : Wertung.Verfeinert a.deutschfoerderbedarf b.deutschfoerderbedarf) :
    Wertung.Verfeinert a.voraussetzungen b.voraussetzungen := by
  unfold Abmeldung.voraussetzungen
  exact Wertung.oder_mono h1 (Wertung.und_mono h2 (Wertung.nicht_mono h3))

end AustrianLawLean.OoeKBBG.Kindergartenpflicht
