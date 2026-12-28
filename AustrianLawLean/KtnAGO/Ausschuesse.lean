import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.KtnAGO.Vorstand

/-!
# Kärntner Allgemeine Gemeindeordnung: Ausschüsse, Kontrollausschuss und Übertragung an den Gemeindevorstand

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Allgemeine Gemeindeordnung - K-AGO, Gesetzesnummer 10000276, Fassung vom
28. Dezember 2026, CC BY 4.0: § 26 (`LKT40010151`, ab 1. April 2015, im RIS befristet bis 28. Februar 2027), § 34
(`LKT40017178`, ab 1. Jänner 2023).

Zitate (wörtlich, Auszüge):

* **§ 26 Abs 1:** „Ein Ausschuss muss mindestens drei Mitglieder haben. Ist danach eine Gemeinderatspartei, die Anspruch auf
  Vertretung im Gemeindevorstand hat (§ 24 Abs. 1), in einem Ausschuss nicht vertreten, ist der Ausschuss – mit Ausnahme des
  Kontrollausschusses – jedenfalls um ein Mitglied dieser Gemeinderatspartei zu erweitern. Während der Amtsperiode des
  Gemeinderates darf eine Veränderung der festgesetzten Ausschüsse und eine Verringerung der Zahl der Mitglieder der Ausschüsse
  nur dann vorgenommen werden, wenn die von der Veränderung betroffenen anspruchsberechtigten Gemeinderatsparteien zustimmen.“
* **§ 26 Abs 2:** „Die Zahl der Mitglieder des Kontrollausschusses hat der Zahl der Mitglieder des Gemeindevorstandes
  (§ 22 Abs. 1) zu entsprechen. Ist danach eine Gemeinderatspartei mit mindestens zwei Mitgliedern nicht im Kontrollausschuss
  vertreten, ist sie berechtigt, ein weiteres Mitglied des Kontrollausschusses namhaft zu machen.“
* **§ 26 Abs 3:** „die Gemeinderatspartei, der der Bürgermeister anzurechnen ist (§ 24 Abs. 1), hat in keinem Fall Anspruch auf
  die Erstattung eines Wahlvorschlages für den Obmann des Kontrollausschusses, es sei denn, dass nur eine einzige
  Gemeinderatspartei vertreten ist.“
* **§ 26 Abs 4:** „Der stärksten im Gemeindevorstand nicht vertretenen Gemeinderatspartei steht das Recht auf Einbringung des
  Wahlvorschlages für den Obmann des Kontrollausschusses (Abs. 3) dann zu, wenn sie im Gemeinderat mit mindestens zwei
  Mitgliedern vertreten ist.“ Bei mehreren: weniger Stimmen, dann Los.
* **§ 26 Abs 5:** geht es „auf diejenige Gemeinderatspartei über (Abs. 3), auf die der geringste Anteil an der Verwaltung
  aufgeteilt wurde“.
* **§ 26 Abs 5a:** „Kommt das Recht auf Erstattung des Wahlvorschlages für den Obmann des Kontrollausschusses nach Abs. 3 bis 5
  einer Gemeinderatspartei zu, die im Gemeinderat nur mit zwei Mitgliedern vertreten ist und der auch das Recht auf die
  Erstattung eines Wahlvorschlages für ein Mitglied (Ersatzmitglied) des Gemeindevorstandes zukommt, so geht das Recht“ auf jene
  Partei über, „die im Gemeinderat mit mehr als einem Mitglied, nicht aber im Gemeindevorstand vertreten ist. Sind alle
  Gemeinderatsparteien im Gemeindevorstand vertreten, so kommt das Recht“ der mit zwei oder mehr Mitgliedern vertretenen Partei
  mit dem geringsten Anteil an der Verwaltung zu.
