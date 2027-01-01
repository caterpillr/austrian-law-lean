import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Landarbeitsgesetz 2021: Nachtruhe, Ruhepause, Wochenend- und Feiertagsruhe (§§ 161, 162, 163 LAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 161 (`NOR40232780`), § 162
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

Stand der Suche (Issue #927, teilweise; Abfrage im RIS am 16. 12. 2026): Zu § 11 AZG, dessen Absatz 1 Satz 1 mit § 162 Satz 1 LAG
wörtlich übereinstimmt, gibt es keine Rechtssätze, die sagen, ob kürzere Pausen (etwa 20 und 10 Minuten) zusammenzuzählen sind
(Norm „AZG § 11“, Suchtext „Ruhepause“, Justiz: RS0051930, RS0102995, RS0051919, RS0118915; VwGH: 2011/02/0227, 94/11/0108,
88/08/0114, Ra 2015/12/0051 (zum BDG); in den Treffern ist keine Aussage dazu erkennbar; die Suche lief nur über Rechtssätze, einzelne Kurzinformationen sind gekürzt; VwGH 93/18/0025 unten stammt aus einer zweiten Abfrage mit dem Suchtext ‚Arbeitsunterbrechungen‘). Als **Analogie** zu § 11 AZG (nicht zu § 162 LAG; keine Entscheidung zum LAG 2021):

* OGH RS0102995 (ECLI:AT:OGH0002:1996:RS0102995, Kette von 8 ObA 2216/96g, 29. 8. 1996, bis 9 ObA 53/25x, 23. 9. 2025):
  »Der Zweck der Ruhepausen ist die Erholung des Arbeitnehmers; eine solche ist nur dann gewährleistet, wenn diese Pausen im voraus,
  spätestens bei ihrem Beginn, umfangmäßig feststehen.« Das trägt die Lesart nicht: Der Rechtssatz sagt nichts über die Zusammenrechnung. Beisatz T1 (8 ObA 167/02w, 20. 3. 2003) lässt es sogar genügen, dass
  eine Pause »vom Arbeitnehmer innerhalb eines vorgegebenen Zeitraums frei gewählt werden« kann. Als Hinweis auf die Bestimmtheit der Pausen ist die Stelle nur eine Analogie.
* VwGH 93/18/0025, 8. 7. 1993 (Rechtssatz, Hinweis auf 92/18/0156, 12. 11. 1992): »In keiner Weise spezifizierte ‚Arbeitsunterbrechungen
  im Laufe des Nachmittags‘ können nur als der Anzahl und der Dauer nach nicht genau fixierte Arbeitsunterbrechungen angesehen werden
  und sind solcherart nicht als Ruhepausen iSd § 11 Abs 1 AZG … sondern als Arbeitszeit zu qualifizieren.« Das betrifft unbestimmte Unterbrechungen, nicht
  zwei bestimmte Pausen.
* Unterschied im Wortlaut: § 11 Abs 1 Satz 2 AZG (`NOR40196082`) nennt zusätzlich „drei Ruhepausen von je zehn Minuten“; § 162 Satz 2 LAG nur zwei von
  je einer Viertelstunde, Satz 3 sieht „eine andere Teilung“ durch Kollektivvertrag oder Betriebsvereinbarung vor (Befugnis; dass nur so eine andere Teilung möglich ist, ist ein Schluss aus Satz 2 und 3, also eine Lesart). Zehnminutenpausen
  tragen im LAG also keine Teilung nach Satz 2 (`ruhepause_keine_zusammenzaehlung`; `teilungErlaubt` bildet nur Satz 2 ab, eine Regelung nach Satz 3 ist nicht modelliert).
  Das AZG regelt die Teilung dichter: Abs 1 Satz 4 verlangt „Ein Teil der Ruhepause muß mindestens zehn Minuten betragen“ (Satz 3 lässt eine
  andere Teilung durch Betriebsvereinbarung oder das Arbeitsinspektorat zu), Abs 5 Satz 2 bei verkürzter Ruhepause „muß ein Teil mindestens
  15 Minuten betragen“. Im LAG gibt es keine solche Regel. Nach dem AZG-Wortlaut wäre 20 + 10 Minuten mit einer Zulassung nach Satz 3 möglich;
  das LAG sagt dazu nichts. Die Analogie zum AZG trägt also nicht weit.

## Befunde

* **Die Feiertage sind dieselben dreizehn wie im ARG (`feiertage_wie_arg`):** § 163 Abs 7 LAG und § 7 Abs 2 ARG nennen dieselben Tage;
  das Modell verwendet `ARG.Feiertage.istFeiertag` (Delegation, kein eigener Beweis der Feiertagsliste; `feiertage_abs7_2027` stellt die dreizehn Tage des Jahres 2027 gegen den Wortlaut des Abs 7). Der Karfreitag ist kein Feiertag (`karfreitag_kein_feiertag_lag`).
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
  36 Stunden höchstens so groß wie die Summe der Überschreitungen (`schicht_ok_gdw`, `schicht_kuerzung_braucht_ausgleich`).
  Die Sätze `…_gdw`, `nachtruhe_ausgleich_summe`, `ruhepause_halbe_stunde_genuegt`, `schicht_laenge`, `istFeiertagImLand_abs7`, `sonstigerFeiertag_kvErsatz` und `sonstigerFeiertag_tabelle` sind ausgewiesen: Sie entfalten die Definitionen; die Folgerungen stehen in den Sätzen über Summen und Monotonie.
* **Wochenendruhe und Sonntag (Lesart, `wochenendruhe_36h_deckt_sonntag`):** Liest man „in die der Sonntag zu fallen hat“ als »der ganze Sonntag«,
  deckt eine Ruhe von genau 36 Stunden den Sonntag nur bei Beginn zwischen Samstag 12 Uhr und 18 Uhr; ein Beginn vor 12 Uhr erfüllt die
  Frist von 18 Uhr, aber nicht diese Lesart.
* **Länder (Issue #180):** Ein Feiertag nach Abs 7 gilt überall (`istFeiertagImLand_abs7`); in Wien, Salzburg und Tirol ist ein Tag im Modell für jedes Datum genau dann
  Feiertag, wenn Abs 7 ihn nennt (`istFeiertagImLand_ohne_zusatz`; die Karfreitagsregelung der Landarbeitsordnung und der Ersatztag durch Kollektivvertrag
  sind nicht modelliert, das Modell antwortet dort `some false`); außer in Vorarlberg antwortet das Modell nie mit `none` (`istFeiertagImLand_bestimmt`; das ist keine Aussage, dass die Antwort rechtlich feststeht).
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

* `@nicht-modelliert 20011524/p161/abs2: Die Nachtruhezeit ist Eingabe der Entlohnung (`LAG.Ueberstundenentgelt`).`

* Arbeiten in der Ruhezeit (§ 164), Ausgleichsruhe (§ 165), die Verkürzungen bei Almbewirtschaftung und Ernteübernahme (§ 163 Abs 3 und 6)
  und die Karfreitagsregeln (§ 163 Abs 9) stehen in `LAG.FreizeitUndAufzeichnungen`. Die „sonstigen Feiertage“ der Länder nach
  § 163 Abs 8 Satz 3 sind nur als Datum und Land modelliert (`sonstigerFeiertag`); der Ersatztag nach Satz 4 (bei Ersatz gibt das Modell
  `some false`, siehe `sonstigerFeiertag_kvErsatz`) und das Fest des örtlichen Kirchenpatrons in Vorarlberg sind es nicht (`none`/Parameter).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 161 bis 163 LAG (Nachtruhe, Ruhepause, Wochenend- und Feiertagsruhe) | `nachtruhe_verkuerzung_ausgleich`, `nachtruhe_ausgleich_summe`, `ruhepause_ohne_teilung_gdw`, `wochenendruhe_grenzen`, `schicht_ok_gdw`, `schicht_grenzen`, `istFeiertagImLand_ohne_zusatz`, `feiertage_wie_arg`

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
    (Lesart, Annahme 2); sonst verletzt.
    @key 20011524/p161/abs1, 20011524/p161/abs3/satz1, 20011524/p161/abs3/satz2 -/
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
    `pausen` sind die Längen der Pausen in Minuten.
    @key 20011524/p162/t1/satz1, 20011524/p162/t1/satz2, 20011524/p162/t1/satz3 -/
def ruhepauseGenuegt (tagesarbeitszeitMinuten : Nat) (teilungErlaubt : Bool) (pausen : List Nat) : Bool :=
  decide (tagesarbeitszeitMinuten ≤ 360) || pausen.any (fun p => decide (30 ≤ p)) ||
    (teilungErlaubt && decide (2 ≤ (pausen.filter (fun p => decide (15 ≤ p))).length))

/-- Allaussage (§ 162 Satz 1 und 2, **Lesart** ohne Zusammenzählung, Refs #927): Auch mit erlaubter Teilung nach Satz 2 genügen weder eine
    Pause unter 30 Minuten noch eine einzige Pause von mindestens 15 Minuten, solange nicht zwei Pausen von mindestens 15 Minuten
    vorliegen. Der Satz entfaltet `ruhepauseGenuegt` (ausgewiesen als Entfaltung): Die Lesart ohne Zusammenzählung steckt in der Definition, nicht im Beweis. Beispiel neun Stunden, Pausen 20 und 10 Minuten: genügt weder ohne noch mit Teilung. -/
theorem ruhepause_keine_zusammenzaehlung (t : Nat) (b : Bool) (pausen : List Nat)
    (h30 : ∀ p ∈ pausen, p < 30) (h15 : (pausen.filter (fun p => decide (15 ≤ p))).length < 2) (ht : 360 < t) :
    ruhepauseGenuegt t b pausen = false := by
  have h1 : pausen.any (fun p => decide (30 ≤ p)) = false := by
    simp only [List.any_eq_false]
    intro p hp
    have := h30 p hp
    simp; omega
  have h2 : decide (2 ≤ (pausen.filter (fun p => decide (15 ≤ p))).length) = false := by
    simp; omega
  have h3 : decide (t ≤ 360) = false := by simp; omega
  simp [ruhepauseGenuegt, h1, h2, h3]

example : ruhepauseGenuegt 540 false [20, 10] = false ∧ ruhepauseGenuegt 540 true [20, 10] = false := by decide

/-- Die andere Lesart (nicht die des Modells): Kürzere Pausen werden zusammengezählt, und eine Summe von mindestens 30 Minuten
    genügt. Sie steht hier nur, um den Unterschied zu zeigen. Das Modell `ruhepauseGenuegt` hält es mit der Einzelpause. -/
def ruhepauseGenuegtSumme (tagesarbeitszeitMinuten : Nat) (teilungErlaubt : Bool) (pausen : List Nat) : Bool :=
  ruhepauseGenuegt tagesarbeitszeitMinuten teilungErlaubt pausen ||
    decide (30 ≤ pausen.foldl (fun summe p => summe + p) 0)

/-- Gegenbeispiel für die andere Lesart: Bei neun Stunden Tagesarbeitszeit und Pausen von 20 und 10 Minuten (zusammen 30) genügt es
    nach der Lesart mit Zusammenzählung, nach der Lesart des Modells nicht (weder ohne noch mit erlaubter Teilung); eine einzige Pause
    von 30 Minuten genügt in beiden Lesarten. Der Rechtssatz RS0102995 und § 162 LAG entscheiden das nicht (siehe oben, ‚Stand der
    Suche‘); gezeigt wird nur, worauf die Antwort der Frage zu 20 und 10 Minuten im Fragenmodul `AustrianLawLean.Fragen.LandarbeitsG` beruht. -/
theorem ruhepause_lesart_summe_unterschied :
    ruhepauseGenuegt 540 false [20, 10] = false ∧ ruhepauseGenuegtSumme 540 false [20, 10] = true ∧
    ruhepauseGenuegt 540 false [30] = true ∧ ruhepauseGenuegtSumme 540 false [30] = true := by
  decide

/-- Befund (§ 162, beidseitig): Bei sechs Stunden (360 Minuten) ist keine Pause nötig, bei 361 Minuten ohne Pause nicht mehr ausreichend;
    30 Minuten genügen, 29 nicht; zwei Pausen zu 15 Minuten genügen nur bei erlaubter Teilung, 14 und 15 nicht. -/
theorem ruhepause_grenze :
    ruhepauseGenuegt 360 false [] = true ∧ ruhepauseGenuegt 361 false [] = false ∧
    ruhepauseGenuegt 480 false [30] = true ∧ ruhepauseGenuegt 480 false [29] = false ∧
    ruhepauseGenuegt 480 true [15, 15] = true ∧ ruhepauseGenuegt 480 false [15, 15] = false ∧
    ruhepauseGenuegt 480 true [15, 14] = false := by decide

/-- Allaussage (§ 162 Satz 1, ohne Teilung nach Satz 2; Satz 3 ist nicht modelliert): Die Ruhepause genügt genau dann, wenn die Tagesarbeitszeit
    sechs Stunden nicht übersteigt oder eine einzelne Pause mindestens 30 Minuten dauert. **Lesart:** mehrere kürzere Pausen werden nicht
    zusammengezählt (der Wortlaut „eine Ruhepause von mindestens einer halben Stunde“ nennt eine Pause; Rechtsprechung dazu: keine gefunden, siehe Dateikopf). -/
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
    genügt »keine Pause« nie. -/
theorem ruhepause_ohne_pause_gdw (t : Nat) (b : Bool) : ruhepauseGenuegt t b [] = true ↔ t ≤ 360 := by
  simp [ruhepauseGenuegt]

/-- Beispiel (Anwendung der Allaussagen): Bei neun Stunden (540 Minuten) Tagesarbeitszeit genügen zwei Pausen zu 15 Minuten ohne erlaubte Teilung
    nicht (keine einzelne Pause von 30 Minuten), mit erlaubter Teilung (Satz 2) schon; eine einzelne Pause von 45 Minuten genügt immer. -/
example : ruhepauseGenuegt 540 false [15, 15] = false ∧ ruhepauseGenuegt 540 true [15, 15] = true ∧
    ruhepauseGenuegt 540 false [45] = true ∧ ruhepauseGenuegt 540 true [45] = true := by decide

/-- § 163 Abs 1 LAG: Wochenendruhe: ununterbrochen 36 Stunden, in die der Sonntag fällt, beginnend spätestens am Samstag um 18 Uhr
    (`beginnSamstagMinute`: Minuten seit Mitternacht, 18 Uhr = 1080).
    @key 20011524/p163/abs1/satz1, 20011524/p163/abs1/satz2 -/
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
    sagt „zu fallen“, nicht »ganz«): Beginnt eine Ruhezeit von genau 36 Stunden spätestens Samstag um 18 Uhr (`b` in Minuten seit Samstag
    0 Uhr, Sonntag also von Minute 1440 bis 2880), so liegt der ganze Sonntag darin genau dann, wenn sie frühestens Samstag um 12 Uhr
    (Minute 720) beginnt. Eine 36-stündige Ruhe ab Samstag 6 Uhr deckt nur die ersten 18 Stunden des Sonntags (bis 24 Uhr fehlen 6), obwohl sie vor der Grenze von 18 Uhr beginnt
    (das Modell fragt deshalb `sonntagEnthalten` getrennt, es folgt nicht aus Dauer und Beginn). -/
theorem wochenendruhe_36h_deckt_sonntag (b : Nat) (hb : b ≤ 1080) :
    (b ≤ 1440 ∧ 2880 ≤ b + 36 * 60) ↔ 720 ≤ b := by omega

/-- Beispiel (Anwendung): Beginn Samstag 12 Uhr (720) bis Sonntag 24 Uhr passt genau; ein Beginn um 11.59 Uhr (719) lässt die letzte Minute
    des Sonntags aus; Beginn Samstag 18 Uhr (1080) erfüllt die Frist und deckt den Sonntag. -/
example : (720 ≤ 1440 ∧ 2880 ≤ 720 + 36 * 60) ∧ ¬ (2880 ≤ 719 + 36 * 60) ∧ (1080 ≤ 1440 ∧ 2880 ≤ 1080 + 36 * 60) := by decide

/-- § 163 Abs 2 LAG: Wochenruhe: ununterbrochen 36 Stunden, die einen ganzen Wochentag einschließen.
    @key 20011524/p163/abs2/satz1, 20011524/p163/abs2/satz2 -/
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
    keinen Beginn zwischen 0 und 6 Uhr).
    @key 20011524/p163/abs8/satz1, 20011524/p163/abs8/satz2 -/
def feiertagsruheGewaehrt (dauerStunden : Nat) : Bool := decide (24 ≤ dauerStunden)

/-- Befund (§ 163 Abs 8, beidseitig): 24 Stunden genügen, 23 nicht. -/
theorem feiertagsruhe_grenze : feiertagsruheGewaehrt 24 = true ∧ feiertagsruheGewaehrt 23 = false := by decide

/-- § 163 Abs 7 LAG: Ist der Tag ein Feiertag im Sinne des LAG? Dieselben dreizehn Tage wie § 7 Abs 2 ARG (Wortlaut beider Normen
    verglichen): Delegation an `ARG.Feiertage.istFeiertag`. `false` heißt nur: nicht in der Liste des Abs 7; ein „sonstiger Feiertag“ eines Landes nach Abs 8 Satz 3 ist damit nicht erfasst; dafür `istFeiertagImLand`.
    @key 20011524/p163/abs7 -/
def istFeiertag (d : Datum) : Bool := ARG.Feiertage.istFeiertag d

/-- Befund (§ 163 Abs 7, Definitionsgleichung der Delegation, kein eigener Befund): Das LAG und das ARG kennen im Jahr dieselben Feiertage. -/
theorem feiertage_wie_arg (d : Datum) : istFeiertag d = ARG.Feiertage.istFeiertag d := rfl

/-- Befund (§ 163 Abs 7 und 9): Der Karfreitag 2027 (26. März) ist kein Feiertag, der Ostermontag 2027 (29. März), der 1. Mai und der
    26. Dezember schon; Beispiele aller Ausgänge. -/
theorem karfreitag_kein_feiertag_lag :
    istFeiertag ⟨2027, 3, 26⟩ = false ∧ istFeiertag ⟨2027, 3, 29⟩ = true ∧ istFeiertag ⟨2027, 5, 1⟩ = true ∧
    istFeiertag ⟨2027, 12, 26⟩ = true ∧ istFeiertag ⟨2027, 12, 27⟩ = false := by decide

/-- Review PR #925: Die dreizehn Feiertage des § 163 Abs 7 LAG im Jahr 2027 (1. Jänner, 6. Jänner, Ostermontag 29. März, 1. Mai, Christi Himmelfahrt
    6. Mai, Pfingstmontag 17. Mai, Fronleichnam 27. Mai, 15. August, 26. Oktober, 1. November, 8. Dezember, 25. und 26. Dezember) sind alle Feiertage im Modell,
    und im ganzen Jahr 2027 gibt es genau diese dreizehn (beidseitig; die Delegation an `ARG.Feiertage.istFeiertag` ist kein eigener Beweis der Liste, siehe oben,
    der Satz stellt aber den Wortlaut des Abs 7 für ein Jahr gegen das Modell). -/
theorem feiertage_abs7_2027 :
    [⟨2027, 1, 1⟩, ⟨2027, 1, 6⟩, ⟨2027, 3, 29⟩, ⟨2027, 5, 1⟩, ⟨2027, 5, 6⟩, ⟨2027, 5, 17⟩, ⟨2027, 5, 27⟩, ⟨2027, 8, 15⟩,
      ⟨2027, 10, 26⟩, ⟨2027, 11, 1⟩, ⟨2027, 12, 8⟩, ⟨2027, 12, 25⟩, ⟨2027, 12, 26⟩].all istFeiertag = true ∧
    ((List.range 365).filter fun i => istFeiertag (Datum.plusTage ⟨2027, 1, 1⟩ i)).length = 13 := by
  decide +kernel

/-- § 163 Abs 8 Satz 3 LAG: Ist der Tag ein „sonstiger Feiertag“, der in den Landarbeitsordnungen (Ausführungsgesetzen zum LAG 1984) bis 31. 12. 2019
    vorgesehen war und im Bundesland aufrecht bleibt? Burgenland 11. 11., Kärnten 19. 3. und 10. 10., Niederösterreich 15. 11., Oberösterreich 29. 6.,
    Steiermark 19. 3. und 29. 6.; Salzburg, Tirol, Wien keine (Quellen im Dateikopf). Vorarlberg: „das Fest des örtlichen Kirchenpatrones“
    steht nicht als Datum im Gesetz, daher `none` („weiß das Modell nicht“) statt `some false`. `kvErsatz`: Der Kollektivvertrag hat
    nach Satz 4 anstelle der sonstigen Feiertage einen Ersatz festgelegt; dann gilt der Tag nicht mehr (Lesart des Wortlauts „anstelle“; der Ersatztag ist nicht modelliert).
    @key 20011524/p163/abs8/satz3, 20011524/p163/abs8/satz4 -/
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

/-- Allaussage (§ 163 Abs 8 Satz 3, ausgewiesen: entfaltet `sonstigerFeiertag`; Review PR #925): Ohne Ersatz durch Kollektivvertrag ist ein Tag in
    Burgenland, Kärnten, Niederösterreich, Oberösterreich und Steiermark genau dann ein sonstiger Feiertag, wenn **Monat und Tag** beide zu einem
    der oben genannten Daten passen (nicht schon der Monat oder schon der Tag allein), und in Wien, Salzburg und Tirol nie. -/
theorem sonstigerFeiertag_tabelle (d : Datum) :
    (sonstigerFeiertag .burgenland false d = some true ↔ d.monat = 11 ∧ d.tag = 11) ∧
    (sonstigerFeiertag .kaernten false d = some true ↔ (d.monat = 3 ∧ d.tag = 19) ∨ (d.monat = 10 ∧ d.tag = 10)) ∧
    (sonstigerFeiertag .niederoesterreich false d = some true ↔ d.monat = 11 ∧ d.tag = 15) ∧
    (sonstigerFeiertag .oberoesterreich false d = some true ↔ d.monat = 6 ∧ d.tag = 29) ∧
    (sonstigerFeiertag .steiermark false d = some true ↔ (d.monat = 3 ∧ d.tag = 19) ∨ (d.monat = 6 ∧ d.tag = 29)) ∧
    (∀ l, (l = .wien ∨ l = .salzburg ∨ l = .tirol) → sonstigerFeiertag l false d = some false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [sonstigerFeiertag]
  · simp [sonstigerFeiertag]
  · simp [sonstigerFeiertag]
  · simp [sonstigerFeiertag]
  · simp [sonstigerFeiertag]
  · intro l hl; rcases hl with rfl | rfl | rfl <;> simp [sonstigerFeiertag]

/-- Beispiel zu `sonstigerFeiertag_tabelle` (Nachbartage, keine Feiertage nach Abs 7): Im Burgenland ist weder der 12. November noch der 11. Oktober 2027
    ein Feiertag; in der Steiermark weder der 20. März noch der 30. Juni noch der 11. November; in Kärnten weder der 10. November noch der 11. Oktober. -/
example :
    istFeiertagImLand .burgenland false ⟨2027, 11, 12⟩ = some false ∧ istFeiertagImLand .burgenland false ⟨2027, 10, 11⟩ = some false ∧
    istFeiertagImLand .steiermark false ⟨2027, 3, 20⟩ = some false ∧ istFeiertagImLand .steiermark false ⟨2027, 6, 30⟩ = some false ∧
    istFeiertagImLand .steiermark false ⟨2027, 11, 11⟩ = some false ∧
    istFeiertagImLand .kaernten false ⟨2027, 11, 10⟩ = some false ∧ istFeiertagImLand .kaernten false ⟨2027, 10, 11⟩ = some false := by decide

/-- Allaussage (§ 163 Abs 7 und 8 Satz 3): Ein Feiertag nach Abs 7 gilt in jedem Bundesland und mit jedem Kollektivvertrag als Feiertag
    (`some true`); ein Kollektivvertrags-Ersatz nach Satz 4 betrifft nur die sonstigen Feiertage. -/
theorem istFeiertagImLand_abs7 (l : Bundesland) (k : Bool) (d : Datum) (h : istFeiertag d = true) :
    istFeiertagImLand l k d = some true := by simp [istFeiertagImLand, h]

/-- Allaussage (§ 163 Abs 8 Satz 4, Lesart „anstelle“ wie bei `sonstigerFeiertag`): Mit Ersatz durch Kollektivvertrag gibt es in keinem Bundesland und
    an keinem Tag einen sonstigen Feiertag; das Modell antwortet auch für Vorarlberg eindeutig `some false`. -/
theorem sonstigerFeiertag_kvErsatz (l : Bundesland) (d : Datum) : sonstigerFeiertag l true d = some false := by
  cases l <;> simp [sonstigerFeiertag]

/-- Allaussage (§ 163 Abs 7 und 8 Satz 3, Befund zu Issue #180): In Wien, Salzburg und Tirol enthalten die Landarbeitsordnungen keinen Feiertag
    über Abs 7 hinaus (Quellen im Dateikopf); dort ist ein Tag im Modell für jedes Datum und jeden Kollektivvertrag genau dann Feiertag,
    wenn er nach Abs 7 einer ist. Aussage über das Modell: Die Karfreitagsregelung (etwa § 61 Abs 1 Wr. LAO; ob sie fortgilt, ist offen,
    siehe Kopf) ist nicht modelliert, am Karfreitag antwortet das Modell `some false`. -/
theorem istFeiertagImLand_ohne_zusatz (l : Bundesland) (k : Bool) (d : Datum)
    (hl : l = .wien ∨ l = .salzburg ∨ l = .tirol) : istFeiertagImLand l k d = some (istFeiertag d) := by
  rcases hl with rfl | rfl | rfl <;> cases k <;> cases h : istFeiertag d <;> simp [istFeiertagImLand, sonstigerFeiertag, h]

/-- Allaussage (Aussage über das Modell, nicht über das Recht): Außer in Vorarlberg (Kirchenpatrons-Fest, Ort nicht modelliert) antwortet `istFeiertagImLand` für jedes
    Datum eindeutig, nie mit »weiß das Modell nicht« (`none`). -/
theorem istFeiertagImLand_bestimmt (l : Bundesland) (k : Bool) (d : Datum) (hl : l ≠ .vorarlberg) :
    (istFeiertagImLand l k d).isSome = true := by
  cases h : istFeiertag d <;> cases l <;> cases k <;> simp_all [istFeiertagImLand, sonstigerFeiertag]

/-- Prüfung an den Jahren 2027 bis 2056 (kein Beweis für alle Jahre, nur `decide` über diese 30 Jahre): Keiner der fünf fest datierten
    sonstigen Feiertage der Länder (19. 3., 29. 6., 10. 10., 11. 11., 15. 11.) fällt auf einen Feiertag nach Abs 7; die Reihenfolge der
    Prüfung in `istFeiertagImLand` (zuerst Abs 7, dann Land) ändert in diesen Jahren daher nichts. -/
theorem sonstige_nie_abs7_2027_bis_2056 :
    (List.range 30).all (fun i => [(3, 19), (6, 29), (10, 10), (11, 11), (11, 15)].all fun (m, t) =>
      !(istFeiertag ⟨2027 + i, m, t⟩)) = true := by decide

/-- Beispiele zu `ruhepause_weitere_pause_schadet_nicht`, `schicht_ok_monoton`, `schicht_36_genuegt`, `istFeiertagImLand_abs7` und
    `istFeiertagImLand_bestimmt`: Eine Pause von 45 Minuten genügt auch mit einer weiteren Pause von 10 Minuten davor; mit erlaubter
    Teilung genügen 10, 15 und 15 Minuten. Der Plan 24, 24, 48, 48 bleibt mit 30 statt 24 Stunden in der ersten Woche genügend; 36, 40,
    36 und 50 Stunden genügen immer. Der 25. Dezember 2027 ist in Kärnten auch mit Ersatz durch Kollektivvertrag ein Feiertag; der
    19. März 2027 ist in der Steiermark ohne Ersatz ein Feiertag, das Modell antwortet bestimmt. -/
example :
    ruhepauseGenuegt 540 false [10, 45] = true ∧ ruhepauseGenuegt 540 true [10, 15, 15] = true ∧
    schichtRuheOk [30, 24, 48, 48] = true ∧ schichtRuheOk [36, 40, 36, 50] = true ∧
    istFeiertagImLand .kaernten true ⟨2027, 12, 25⟩ = some true ∧
    istFeiertagImLand .steiermark false ⟨2027, 3, 19⟩ = some true := by decide

end AustrianLawLean.LAG.Ruhezeit
