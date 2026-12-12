import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Landarbeitsgesetz 2021: Nachtruhe, Ruhepause, Wochenend- und Feiertagsruhe (§§ 161, 162, 163 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG), CC BY 4.0. § 161 (`NOR40232780`), § 162
(`NOR40232781`), § 163 (`NOR40232782`). Alle drei lauten in der Fassung vom 1. Jänner 2027 gleich; eine kundgemachte künftige Fassung
gibt es nicht. Das LAG ist kein Grundsatzgesetz, es gibt keine Landes-Ausführungsgesetze zu modellieren (Begründung im Dateikopf von
`LAG.Arbeitszeit`: Art 11 Abs 1 Z 9 B-VG, § 430 Abs 3 LAG). Issue #180 gelöst (Näheres im Dateikopf von `LAG.Arbeitszeit`):
Die Landarbeitsordnungen galten ab 1. 1. 2020 als Bundesrecht weiter (Art 151 Abs 63 Z 4 B-VG) und traten am 30. 6. 2021 außer Kraft
(§ 430 Abs 3 LAG); fort gilt nur, was § 163 Abs 8 Satz 3 LAG als „sonstige Feiertage“ aufrecht hält. Welche Tage das sind, steht in
den Landarbeitsordnungen in der Fassung vom 31. 12. 2019 (Abschnitt „Sonstige Feiertage“ unten, `sonstigerFeiertag`).

Zitate:
* **§ 161 Abs 1 LAG:** „Der Arbeitnehmerin bzw. dem Arbeitnehmer gebührt auch in der arbeitsreichen Zeit eine ununterbrochene
  Nachtruhe von mindestens elf Stunden innerhalb 24 Stunden.“
* **§ 161 Abs 2 LAG:** „Als Nachtruhezeit gilt in der Regel die Zeit zwischen 19 Uhr und 5 Uhr.“
* **§ 161 Abs 3 LAG:** „Die Nachtruhe kann ausnahmsweise aus den im § 159 Abs. 3 letzter Satz angeführten Gründen verkürzt werden.
  Die Verkürzung hat jedoch durch eine entsprechend längere Ruhezeit während der nächstfolgenden Tage ihren Ausgleich zu finden.“
* **§ 162 LAG:** „Beträgt die Gesamtdauer der Tagesarbeitszeit mehr als sechs Stunden, so ist die Arbeitszeit durch eine Ruhepause von
  mindestens einer halben Stunde zu unterbrechen. Wenn es im Interesse der Arbeitnehmerinnen und Arbeitnehmer des Betriebes gelegen
  oder aus betrieblichen Gründen notwendig ist, können anstelle einer halbstündigen Ruhepause zwei Ruhepausen von je einer
  Viertelstunde gewährt werden. Durch Kollektivvertrag, soweit dieser keine Regelung trifft durch Betriebsvereinbarung, kann eine
  andere Teilung der Ruhepause zugelassen werden.“
* **§ 163 Abs 1 LAG:** „Arbeitnehmerinnen und Arbeitnehmer haben in jeder Kalenderwoche Anspruch auf eine ununterbrochene Ruhezeit von
  36 Stunden, in die der Sonntag zu fallen hat (Wochenendruhe). Die Wochenendruhe hat spätestens am Samstag um 18 Uhr zu beginnen.“
* **§ 163 Abs 2 LAG:** „Arbeitnehmerinnen und Arbeitnehmer, die nach der für sie geltenden Arbeitszeiteinteilung während der Zeit der
  Wochenendruhe beschäftigt werden, haben in jeder Kalenderwoche an Stelle der Wochenendruhe Anspruch auf eine ununterbrochene Ruhezeit
  von 36 Stunden (Wochenruhe). Die Wochenruhe hat einen ganzen Wochentag einzuschließen.“
* **§ 163 Abs 5 LAG:** „Das Ausmaß der wöchentlichen Ruhezeit kann in den Fällen des Abs. 4 bis auf 24 Stunden gekürzt werden. In einem
  Durchrechnungszeitraum von vier Wochen muss den Arbeitnehmerinnen und Arbeitnehmern eine durchschnittliche wöchentliche Ruhezeit
  von 36 Stunden gesichert sein. Zur Berechnung dürfen nur Ruhezeiten von mindestens 24 Stunden herangezogen werden.“
* **§ 163 Abs 7 LAG:** „Feiertage im Sinne dieses Bundesgesetzes sind der 1. Jänner (Neujahr), der 6. Jänner (Heilige Drei Könige), der
  Ostermontag, der 1. Mai (Staatsfeiertag), Christi Himmelfahrt, der Pfingstmontag, Fronleichnam, der 15. August (Mariä Himmelfahrt),
  der 26. Oktober (Nationalfeiertag), der 1. November (Allerheiligen), der 8. Dezember (Mariä Empfängnis), der 25. Dezember
  (Weihnachten) und der 26. Dezember (Stephanstag).“
* **§ 163 Abs 8 LAG** (Auszug): „Feiertage sind gesetzliche Ruhetage. Arbeitnehmerinnen und Arbeitnehmer haben für Feiertage Anspruch
  auf eine ununterbrochene Ruhezeit von mindestens 24 Stunden.“
* **§ 163 Abs 9 LAG:** „Bestimmungen in Normen der kollektiven Rechtsgestaltung, die nur für Arbeitnehmerinnen und Arbeitnehmer, die den
  evangelischen Kirchen AB und HB, der Altkatholischen Kirche oder der Evangelisch-methodistischen Kirche angehören, Sonderregelungen
  für den Karfreitag vorsehen, sind unwirksam und künftig unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LAG 2021 §162" --gericht Justiz` (0 Treffer) und `"LAG"` (20 Treffer, alle zum LAG 1984 oder zu den
früheren Landarbeitsordnungen, keiner zur Ruhezeit). Keine Rechtsprechung zu den §§ 161 bis 163 LAG 2021 im RIS gefunden.