* **§ 26 Abs 5b:** erste Sitzung „erst nach der Wahl von mindestens mehr als der Hälfte der Ausschußmitglieder“.
* **§ 26 Abs 8:** Nachwahlen „innerhalb von acht Wochen“.
* **§ 34 Abs 4:** „Die Übertragung darf sich nicht auf Aufgaben erstrecken, mit denen Mittelverwendungen für die Gemeinde
  verbunden sind, die im Einzelfall fünf Prozent der Summe des Abschnittes 92 „Öffentliche Abgaben“ der Finanzierungsrechnung
  gemäß Anlage 2 der VRV 2015 des zweitvorangegangenen Finanzjahres übersteigt, oder für die im Voranschlag keine Bedeckung
  vorgesehen ist.“
* **§ 34 Abs 6:** nicht übertragbar sind genehmigungspflichtige Darlehen und Leasingverträge, die Übernahme von Haftungen, die
  Veräußerung und die dingliche Belastung von unbeweglichem Gemeindevermögen.

## Geltungsbeginn

§ 26 gilt in der gelesenen Fassung seit 1. April 2015 und nach dem RIS bis 28. Februar 2027: Die Änderungen der Abs 2 bis 5a und
des § 26a durch LGBl. Nr. 104/2022 treten nach dessen Art. IV Abs 2 erst ‚mit Beginn der auf die Kundmachung dieses Gesetzes
folgenden Amtsperiode des Gemeinderates‘ in Kraft. Die künftige Fassung ist nicht modelliert; für Tage ab dem 1. März 2027 antworten die
Funktionen zu § 26 mit Stichtag mit `none`, auch zu Absätzen, die sich nicht ändern; die Regeln ohne Stichtag gelten nur für die
gelesene Fassung. **Annahme:** Seit der Kundmachung von LGBl. Nr. 104/2022
wurde in der Gemeinde kein Gemeinderat gesondert neu gewählt; sonst gilt dort schon die neue Fassung. § 34: ab 1. Jänner 2023. Frühere Fassungen wurden nicht verglichen.

## Rechtsprechung

Abfragen wie in `KtnAGO/Mandate.lean` (28. Dezember 2026), dazu § 34 bei VwGH, VfGH und LVwG: zu § 26 kein Rechtssatz.

* VwGH 29. 1. 2021, Ra 2018/05/0218 (`ECLI:AT:VWGH:2021:RA2018050218.L02`): Die Wahrnehmung der Parteienrechte der Gemeinde ist
  eine nichtbehördliche Aufgabe des eigenen Wirkungsbereiches des Gemeinderates (§ 34 Abs 2), die nach § 34 Abs 4 dem
  Gemeindevorstand übertragen werden kann; nach der dort angewendeten Geschäftsordnung war er für die Beschwerde zuständig. Das ist
  mit `uebertragbar` vereinbar.
* Die übrigen Treffer zu § 34 (VwGH zu den Abs 1 und 2; LVwG Kärnten, etwa KLVwG-712/10/2021 zur Vertretung bei
  Rechtsmitteln nach Abs 2) entscheiden nichts zu den hier modellierten Abs 4 und 6.

## Befunde

* § 26 Abs 5a nennt für einen Fall niemanden: Das Recht kommt nach Abs 5 einer im Vorstand vertretenen Partei mit zwei Mandaten zu,
  es gibt aber eine nicht im Vorstand vertretene Partei mit nur einem Mandat. Satz 1 findet dann keinen Empfänger, Satz 2 setzt
  voraus, dass alle Parteien im Vorstand vertreten sind (`luecke_abs5a`). Gegenlesart: Ohne Empfänger bleibt das Recht bei der
  Partei nach Abs 5.

## Lesarten

* **„Stärkste“ Partei (Abs 4):** die mit den meisten Mandaten.
* **Anteil an der Verwaltung (Abs 5):** als Rang eingegeben (kleiner ist weniger); Abs 5 Satz 2 sagt, wie er zu bilden ist.
* **Abs 5a Satz 2** kann an den Fall des Satzes 1 anschließen oder für sich stehen (dann verlöre auch eine Partei mit einem Mandat
  das Recht an eine mit zwei oder mehr). Gehen die Lesarten auseinander oder trifft ein Gleichstand auf die Regel des Abs 5a, ist
  das Ergebnis `lesartenOffen`.
