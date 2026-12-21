import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Allgemeine Gemeindeordnung (K-AGO): Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Allgemeine Gemeindeordnung - K-AGO, LGBl. Nr. 66/1998, Gesetzesnummer 10000276, Fassung vom
21. Dezember 2026, CC BY 4.0. Die Bestimmungen (Dokumentnummern `LKT…`):

* **§ 35 Abs 2** (`LKT40017179`): „Die Einberufung zu den Sitzungen ist den Mitgliedern des Gemeinderates unter
  schriftlicher Bekanntgabe der Tagesordnung mindestens eine Woche, in dringenden Fällen mindestens 24 Stunden vor der
  Sitzung gegen Nachweis zuzustellen.“ Abs 1 Satz 2: „… wenn ein Mitglied des Gemeindevorstandes oder wenigstens ein
  Viertel der Mitglieder des Gemeinderates dies unter Vorschlag der Tagesordnung verlangen.“ Satz 3: „Die Sitzung
  ist innerhalb von drei Wochen anzuberaumen.“
* **§ 37 Abs 1** (`LKT40009141`): „Der Gemeinderat ist – sofern die Gesetze nicht anderes bestimmen – beschlußfähig, wenn
  mit dem Bürgermeister oder seinem Stellvertreter mindestens zwei Drittel seiner Mitglieder anwesend sind.“ Abs 2
  zweiter Satz: „Bei dieser Sitzung ist der Gemeinderat beschlußfähig, wenn mindestens die Hälfte seiner Mitglieder
  einschließlich des Bürgermeisters oder seines Stellvertreters anwesend ist; in der Einberufung ist darauf hinzuweisen.“
* **§ 39 Abs 1 und 2** (`LKT40015699`): „Für einen Beschluß ist – sofern die Gesetze nicht anderes bestimmen – die
  einfache Mehrheit der in beschlußfähiger Anzahl anwesenden Mitglieder des Gemeinderates erforderlich.“ Abs 2: „Stimmenthaltung
  und Erklärungen, weder zuzustimmen noch abzulehnen, gelten als Ablehnung.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Norm ‚AGO Krnt 1998 §37‘ (VwGH): 0 Treffer; Suchworte ‚Allgemeine Gemeindeordnung beschlußfähig zwei Drittel‘: drei Treffer zu Jagd- und Anliegerbeitragsrecht, nicht einschlägig; Index ‚Gemeindeordnung Kärnten‘ mit ‚Gemeinderat Sitzung Einberufung‘: ein Treffer (VwGH 19. 9. 2023, Wahlanfechtung, Art 141 B-VG), nicht einschlägig. Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).
Mit der RIS-Schreibweise ‚GdO Allg Krnt 1998 §35‘ (VwGH, abgefragt am 21. Dezember 2026) finden sich zwei Rechtssätze, beide gelesen. VwGH 6. 2. 2024, Ra 2022/06/0218 (ECLI:AT:VWGH:2024:RA2022060218.L01): ein unter dem Vorsitz eines befangenen (Vize)Bürgermeisters gefasster Beschluss hat »zufolge der in § 35 Abs. 4 Krnt Allg GdO 1998 enthaltenen Anordnung keine rechtliche Wirkung« (Wortlaut des Rechtssatzes; Befangenheit nach § 40 und Vorsitzführung sind hier nicht modelliert). VwGH 8. 11. 2023, Ro 2022/03/0054 (ECLI:AT:VWGH:2023:RO2022030054.J05; §§ 35, 37, 39 genannt): zur Anwendbarkeit der K-AGO auf Beschlüsse nach dem Jagdgesetz, ohne Aussage zu Fristen oder Beschlussfähigkeit. Zu den modellierten Lesarten (Gleichstand, Zählung der Fristen) keine Entscheidung gefunden; das ist kein Beleg, dass es keine gibt.

## Befunde

* **Eine Woche Vorlauf ist die Regel; 24 Stunden nur in dringenden Fällen (`vorlauf_woche`).** Zwischen 24 Stunden und
  einer Woche entscheidet die Dringlichkeit, und die ist eine Wertung, also `offen`.
* **Zwei Drittel anwesend mit dem Bürgermeister, sonst nicht beschlussfähig (`beschlussfaehig_ohne_vorsitz`).** Fehlt der
  Bürgermeister oder sein Stellvertreter, ist der Gemeinderat nicht beschlussfähig, auch wenn zwei Drittel da sind.
* **Die zweite Sitzung braucht nur die Hälfte (`zweite_sitzung_leichter`).** Sie ist ausdrücklich in der Einberufung
  anzukündigen. Das Modell prüft die Ankündigung nicht.