## Befunde

* **Die Feiertage sind dieselben dreizehn wie im ARG (`feiertage_wie_arg`):** § 163 Abs 7 LAG und § 7 Abs 2 ARG nennen dieselben Tage;
  das Modell verwendet `ARG.Feiertage.istFeiertag` (Delegation, kein eigener Beweis der Feiertagsliste). Der Karfreitag ist kein Feiertag (`karfreitag_kein_feiertag_lag`).
* **Eine Verkürzung der Nachtruhe ist ausgleichspflichtig (`nachtruhe_verkuerzung_ausgleich`):** Wer nach dem Ausnahmegrund nur neun
  Stunden Nachtruhe hat, bekommt zwei Stunden mehr Ruhezeit in den folgenden Tagen (Lesart „entsprechend“ = in gleichem Ausmaß).
* **Die Ruhepause von mindestens einer halben Stunde ist erst über sechs Stunden Tagesarbeitszeit nötig (`ruhepause_grenze`):** Bei
  sechs Stunden (360 Minuten) noch nicht, bei 361 Minuten schon.
* **Wochenendruhe (`wochenendruhe_grenzen`):** 36 Stunden, beginnend spätestens Samstag um 18 Uhr, mit dem Sonntag darin; wer erst
  Samstag um 18.01 Uhr beginnt, verfehlt sie.
* **Schichtbetrieb (`schicht_grenzen`):** Einzelne Wochenruhen dürfen auf 24 Stunden sinken, aber nur, wenn die Ruhezeiten von vier
  Wochen im Durchschnitt 36 Stunden ergeben. Eine Ruhe unter 24 Stunden lässt das Modell den ganzen Plan verwerfen (Lesart von Abs 5 Satz 3: „nur Ruhezeiten von mindestens 24 Stunden“ zählen; ob sie nur nicht
  mitzählt, sagt der Wortlaut nicht).
* **Allaussagen (ergänzt, nicht nur Einzelwerte):** Die Nachtruhe ist genau ab elf Stunden `ausreichend`, und mit Ausnahmegrund ergänzen
  Nachtruhe und Ausgleich einander auf elf Stunden (`nachtruhe_ausreichend_gdw`, `nachtruhe_ausgleich_summe`, `nachtruhe_verletzt_gdw`).
  Bei mehr als sechs Stunden Tagesarbeitszeit zählt ohne erlaubte Teilung nur eine einzelne Pause von mindestens 30 Minuten (Lesart: kürzere Pausen werden nicht zusammengezählt), bis sechs Stunden genügt jede Pausenfolge; die Teilung und weitere Pausen schaden nie
  (`ruhepause_ohne_teilung_gdw`, `ruhepause_teilung_schadet_nicht`, `ruhepause_weitere_pause_schadet_nicht`). Beim Schichtplan (Abs 4 als gegeben) ist die Summe der Kürzungen unter
  36 Stunden durch die Summe der Überschreitungen ausgeglichen (`schicht_ok_gdw`, `schicht_kuerzung_braucht_ausgleich`).
* **Wochenendruhe und Sonntag (Lesart, `wochenendruhe_36h_deckt_sonntag`):** Liest man „in die der Sonntag zu fallen hat“ als „der ganze Sonntag“,
  deckt eine Ruhe von genau 36 Stunden den Sonntag nur bei Beginn zwischen Samstag 12 Uhr und 18 Uhr; ein Beginn vor 12 Uhr erfüllt die
  Frist von 18 Uhr, aber nicht diese Lesart.
* **Länder (Issue #180):** Ein Feiertag nach Abs 7 gilt überall (`istFeiertagImLand_abs7`); in Wien, Salzburg und Tirol ist ein Tag für jedes Datum genau dann
  Feiertag, wenn Abs 7 ihn nennt (`istFeiertagImLand_ohne_zusatz`); außer in Vorarlberg antwortet das Modell nie mit `none` (`istFeiertagImLand_bestimmt`).
  Dass die fest datierten Landesfeiertage nie auf einen Feiertag des Abs 7 fallen, ist nur für 2027 bis 2056 geprüft (`sonstige_nie_abs7_2027_bis_2056`), nicht für alle Jahre bewiesen.

## Annahmen

1. Zeiten sind ganze Minuten oder Stunden; die Nachtruhe wird als Dauer in Stunden gegeben (nicht aus Uhrzeiten gerechnet).
2. § 161 Abs 3 Satz 2 („entsprechend längere Ruhezeit“): Der Ausgleich beträgt die Differenz auf elf Stunden (**Lesart**; der Wortlaut
   nennt kein Ausmaß, Rechtsprechung dazu im RIS nicht gefunden). Ob ein Ausnahmegrund vorliegt (§ 159 Abs 3 letzter Satz: außergewöhnliche
   Umstände wie Wetterschläge, Gefahren für das Vieh), entscheidet der Aufrufer (unbestimmter Rechtsbegriff).
3. Die Ruhepause nach Satz 2 („im Interesse der Arbeitnehmerinnen und Arbeitnehmer … oder aus betrieblichen Gründen notwendig“) geht als
   Bool ein; eine andere Teilung durch Kollektivvertrag oder Betriebsvereinbarung (Satz 3) ist nicht modelliert.
4. Der Durchrechnungszeitraum des § 163 Abs 5 hat genau vier Wochen; der Fall des Abs 4 (Schichtplan) geht als gegeben ein.

## Sonstige Feiertage der Länder (§ 163 Abs 8 Satz 3 und 4 LAG, Issue #180)

§ 163 Abs 8 Satz 3 LAG (`NOR40232782`): „Sonstige Feiertage, die bis zum Ablauf des 31. Dezember 2019 in den Ausführungsgesetzen zum
Landarbeitsgesetz 1984 vorgesehen waren, bleiben im jeweiligen Bundesland aufrecht.“ Satz 4: „Der Kollektivvertrag kann anstelle der
sonstigen Feiertage einen Ersatz festlegen.“ Welche Tage das waren, steht in den Landarbeitsordnungen (RIS, Landesrecht, Fassung vom
31. 12. 2019, CC BY 4.0), über die gesetzliche Liste des Abs 7 hinaus:
* **Burgenland:** § 64 Abs 2 Bgld. LAO 1977 (`LBG40000822`): „Als gesetzlicher Ruhetag gilt der 11. November als Tag des Burgenländischen Landespatrons.“
* **Kärnten:** § 85 Abs 1 Ktn. LAO 1995 (`LKT40014520`): „Ferner sind noch der 19. März (Josefitag) und der 10. Oktober (Volksabstimmungsgedenktag) gesetzliche Ruhetage.“
* **Niederösterreich:** § 60a Abs 3 NÖ LAO 1973 (`LNO40041777`): unter den Feiertagen „15. November (Fest des Landespatrones)“.
* **Oberösterreich:** § 63a Abs 3 Oö. LAO 1989 (`LOO40020732`, Fassung LGBl. Nr. 111/2019): unter den Feiertagen „29. Juni (Peter und Paul)“.
* **Steiermark:** § 85a Abs 3 Stmk. LAO 2001 (`LST40025556`, Fassung LGBl. Nr. 100/2019): „Als weitere gesetzliche Ruhetage sind der 19. März (Josefstag) und der 29. Juni (Peter-und-Paul-Tag) anzusehen.“
* **Vorarlberg:** § 83a Abs 3 lit c Vlbg. Land- und Forstarbeitsgesetz (`LVB40038544`, Fassung LGBl. Nr. 56/2019): „c) das Fest des örtlichen Kirchenpatrones“ (der Tag steht nicht im Gesetz, sondern hängt vom Ort ab).
* **Salzburg, Tirol, Wien:** Die Listen (§ 74a Abs 3 Sbg. LAO 1995 `LSB40022632`, § 77a Abs 3 Tir. LAO 2000 `LTI40042448`, § 61 Abs 1 Wr. LAO 1990
  `LWI40007710`) enthalten keinen Feiertag über Abs 7 hinaus.