* **Mehrere Empfänger nach Abs 5a Satz 1:** Der Satz nennt „jene“ Partei in der Einzahl; gibt es mehrere, ist das Ergebnis
  `nichtGeregelt`.
* **Acht Wochen:** 56 Tage, Fristende an freien Tagen wie in `GemeindeOrdnung.Sitzungsfristen`.
* **Fünf Prozent:** „übersteigt“, genau fünf Prozent sind noch übertragbar.

## Nicht modelliert

* § 26 Abs 2a (Obmänner der übrigen Ausschüsse nach dem Verhältniswahlrecht), Abs 3 Satz 2 (Verweis auf § 24), Abs 6, 7, 9 bis 11a,
  13, 14 und § 26a.
* § 34 Abs 1 bis 3, 5, 7, 8 (Zuständigkeit, Richtlinien, Straßenpolizei, besondere Aufgaben); ob und auf welchen Betrag die
  Geschäftsordnung die Obergrenze herabsetzt (Abs 4 letzter Satz), ist eine Eingabe.
-/

-- Modultabelle: §§ 26, 34 Abs 4 und 6 K-AGO (Ausschüsse, Obmann des Kontrollausschusses, Übertragung) | `nie_buergermeisterpartei`, `luecke_abs5a`, `abs6_nie`

namespace AustrianLawLean.KtnAGO.Ausschuesse

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.KtnAGO.Vorstand

def beginn26 : Datum := ⟨2015, 4, 1⟩
def ende26 : Datum := ⟨2027, 2, 28⟩
def beginn34 : Datum := ⟨2023, 1, 1⟩

