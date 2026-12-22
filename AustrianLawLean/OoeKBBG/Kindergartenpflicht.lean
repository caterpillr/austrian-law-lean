import AustrianLawLean.SchPflG.Schulpflicht
import AustrianLawLean.NOeKGG.Anschluss
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende

/-!
# Allgemeine Kindergartenpflicht in Oberösterreich: Beginn, Ende, Abmeldung, Mindestanwesenheit (§§ 3a, 3b, 3c Oö. KBBG)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 13. Dezember 2026, am 22. Dezember 2026 erneut mit
der Gesamtfassung verglichen (CC BY 4.0). Oö. Kinderbildungs- und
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

**Ältere Fassung** (bis 14. März 2019, § 3a, `LOO40018166`): Pflichtig war, wer „vor dem 1. September des jeweiligen Jahres das 5.
Lebensjahr vollendet“ hatte und im Folgejahr schulpflichtig wurde. Diese Fassung ist nicht modelliert; für Arbeitsjahre vor 2019
antwortet `lage` mit `vorGeltendemRecht`.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Beginn der Schulpflicht kommt aus
`SchPflG/Schulpflicht.lean` (§ 2 Abs 1 SchPflG), das Lebensjahr nach `Grundlagen/Lebensalter.lean`.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "Kinderbildungs- und -betreuungsgesetz"` beim Landesverwaltungsgericht (Lvwg),
VwGH und VfGH, ferner `"OöKBBG §3a"` und `"OöKBBG §7"` beim Lvwg und `"OöKBBG"` beim VwGH. Treffer gibt es nur zwei
Rechtssätze des Landesverwaltungsgerichts Oberösterreich (LVwG-250145/2/Gf/RoK vom 27. Mai 2019, ECLI:AT:LVWGOB:2019:LVwG.250145.2.Gf.RoK,
zu §§ 15 und 28 Oö. KBBG; LVwG-250144/2/Gf/RoK vom 21. Mai 2019, ECLI:AT:LVWGOB:2019:LVwG.250144.2.Gf.RoK, zu §§ 12 und 28 sowie der
Elternbeitragsverordnung), beide zum Gastbeitrag und nicht zu den hier modellierten Paragraphen; die Rechtssätze wurden am 22. Dezember
2026 gelesen (die Volltexte nicht) und stützen nichts in diesem Modul. Zu §§ 3a bis 3c keine Rechtsprechung gefunden; alles hier ist Wortlaut oder Lesart.

## Befunde

* **Für den 1. September entscheidet das Gesetz den Beginn nicht (`beginn_lesarten_verschieden_gdw`, `lage`):** Ob ein am 1. September geborenes
  Kind „bis zum 31. August“ das 5. Lebensjahr vollendet hat, hängt an der Zählweise. Genau für diesen Geburtstag gehen die beiden
  Lesarten auseinander; das Modell antwortet dort `stichtagOffen`. Die neuere Rechtsprechung zum Alter (VwGH 95/08/0240, 1996, zu einem
  anderen Gesetz) spricht für die Ablaufregel, also für den früheren Beginn; sie nennt selbst VwGH 2601/1977 (1978, Rechtsverlust beim
  Familienbeihilfenanspruch) als abweichend.
* **Abweichung von anderen Modulen:** `Grundlagen/Lebensalter.lean`, `SchPflG/Schulpflicht.lean` und `NOeKGG/Anschluss.lean` (für den
  wortgleichen Art 5 Abs 1 der Vereinbarung nach Art. 15a B-VG, dort als Annahme) entscheiden den 1. September nach der Ablaufregel.
  Hier bleibt er offen, weil zu § 3a keine Entscheidung ergangen ist und die Rechtsprechung zum Alter nicht einheitlich ist. Auch der
  Schulbeginn (`schulbeginnJahr`) wird hier nach der Ablaufregel gerechnet; für die Gegenlesart ist er nicht nachgerechnet.
* **Keine Überschneidung bei sicherer Pflicht (`kein_zugleich_pflichtig`):** Wer nach beiden Lesarten kindergartenpflichtig ist, ist in diesem
  Jahr noch nicht schulpflichtig (ohne den Wunsch nach dem Mutter-Kind-Pass-Termin, § 2 Abs 2 SchPflG, und ohne vorzeitigen Schulbesuch).
* **Fünf Wochen Urlaub (`urlaub_grenze`):** Die Z 3 deckt höchstens fünf Wochen. Weil die Aufzählung „insbesondere“ gilt, folgt aus
  einer längeren Abwesenheit allein noch nicht, dass sie ungerechtfertigt ist.
* **Abmeldung (ausgewiesen: `abmeldung_ohne_grund_nein`, `abmeldung_offen_beispiel`):** Die Voraussetzungen des § 3b Abs 1 sind unbestimmte
  Rechtsbegriffe und stehen als `Wertung`; steht fest, dass keiner der Gründe vorliegt, ist die Antwort ‚nein‘.
* **Fristtage am Wochenende (`abmeldung_frist_grenze`):** Der 15. Juli 2028 ist ein Samstag. Ob die Frist auf Montag rückt, sagt das
  Gesetz nicht; das Modell antwortet für diesen Montag `offen`.

**Annahmen:** (1) Arbeitsjahr nach § 8 Abs 1 Oö. KBBG (`LOO40024240`: „Das Arbeitsjahr von Kinderbildungs- und -betreuungseinrichtungen beginnt
jeweils am 1. September und dauert bis zum 31. August des Folgejahres.“); es wird mit dem Kalenderjahr bezeichnet, in dem es beginnt.
(2) Vollendung des Lebensjahres: Die erste Lesart ist die Ablaufregel für ‚bis zum‘-Stichtage (`Datum.vollendetBisAblauf`,
VwGH 95/08/0240, `ECLI:AT:VWGH:1996:1995080240.X02`, dort zu einem anderen Gesetz, hier **Analogie**; ebenso `SchPflG/Schulpflicht.lean`);
die Gegenlesart zählt das Lebensjahr erst mit dem Geburtstag als vollendet. Dafür gibt es den Rechtssatz aus VwGH 2601/77
(`ECLI:AT:VWGH:1978:1977002601.X01`, 29. 9. 1978, zu § 5 FamLAG, Rechtsverlust; als Stammrechtssatz auch VwGH 84/03/0354,
`ECLI:AT:VWGH:1985:1984030354.X02`): »Ein Lebensjahr wird am Geburtstag vollendet, sodaß der an die Vollendung des Geburtsjahres
anknüpfende Rechtsverlust erst mit Ende dieses Tages (24 Uhr) eintritt«. VwGH 84/03/0354 selbst verlegt die Strafmündigkeit auf den Tag
nach dem 14. Geburtstag (`ECLI:AT:VWGH:1985:1984030354.X01`). Zu § 3a Oö. KBBG ist keine Entscheidung ergangen, deshalb bleibt der 1.
September offen. „Bis zum 31. August nach Vollendung des sechsten Lebensjahres“ wird in beiden als der erste 31. August am oder nach dem
Tag der jeweiligen Vollendung gelesen (**Lesart** für den Fall, dass die Vollendung auf den 31. August selbst fällt).
(3) Die Meldung nach § 3c an die Bezirksverwaltungsbehörde ist nur als Fristlage modelliert.

## Nicht modelliert

* Die Fassung vor dem 15. März 2019 (Arbeitsjahre vor 2019).
* Aufnahme, Bewilligung, Aufsicht und Finanzierung der Einrichtungen.
* Hauptwohnsitz in Oberösterreich ist ein Parameter (kein Melderecht).
* Die schulfreien Tage, an denen die Pflicht nicht gilt (§ 3a Abs 2), die rechtzeitige Anmeldung (Abs 3 Satz 2), die
  Verständigung der Kindergartenleitung (Abs 4 Satz 2) und die Änderungsmeldungen nach § 3c Abs 1 Satz 2.
* Der vorzeitige Schulbesuch (Abs 1 Satz 3) ist ein Parameter; die Bewilligung (§ 7 SchPflG) steht in `SchPflG/`.
* Die Einrichtung nach § 23 und die Wahl des Kindergartens in der Hauptwohnsitzgemeinde.
* Die Rechtsfolgen einer Verletzung (Strafen, § 39) und die Meldung nach § 3c Abs 2 durch die Rechtsträger.
* Dass die Abmeldung „grundsätzlich“ bis 15. Juli erfolgt: eine spätere Abmeldung ist im Gesetz nicht ausdrücklich ausgeschlossen;
  das Modell meldet nur, ob die Frist eingehalten ist.
* Die Untersagung durch die Bildungsdirektion innerhalb eines Monats und die Vorschreibung bei nachträglichem Wegfall (§ 3b Abs 2)
  und die Verordnung zu den Standards (Abs 3).
* Wer eine gerechtfertigte Verhinderung im Sinn des Abs 4 bejaht (Erkrankung, außergewöhnliche Ereignisse): nur die
  urlaubsbedingte Abwesenheit bis fünf Wochen ist als Zahl (in ganzen Wochen) modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3a, 3b, 3c Oö. KBBG | `beginn_lesarten_verschieden_gdw`, `kein_zugleich_pflichtig`, `kindergartenpflichtig_gdw`, `abmeldung_frist_grenze`

namespace AustrianLawLean.OoeKBBG.Kindergartenpflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3a Abs 1 Satz 1: Hat das Kind mit Ablauf des 31. August des Jahres `y` das 5. Lebensjahr vollendet? (Ablaufregel für
    ‚bis zum‘-Stichtage, `Datum.vollendetBisAblauf`; Annahme 2.) -/
def fuenftesVollendet (geb : Datum) (y : Nat) : Bool := NOeKGG.Anschluss.vereinbarungPflicht geb y

/-- § 3a Abs 1 Satz 1: Das erste Arbeitsjahr (mit dem Jahr bezeichnet, in dem es am 1. September beginnt), in dem das Kind bis zum
    31. August das 5. Lebensjahr vollendet hat: Geburt bis einschließlich 1. September heißt Jahr des fünften Geburtstags, sonst
    das Folgejahr. Dieselbe Rechnung wie für den wortgleichen Art 5 Abs 1 der Vereinbarung nach Art. 15a B-VG
    (`NOeKGG.Anschluss.vereinbarungErsterJahr`). -/
def ersterPflichtjahr (geb : Datum) : Nat := NOeKGG.Anschluss.vereinbarungErsterJahr geb

/-- Hilfssatz: Das `n`-te Lebensjahr ist bis zum 31. August des Jahres `y` vollendet (Ablaufregel, `Datum.vollendetBisAblauf`) genau dann,
    wenn der `n`-te Geburtstag am oder vor dem 1. September `y` liegt: bei Geburt bis zum 1. September im Jahr `geb.jahr + n`, sonst
    ein Jahr später. -/
theorem vollendetBisAblauf_31_8 (geb : Datum) (y n : Nat) :
    Datum.vollendetBisAblauf geb ⟨y, 8, 31⟩ n = true ↔
      (if geb.monat ≤ 8 ∨ (geb.monat = 9 ∧ geb.tag ≤ 1) then geb.jahr + n ≤ y else geb.jahr + n + 1 ≤ y) := by
  have h9 : Datum.tageImMonat (geb.jahr + n) 9 = 30 := by simp [Datum.tageImMonat]
  rw [Datum.bis_31_august]
  unfold Datum.vollendetAmAnfang Datum.le Datum.geburtstag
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
  unfold fuenftesVollendet NOeKGG.Anschluss.vereinbarungPflicht ersterPflichtjahr NOeKGG.Anschluss.vereinbarungErsterJahr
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

/-- Ausgewiesen (entfaltet die beiden Definitionen): Unter der Ablaufregel liegt ein Arbeitsjahr zwischen erstem Pflichtjahr und
    Pflichtende, für jedes Geburtsdatum. -/
theorem ooe_genau_ein_arbeitsjahr (geb : Datum) : pflichtEndeJahr geb = ersterPflichtjahr geb + 1 := by
  unfold pflichtEndeJahr ersterPflichtjahr NOeKGG.Anschluss.vereinbarungErsterJahr
  split <;> omega

/-- Ausgewiesen (Vergleich zweier Fallunterscheidungen): Das Jahr des Pflichtendes unter der Ablaufregel ist das Jahr, in dem die
    Schulpflicht nach `SchPflG.Schulpflicht.beginn` beginnt. -/
theorem pflicht_endet_mit_schulbeginn (geb : Datum) : pflichtEndeJahr geb = schulbeginnJahr geb := by
  unfold pflichtEndeJahr schulbeginnJahr SchPflG.Schulpflicht.beginn
  split <;> rfl

/-- Gegenlesart zum ersten Pflichtjahr: Das Lebensjahr ist erst mit dem Geburtstag vollendet, so dass ein am 1. September geborenes
    Kind „bis zum 31. August“ das 5. Lebensjahr noch nicht vollendet hat. -/
def ersterPflichtjahrGeburtstag (geb : Datum) : Nat :=
  if geb.monat ≤ 8 then geb.jahr + 5 else geb.jahr + 6

/-- Gegenlesart zum Pflichtende (ebenso): ein Jahr nach `ersterPflichtjahrGeburtstag` endet die Pflicht mit dessen 31. August. -/
def pflichtEndeJahrGeburtstag (geb : Datum) : Nat := ersterPflichtjahrGeburtstag geb + 1

/-- Die beiden Lesarten des Beginns gehen genau bei einer Geburt am 1. September auseinander. -/
theorem beginn_lesarten_verschieden_gdw (geb : Datum) :
    ersterPflichtjahr geb ≠ ersterPflichtjahrGeburtstag geb ↔ geb.monat = 9 ∧ geb.tag = 1 := by
  unfold ersterPflichtjahr NOeKGG.Anschluss.vereinbarungErsterJahr ersterPflichtjahrGeburtstag
  split <;> split <;> omega

/-- Beispiel: Für die am 1. September 2021 geborene Person beginnt die Pflicht nach der Ablaufregel 2026, nach der Gegenlesart 2027. -/
example : ersterPflichtjahr ⟨2021, 9, 1⟩ = 2026 ∧ ersterPflichtjahrGeburtstag ⟨2021, 9, 1⟩ = 2027 := by decide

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
  /-- Am 1. September geboren: Die beiden Lesarten zur Vollendung des Lebensjahres geben in diesem Arbeitsjahr Verschiedenes; das Gesetz
      entscheidet es nicht. -/
  | stichtagOffen
  /-- Arbeitsjahr vor 2019: Damals galt ein anderer § 3a, der nicht modelliert ist. -/
  | vorGeltendemRecht
  deriving DecidableEq, Repr

/-- Ein Kind mit den Tatsachen für § 3a Abs 1. -/
structure Kind where
  geb : Datum
  /-- Hauptwohnsitz in Oberösterreich. -/
  hauptwohnsitzOoe : Bool
  /-- Besucht die Schule vorzeitig (Abs 1 Satz 3). -/
  vorzeitigSchule : Bool
  deriving DecidableEq, Repr

/-- § 3a Abs 1 unter einer Lesart, gegeben durch erstes Pflichtjahr und Jahr des Pflichtendes. Die Reihenfolge: Hauptwohnsitz, Alter,
    Ende, vorzeitiger Schulbesuch. -/
def lageNach (k : Kind) (erstes ende y : Nat) : Lage :=
  if k.hauptwohnsitzOoe = false then .keinHauptwohnsitzOoe
  else if y < erstes then .nochNichtImPflichtalter
  else if ende ≤ y then .pflichtBeendet
  else if k.vorzeitigSchule then .vorzeitigSchule
  else .pflichtig

/-- § 3a Abs 1: Die Lage des Kindes im Arbeitsjahr `y` (1. September `y` bis 31. August `y + 1`): das Ergebnis beider Lesarten zur
    Vollendung des Lebensjahres (Annahme 2), wo sie übereinstimmen, sonst `stichtagOffen`. Arbeitsjahre vor 2019 (§ 3a in der älteren
    Fassung) sind `vorGeltendemRecht`. -/
def lage (k : Kind) (y : Nat) : Lage :=
  if y < 2019 then .vorGeltendemRecht else
  let ablauf := lageNach k (ersterPflichtjahr k.geb) (pflichtEndeJahr k.geb) y
  if ablauf = lageNach k (ersterPflichtjahrGeburtstag k.geb) (pflichtEndeJahrGeburtstag k.geb) y then ablauf else .stichtagOffen

/-- § 3a Abs 1: Ist das Kind im Arbeitsjahr `y` kindergartenpflichtig? Die Antwortsicht zu `lage`: ‚ja‘ bzw. ‚nein‘, wenn beide Lesarten
    zur Vollendung des Lebensjahres darin übereinstimmen (auch wenn sie verschiedene Gründe nennen), sonst ‚offen‘. Vor 2019 (ältere
    Fassung, nicht modelliert) ebenso ‚offen‘. -/
def pflichtigW (k : Kind) (y : Nat) : Wertung :=
  if y < 2019 then .offen else
  match decide (lageNach k (ersterPflichtjahr k.geb) (pflichtEndeJahr k.geb) y = .pflichtig),
        decide (lageNach k (ersterPflichtjahrGeburtstag k.geb) (pflichtEndeJahrGeburtstag k.geb) y = .pflichtig) with
  | true, true => .ja
  | false, false => .nein
  | _, _ => .offen

/-- Beispiel: Die am 1. September 2021 geborene Person mit vorzeitigem Schulbesuch ist in keiner Lesart pflichtig, auch wenn `lage` den Grund
    offen lässt; ohne vorzeitigen Schulbesuch ist die Antwort offen. -/
example : lage ⟨⟨2021, 9, 1⟩, true, true⟩ 2026 = .stichtagOffen ∧ pflichtigW ⟨⟨2021, 9, 1⟩, true, true⟩ 2026 = .nein ∧
    pflichtigW ⟨⟨2021, 9, 1⟩, true, true⟩ 2027 = .nein ∧ pflichtigW ⟨⟨2021, 9, 1⟩, true, false⟩ 2026 = .offen ∧
    pflichtigW ⟨⟨2021, 3, 15⟩, true, false⟩ 2026 = .ja := by decide

/-- Ab dem Arbeitsjahr 2019: Wer nicht am 1. September geboren ist, für den geben beide Lesarten dasselbe: die Lage ist die der Ablaufregel. -/
theorem lage_eindeutig (k : Kind) (y : Nat) (h19 : 2019 ≤ y) (h : ¬(k.geb.monat = 9 ∧ k.geb.tag = 1)) :
    lage k y = lageNach k (ersterPflichtjahr k.geb) (pflichtEndeJahr k.geb) y := by
  have h1 : ersterPflichtjahrGeburtstag k.geb = ersterPflichtjahr k.geb :=
    (Decidable.of_not_not (mt (beginn_lesarten_verschieden_gdw k.geb).1 h)).symm
  have h2 : pflichtEndeJahrGeburtstag k.geb = pflichtEndeJahr k.geb := by
    rw [pflichtEndeJahrGeburtstag, h1, ooe_genau_ein_arbeitsjahr]
  simp only [lage, Nat.not_lt.mpr h19, h1, h2, ↓reduceIte]

/-- Befund: Kindergartenpflichtig (nach beiden Lesarten) ist man im Arbeitsjahr `y` genau dann, wenn `y` nicht vor 2019 liegt,
    Hauptwohnsitz und kein vorzeitiger Schulbesuch gegeben sind, `y` das erste Pflichtjahr ist und das Kind nicht am 1. September
    geboren ist. -/
theorem kindergartenpflichtig_gdw (k : Kind) (y : Nat) :
    lage k y = .pflichtig ↔
      2019 ≤ y ∧ k.hauptwohnsitzOoe = true ∧ k.vorzeitigSchule = false ∧ y = ersterPflichtjahr k.geb ∧
        ¬(k.geb.monat = 9 ∧ k.geb.tag = 1) := by
  have h := ooe_genau_ein_arbeitsjahr k.geb
  by_cases h19 : y < 2019
  · have hv : lage k y = .vorGeltendemRecht := by simp [lage, h19]
    rw [hv]
    exact ⟨fun hc => (by cases hc), fun hc => (by omega)⟩
  have h19' : 2019 ≤ y := by omega
  simp only [h19', true_and]
  by_cases h9 : k.geb.monat = 9 ∧ k.geb.tag = 1
  · have e1 : ersterPflichtjahr k.geb = k.geb.jahr + 5 := by
      unfold ersterPflichtjahr NOeKGG.Anschluss.vereinbarungErsterJahr; simp [h9.1, h9.2]
    have e2 : ersterPflichtjahrGeburtstag k.geb = k.geb.jahr + 6 := by
      unfold ersterPflichtjahrGeburtstag; simp [h9.1]
    simp only [h9, and_self, not_true_eq_false, and_false, iff_false]
    unfold lage lageNach pflichtEndeJahrGeburtstag
    rw [ite_eq_right h19, h, e1, e2]
    cases k.hauptwohnsitzOoe <;> cases k.vorzeitigSchule <;> simp <;>
      by_cases a : y < k.geb.jahr + 5 <;> by_cases b : k.geb.jahr + 5 + 1 ≤ y <;>
      by_cases c : y < k.geb.jahr + 6 <;> by_cases d : k.geb.jahr + 6 + 1 ≤ y <;> simp [a, b, c, d] <;> omega
  · rw [lage_eindeutig k y h19' h9]
    simp only [h9, not_false_eq_true, and_true]
    unfold lageNach
    cases k.hauptwohnsitzOoe <;> cases k.vorzeitigSchule <;> simp <;>
      by_cases h1 : y < ersterPflichtjahr k.geb <;> by_cases h2 : pflichtEndeJahr k.geb ≤ y <;> simp [h1, h2] <;> omega

/-- Befund: Wer im Arbeitsjahr `y` kindergartenpflichtig ist, ist in diesem Jahr noch nicht schulpflichtig (nach
    `SchPflG.Schulpflicht.beginn`). -/
theorem kein_zugleich_pflichtig (k : Kind) (y : Nat) (h : lage k y = .pflichtig) : y < schulbeginnJahr k.geb := by
  have h1 := (kindergartenpflichtig_gdw k y).1 h
  have h2 := pflicht_endet_mit_schulbeginn k.geb
  have h3 := ooe_genau_ein_arbeitsjahr k.geb
  omega

/-- Beispiel: Ein Kind vom 15. März 2021 mit Hauptwohnsitz in Oberösterreich ist im Arbeitsjahr 2026 (ab 1. September 2026)
    pflichtig, 2025 noch nicht, 2027 nicht mehr. -/
example : lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2025 = .nochNichtImPflichtalter ∧
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2026 = .pflichtig ∧
    lage ⟨⟨2021, 3, 15⟩, true, false⟩ 2027 = .pflichtBeendet := by decide

/-- Beispiel (Grenze beidseitig): Geboren am 31. August 2021 ist pflichtig im Arbeitsjahr 2026, geboren am 2. September 2021 erst 2027;
    geboren am 1. September 2021 ist in beiden Jahren offen und erst 2028 sicher nicht mehr pflichtig. -/
example : lage ⟨⟨2021, 8, 31⟩, true, false⟩ 2026 = .pflichtig ∧
    lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2026 = .nochNichtImPflichtalter ∧
    lage ⟨⟨2021, 9, 2⟩, true, false⟩ 2027 = .pflichtig ∧
    lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2025 = .nochNichtImPflichtalter ∧
    lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2026 = .stichtagOffen ∧
    lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2027 = .stichtagOffen ∧
    lage ⟨⟨2021, 9, 1⟩, true, false⟩ 2028 = .pflichtBeendet := by decide

/-- Beispiel (Grenze der Fassung): Das Arbeitsjahr 2018 liegt vor dem geltenden § 3a, 2019 nicht; `pflichtigW` bleibt davor offen. -/
example : lage ⟨⟨2013, 3, 15⟩, true, false⟩ 2018 = .vorGeltendemRecht ∧ lage ⟨⟨2014, 3, 15⟩, true, false⟩ 2019 = .pflichtig ∧
    pflichtigW ⟨⟨2013, 3, 15⟩, true, false⟩ 2018 = .offen ∧ pflichtigW ⟨⟨2014, 3, 15⟩, true, false⟩ 2019 = .ja := by decide

/-- Beispiel: Die übrigen Ausgänge: ohne Hauptwohnsitz in Oberösterreich, bei vorzeitigem Schulbesuch. -/
example : lage ⟨⟨2021, 3, 15⟩, false, false⟩ 2026 = .keinHauptwohnsitzOoe ∧
    lage ⟨⟨2021, 3, 15⟩, true, true⟩ 2026 = .vorzeitigSchule := by decide

/-- Beispiel: `kein_zugleich_pflichtig` an einem Kind vom 15. März 2021. -/
example : 2026 < schulbeginnJahr ⟨2021, 3, 15⟩ := kein_zugleich_pflichtig ⟨⟨2021, 3, 15⟩, true, false⟩ 2026 (by decide)

/-! ## Mindestanwesenheit und Urlaub (Abs 2 bis 4) -/

/-- § 3a Abs 4 Z 3: Ist eine urlaubsbedingte Abwesenheit von `wochen` Wochen (an denen Kindergartenpflicht besteht) von der Z 3 gedeckt
    („höchstens fünf Wochen“)? `false` heißt nur: nicht nach Z 3. Die Aufzählung des Abs 4 gilt „insbesondere“; ob eine längere
    Abwesenheit sonst gerechtfertigt ist, entscheidet diese Funktion nicht. -/
def urlaubNachZ3Gedeckt (wochen : Nat) : Bool := decide (wochen ≤ 5)

/-- § 3a Abs 4 Z 3 beidseitig: Fünf Wochen sind gedeckt, sechs nicht. -/
theorem urlaub_grenze : urlaubNachZ3Gedeckt 5 = true ∧ urlaubNachZ3Gedeckt 6 = false := by decide

/-- § 3a Abs 3 Satz 1: Das Ausmaß der Mindestanwesenheit, 20 Stunden pro Woche. -/
def mindestStundenProWoche : Nat := 20

/-- § 3a Abs 3 Satz 1: Ist die Mindestanwesenheit in einer Woche erfüllt (an mindestens fünf Werktagen und mindestens 20 Stunden; mehr Werktage schaden nicht)? Die
    Verteilung auf Vormittage („grundsätzlich“) ist nicht modelliert; gemeint ist eine Woche ohne schulfreie Tage (§ 3a Abs 2). -/
def mindestanwesenheit (stunden : Nat) (werktage : Nat) : Bool :=
  decide (mindestStundenProWoche ≤ stunden) && decide (5 ≤ werktage)

/-- § 3a Abs 3 beidseitig: 20 Stunden an fünf Werktagen genügen, 19 Stunden nicht; vier Werktage genügen nicht, sechs schon. -/
theorem mindestanwesenheit_grenze :
    mindestanwesenheit 20 5 = true ∧ mindestanwesenheit 19 5 = false ∧ mindestanwesenheit 20 4 = false ∧
    mindestanwesenheit 20 6 = true := by decide

/-- § 3a Abs 3: Monotonie in den Stunden bei gleicher Zahl der Werktage. -/
theorem mindestanwesenheit_monoton (s t : Nat) (w : Nat) (h : s ≤ t) :
    mindestanwesenheit s w = true → mindestanwesenheit t w = true := by
  unfold mindestanwesenheit mindestStundenProWoche
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiel: `mindestanwesenheit_monoton` von 20 auf 25 Stunden. -/
example : mindestanwesenheit 25 5 = true := mindestanwesenheit_monoton 20 25 5 (by decide) (by decide)

/-! ## Fristen (§ 3a Abs 3 Satz 3, § 3b Abs 1, § 3c Abs 1)

Alle drei Fristen nennen einen Kalendertag. Ob ein Ende an einem Samstag, Sonntag oder Feiertag nach § 33 Abs 2 AVG auf den nächsten
Werktag rückt, sagt das Gesetz nicht (es handelt sich nicht sicher um Verfahrensfristen); zwischen dem genannten und dem verschobenen Tag
ist das Ergebnis deshalb `offen` (`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`). -/

open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 3b Abs 1 Satz 1: Ist die Abmeldung am Tag `eingang` bis zum 15. Juli des Kalenderjahres eingegangen, in dem die
    Kindergartenpflicht eintritt (`jahr`)? Nur die Frist; „grundsätzlich“ (Dateikopf, ‚Nicht modelliert‘). -/
def abmeldungFristgerecht (eingang : Datum) (jahr : Nat) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨jahr, 7, 15⟩ eingang

/-- § 3b Abs 1 beidseitig: Am 15. Juli 2026 (Mittwoch) fristgerecht, am 16. Juli nicht. Der 15. Juli 2028 ist ein Samstag: am Montag,
    dem 17. Juli, ist es offen, am 18. Juli zu spät. -/
theorem abmeldung_frist_grenze :
    abmeldungFristgerecht ⟨2026, 7, 15⟩ 2026 = .ja ∧ abmeldungFristgerecht ⟨2026, 7, 16⟩ 2026 = .nein ∧
    abmeldungFristgerecht ⟨2028, 7, 17⟩ 2028 = .offen ∧ abmeldungFristgerecht ⟨2028, 7, 18⟩ 2028 = .nein := by decide +kernel

/-- § 3a Abs 3 Satz 3: Ist die Meldung an die Hauptwohnsitzgemeinde über den Kindergarten in einer anderen Gemeinde bis zum
    31. März vor Beginn der Kindergartenpflicht eingegangen? `jahr` ist das erste Pflichtjahr. -/
def meldungAndereGemeindeRechtzeitig (eingang : Datum) (jahr : Nat) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨jahr, 3, 31⟩ eingang

/-- Beidseitig: 31. März 2026 (Dienstag) rechtzeitig, 1. April 2026 verspätet. -/
theorem meldung_gemeinde_grenze :
    meldungAndereGemeindeRechtzeitig ⟨2026, 3, 31⟩ 2026 = .ja ∧
    meldungAndereGemeindeRechtzeitig ⟨2026, 4, 1⟩ 2026 = .nein := by decide +kernel

/-- § 3c Abs 1 Satz 1: Die Frist der Hauptwohnsitzgemeinde für die Meldung an die Bezirksverwaltungsbehörde ist der 15. Oktober
    des Jahres. -/
def gemeindeMeldungRechtzeitig (eingang : Datum) (jahr : Nat) : Wertung := rechtzeitigMitOderOhneVerschiebung ⟨jahr, 10, 15⟩ eingang

/-- Beidseitig: 15. Oktober 2026 (Donnerstag) rechtzeitig, 16. Oktober nicht. -/
theorem gemeindemeldung_grenze :
    gemeindeMeldungRechtzeitig ⟨2026, 10, 15⟩ 2026 = .ja ∧ gemeindeMeldungRechtzeitig ⟨2026, 10, 16⟩ 2026 = .nein := by decide +kernel

/-! ## Voraussetzungen der Abmeldung (§ 3b Abs 1 Z 1 und 2) -/

/-- Die Tatsachen und Wertungen für die Abmeldung nach § 3b Abs 1. Alles, was unbestimmt ist, ist eine `Wertung` mit
    Voreinstellung `offen`. -/
structure Abmeldung where
  /-- Z 1: Der Besuch kann auf Grund einer schweren Beeinträchtigung „nicht zugemutet werden“ (Wertung). -/
  unzumutbarBeeintraechtigung : Wertung := .offen
  /-- Z 1: Der Besuch kann aus medizinischen Gründen nicht zugemutet werden (Wertung). -/
  unzumutbarMedizinisch : Wertung := .offen
  /-- Z 1: Der Besuch kann auf Grund der Entfernung bzw. schwieriger Wegverhältnisse nicht zugemutet werden (Wertung). -/
  unzumutbarWeg : Wertung := .offen
  /-- Z 2 erster Teil: Eine „den geltenden aktuellen Standards entsprechende Erziehung und Betreuung“ durch häusliche Erziehung oder
      Tagesmutter bzw. Tagesvater ist sichergestellt (Wertung). -/
  standardsSichergestellt : Wertung := .offen
  /-- Z 2 zweiter Teil: Das Kind bedarf einer Förderung in der Bildungssprache Deutsch (Wertung). -/
  deutschfoerderbedarf : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 3b Abs 1 Z 1: Kann der Besuch aus einem der drei Gründe nicht zugemutet werden? -/
def Abmeldung.besuchUnzumutbar (a : Abmeldung) : Wertung :=
  Wertung.oder a.unzumutbarBeeintraechtigung (Wertung.oder a.unzumutbarMedizinisch a.unzumutbarWeg)

/-- § 3b Abs 1: Liegen die Voraussetzungen für die Abmeldung vor? Z 1 oder (Z 2: Standards sichergestellt und kein Förderbedarf in der
    Bildungssprache Deutsch). `ja`: sicher gegeben, `nein`: sicher nicht (die Bildungsdirektion hat die Abmeldung nach Abs 2 zu
    untersagen), `offen`: nicht entschieden. -/
def Abmeldung.voraussetzungen (a : Abmeldung) : Wertung :=
  Wertung.oder a.besuchUnzumutbar (Wertung.und a.standardsSichergestellt (Wertung.nicht a.deutschfoerderbedarf))

/-- Befund: Steht fest, dass Z 1 nicht vorliegt und dass entweder die Standards fehlen oder ein Förderbedarf besteht, ist die Antwort
    ‚nein‘, nie ‚offen‘ (Feststehendes schlägt Offenes). -/
theorem abmeldung_ohne_grund_nein (a : Abmeldung) (h1 : a.besuchUnzumutbar = .nein)
    (h2 : a.standardsSichergestellt = .nein ∨ a.deutschfoerderbedarf = .ja) :
    a.voraussetzungen = .nein := by
  unfold Abmeldung.voraussetzungen
  rcases h2 with h | h <;> simp [h1, h, Wertung.oder, Wertung.und, Wertung.nicht] <;> cases a.standardsSichergestellt <;> rfl

/-- Die Tatsachenlage ‚kein Grund nach Z 1‘. -/
def beispielOhneZ1 : Abmeldung :=
  { unzumutbarBeeintraechtigung := .nein, unzumutbarMedizinisch := .nein, unzumutbarWeg := .nein }

/-- Beispiel: Die Voraussetzungen sind offen, solange nichts entschieden ist (Voreinstellung); ein sicherer Grund nach Z 1 genügt für
    ‚ja‘; ohne Z 1 entscheidet Z 2. -/
theorem abmeldung_offen_beispiel :
    ({} : Abmeldung).voraussetzungen = .offen ∧
    ({ unzumutbarWeg := .ja } : Abmeldung).voraussetzungen = .ja ∧
    ({ beispielOhneZ1 with standardsSichergestellt := .ja, deutschfoerderbedarf := .ja } : Abmeldung).voraussetzungen = .nein ∧
    ({ beispielOhneZ1 with standardsSichergestellt := .ja, deutschfoerderbedarf := .nein } : Abmeldung).voraussetzungen = .ja ∧
    ({ beispielOhneZ1 with standardsSichergestellt := .nein } : Abmeldung).voraussetzungen = .nein := by decide

open WertungSchnittstelle in
/-- Die Voraussetzungen sind monoton in den Wertungen: Wird eine offene Wertung entschieden, ändert sich ein bereits bestimmtes
    Ergebnis nicht (`Wertung.Verfeinert`, `Grundlagen.WertungSchnittstelle`). -/
theorem voraussetzungen_monoton (a b : Abmeldung)
    (h1 : Wertung.Verfeinert a.unzumutbarBeeintraechtigung b.unzumutbarBeeintraechtigung)
    (h2 : Wertung.Verfeinert a.unzumutbarMedizinisch b.unzumutbarMedizinisch)
    (h3 : Wertung.Verfeinert a.unzumutbarWeg b.unzumutbarWeg)
    (h4 : Wertung.Verfeinert a.standardsSichergestellt b.standardsSichergestellt)
    (h5 : Wertung.Verfeinert a.deutschfoerderbedarf b.deutschfoerderbedarf) :
    Wertung.Verfeinert a.voraussetzungen b.voraussetzungen := by
  unfold Abmeldung.voraussetzungen Abmeldung.besuchUnzumutbar
  exact Wertung.oder_mono (Wertung.oder_mono h1 (Wertung.oder_mono h2 h3))
    (Wertung.und_mono h4 (Wertung.nicht_mono h5))

/-- Beispiel: `voraussetzungen_monoton` an einer Entscheidung der offenen Wertung zum Weg. -/
example : Wertung.Verfeinert ({} : Abmeldung).voraussetzungen ({ unzumutbarWeg := .ja } : Abmeldung).voraussetzungen :=
  voraussetzungen_monoton {} { unzumutbarWeg := .ja } (Or.inr rfl) (Or.inr rfl) (Or.inl rfl) (Or.inr rfl) (Or.inr rfl)

end AustrianLawLean.OoeKBBG.Kindergartenpflicht