Gemeinsame Grundlage: Art 151 Abs 63 Z 4 B-VG (`NOR40277967`, Art 151 Abs 63; Fassung BGBl. I Nr. 14/2019): „… in diesen Angelegenheiten erlassene
Landesgesetze werden, je nachdem, ob die Gesetzgebung in diesen Angelegenheiten auf Grund der Bestimmungen dieses Bundesverfassungsgesetzes
Bundessache oder Landessache ist, entweder für das Land, in dem sie erlassen worden sind, Bundesgesetze oder bleiben weiter Landesgesetze.“ Die Landarbeitsordnungen
sind also seit 1. 1. 2020 Bundesrecht für das jeweilige Land, nicht Landesrecht; § 430 Abs 3 LAG nennt sie ausdrücklich als Rechtsvorschriften, die seit 1. 1. 2020 als Bundesrecht weitergelten.
Die Karfreitagsregelung für evangelische usw. Arbeitnehmer (etwa § 64 Abs 1 Bgld., § 85 Abs 1 Ktn., § 61 Abs 1 Wr. LAO) ist ein Feiertag nur für Angehörige
bestimmter Kirchen; ob sie ein „sonstiger Feiertag“ im Sinn des Satzes 3 geblieben ist, sagt weder der Wortlaut noch eine gefundene Entscheidung (**offen**, nicht modelliert).
Entgelt (Beispiel des Issue #180): § 166 Abs 5 LAG gilt „Für Feiertage, die gemäß § 163 Abs. 8 als Ruhetage gelten“. Abs 8 Satz 1 lautet
„Feiertage sind gesetzliche Ruhetage.“, und Satz 3 nennt die fortgeltenden Tage „Sonstige Feiertage“; der Verweis nennt Abs 8 als Ganzes. Das Modell
liest daher, dass das Feiertagsentgelt des § 166 Abs 5 (`LAG.Ueberstundenentgelt.feiertagsentgeltCent`) auch für die sonstigen Feiertage
gebührt (Lesart nach dem Wortlaut; zu § 166 LAG 2021 gibt es keine Entscheidung, `ris.py judikatur "LAG 2021 §166"`: 0 Treffer).

## Nicht modelliert

* Ausnahmen von der Wochenend- und Feiertagsruhe (§ 164), Ausgleichsruhe (§ 165), die Verkürzungen bei Almbewirtschaftung und Ernteübernahme
  (§ 163 Abs 3 und 6), Entgelt für Feiertage und Überstunden (siehe `LAG.Ueberstundenentgelt`), die „sonstigen Feiertage“ der Länder nach
  § 163 Abs 8 Satz 3 sind nur als Datum und Land modelliert (`sonstigerFeiertag`); der Ersatztag nach Satz 4 (bei Ersatz gibt das Modell `some false`, siehe `sonstigerFeiertag_kvErsatz`) und das Fest des örtlichen Kirchenpatrons in Vorarlberg sind es nicht (`none`/Parameter), die Unwirksamkeit der Karfreitagsregelungen
  (§ 163 Abs 9).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LAG.Ruhezeit

open AustrianLawLean.Grundlagen

/-- Ergebnis der Prüfung der Nachtruhe: ausreichend, ausnahmsweise verkürzt (mit Ausgleichspflicht in Stunden) oder verletzt. -/
inductive Nachtruhe where
  | ausreichend
  | verkuerztMitAusgleich (stunden : Nat)
  | verletzt
  deriving DecidableEq, Repr

/-- § 161 Abs 1 und 3 LAG: Nachtruhe von `stunden` ununterbrochenen Stunden innerhalb von 24 Stunden. Mindestens elf Stunden sind
    ausreichend; weniger nur aus einem Ausnahmegrund (§ 159 Abs 3 letzter Satz), dann mit Ausgleich in Höhe der Verkürzung
    (Lesart, Annahme 2); sonst verletzt. -/
def nachtruhe (stunden : Nat) (ausnahmegrund : Bool) : Nachtruhe :=
  if 11 ≤ stunden then .ausreichend
  else if ausnahmegrund then .verkuerztMitAusgleich (11 - stunden)
  else .verletzt

/-- Befund (§ 161 Abs 1 und 3, beidseitig): Elf Stunden genügen, zehn nicht mehr; mit Ausnahmegrund ist die Verkürzung ausgleichspflichtig,
    in Höhe der fehlenden Stunden (neun Stunden Nachtruhe: zwei Stunden Ausgleich), ohne Ausnahmegrund ist sie verletzt. -/
theorem nachtruhe_verkuerzung_ausgleich :
    nachtruhe 11 false = Nachtruhe.ausreichend ∧ nachtruhe 10 false = Nachtruhe.verletzt ∧
    nachtruhe 10 true = Nachtruhe.verkuerztMitAusgleich 1 ∧ nachtruhe 9 true = Nachtruhe.verkuerztMitAusgleich 2 ∧
    nachtruhe 11 true = Nachtruhe.ausreichend := by decide

/-- Befund (§ 161 Abs 3): Ohne Ausnahmegrund gibt es nie eine zulässige Verkürzung, und mit Ausgleichspflicht ist die Nachtruhe plus
    Ausgleich nie weniger als elf Stunden. -/
theorem nachtruhe_ausgleich_ergaenzt (stunden : Nat) (h : stunden < 11) :
    nachtruhe stunden false = Nachtruhe.verletzt ∧ nachtruhe stunden true = Nachtruhe.verkuerztMitAusgleich (11 - stunden) := by
  simp [nachtruhe, Nat.not_le.mpr h]

/-- Allaussage (§ 161 Abs 1): Die Nachtruhe ist genau dann `ausreichend`, wenn sie mindestens elf Stunden beträgt, mit oder ohne
    Ausnahmegrund; ein Ausnahmegrund macht aus zu kurzer Nachtruhe nie eine ausreichende. -/
theorem nachtruhe_ausreichend_gdw (s : Nat) (g : Bool) :
    nachtruhe s g = Nachtruhe.ausreichend ↔ 11 ≤ s := by
  unfold nachtruhe
  by_cases h : 11 ≤ s <;> cases g <;> simp [h]

/-- Allaussage (§ 161 Abs 3 Satz 2, Lesart der Ausgleichshöhe, Annahme 2): Bei einer Verkürzung mit Ausnahmegrund ergänzen Nachtruhe und
    Ausgleich einander auf genau elf Stunden (`s + a = 11`), für jede Nachtruhe unter elf Stunden. -/
theorem nachtruhe_ausgleich_summe (s : Nat) (h : s < 11) :
    ∃ a, nachtruhe s true = Nachtruhe.verkuerztMitAusgleich a ∧ s + a = 11 :=
  ⟨11 - s, by simp [nachtruhe, Nat.not_le.mpr h], by omega⟩

/-- Allaussage (§ 161 Abs 1 und 3): `verletzt` ist die Nachtruhe genau dann, wenn sie unter elf Stunden liegt und kein Ausnahmegrund
    vorliegt; mit Ausnahmegrund ist sie nie `verletzt` (der Ausnahmegrund selbst ist ein Parameter, kein Ergebnis des Modells). -/
theorem nachtruhe_verletzt_gdw (s : Nat) (g : Bool) :
    nachtruhe s g = Nachtruhe.verletzt ↔ s < 11 ∧ g = false := by
  unfold nachtruhe; by_cases h : 11 ≤ s <;> cases g <;> simp [h] <;> omega

/-- Beispiel (Anwendung der Allaussagen): Wer nur sieben Stunden Nachtruhe hatte, weil ein Unwetter die Erntearbeit verlangte
    (Ausnahmegrund als gegeben angenommen), bekommt vier Stunden Ausgleich (7 + 4 = 11); ohne Ausnahmegrund ist die Nachtruhe verletzt. -/
example : nachtruhe 7 true = Nachtruhe.verkuerztMitAusgleich 4 ∧ 7 + 4 = 11 ∧ nachtruhe 7 false = Nachtruhe.verletzt := by decide

/-- § 162 LAG: Reicht die Ruhepause? Bis zu sechs Stunden (360 Minuten) Tagesarbeitszeit ist keine Pause vorgeschrieben; darüber
    ist die Arbeitszeit durch eine Pause von mindestens 30 Minuten zu unterbrechen, oder (Satz 2, wenn `teilungErlaubt`: im Interesse
    der Arbeitnehmerinnen und Arbeitnehmer oder aus betrieblichen Gründen notwendig) durch zwei Pausen von je mindestens 15 Minuten.
    `pausen` sind die Längen der Pausen in Minuten. -/
def ruhepauseGenuegt (tagesarbeitszeitMinuten : Nat) (teilungErlaubt : Bool) (pausen : List Nat) : Bool :=
  decide (tagesarbeitszeitMinuten ≤ 360) || pausen.any (fun p => decide (30 ≤ p)) ||
    (teilungErlaubt && decide (2 ≤ (pausen.filter (fun p => decide (15 ≤ p))).length))

/-- Befund (§ 162, beidseitig): Bei sechs Stunden (360 Minuten) ist keine Pause nötig, bei 361 Minuten ohne Pause nicht mehr ausreichend;
    30 Minuten genügen, 29 nicht; zwei Pausen zu 15 Minuten genügen nur bei erlaubter Teilung, 14 und 15 nicht. -/
theorem ruhepause_grenze :
    ruhepauseGenuegt 360 false [] = true ∧ ruhepauseGenuegt 361 false [] = false ∧
    ruhepauseGenuegt 480 false [30] = true ∧ ruhepauseGenuegt 480 false [29] = false ∧
    ruhepauseGenuegt 480 true [15, 15] = true ∧ ruhepauseGenuegt 480 false [15, 15] = false ∧
    ruhepauseGenuegt 480 true [15, 14] = false := by decide

/-- Allaussage (§ 162 Satz 1, ohne Teilung nach Satz 2; Satz 3 ist nicht modelliert): Die Ruhepause genügt genau dann, wenn die Tagesarbeitszeit
    sechs Stunden nicht übersteigt oder eine einzelne Pause mindestens 30 Minuten dauert. **Lesart:** mehrere kürzere Pausen werden nicht
    zusammengezählt (der Wortlaut „eine Ruhepause von mindestens einer halben Stunde“ nennt eine Pause; Rechtsprechung dazu nicht gesucht). -/
theorem ruhepause_ohne_teilung_gdw (t : Nat) (pausen : List Nat) :
    ruhepauseGenuegt t false pausen = true ↔ t ≤ 360 ∨ ∃ p ∈ pausen, 30 ≤ p := by
  simp [ruhepauseGenuegt]

/-- Allaussage (§ 162 Satz 2): Dass die Teilung in zwei Viertelstunden erlaubt ist, schadet nie: Was ohne Teilung genügt, genügt mit ihr. -/
theorem ruhepause_teilung_schadet_nicht (t : Nat) (pausen : List Nat)
    (h : ruhepauseGenuegt t false pausen = true) : ruhepauseGenuegt t true pausen = true := by
  simp [ruhepauseGenuegt] at h ⊢
  exact Or.inl h

/-- Allaussage (§ 162 Satz 1): Eine Pause von mindestens einer halben Stunde genügt immer, mit oder ohne erlaubte Teilung. -/
theorem ruhepause_halbe_stunde_genuegt (t p : Nat) (b : Bool) (pausen : List Nat)
    (hp : p ∈ pausen) (h30 : 30 ≤ p) : ruhepauseGenuegt t b pausen = true := by
  unfold ruhepauseGenuegt
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true]
  exact Or.inl (Or.inr ⟨p, hp, h30⟩)