* **Gleichstand ist nie angenommen (`beschluss_gleichstand_abgelehnt`).** Stimmenthaltung wirkt wie Nein. Der Text regelt den
  Gleichstand in Kärnten nicht ausdrücklich; das Ergebnis folgt aus der einfachen Mehrheit (mehr als die Hälfte), Lesart.

## Nicht modelliert

* § 35 Abs 1 Satz 1 (Sitzungen mindestens viermal im Jahr) und Satz 2 (Verlangen durch ein Mitglied des
  Gemeindevorstandes): nur das Viertel der Mitglieder des Gemeinderates ist als Schwelle modelliert.
* § 35 Abs 2 Satz 2 bis 5 (Ausdruck, Ersatzzustellung, Ersatzmitglieder, Kundmachung an Amtstafel und im Internet).
* § 35 Abs 3 und 4 (Vorsitz bei Befangenheit, Nichtigkeit): nicht Gegenstand dieses Moduls.
* § 37 Abs 3 und 5 (Befangenheit, Beschlussunfähigkeit wegen Befangenheit; § 40): die Zahl der nicht befangenen Mitglieder
  ist als Eingabe nicht modelliert.
* § 39 Abs 3 (Verstoß gegen Abs 1 und 2 führt zur Anwendung des § 35 Abs 4).
* Die Frist „innerhalb von drei Wochen“ bei Verlangen wird nicht gerechnet, nicht als
  Fristende; das Modell rechnet kein Fristende aus.

## Lesarten

* „mindestens eine Woche, in dringenden Fällen mindestens 24 Stunden vor der Sitzung“ (§ 35 Abs 2) ist in Stunden gezählt (eine
  Woche sind 168 Stunden). Wer nach Kalendertagen zählt, kommt bei 168 Stunden und mehr zum selben Ergebnis `ja`; darunter sagt das
  Modell nie `ja`, sondern `offen` (ab 24 Stunden) oder `nein` (unter 24 Stunden, in jeder Zählweise).
* Fällt der Tag, an dem die Einberufung spätestens zugestellt sein muss, auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine
  Verschiebung an. Das Modell verschiebt nicht; ob eine Verschiebung gilt, ist nicht entschieden (offene Frage, keine Rechtsprechung
  dazu gefunden).

-/

