import AustrianLawLean.SchBG.Hoehe
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Schülerbeihilfe während des Jahres: Erhöhung, Wegfall, Auszahlung, Meldung, Minderung (§§ 17 bis 20 SchBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`), Art. II § 17 (`NOR40153556`), § 18 (`NOR40136209`), § 19 (`NOR12121102`),
§ 20 (`NOR12121103`). Historisch zum Vergleich: § 17 (`NOR12121100`, `NOR40113330`), § 18 (`NOR40087597`).

Zitate:
* **§ 17 Abs 2 SchBG:** „Im Falle eines Anspruches auf Erhöhung der Beihilfe gebührt je ein zehntel der erhöhten
  Beihilfe für jeden auf den Eintritt des maßgeblichen Ereignisses folgenden Monat, wobei Monate, in denen der
  Unterricht weniger als die Hälfte des Monats umfaßt, nicht zu berücksichtigen sind. Für den betreffenden
  Zeitraum bereits gewährte Beihilfen gleicher Art sind anzurechnen.“
* **§ 18 Abs 2 Satz 1 SchBG:** „Die Beihilfen gemäß §§ 9, 11 und 11a gebühren bei Ableben des Schülers, Abbruch des
  einen Beihilfenanspruchs begründenden Schulbesuches sowie bei Wegfall der Voraussetzung des § 1a nur bis zum
  Ablauf jenes Monats, in dem eines der erwähnten Ereignisse eintritt.“
* **§ 18 Abs 5 SchBG:** „Die einem minderjährigen Schüler gebührenden Beihilfen sind dem Erziehungsberechtigten
  auszuzahlen, zu dessen Haushalt der Schüler gehört; mit der schriftlichen Zustimmung dieses
  Erziehungsberechtigten sind sie dem Schüler selbst oder der natürlichen oder juristischen Person auszuzahlen, bei
  der der Schüler wohnt.“
* **§ 19 SchBG:** „Sofern ein Ansuchen um Beihilfen gemäß §§ 9 und 11 gestellt worden ist, sind Sachverhalte, die
  eine Minderung der Beihilfe oder einen Entfall des Anspruches auf Grund des § 18 Abs. 2, eine Minderung der
  Beihilfe auf Grund des § 20 oder eine Rückzahlung gemäß § 21 Abs. 1 Z 3 begründen, unverzüglich zu melden.“
* **§ 20 SchBG:** „Wurde die Beihilfe auf Grund einer Schätzung gemäß § 3 Abs. 3 bis 5 oder gemäß § 17 wegen Aufgabe
  oder Einschränkung der Berufstätigkeit bewilligt und wurde wieder eine Berufstätigkeit aufgenommen oder die
  eingeschränkte Berufstätigkeit wieder ausgeweitet, ist die Beihilfe entsprechend zu mindern. § 17 Abs. 2 ist
  sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **BVwG 1. 8. 2024, I413 2296270-1** (ECLI:AT:BVWG:2024:I413.2296270.1.00, Verwaltungsgericht): Schulwechsel im
  Jänner von einer Schule für Sozialbetreuungsberufe an ein Gymnasium für Berufstätige als Abbruch nach § 18
  Abs 2; bei 1 250 Euro Schulbeihilfe bleiben 625 Euro (`abbruch_i413`).
* **BVwG 10. 5. 2022, W203 2232967-2** (ECLI:AT:BVWG:2022:W203.2232967.2.00): Abbruch mit Ende des Wintersemesters;
  die Heimbeihilfe für März bis Juni ist zurückzufordern.
* **BVwG 1. 8. 2019, W227 2167869-1** (ECLI:AT:BVWG:2019:W227.2167869.1.00): Wechsel aus einem Anschlusslehrgang
  einer Waldorfschule an ein Gymnasium für Berufstätige im Februar war **kein** Abbruch des den Anspruch
  begründenden Schulbesuchs.
* **BVwG 20. 2. 2025, I415 2296271-1** (ECLI:AT:BVWG:2025:I415.2296271.1.00): ebenso kein Abbruch beim Wechsel von
  einer Handelsakademie an ein Gymnasium für Berufstätige, weil das Bildungsziel Reifeprüfung gleich bleibt.
  Ob ein Wechsel ein Abbruch ist, entscheidet daher der Aufrufer, bevor er `Ereignis.abbruch` wählt.
* Abfragen vom 25. 12. 2026 (`"SchBeihG 1983 §17"`, `§18`, `§20`, VwGH): kein Rechtssatz.

## Befunde

* **Wegfall und später Antrag wirken zusammen (`zehntel_ohne_ereignis`, `zehntel_antrag_und_abbruch`):** Ohne
  Ereignis rechnet das Modell wie `SchBG/Hoehe.lean`; bei spätem Antrag und Abbruch bleiben nur die Monate vom
  Antrag bis zum Ereignis.
* **§ 19 verlangt für eine nachträglich höhere Unterhaltsleistung keine Meldung (`meldepflichtig_ohne_unterhalt`):** § 19
  nennt § 21 Abs 1 Z 3, nicht Z 4. Andere Pflichten, etwa die Wahrheitspflicht des § 15 Abs 4, bleiben unberührt.
* **Die Erhöhung kann eine Beihilfe nicht senken (`erhoehung_nie_negativ`):** Angerechnet wird höchstens bis null.

## Geltungsbeginn

§ 17 Abs 1 nennt die eingetragenen Partner seit 1. Jänner 2010 (§ 26 Abs 11); sein Satz 3 (Antrag nach
abweisendem Bescheid) gilt seit 1. September 2013 (§ 26 Abs 17). Die Halbjahres-Fünftel der Semester-Sonderformen
in § 18 Abs 2 gelten seit 1. September 2012 (§ 26 Abs 13 Z 1; davor: Schulen für Berufstätige). Die §§ 19 und 20
stehen in alter Fassung im RIS. `anlass`, `erhoehungBeantragbar` und `fuenftel` nehmen den Tag bzw. das Schuljahr und geben davor `none`; die übrigen
Funktionen rechnen die Fassung, die unter Fassung genannt ist.

## Nicht modelliert

* § 17 Abs 1: die Verweise auf § 3 Abs 3 und 4 und §§ 14 bis 16 (sinngemäß); die Höhe der erhöhten Beihilfe (Eingabe).
* § 17 Abs 2 an Semester-Sonderformen: Der Satz nennt nur Zehntel; das Modell rechnet dort nichts (`none`).
* § 18 Abs 1 (Überweisung unverzüglich nach Zuerkennung), Abs 4 (Auszahlungsmonat der besonderen Schulbeihilfe), Abs 3
  an Semester-Sonderformen (siehe `SchBG/Hoehe.lean`).
* § 20 „entsprechend zu mindern“: Wie hoch die neue Jahresbeihilfe ist, gibt das Modell nicht vor (Eingabe).

* @nicht-modelliert 10009531/art2p18/abs1: Überweisung nach Zuerkennung; das halbe Ausmaß je Halbjahr ist mit `fuenftel` nicht gerechnet.
* @nicht-modelliert 10009531/art2p18/abs4: Auszahlungsmonat der besonderen Schulbeihilfe, „möglichst“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 20 SchBG, BVwG I413 2296270-1 | `erhoehung_nie_negativ`, `abbruch_i413`, `meldepflichtig_ohne_unterhalt`

namespace AustrianLawLean.SchBG.Aenderung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open SchBG.Hoehe (Antrag gebuehrendeZehntel)

/-! ## Erhöhung während des Jahres (§ 17 Abs 1) -/

/-- Was das Einkommen vermindert hat (§ 17 Abs 1). -/
inductive Ereignisart where
  /-- Tod, schwere Erkrankung oder Pensionierung (Berentung) wegen Krankheit, Unfall oder Erreichung der
  Altersgrenze. -/
  | todKrankheitPension
  /-- Pensionierung aus einem anderen Grund. -/
  | pensionAndererGrund
  /-- Arbeitslosigkeit oder ein gleich schweres, von außen kommendes Ereignis. -/
  | arbeitslosigkeitOderGleichSchwer
  /-- Aufgabe oder Einschränkung der Berufstätigkeit durch den Schüler. -/
  | berufsaufgabeSchueler
  deriving DecidableEq, Repr

/-- Wen das Ereignis trifft. -/
inductive Person where
  /-- leiblicher Elternteil oder Wahlelternteil. -/
  | elternteil
  /-- Ehepartner des Schülers. -/
  | ehepartner
  /-- eingetragener Partner des Schülers. -/
  | eingetragenerPartner
  /-- der Schüler. -/
  | schueler
  /-- jemand anderer (etwa ein Großelternteil). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 17 Abs 1: Gehört das Ereignis bei dieser Person zu den Anlässen? `offen`, wo der Satz nicht sagt, wen die
Arbeitslosigkeit oder das gleich schwere Ereignis treffen muss, und die Person weder Elternteil noch Partner ist
(**Lesart**: bei Eltern und Partnern `ja`). Eine Pensionierung aus anderem Grund ist `offen`: Sie ist kein genannter
Anlass, kann aber ein gleich schweres, von außen kommendes Ereignis sein. Dasselbe gilt für Tod, Krankheit oder
Pensionierung einer nicht genannten Person (etwa die schwere Erkrankung des Schülers selbst). `none` vor dem 1. September 1988 (älteste
gelesene Fassung). -/
def anlass (a : Ereignisart) (p : Person) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨1988, 9, 1⟩ then none
  else
    let partnerAb2010 := !Datum.lt stichtag ⟨2010, 1, 1⟩
    some <| match a, p with
    | .todKrankheitPension, .elternteil => .ja
    | .todKrankheitPension, .ehepartner => .ja
    | .todKrankheitPension, .eingetragenerPartner => if partnerAb2010 then .ja else .offen
    | .todKrankheitPension, _ => .offen
    | .pensionAndererGrund, .elternteil => .offen
    | .pensionAndererGrund, .ehepartner => .offen
    | .pensionAndererGrund, .eingetragenerPartner => .offen
    | .pensionAndererGrund, _ => .offen
    | .arbeitslosigkeitOderGleichSchwer, .elternteil => .ja
    | .arbeitslosigkeitOderGleichSchwer, .ehepartner => .ja
    | .arbeitslosigkeitOderGleichSchwer, .eingetragenerPartner => if partnerAb2010 then .ja else .offen
    | .arbeitslosigkeitOderGleichSchwer, _ => .offen
    | .berufsaufgabeSchueler, .schueler => .ja
    | .berufsaufgabeSchueler, _ => .nein

/-- § 17 Abs 1: Kann die Erhöhung beantragt werden? Der Anlass muss passen und die Einkommensverminderung
wesentlich sein (Wertung), und es muss während des Schuljahres sein, für das angesucht wurde (`imSchuljahr`). Ist
der erste Antrag mangels Bedürftigkeit abgewiesen (`abgewiesen`), gibt es den Antrag ab dem Ereignis erst seit
1. September 2013 (Satz 3); davor gibt das Modell `none`.

@key 10009531/art2p17/abs1 -/
def erhoehungBeantragbar (a : Ereignisart) (p : Person) (wesentlich : Wertung) (imSchuljahr abgewiesen : Bool)
    (stichtag : Datum) : Option Wertung :=
  if abgewiesen && Datum.lt stichtag ⟨2013, 9, 1⟩ then none
  else (anlass a p stichtag).map fun w =>
    if imSchuljahr then Wertung.und w wesentlich else .nein

/-- **Satz:** Ohne wesentliche Verminderung gibt es für jeden Anlass keine Erhöhung. -/
theorem ohne_wesentliche_verminderung (a : Ereignisart) (p : Person) (i ab : Bool) (t : Datum) (w : Wertung)
    (h : erhoehungBeantragbar a p .nein i ab t = some w) : w = .nein := by
  unfold erhoehungBeantragbar at h
  split at h
  · cases h
  · cases hw : anlass a p t with
    | none => simp [hw] at h
    | some x =>
      cases i <;> cases x <;> simp [hw, Wertung.und] at h <;> exact h.symm

example : erhoehungBeantragbar .todKrankheitPension .elternteil .ja true true ⟨2026, 11, 3⟩ = some .ja := by decide
example : erhoehungBeantragbar .todKrankheitPension .elternteil .nein true false ⟨2026, 11, 3⟩ = some .nein :=
  by decide
example : erhoehungBeantragbar .todKrankheitPension .elternteil .ja false false ⟨2026, 11, 3⟩ = some .nein :=
  by decide
example : erhoehungBeantragbar .todKrankheitPension .sonstige .ja true false ⟨2026, 11, 3⟩ = some .offen := by decide
example : erhoehungBeantragbar .arbeitslosigkeitOderGleichSchwer .sonstige .ja true false ⟨2026, 11, 3⟩ =
    some .offen := by decide
/-- Pensionierung aus anderem Grund bleibt offen; vor dem 1. September 1988 keine Antwort. -/
example :
    erhoehungBeantragbar .pensionAndererGrund .elternteil .ja true false ⟨2026, 11, 3⟩ = some .offen ∧
    anlass .todKrankheitPension .elternteil ⟨1988, 8, 31⟩ = none ∧
    anlass .todKrankheitPension .elternteil ⟨1988, 9, 1⟩ = some .ja := by decide
example : erhoehungBeantragbar .berufsaufgabeSchueler .schueler .offen true false ⟨2026, 11, 3⟩ = some .offen := by
  decide
/-- Grenze 2010: am 31. Dezember 2009 ist der eingetragene Partner nicht genannt (`offen`), am 1. Jänner 2010 schon; Grenze 2013
für den Antrag nach Abweisung. -/
example :
    erhoehungBeantragbar .todKrankheitPension .eingetragenerPartner .ja true false ⟨2009, 12, 31⟩ = some .offen ∧
    erhoehungBeantragbar .todKrankheitPension .eingetragenerPartner .ja true false ⟨2010, 1, 1⟩ = some .ja ∧
    erhoehungBeantragbar .todKrankheitPension .elternteil .ja true true ⟨2013, 8, 31⟩ = none ∧
    erhoehungBeantragbar .todKrankheitPension .elternteil .ja true true ⟨2013, 9, 1⟩ = some .ja := by decide

/-! ## Höhe der Erhöhung (§ 17 Abs 2) -/

/-- Zählt ein Monat (`1` = September bis `10` = Juni) nach dem Ereignismonat? `halb m`: Der Unterricht umfasst
mindestens die Hälfte des Monats `m` (nur „weniger als die Hälfte“ schließt aus). -/
def monateNachEreignis (ereignis : Nat) (halb : Nat → Bool) : Nat :=
  ((List.range' 1 10).filter fun m => decide (ereignis < m) && halb m).length

/-- § 17 Abs 2: Nachzahlung in Cent: je ein Zehntel der erhöhten Jahresbeihilfe für jeden zählenden Monat nach dem
Ereignis, abzüglich der für diese Monate schon gewährten Beihilfe gleicher Art; nie unter null. An
Semester-Sonderformen `none` (der Satz nennt nur Zehntel).

@key 10009531/art2p17/abs2 -/
def erhoehungCent (semesterform : Bool) (erhoehtJahresEuro bereitsGewaehrtCent ereignis : Nat)
    (halb : Nat → Bool) : Option Nat :=
  if semesterform then none
  else some (erhoehtJahresEuro * 10 * monateNachEreignis ereignis halb - bereitsGewaehrtCent)

/-- Alle Monate mit genug Unterricht. -/
def alleMonate : Nat → Bool := fun _ => true

/-- **Satz:** Für jeden Jahresbetrag, jedes Ereignis und jede Monatsbelegung: Die Nachzahlung übersteigt nie neun
Zehntel, wenn das Ereignis im September oder später eintritt. -/
theorem erhoehung_hoechstens_neun_zehntel (e g k c : Nat) (halb : Nat → Bool) (hk : 1 ≤ k)
    (h : erhoehungCent false e g k halb = some c) : c ≤ e * 10 * 9 := by
  have hm : monateNachEreignis k halb ≤ 9 := by
    have h2 : (List.range' 1 10) = 1 :: List.range' 2 9 := by decide
    have h1 : decide (k < 1) = false := by simp; omega
    unfold monateNachEreignis
    rw [h2, List.filter_cons]
    simp only [h1, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
    exact Nat.le_trans (List.length_filter_le _ _) (by simp)
  simp only [erhoehungCent, Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at h
  subst h
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.mul_le_mul_left _ hm)

/-- **Ausgewiesen:** Die Anrechnung geht nie unter null. -/
theorem erhoehung_nie_negativ (e g k : Nat) (halb : Nat → Bool) (h : e * 10 * monateNachEreignis k halb ≤ g) :
    erhoehungCent false e g k halb = some 0 := by
  simp [erhoehungCent, Nat.sub_eq_zero_of_le h]

/-- **Beispiele:** Ereignis im Dezember (Monat 4), 2 000 Euro erhöhte Beihilfe: sechs Monate, 1 200 Euro. Fällt der
März (Monat 7) wegen zu wenig Unterricht weg, sind es fünf. Schon gewährte 700 Euro werden angerechnet. -/
theorem schbg_erhoehung_beispiele :
    erhoehungCent false 2000 0 4 alleMonate = some 120000 ∧
    erhoehungCent false 2000 0 4 (fun m => m != 7) = some 100000 ∧
    erhoehungCent false 2000 70000 4 alleMonate = some 50000 ∧
    erhoehungCent false 2000 0 10 alleMonate = some 0 ∧
    erhoehungCent true 2000 0 4 alleMonate = none := by decide +kernel

example : (200000 - 120000 : Nat) = 80000 := by decide
example : erhoehungCent false 2000 120000 4 alleMonate = some 0 :=
  erhoehung_nie_negativ 2000 120000 4 alleMonate (by decide)
example : (120000 : Nat) ≤ 2000 * 10 * 9 :=
  erhoehung_hoechstens_neun_zehntel 2000 0 4 120000 alleMonate (by decide) (by decide +kernel)

/-! ## Wegfall (§ 18 Abs 2) -/

/-- Die Ereignisse des § 18 Abs 2 Satz 1 und 2. -/
inductive Ereignis where
  | ableben
  /-- Abbruch des den Anspruch begründenden Schulbesuches. -/
  | abbruch
  /-- Wegfall der Voraussetzung des § 1a. -/
  | wegfall1a
  /-- Wegfall der Voraussetzungen des § 11 Abs 1 (trifft nur die Heim- und Fahrtkostenbeihilfe). -/
  | wegfall11
  deriving DecidableEq, Repr

/-- Die Beihilfenart. -/
inductive Beihilfenart where
  | schulbeihilfe
  | heimOderFahrtkosten
  deriving DecidableEq, Repr

/-- § 18 Abs 2 Satz 1 und 2: Beendet das Ereignis diese Beihilfe?

@key 10009531/art2p18/abs2/satz1-2 -/
def beendet : Ereignis → Beihilfenart → Bool
  | .wegfall11, .schulbeihilfe => false
  | _, _ => true

/-- **Satz:** Nur der Wegfall der Voraussetzungen des § 11 lässt die Schulbeihilfe unberührt. -/
theorem nur_wegfall11_laesst_schulbeihilfe (e : Ereignis) : beendet e .schulbeihilfe = false ↔ e = .wegfall11 := by
  cases e <;> simp [beendet]

example : beendet .wegfall11 .heimOderFahrtkosten = true ∧ beendet .abbruch .schulbeihilfe = true := by decide

/-- § 18 Abs 2 Satz 3 mit Abs 3: Zahl der Zehntel an einem Schuljahr (Monat `1` = September). `ende = none`: kein
Ereignis. Sonst zählen die Monate bis einschließlich des Ereignismonats, gekürzt um die Monate vor einem späten
Antrag. `ende = some 0` (Ereignis vor dem ersten Monat) gibt null.

@key 10009531/art2p18/abs2/satz3
@key 10009531/art2p18/abs3 -/
def zehntel (a : Antrag) (ende : Option Nat) : Nat :=
  match ende with
  | none => gebuehrendeZehntel a
  | some k => min 10 k - (10 - gebuehrendeZehntel a)

/-- **Satz:** Ohne Ereignis und bei Ereignis im Juni gilt die Rechnung des § 18 Abs 3 aus `SchBG/Hoehe.lean`. -/
theorem zehntel_ohne_ereignis (a : Antrag) : zehntel a (some 10) = zehntel a none := by
  have h : gebuehrendeZehntel a ≤ 10 := by
    cases a with
    | vorBeginn => simp [gebuehrendeZehntel]
    | imMonat k => simp only [gebuehrendeZehntel]; split <;> omega
  simp only [zehntel]; omega

/-- **Satz:** Ein früheres Ereignis bringt nie mehr Zehntel. -/
theorem schbg_frueher_nie_mehr (a : Antrag) (k l : Nat) (h : k ≤ l) : zehntel a (some k) ≤ zehntel a (some l) := by
  simp only [zehntel]; omega

/-- **Beispiele:** Abbruch im Jänner (Monat 5): fünf Zehntel. Antrag im Jänner und Abbruch im März (Monat 7): drei
(Jänner, Februar, März). Antrag im März und Abbruch im Jänner: nichts. -/
theorem zehntel_antrag_und_abbruch :
    zehntel .vorBeginn (some 5) = 5 ∧ zehntel (.imMonat 5) (some 7) = 3 ∧ zehntel (.imMonat 7) (some 5) = 0 ∧
    zehntel (.imMonat 5) none = 6 := by decide

example : zehntel (.imMonat 5) (some 10) = zehntel (.imMonat 5) none := zehntel_ohne_ereignis _
example : zehntel .vorBeginn (some 4) ≤ zehntel .vorBeginn (some 5) := schbg_frueher_nie_mehr _ 4 5 (by decide)

/-- § 18 Abs 2 Satz 3 an Semester-Sonderformen: Fünftel der Halbjahresbeihilfe für die Monate des Halbjahres bis
einschließlich des Ereignismonats (`k` = Monat im Halbjahr, 1 bis 5). `none` für Schuljahre vor 2012 (damals
„Schulen für Berufstätige“).

@key 10009531/art2p18/abs2/satz3 -/
def fuenftel (schuljahr k : Nat) : Option Nat := if schuljahr < 2012 then none else some (min 5 k)

example : fuenftel 2026 2 = some 2 ∧ fuenftel 2026 7 = some 5 ∧ fuenftel 2011 2 = none ∧
    fuenftel 2012 2 = some 2 := by decide

/-- Gebührender Betrag in Cent für eine Jahresbeihilfe in Euro bei `z` Zehnteln. -/
def cent (jahresEuro z : Nat) : Nat := jahresEuro * 10 * z

/-- **Rechtsprechung, BVwG I413 2296270-1** (ECLI:AT:BVWG:2024:I413.2296270.1.00): 1 250 Euro Schulbeihilfe,
Abbruch im Jänner: es bleiben 625 Euro. -/
theorem abbruch_i413 : cent 1250 (zehntel .vorBeginn (some 5)) = 62500 := by decide

/-! ## Auszahlung bei Minderjährigen (§ 18 Abs 5) -/

/-- Wohin eine Beihilfe eines Minderjährigen ausgezahlt wird. -/
inductive Empfaenger where
  | erziehungsberechtigtenImHaushalt
  /-- mit dessen schriftlicher Zustimmung: Schüler selbst oder die Person, bei der er wohnt. -/
  | schuelerOderQuartiergeber
  /-- für Volljährige sagt § 18 Abs 5 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 18 Abs 5.

@key 10009531/art2p18/abs5 -/
def empfaenger (minderjaehrig schriftlicheZustimmung : Bool) : Empfaenger :=
  if !minderjaehrig then .nichtGeregelt
  else if schriftlicheZustimmung then .schuelerOderQuartiergeber else .erziehungsberechtigtenImHaushalt

example : empfaenger true false = .erziehungsberechtigtenImHaushalt ∧
    empfaenger true true = .schuelerOderQuartiergeber ∧ empfaenger false true = .nichtGeregelt := by decide

/-! ## Meldepflicht (§ 19) -/

/-- Die Sachverhalte, nach denen § 19 oder § 21 fragt. -/
inductive Sachverhalt where
  /-- Minderung oder Entfall nach § 18 Abs 2. -/
  | nachPar18Abs2
  /-- Minderung nach § 20. -/
  | nachPar20
  /-- Rückzahlung nach § 21 Abs 1 Z 3 (geänderter Steuerbescheid). -/
  | steuerbescheidGeaendert
  /-- Rückzahlung nach § 21 Abs 1 Z 4 (nachträglich höhere Unterhaltsleistung). -/
  | unterhaltNachtraeglichHoeher
  deriving DecidableEq, Repr

/-- § 19: unverzüglich zu melden, wenn ein Ansuchen um Schul- oder Heimbeihilfe gestellt ist.

@key 10009531/art2p19 -/
def meldepflichtig (angesucht : Bool) (s : Sachverhalt) : Bool :=
  angesucht && (s != .unterhaltNachtraeglichHoeher)

/-- **Satz:** Die nachträglich höhere Unterhaltsleistung ist nie meldepflichtig nach § 19. -/
theorem meldepflichtig_ohne_unterhalt (a : Bool) : meldepflichtig a .unterhaltNachtraeglichHoeher = false := by
  cases a <;> rfl

example : meldepflichtig true .nachPar18Abs2 = true ∧ meldepflichtig true .nachPar20 = true ∧
    meldepflichtig true .steuerbescheidGeaendert = true ∧ meldepflichtig false .nachPar20 = false := by decide

/-! ## Minderung nach Schätzung (§ 20) -/

/-- Worauf die Bewilligung beruht. -/
inductive Grundlage where
  /-- Schätzung nach § 3 Abs 3 bis 5. -/
  | schaetzung
  /-- Erhöhung nach § 17. -/
  | erhoehung17
  /-- anders (etwa Steuerbescheid). -/
  | andere
  deriving DecidableEq, Repr

/-- § 20: Ist zu mindern? Die Berufstätigkeit muss wieder aufgenommen oder ausgeweitet sein, und die Beihilfe muss
auf einer Schätzung oder auf § 17 beruhen. Bei § 17 verlangt der Satz die Bewilligung wegen Aufgabe oder
Einschränkung der Berufstätigkeit. Ob dieser Zusatz auch für die Schätzung gilt, lässt der Satzbau offen; ohne ihn ist
die Schätzung darum `offen`.

@key 10009531/art2p20 -/
def minderungGeboten (g : Grundlage) (wegenBerufsaufgabe wiederBerufstaetig : Bool) : Wertung :=
  if !wiederBerufstaetig then .nein
  else match g with
    | .andere => .nein
    | .erhoehung17 => Wertung.ofBool wegenBerufsaufgabe
    | .schaetzung => if wegenBerufsaufgabe then .ja else .offen

/-- § 20 mit § 17 Abs 2 sinngemäß: Minderung in Cent: je ein Zehntel des Unterschieds zwischen bisheriger und
entsprechend geminderter Jahresbeihilfe für jeden zählenden Monat nach dem Monat der Wiederaufnahme (**Lesart** von
„sinngemäß“). An Semester-Sonderformen `none`.

@key 10009531/art2p20 -/
def minderungCent (semesterform : Bool) (bisherJahresEuro neuJahresEuro ereignis : Nat) (halb : Nat → Bool) :
    Option Nat :=
  if semesterform then none
  else some ((bisherJahresEuro - neuJahresEuro) * 10 * monateNachEreignis ereignis halb)

/-- **Beispiel:** 2 000 statt 1 400 Euro, Wiederaufnahme im Februar (Monat 6): vier Monate, 240 Euro. -/
theorem minderung_beispiel :
    minderungCent false 2000 1400 6 alleMonate = some 24000 ∧ minderungCent false 1400 2000 6 alleMonate = some 0 ∧
    minderungCent true 2000 1400 6 alleMonate = none := by decide +kernel

/-- **Satz:** Fest steht die Minderung genau, wenn die Grundlage passt und beide Umstände vorliegen. -/
theorem minderung_gdw (g : Grundlage) (a w : Bool) :
    minderungGeboten g a w = .ja ↔ g ≠ .andere ∧ a = true ∧ w = true := by
  cases g <;> cases a <;> cases w <;> simp [minderungGeboten, Wertung.ofBool]

example : minderungGeboten .schaetzung true true = .ja ∧ minderungGeboten .erhoehung17 true true = .ja ∧
    minderungGeboten .andere true true = .nein ∧ minderungGeboten .schaetzung false true = .offen ∧
    minderungGeboten .erhoehung17 false true = .nein ∧ minderungGeboten .schaetzung true false = .nein := by decide

end AustrianLawLean.SchBG.Aenderung