/-- Allaussage (§ 162): Eine weitere Pause macht eine genügende Pausenfolge nie unzureichend (Monotonie; die Reihenfolge der Pausen
    im Tag und ihre Lage zur Arbeitszeit modelliert das Gesetz nicht und das Modell auch nicht). -/
theorem ruhepause_weitere_pause_schadet_nicht (t : Nat) (b : Bool) (q pausen : List Nat)
    (h : ruhepauseGenuegt t b pausen = true) : ruhepauseGenuegt t b (q ++ pausen) = true := by
  unfold ruhepauseGenuegt at h ⊢
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, List.mem_append] at h ⊢
  rcases h with (h | ⟨p, hp, h30⟩) | ⟨hb, hl⟩
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr ⟨p, Or.inr hp, h30⟩)
  · refine Or.inr ⟨hb, ?_⟩
    have : (pausen.filter (fun p => decide (15 ≤ p))).length ≤ ((q ++ pausen).filter (fun p => decide (15 ≤ p))).length := by
      rw [List.filter_append, List.length_append]; omega
    omega

/-- Allaussage (§ 162 Satz 1): Bis zu sechs Stunden Tagesarbeitszeit ist keine Pause nötig, was auch immer geboten wird; darüber
    genügt „keine Pause“ nie. -/