/-- Die Antwort nur im Geltungszeitraum der gelesenen Fassung des § 26. -/
def in26 {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le beginn26 stichtag && Datum.le stichtag ende26 then some x else none

example : in26 ⟨2027, 2, 28⟩ 1 = some 1 ∧ in26 ⟨2027, 3, 1⟩ 1 = none ∧ in26 ⟨2015, 3, 31⟩ 1 = none := by decide +kernel

/-! ## Größe (§ 26 Abs 1 und 2) -/

/-- § 26 Abs 1: mindestens drei Mitglieder. -/
def groesseZulaessig (stichtag : Datum) (n : Nat) : Option Bool := in26 stichtag (decide (3 ≤ n))

/-- § 26 Abs 1: anspruchsberechtigte Parteien, die im Ausschuss nicht vertreten sind. -/
def nichtVertreten (anspruch vertreten : List Nat) : List Nat := anspruch.filter (fun p => !vertreten.contains p)

/-- § 26 Abs 1: Erweiterung um je ein Mitglied dieser Parteien; der Kontrollausschuss ist ausgenommen. -/
def erweiterung (kontrollausschuss : Bool) (anspruch vertreten : List Nat) : List Nat :=
  if kontrollausschuss then [] else nichtVertreten anspruch vertreten

/-- § 26 Abs 1: Ist der betrachtete Ausschuss nicht der Kontrollausschuss, so ist nach der Erweiterung jede anspruchsberechtigte
Partei in ihm vertreten. -/
theorem nach_erweiterung_vertreten (anspruch vertreten : List Nat) (p : Nat) (h : p ∈ anspruch) :
    p ∈ vertreten ++ erweiterung false anspruch vertreten := by
  by_cases hv : p ∈ vertreten
  · exact List.mem_append_left _ hv
  · refine List.mem_append_right _ ?_
    simp [erweiterung, nichtVertreten, h, hv]

example : erweiterung false [1, 2, 3] [1] = [2, 3] ∧ erweiterung true [1, 2, 3] [1] = [] := by decide

/-- § 26 Abs 2: Zahl der Mitglieder des Kontrollausschusses ist die Gesamtzahl des Gemeindevorstandes nach § 22 Abs 1;
`some none`, wenn die Staffel die Gemeinderatsgröße nicht nennt. -/
def kontrollGroesse (stichtag : Datum) (gemeinderaete : Nat) : Option (Option Nat) :=
  (in26 stichtag (vorstandsgroesse stichtag gemeinderaete)).getD none

example : kontrollGroesse ⟨2026, 6, 1⟩ 23 = some (some 6) ∧ kontrollGroesse ⟨2027, 3, 1⟩ 23 = none := by decide +kernel

/-- § 26 Abs 2 Satz 3: Eine Partei mit mindestens zwei Mitgliedern, die nicht vertreten ist, darf ein weiteres Mitglied nennen. -/
def weiteresKontrollmitglied (stichtag : Datum) (mandate : Nat) (vertreten : Bool) : Option Bool :=
  in26 stichtag (decide (2 ≤ mandate) && !vertreten)

example : weiteresKontrollmitglied ⟨2026, 6, 1⟩ 2 false = some true ∧ weiteresKontrollmitglied ⟨2026, 6, 1⟩ 1 false = some false ∧
    weiteresKontrollmitglied ⟨2026, 6, 1⟩ 5 true = some false ∧ weiteresKontrollmitglied ⟨2027, 3, 1⟩ 2 false = none := by
  decide +kernel

/-- § 26 Abs 1 Satz 4: Veränderung oder Verringerung während der Amtsperiode nur mit Zustimmung aller betroffenen
anspruchsberechtigten Parteien. Geprüft ist nur diese notwendige Bedingung („nur dann, wenn“). -/
def veraenderungZulaessig (betroffen zustimmend : List Nat) : Bool := betroffen.all zustimmend.contains

example : veraenderungZulaessig [1, 2] [2, 1, 3] = true ∧ veraenderungZulaessig [1, 2] [1] = false ∧
    veraenderungZulaessig [] [] = true := by decide

/-! ## Obmann des Kontrollausschusses (§ 26 Abs 3 bis 5a) -/

structure Partei where
  id : Nat
  mandate : Nat
  /-- Stimmen bei der Gemeinderatswahl. -/
  stimmen : Nat
  imVorstand : Bool
  /-- Recht auf Wahlvorschlag für ein Vorstandsmitglied (Ersatzmitglied), Abs 5a. -/
  vorstandsanspruch : Bool
  /-- Rang des Anteils an der Verwaltung, kleiner ist weniger. -/
  anteil : Nat
  /-- Der Bürgermeister ist dieser Partei anzurechnen. -/
  buergermeisterpartei : Bool
  deriving DecidableEq, Repr

inductive Ergebnis where
  | zusteht (id : Nat)
  /-- Gleichstand, das Los entscheidet zwischen diesen Parteien. -/
  | los (ids : List Nat)
  | nichtGeregelt
  /-- Die Lesarten des Abs 5a führen zu verschiedenen Parteien. -/
  | lesartenOffen
  deriving DecidableEq, Repr

/-- Die Parteien mit dem kleinsten Schlüssel. -/
def kleinste (s : Partei → Nat) (l : List Partei) : List Partei := l.filter (fun p => l.all (fun q => decide (s p ≤ s q)))

/-- Eine Partei steht fest, mehrere gehen ins Los, keine ist nicht geregelt. -/
def entscheide : List Partei → Ergebnis
  | [] => .nichtGeregelt
  | [p] => .zusteht p.id
  | l => .los (l.map (·.id))

/-- § 26 Abs 4: die stärksten nicht im Vorstand vertretenen Parteien mit mindestens zwei Mandaten, ohne die
Bürgermeisterpartei (Abs 3). -/
def kandidatenAbs4 (ps : List Partei) : List Partei :=
  (kleinste (fun p => (ps.map (·.mandate)).sum - p.mandate) (ps.filter (fun p => !p.imVorstand))).filter
    (fun p => decide (2 ≤ p.mandate) && !p.buergermeisterpartei)

/-- § 26 Abs 4 letzter Satz: unter den Berechtigten weniger Stimmen. -/
def nachStimmen (l : List Partei) : List Partei := kleinste (·.stimmen) l

/-- § 26 Abs 5: die im Vorstand vertretene Partei mit dem geringsten Anteil, ohne die Bürgermeisterpartei. -/
def kandidatenAbs5 (ps : List Partei) : List Partei :=
  nachStimmen (kleinste (·.anteil) (ps.filter (fun p => p.imVorstand && !p.buergermeisterpartei)))

/-- § 26 Abs 3 bis 5: vor der Regel des Abs 5a. -/
def vorlaeufig (ps : List Partei) : List Partei :=
  match nachStimmen (kandidatenAbs4 ps) with
  | [] => kandidatenAbs5 ps
  | l => l

/-- § 26 Abs 5a auf die eine vorläufig berechtigte Partei `p`. -/
def abs5a (ps : List Partei) (p : Partei) : Ergebnis :=
  if p.mandate = 2 ∧ p.vorstandsanspruch then
    match ps.filter (fun q => !q.imVorstand && decide (1 < q.mandate) && !q.buergermeisterpartei && decide (q.id ≠ p.id)) with
    | [q] => .zusteht q.id
    | _ :: _ :: _ => .nichtGeregelt
    | [] =>
      if ps.all (·.imVorstand) then
        entscheide (nachStimmen (kleinste (·.anteil) (ps.filter (fun q => decide (2 ≤ q.mandate) && !q.buergermeisterpartei))))
      else .nichtGeregelt
  else if ps.all (·.imVorstand) && decide (p.mandate < 2) &&
      ps.any (fun q => decide (2 ≤ q.mandate) && !q.buergermeisterpartei) then .lesartenOffen
  else .zusteht p.id

/-- § 26 Abs 3 bis 5a: Wem steht der Wahlvorschlag für den Obmann des Kontrollausschusses zu? Gibt es nur eine Partei, dieser. -/
def obmann (stichtag : Datum) (ps : List Partei) : Option Ergebnis :=
  in26 stichtag
    (match ps with
     | [p] => .zusteht p.id
     | _ =>
       match vorlaeufig ps with
       | [p] => abs5a ps p
       | l => if l.all (fun p => abs5a ps p == .zusteht p.id) then entscheide l else .lesartenOffen)

/-- Beispieldaten: Bürgermeisterpartei 1, Partei 2 im Vorstand, Partei 3 nicht im Vorstand. -/
def beispielParteien : List Partei :=
  [⟨1, 10, 900, true, true, 3, true⟩, ⟨2, 6, 600, true, true, 2, false⟩, ⟨3, 3, 300, false, false, 0, false⟩]

/-- Die nicht vertretene Partei 3 hat mindestens zwei Mandate: sie erhält den Obmann. -/
example : obmann ⟨2026, 6, 1⟩ beispielParteien = some (.zusteht 3) := by decide +kernel

/-- Sind alle vertreten, erhält die Partei mit dem geringsten Anteil (ohne Bürgermeisterpartei) den Obmann. -/
example : obmann ⟨2026, 6, 1⟩ [⟨1, 10, 900, true, true, 3, true⟩, ⟨2, 6, 600, true, true, 2, false⟩,
    ⟨3, 3, 300, true, true, 1, false⟩] = some (.zusteht 3) := by decide +kernel

/-- Zwei gleich starke nicht vertretene Parteien: die mit weniger Stimmen; bei gleichen Stimmen das Los. -/
example : obmann ⟨2026, 6, 1⟩ [⟨1, 10, 900, true, true, 1, true⟩, ⟨2, 3, 310, false, false, 0, false⟩,
      ⟨3, 3, 300, false, false, 0, false⟩] = some (.zusteht 3) ∧
    obmann ⟨2026, 6, 1⟩ [⟨1, 10, 900, true, true, 1, true⟩, ⟨2, 3, 300, false, false, 0, false⟩,
      ⟨3, 3, 300, false, false, 0, false⟩] = some (.los [2, 3]) := by decide +kernel

/-- Befund: Partei 2 (zwei Mandate, im Vorstand) bekommt das Recht nach Abs 5, Partei 3 (ein Mandat) ist nicht vertreten:
Abs 5a nennt niemanden. -/
theorem luecke_abs5a :
    obmann ⟨2026, 6, 1⟩ [⟨1, 10, 900, true, true, 2, true⟩, ⟨2, 2, 200, true, true, 1, false⟩,
      ⟨3, 1, 90, false, false, 0, false⟩] = some .nichtGeregelt := by decide +kernel

/-- Abs 5a Satz 1: Hat die nicht vertretene Partei mit zwei Mandaten selbst den Anspruch auf einen Vorstandssitz, geht das Recht
an die andere nicht vertretene Partei mit mehr als einem Mandat. -/
example : obmann ⟨2026, 6, 1⟩ [⟨1, 10, 900, true, true, 1, true⟩, ⟨2, 2, 200, false, true, 0, false⟩,
    ⟨3, 2, 210, false, false, 0, false⟩] = some (.zusteht 3) := by decide +kernel

/-- Alle vertreten, der geringste Anteil bei einer Partei mit einem Mandat: Die Lesarten des Abs 5a Satz 2 gehen auseinander. -/
example : obmann ⟨2026, 6, 1⟩ [⟨1, 10, 900, true, true, 3, true⟩, ⟨2, 6, 600, true, true, 2, false⟩,
    ⟨3, 1, 90, true, true, 1, false⟩] = some .lesartenOffen := by decide +kernel

theorem mem_kleinste (s : Partei → Nat) (l : List Partei) (p : Partei) (h : p ∈ kleinste s l) : p ∈ l :=
  (List.mem_filter.mp h).1

theorem entscheide_mem (l : List Partei) (i : Nat) (h : entscheide l = .zusteht i) : ∃ p ∈ l, p.id = i := by
  match l, h with
  | [p], h => exact ⟨p, by simp, by simpa [entscheide] using h⟩

theorem vorlaeufig_ohne_bgm (ps : List Partei) (p : Partei) (h : p ∈ vorlaeufig ps) :
    p ∈ ps ∧ p.buergermeisterpartei = false := by
  unfold vorlaeufig at h
  split at h
  · unfold kandidatenAbs5 nachStimmen at h
    have := List.mem_filter.mp (mem_kleinste _ _ _ (mem_kleinste _ _ _ h))
    simp at this
    exact ⟨this.1, this.2.2⟩
  · unfold nachStimmen at h
    have h4 := mem_kleinste _ _ _ h
    unfold kandidatenAbs4 at h4
    obtain ⟨h1, h2⟩ := List.mem_filter.mp h4
    have h3 := (List.mem_filter.mp (mem_kleinste _ _ _ h1)).1
    simp at h2
    exact ⟨h3, h2.2⟩

theorem abs5a_ohne_bgm (ps : List Partei) (p : Partei) (i : Nat) (hps : p ∈ ps) (hb : p.buergermeisterpartei = false)
    (h : abs5a ps p = .zusteht i) : ∃ q ∈ ps, q.id = i ∧ q.buergermeisterpartei = false := by
  unfold abs5a at h
  split at h
  · split at h
    · rename_i q hq
      have hmq : q ∈ ps.filter (fun q => !q.imVorstand && decide (1 < q.mandate) && !q.buergermeisterpartei &&
          decide (q.id ≠ p.id)) := by rw [hq]; simp
      obtain ⟨hq1, hq2⟩ := List.mem_filter.mp hmq
      simp at hq2
      exact ⟨q, hq1, by simpa using h, hq2.1.2⟩
    · simp at h
    · split at h
      · obtain ⟨q, hq, hqi⟩ := entscheide_mem _ _ h
        unfold nachStimmen at hq
        have := List.mem_filter.mp (mem_kleinste _ _ _ (mem_kleinste _ _ _ hq))
        simp at this
        exact ⟨q, this.1, hqi, this.2.2⟩
      · simp at h
  · split at h
    · simp at h
    · exact ⟨p, hps, by simpa using h, hb⟩

/-- § 26 Abs 3 letzter Halbsatz: Sind mehrere Parteien im Gemeinderat, erhält die Bürgermeisterpartei den Wahlvorschlag in
keinem Fall. Für jede Parteienliste mit mindestens zwei Einträgen: Wird der Wahlvorschlag einer Partei zugeschrieben, ist es eine
andere (die Ausgänge mit Los oder offener Lesart schreiben ihn keiner zu). -/
theorem nie_buergermeisterpartei (t : Datum) (ps : List Partei) (i : Nat) (hn : 2 ≤ ps.length)
    (h : obmann t ps = some (.zusteht i)) : ∃ p ∈ ps, p.id = i ∧ p.buergermeisterpartei = false := by
  unfold obmann in26 at h
  split at h
  · simp only [Option.some.injEq] at h
    split at h
    · simp at hn
    · split at h
      · rename_i p hp
        have hm : p ∈ vorlaeufig ps := by rw [hp]; simp
        obtain ⟨hps, hb⟩ := vorlaeufig_ohne_bgm ps p hm
        exact abs5a_ohne_bgm ps p i hps hb h
      · by_cases hz : ((vorlaeufig ps).all fun p => abs5a ps p == Ergebnis.zusteht p.id) = true
        · rw [ite_eq_left hz] at h
          obtain ⟨p, hp, hpi⟩ := entscheide_mem _ _ h
          obtain ⟨hps, hb⟩ := vorlaeufig_ohne_bgm ps p hp
          exact ⟨p, hps, hpi, hb⟩
        · rw [ite_eq_right hz] at h
          simp at h
  · simp at h

/-- Anwendung: Im Beispiel gehört der Obmann keiner Bürgermeisterpartei. -/
example : ∃ p ∈ beispielParteien, p.id = 3 ∧ p.buergermeisterpartei = false :=
  nie_buergermeisterpartei ⟨2026, 6, 1⟩ beispielParteien 3 (by decide) (by decide +kernel)

/-! ## Erste Sitzung, Nachwahl, Ende der Mitgliedschaft (§ 26 Abs 5b, 8, 12) -/

/-- § 26 Abs 5b: erste Einberufung erst, wenn mehr als die Hälfte der Mitglieder gewählt ist. Geprüft ist nur diese notwendige
Bedingung. -/
def ersteSitzungZulaessig (stichtag : Datum) (gewaehlt mitglieder : Nat) : Option Bool :=
  in26 stichtag (decide (mitglieder < 2 * gewaehlt ∧ gewaehlt ≤ mitglieder))

example : ersteSitzungZulaessig ⟨2026, 6, 1⟩ 3 5 = some true ∧ ersteSitzungZulaessig ⟨2026, 6, 1⟩ 3 6 = some false ∧
    ersteSitzungZulaessig ⟨2026, 6, 1⟩ 4 6 = some true := by decide +kernel

/-- § 26 Abs 8: Nachwahl innerhalb von acht Wochen nach dem Ende des Amtes. -/
def nachwahlRechtzeitig (ende wahl : Datum) : Option Wertung := in26 ende (binnenTagen ende wahl 56)

example : nachwahlRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 29⟩ = some .ja ∧ nachwahlRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 30⟩ = some .nein := by
  decide +kernel

/-- § 26 Abs 12: Gründe für das Ende des Amtes eines Ausschussmitgliedes. -/
def amtEndetImAusschuss (mandatVerloren verzichtet abberufen verstorben : Bool) : Bool :=
  mandatVerloren || verzichtet || abberufen || verstorben

example : amtEndetImAusschuss false false false false = false ∧ amtEndetImAusschuss true false false false = true := by decide

/-! ## Übertragung an den Gemeindevorstand (§ 34 Abs 4 bis 6) -/

/-- § 34 Abs 6: die nie übertragbaren Angelegenheiten, sonst eine andere. -/
inductive Angelegenheit where
  /-- Darlehen oder Leasing mit Genehmigungspflicht der Landesregierung (Z 1). -/
  | genehmigungspflichtigesDarlehen
  | haftung
  /-- Veräußerung von unbeweglichem Gemeindevermögen (Z 3). -/
  | veraeusserungLiegenschaft
  /-- Dingliche Belastung von unbeweglichem Gemeindevermögen (Z 4). -/
  | dinglicheBelastung
  | sonstige
  deriving DecidableEq, Repr

structure Aufgabe where
  art : Angelegenheit
  nichtbehoerdlich : Bool
  eigenerWirkungsbereich : Bool
  /-- Durch Gesetz einem anderen Organ übertragen. -/
  anderemOrganUebertragen : Bool
  /-- Mittelverwendung im Einzelfall in Cent. -/
  mittel : Nat
  /-- Summe des Abschnittes 92 im zweitvorangegangenen Finanzjahr in Cent. -/
  abgaben92 : Nat
  bedeckt : Bool
  /-- § 34 Abs 4 letzter Satz: von der Geschäftsordnung herabgesetzte Obergrenze je Einzelfall in Cent; `none`: nicht
  herabgesetzt. -/
  grenzeGeschaeftsordnung : Option Nat

/-- § 34 Abs 4 Satz 2: übersteigt fünf Prozent. -/
def ueberFuenfProzent (mittel abgaben : Nat) : Bool := decide (abgaben < 20 * mittel)

/-- § 34 Abs 4 und 6: Darf die Aufgabe dem Gemeindevorstand zur selbständigen Erledigung übertragen werden? `zweckmaessig` ist
die Wertung „im Interesse der Zweckmäßigkeit, Raschheit, Einfachheit und Kostenersparnis gelegen“. -/
def uebertragbar (stichtag : Datum) (a : Aufgabe) (zweckmaessig : Wertung) : Option Wertung :=
  seit beginn34 stichtag
    (if a.art = .sonstige && a.nichtbehoerdlich && a.eigenerWirkungsbereich && !a.anderemOrganUebertragen &&
        !ueberFuenfProzent a.mittel a.abgaben92 &&
        a.grenzeGeschaeftsordnung.all (fun g => decide (a.mittel ≤ g)) && a.bedeckt then zweckmaessig else .nein)

/-- § 34 Abs 6: Die vier genannten Angelegenheiten sind nie übertragbar, gleich wie klein die Summe ist. -/
theorem abs6_nie (t : Datum) (a : Aufgabe) (z : Wertung) (h : a.art ≠ .sonstige) : uebertragbar t a z ≠ some .ja := by
  unfold uebertragbar seit
  split <;> simp [h]

/-- Genau fünf Prozent gehen, ein Cent mehr nicht. -/
example : ueberFuenfProzent 50000 1000000 = false ∧ ueberFuenfProzent 50001 1000000 = true := by decide

/-- Beispieldaten: eine kleine, bedeckte, nichtbehördliche Aufgabe. -/
def musterAufgabe : Aufgabe := ⟨.sonstige, true, true, false, 40000, 1000000, true, none⟩

example : uebertragbar ⟨2026, 6, 1⟩ musterAufgabe .ja = some .ja ∧
    uebertragbar ⟨2026, 6, 1⟩ musterAufgabe .offen = some .offen ∧
    uebertragbar ⟨2026, 6, 1⟩ { musterAufgabe with bedeckt := false } .ja = some .nein ∧
    uebertragbar ⟨2026, 6, 1⟩ { musterAufgabe with art := .haftung } .ja = some .nein ∧
    uebertragbar ⟨2026, 6, 1⟩ { musterAufgabe with grenzeGeschaeftsordnung := some 30000 } .ja = some .nein ∧
    uebertragbar ⟨2022, 12, 31⟩ musterAufgabe .ja = none := by decide +kernel

end AustrianLawLean.KtnAGO.Ausschuesse