-- Modultabelle: §§ 35 Abs 2, 37 Abs 1 und 2, 39 Abs 1 und 2 K-AGO (Kärnten) | `vorlauf_woche`, `zweite_sitzung_leichter`, `KtnAGO.Gemeinderat.beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.KtnAGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 35 Abs 2: Zustellung mindestens eine Woche (168 Stunden) vor der Sitzung; in dringenden Fällen mindestens
24 Stunden. Der Vorlauf ist in Stunden gezählt. `ja`: eine Woche, `offen`: nur mit Dringlichkeit, die als
Wertung nicht feststeht, `nein`: unter 24 Stunden. -/
def vorlauf (stunden : Nat) : Wertung :=
  if 168 ≤ stunden then .ja else if 24 ≤ stunden then .offen else .nein

/-- § 37 Abs 1: beschlussfähig mit dem Bürgermeister oder seinem Stellvertreter und mindestens zwei Dritteln
der Mitglieder. Die Anwesenheit des Vorsitzes ist eine Tatsache (Eingabe). -/
def beschlussfaehig (anwesend mitglieder : Nat) (vorsitzAnwesend : Bool) : Bool :=
  vorsitzAnwesend && mindestensZweiDrittel anwesend mitglieder

/-- § 37 Abs 2 zweiter Satz: zweite Sitzung, beschlussfähig mit mindestens der Hälfte einschließlich des Vorsitzes. -/
def beschlussfaehigZweiteSitzung (anwesend mitglieder : Nat) (vorsitzAnwesend : Bool) : Bool :=
  vorsitzAnwesend && mindestensHaelfte anwesend mitglieder

/-- § 35 Abs 1: das Verlangen eines Viertels der Mitglieder des Gemeinderates (Schwelle; das Verlangen durch ein
Mitglied des Gemeindevorstandes ist nicht modelliert). -/
def viertelErreicht (verlangende mitglieder : Nat) : Bool := mindestensEinTeil 4 verlangende mitglieder

/-- § 39 Abs 1 und 2: einfache Mehrheit der anwesenden Mitglieder, Stimmenthaltung zählt als Nein. `ja` sind die
Zustimmungen, `anwesend` alle anwesenden Mitglieder. Ein Beschluss braucht „die einfache Mehrheit“; die Lesart
‚mehr als die Hälfte‘ ist im Dateikopf begründet. -/
def beschluss (ja anwesend : Nat) : Ergebnis := einfacheMehrheit ja anwesend

/-! ## Vorlauf -/

/-- Beispiel: eine Woche Vorlauf reicht; mit 167 Stunden (eine Stunde weniger) ist es nicht mehr sicher die Regel. -/
example : vorlauf 168 = .ja ∧ vorlauf 167 = .offen := by decide

/-- Grenzen der Dringlichkeit: 24 Stunden sind noch offen (mit Dringlichkeit), 23 Stunden nicht mehr. -/
theorem vorlauf_grenze_dringlich : vorlauf 24 = .offen ∧ vorlauf 23 = .nein := by decide

/-- Ab 168 Stunden (einer Woche) ist der Vorlauf für jede Stundenzahl ausreichend: die Dringlichkeit spielt dort keine Rolle. -/
theorem vorlauf_ab_woche (stunden : Nat) (h : 168 ≤ stunden) : vorlauf stunden = .ja := by
  simp [vorlauf, h]

/-- Lesart: „eine Woche“ ist als 168 Stunden gezählt; ob Wochenende oder Feiertag am Stichtag etwas verschieben, regelt der Text nicht (nicht gerechnet). Grenze der Woche: 168 Stunden sind `ja`, 167 nicht mehr (Zahlenbeispiel; Allsatz: `vorlauf_ab_woche`). -/
theorem vorlauf_woche : vorlauf 168 = .ja ∧ vorlauf 167 ≠ .ja := by decide

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, Bürgermeister dabei, sieben Anwesende sind beschlussfähig; sechs nicht. -/
example : beschlussfaehig 7 10 true = true ∧ beschlussfaehig 6 10 true = false := by decide

/-- Der Vorsitz muss anwesend sein, auch wenn genug Mitglieder da sind. -/
example : beschlussfaehig 10 10 false = false ∧ beschlussfaehig 10 10 true = true := by decide

/-- Zweite Sitzung: die Hälfte reicht; bei fünf von zehn ist sie erreicht, bei vier nicht. -/
example : beschlussfaehigZweiteSitzung 5 10 true = true ∧ beschlussfaehigZweiteSitzung 4 10 true = false := by
  decide

/-- Ohne den Bürgermeister oder seinen Stellvertreter ist der Gemeinderat in der ersten Sitzung nicht beschlussfähig, für jede Anwesenheit. -/
theorem beschlussfaehig_ohne_vorsitz (a m : Nat) : beschlussfaehig a m false = false := by
  simp [beschlussfaehig]

/-- Die zweite Sitzung ist keine Ausnahme vom Vorsitz: ohne Bürgermeister ist sie auch nicht beschlussfähig. -/
theorem zweite_sitzung_ohne_vorsitz (a m : Nat) : beschlussfaehigZweiteSitzung a m false = false := by
  simp [beschlussfaehigZweiteSitzung]

/-- Zweite Sitzung leichter als die erste: wer in der ersten Sitzung beschlussfähig war, ist es in der zweiten
ebenfalls (`zweite_sitzung_leichter`). -/
theorem zweite_sitzung_leichter (a m : Nat) (v : Bool) :
    beschlussfaehig a m v = true → beschlussfaehigZweiteSitzung a m v = true := by
  unfold beschlussfaehig beschlussfaehigZweiteSitzung
  intro h
  cases v with
  | false => simp at h
  | true =>
    simp only [Bool.true_and] at h ⊢
    exact zweiDrittel_stark_genug a m h

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Stimmenthaltung zählt als Nein: drei Ja bei sechs Anwesenden (drei Nein oder Enthaltung) reichen nicht. -/
example : beschluss 3 6 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen: bei jeder geraden Zahl Anwesender und genau halber Zustimmung wird der
Antrag abgelehnt (`beschluss_gleichstand_abgelehnt`). -/
theorem beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  exact einfacheMehrheit_gleichstand n

/-- Keine Mehrheit ohne Zustimmung der Mehrheit der Anwesenden: wer weniger als die Hälfte hat, verliert. -/
theorem beschluss_ohne_mehrheit (ja anwesend : Nat) (h : 2 * ja ≤ anwesend) :
    beschluss ja anwesend = .abgelehnt := by
  unfold beschluss einfacheMehrheit mehrAlsHaelfte
  have : ¬ (2 * ja > anwesend) := by omega
  have hm : ¬ (anwesend < ja) := by omega
  simp [this, hm]

/-- Grenze des Verlangens (1/4 der Mitglieder): bei 8 Mitgliedern reichen 2, 1 nicht. -/
example : viertelErreicht 2 8 = true ∧ viertelErreicht 1 8 = false := by decide

end AustrianLawLean.KtnAGO.Gemeinderat