theorem ruhepause_ohne_pause_gdw (t : Nat) (b : Bool) : ruhepauseGenuegt t b [] = true ↔ t ≤ 360 := by
  simp [ruhepauseGenuegt]

/-- Beispiel (Anwendung der Allaussagen): Bei neun Stunden (540 Minuten) Tagesarbeitszeit genügen zwei Pausen zu 15 Minuten ohne erlaubte Teilung
    nicht (keine einzelne Pause von 30 Minuten), mit erlaubter Teilung (Satz 2) schon; eine einzelne Pause von 45 Minuten genügt immer. -/
example : ruhepauseGenuegt 540 false [15, 15] = false ∧ ruhepauseGenuegt 540 true [15, 15] = true ∧
    ruhepauseGenuegt 540 false [45] = true ∧ ruhepauseGenuegt 540 true [45] = true := by decide

/-- § 163 Abs 1 LAG: Wochenendruhe: ununterbrochen 36 Stunden, in die der Sonntag fällt, beginnend spätestens am Samstag um 18 Uhr
    (`beginnSamstagMinute`: Minuten seit Mitternacht, 18 Uhr = 1080). -/
def wochenendruheGewaehrt (dauerStunden beginnSamstagMinute : Nat) (sonntagEnthalten : Bool) : Bool :=
  decide (36 ≤ dauerStunden) && decide (beginnSamstagMinute ≤ 1080) && sonntagEnthalten

/-- Befund (§ 163 Abs 1, beidseitig): 36 Stunden mit Beginn Samstag 18.00 Uhr und Sonntag darin genügen; 35 Stunden, ein Beginn um
    18.01 Uhr oder fehlender Sonntag nicht. -/
theorem wochenendruhe_grenzen :
    wochenendruheGewaehrt 36 1080 true = true ∧ wochenendruheGewaehrt 35 1080 true = false ∧
    wochenendruheGewaehrt 36 1081 true = false ∧ wochenendruheGewaehrt 36 1080 false = false := by decide

/-- Allaussage (§ 163 Abs 1): Die Wochenendruhe ist genau dann gewährt, wenn sie mindestens 36 Stunden dauert, spätestens Samstag
    um 18 Uhr beginnt und den Sonntag enthält (alle drei Voraussetzungen unabhängig voneinander). Der Beginn `b` zählt in Minuten ab
    Samstag 0 Uhr (ein Beginn vor Samstag, etwa am Freitag, ist als Zahl nicht darstellbar und fällt nicht unter die Aussage). -/
theorem wochenendruhe_gdw (d b : Nat) (s : Bool) :
    wochenendruheGewaehrt d b s = true ↔ 36 ≤ d ∧ b ≤ 1080 ∧ s = true := by
  simp [wochenendruheGewaehrt, and_assoc]

/-- Allaussage (§ 163 Abs 1 Satz 1, **Lesart**: „in die der Sonntag zu fallen hat“ heißt, der ganze Sonntag liegt in der Ruhezeit; der Wortlaut
    sagt „zu fallen“, nicht „ganz“): Beginnt eine Ruhezeit von genau 36 Stunden spätestens Samstag um 18 Uhr (`b` in Minuten seit Samstag
    0 Uhr, Sonntag also von Minute 1440 bis 2880), so liegt der ganze Sonntag darin genau dann, wenn sie frühestens Samstag um 12 Uhr
    (Minute 720) beginnt. Eine 36-stündige Ruhe ab Samstag 6 Uhr deckt nur die ersten 18 Stunden des Sonntags (bis 24 Uhr fehlen 6), obwohl sie vor der Grenze von 18 Uhr beginnt
    (das Modell fragt deshalb `sonntagEnthalten` getrennt, es folgt nicht aus Dauer und Beginn). -/
theorem wochenendruhe_36h_deckt_sonntag (b : Nat) (hb : b ≤ 1080) :
    (b ≤ 1440 ∧ 2880 ≤ b + 36 * 60) ↔ 720 ≤ b := by omega

/-- Beispiel (Anwendung): Beginn Samstag 12 Uhr (720) bis Sonntag 24 Uhr passt genau; ein Beginn um 11.59 Uhr (719) lässt die letzte Minute
    des Sonntags aus; Beginn Samstag 18 Uhr (1080) erfüllt die Frist und deckt den Sonntag. -/
example : (720 ≤ 720 ∧ 2880 ≤ 720 + 36 * 60) ∧ ¬ (2880 ≤ 719 + 36 * 60) ∧ (1080 ≤ 1440 ∧ 2880 ≤ 1080 + 36 * 60) := by decide

/-- § 163 Abs 2 LAG: Wochenruhe: ununterbrochen 36 Stunden, die einen ganzen Wochentag einschließen. -/
def wochenruheGewaehrt (dauerStunden : Nat) (ganzerWochentag : Bool) : Bool := decide (36 ≤ dauerStunden) && ganzerWochentag

/-- Beispiele (§ 163 Abs 2, beidseitig): 36 Stunden mit einem ganzen Wochentag genügen, 35 Stunden oder kein ganzer Wochentag nicht. -/
example : wochenruheGewaehrt 36 true = true ∧ wochenruheGewaehrt 35 true = false ∧ wochenruheGewaehrt 36 false = false := by decide

/-- § 163 Abs 5 LAG (Schichtbetrieb): Durchrechnung über vier Wochen: genau vier Wochenruhen, jede mindestens 24 Stunden (nur
    solche dürfen herangezogen werden), im Durchschnitt mindestens 36 Stunden (Summe mindestens 144). -/
def schichtRuheOk (wochenruhen : List Nat) : Bool :=
  decide (wochenruhen.length = 4) && wochenruhen.all (fun r => decide (24 ≤ r)) && decide (144 ≤ (wochenruhen.foldl (· + ·) 0))

/-- Befund (§ 163 Abs 5, beidseitig): Vier Wochenruhen zu 36 Stunden genügen, auch 24, 24, 48, 48 (Durchschnitt genau 36); 24, 24, 48,
    47 (143 Stunden) nicht. Ein Plan mit einer Ruhe unter 24 Stunden wird als Ganzes abgelehnt, auch wenn der Durchschnitt stimmt (23, 49, 36, 36): Lesart von Abs 5 Satz 3 „nur Ruhezeiten von mindestens
    24 Stunden“ dürfen „herangezogen werden“; das Gesetz sagt nicht, ob die zu kurze Ruhe dann nur nicht mitzählt (sodass Abs 5 Satz 2 mit drei Wochen nicht erfüllt wäre) oder ob sie schlechthin unzulässig ist. -/
theorem schicht_grenzen :
    schichtRuheOk [36, 36, 36, 36] = true ∧ schichtRuheOk [24, 24, 48, 48] = true ∧
    schichtRuheOk [24, 24, 48, 47] = false ∧ schichtRuheOk [23, 49, 36, 36] = false ∧
    schichtRuheOk [36, 36, 36] = false := by decide

/-- Allaussage (§ 163 Abs 5): Vier Wochenruhen `a`, `b`, `c`, `d` genügen genau dann, wenn jede mindestens 24 Stunden dauert und die
    Summe mindestens 144 Stunden (Durchschnitt 36) beträgt (Lesart von Satz 3, siehe `schicht_grenzen`). -/
theorem schicht_ok_gdw (a b c d : Nat) :
    schichtRuheOk [a, b, c, d] = true ↔ 24 ≤ a ∧ 24 ≤ b ∧ 24 ≤ c ∧ 24 ≤ d ∧ 144 ≤ a + b + c + d := by
  simp [schichtRuheOk, List.foldl]
  omega

/-- Allaussage (§ 163 Abs 5 Satz 2): Ein Plan mit einer anderen Zahl von Wochenruhen als vier wird nie als genügend angesehen
    (der Durchrechnungszeitraum hat genau vier Wochen, Annahme 4). -/
theorem schicht_laenge (l : List Nat) (h : l.length ≠ 4) : schichtRuheOk l = false := by
  simp [schichtRuheOk, h]

/-- Allaussage (§ 163 Abs 5): Eine längere Wochenruhe macht einen genügenden Plan nie ungenügend (Monotonie in der ersten Ruhe; die Reihenfolge
    der vier Wochen spielt im Modell keine Rolle, siehe `schicht_ok_gdw`, die Summe ist vertauschbar). -/
theorem schicht_ok_monoton (a b c d a' : Nat) (h : schichtRuheOk [a, b, c, d] = true) (ha : a ≤ a') :
    schichtRuheOk [a', b, c, d] = true := by
  rw [schicht_ok_gdw] at h ⊢; omega

/-- Allaussage (§ 163 Abs 5 mit Abs 1, 2): Vier volle Wochenruhen von je mindestens 36 Stunden genügen dem Durchrechnungsplan immer. -/
theorem schicht_36_genuegt (a b c d : Nat) (ha : 36 ≤ a) (hb : 36 ≤ b) (hc : 36 ≤ c) (hd : 36 ≤ d) :
    schichtRuheOk [a, b, c, d] = true := by
  rw [schicht_ok_gdw]; omega

/-- Allaussage (§ 163 Abs 5 Satz 2): Jede Kürzung unter 36 Stunden ist in den vier Wochen durch Überschreitungen auszugleichen: die Summe der
    Fehlstunden unter 36 ist höchstens die Summe der Stunden über 36 (Natürliche Subtraktion, Differenzen unter null als 0). -/
theorem schicht_kuerzung_braucht_ausgleich (a b c d : Nat) (h : schichtRuheOk [a, b, c, d] = true) :
    (36 - a) + (36 - b) + (36 - c) + (36 - d) ≤ (a - 36) + (b - 36) + (c - 36) + (d - 36) := by
  rw [schicht_ok_gdw] at h; omega

/-- Beispiel (Anwendung): Im Plan 24, 24, 48, 48 (genügt, siehe `schicht_grenzen`) betragen die Fehlstunden unter 36 zusammen 24 (12 + 12)
    und die Überschreitungen ebenfalls 24 (12 + 12): genau ausgeglichen, die Ungleichung gilt mit Gleichheit. -/
example : (36 - 24) + (36 - 24) + (36 - 48) + (36 - 48) = 24 ∧ (24 - 36) + (24 - 36) + (48 - 36) + (48 - 36) = 24 := by decide

/-- § 163 Abs 8 LAG: Feiertagsruhe: ununterbrochene Ruhezeit von mindestens 24 Stunden (anders als § 7 Abs 1 ARG nennt das LAG
    keinen Beginn zwischen 0 und 6 Uhr). -/
def feiertagsruheGewaehrt (dauerStunden : Nat) : Bool := decide (24 ≤ dauerStunden)

/-- Befund (§ 163 Abs 8, beidseitig): 24 Stunden genügen, 23 nicht. -/
theorem feiertagsruhe_grenze : feiertagsruheGewaehrt 24 = true ∧ feiertagsruheGewaehrt 23 = false := by decide

/-- § 163 Abs 7 LAG: Ist der Tag ein Feiertag im Sinne des LAG? Dieselben dreizehn Tage wie § 7 Abs 2 ARG (Wortlaut beider Normen
    verglichen): Delegation an `ARG.Feiertage.istFeiertag`. `false` heißt nur: nicht in der Liste des Abs 7; ein „sonstiger Feiertag“ eines Landes nach Abs 8 Satz 3 ist damit nicht erfasst; dafür `istFeiertagImLand`. -/
def istFeiertag (d : Datum) : Bool := ARG.Feiertage.istFeiertag d

/-- Befund (§ 163 Abs 7, Definitionsgleichung der Delegation, kein eigener Befund): Das LAG und das ARG kennen im Jahr dieselben Feiertage. -/
theorem feiertage_wie_arg (d : Datum) : istFeiertag d = ARG.Feiertage.istFeiertag d := rfl

/-- Befund (§ 163 Abs 7 und 9): Der Karfreitag 2027 (26. März) ist kein Feiertag, der Ostermontag 2027 (29. März), der 1. Mai und der
    26. Dezember schon; Beispiele aller Ausgänge. -/
theorem karfreitag_kein_feiertag_lag :
    istFeiertag ⟨2027, 3, 26⟩ = false ∧ istFeiertag ⟨2027, 3, 29⟩ = true ∧ istFeiertag ⟨2027, 5, 1⟩ = true ∧
    istFeiertag ⟨2027, 12, 26⟩ = true ∧ istFeiertag ⟨2027, 12, 27⟩ = false := by decide

/-- § 163 Abs 8 Satz 3 LAG: Ist der Tag ein „sonstiger Feiertag“, der in den Landarbeitsordnungen (Ausführungsgesetzen zum LAG 1984) bis 31. 12. 2019
    vorgesehen war und im Bundesland aufrecht bleibt? Burgenland 11. 11., Kärnten 19. 3. und 10. 10., Niederösterreich 15. 11., Oberösterreich 29. 6.,
    Steiermark 19. 3. und 29. 6.; Salzburg, Tirol, Wien keine (Quellen im Dateikopf). Vorarlberg: „das Fest des örtlichen Kirchenpatrones“
    steht nicht als Datum im Gesetz, daher `none` („weiß das Modell nicht“) statt `some false`. `kvErsatz`: Der Kollektivvertrag hat
    nach Satz 4 anstelle der sonstigen Feiertage einen Ersatz festgelegt; dann gilt der Tag nicht mehr (Lesart des Wortlauts „anstelle“; der Ersatztag ist nicht modelliert). -/
def sonstigerFeiertag (land : Bundesland) (kvErsatz : Bool) (d : Datum) : Option Bool :=
  match land with
  | .vorarlberg => if kvErsatz then some false else none
  | _ =>
    if kvErsatz then some false
    else some (match land with
      | .burgenland => d.monat == 11 && d.tag == 11
      | .kaernten => (d.monat == 3 && d.tag == 19) || (d.monat == 10 && d.tag == 10)
      | .niederoesterreich => d.monat == 11 && d.tag == 15
      | .oberoesterreich => d.monat == 6 && d.tag == 29
      | .steiermark => (d.monat == 3 && d.tag == 19) || (d.monat == 6 && d.tag == 29)
      | _ => false)

/-- § 163 Abs 7 und Abs 8 Satz 3 LAG: Ist der Tag im Bundesland ein Feiertag? Ein Feiertag des Abs 7 gilt überall (`some true`); sonst entscheidet
    `sonstigerFeiertag` (Vorarlberg: `none`, wenn der Tag nicht schon nach Abs 7 Feiertag ist). -/
def istFeiertagImLand (land : Bundesland) (kvErsatz : Bool) (d : Datum) : Option Bool :=
  if istFeiertag d then some true else sonstigerFeiertag land kvErsatz d

/-- Befund (§ 163 Abs 8 Satz 3 und 4, beidseitig; Issue #180): Der 11. November 2027 ist nur im Burgenland ein Feiertag, nicht in Wien
    und nicht (ohne Landesfeiertag) in Salzburg; mit Kollektivvertrags-Ersatz entfällt er; der 19. März 2027 gilt in Kärnten und der Steiermark,
    nicht im Burgenland; der 1. Mai gilt in jedem Land (Abs 7); in Vorarlberg ist ein Kirchenpatronsfest nicht bestimmbar (`none`), der 1. Mai aber sicher. -/
theorem sonstige_feiertage_je_land :
    istFeiertagImLand .burgenland false ⟨2027, 11, 11⟩ = some true ∧ istFeiertagImLand .wien false ⟨2027, 11, 11⟩ = some false ∧
    istFeiertagImLand .salzburg false ⟨2027, 11, 11⟩ = some false ∧ istFeiertagImLand .burgenland true ⟨2027, 11, 11⟩ = some false ∧
    istFeiertagImLand .kaernten false ⟨2027, 3, 19⟩ = some true ∧ istFeiertagImLand .steiermark false ⟨2027, 3, 19⟩ = some true ∧
    istFeiertagImLand .burgenland false ⟨2027, 3, 19⟩ = some false ∧ istFeiertagImLand .kaernten false ⟨2027, 10, 10⟩ = some true ∧
    istFeiertagImLand .niederoesterreich false ⟨2027, 11, 15⟩ = some true ∧ istFeiertagImLand .oberoesterreich false ⟨2027, 6, 29⟩ = some true ∧
    istFeiertagImLand .steiermark false ⟨2027, 6, 29⟩ = some true ∧ istFeiertagImLand .tirol false ⟨2027, 6, 29⟩ = some false ∧
    istFeiertagImLand .vorarlberg false ⟨2027, 6, 29⟩ = none ∧ istFeiertagImLand .vorarlberg false ⟨2027, 5, 1⟩ = some true ∧
    istFeiertagImLand .wien false ⟨2027, 5, 1⟩ = some true := by decide

/-- Allaussage (§ 163 Abs 7 und 8 Satz 3): Ein Feiertag nach Abs 7 gilt in jedem Bundesland und mit jedem Kollektivvertrag als Feiertag
    (`some true`); ein Kollektivvertrags-Ersatz nach Satz 4 betrifft nur die sonstigen Feiertage. -/
theorem istFeiertagImLand_abs7 (l : Bundesland) (k : Bool) (d : Datum) (h : istFeiertag d = true) :
    istFeiertagImLand l k d = some true := by simp [istFeiertagImLand, h]

/-- Allaussage (§ 163 Abs 8 Satz 4, Lesart „anstelle“ wie bei `sonstigerFeiertag`): Mit Ersatz durch Kollektivvertrag gibt es in keinem Bundesland und
    an keinem Tag einen sonstigen Feiertag; das Modell antwortet auch für Vorarlberg eindeutig `some false`. -/
theorem sonstigerFeiertag_kvErsatz (l : Bundesland) (d : Datum) : sonstigerFeiertag l true d = some false := by
  cases l <;> simp [sonstigerFeiertag]

/-- Allaussage (§ 163 Abs 7 und 8 Satz 3, Befund zu Issue #180): In Wien, Salzburg und Tirol enthalten die Landarbeitsordnungen keinen Feiertag
    über Abs 7 hinaus (Quellen im Dateikopf); dort ist ein Tag für jedes Datum und jeden Kollektivvertrag genau dann Feiertag, wenn er
    nach Abs 7 einer ist. -/
theorem istFeiertagImLand_ohne_zusatz (l : Bundesland) (k : Bool) (d : Datum)
    (hl : l = .wien ∨ l = .salzburg ∨ l = .tirol) : istFeiertagImLand l k d = some (istFeiertag d) := by
  rcases hl with rfl | rfl | rfl <;> cases k <;> cases h : istFeiertag d <;> simp [istFeiertagImLand, sonstigerFeiertag, h]

/-- Allaussage (ehrlicher Ergebnistyp): Außer in Vorarlberg (Kirchenpatrons-Fest, Ort nicht modelliert) antwortet `istFeiertagImLand` für jedes
    Datum eindeutig, nie mit „weiß das Modell nicht“ (`none`). -/
theorem istFeiertagImLand_bestimmt (l : Bundesland) (k : Bool) (d : Datum) (hl : l ≠ .vorarlberg) :
    (istFeiertagImLand l k d).isSome = true := by
  cases h : istFeiertag d <;> cases l <;> cases k <;> simp_all [istFeiertagImLand, sonstigerFeiertag]

/-- Prüfung an den Jahren 2027 bis 2056 (kein Beweis für alle Jahre, nur `decide` über diese 30 Jahre): Keiner der fünf fest datierten
    sonstigen Feiertage der Länder (19. 3., 29. 6., 10. 10., 11. 11., 15. 11.) fällt auf einen Feiertag nach Abs 7; die Reihenfolge der
    Prüfung in `istFeiertagImLand` (zuerst Abs 7, dann Land) ändert in diesen Jahren daher nichts. -/
theorem sonstige_nie_abs7_2027_bis_2056 :
    (List.range 30).all (fun i => [(3, 19), (6, 29), (10, 10), (11, 11), (11, 15)].all fun (m, t) =>
      !(istFeiertag ⟨2027 + i, m, t⟩)) = true := by decide

end AustrianLawLean.LAG.Ruhezeit
