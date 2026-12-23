import AustrianLawLean.Fischerei.Altersgrenze
import AustrianLawLean.TirFischG.Fischkarte

/-!
# Tiroler Fischereigesetz 2020: Versagung der Fischerkarte je Grund mit Dauer (§ 18) und Verlust der Fähigkeit (§ 62 Abs 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 22. Dezember 2026, § 16 (`LTI40050113`), § 18 (`LTI40045324`), § 62 (`LTI40045368`),
§ 65 (`LTI40046291`), § 66 (`LTI40045372`); Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 18 Abs 1 lit a:** „die wegen einer schwerwiegenden Übertretung oder wiederholter Übertretungen fischereirechtlicher
  Vorschriften bestraft wurden, zumindest für ein Jahr, längstens jedoch für drei Jahre, gerechnet vom Eintritt der
  Rechtskraft der zuletzt ergangenen Entscheidung“
* **§ 18 Abs 1 lit c:** „zumindest für ein Jahr, längstens jedoch für sechs Jahre, gerechnet vom Eintritt der Rechtskraft
  des Urteiles“ (lit d ebenso sechs Jahre ab Rechtskraft der Disziplinarentscheidung, lit e drei Jahre ab Rechtskraft der
  Entscheidung des anderen Landes oder Staates)
* **§ 18 Abs 2 Satz 2:** „Diesfalls ist die nach Abs. 1 lit. a, c, d und e vorzuschreibende Dauer vom Zeitpunkt des Eintritts
  der Rechtskraft der Entscheidung über die Ungültigerklärung und Einziehung zu bemessen.“
* **§ 18 Abs 1 lit b:** „denen durch eine Entscheidung nach § 62 Abs. 5 die Fähigkeit aberkannt wurde, eine Tiroler
  Fischerkarte oder Gastfischerkarte zu erlangen“
* **§ 62 Abs 5:** „Im Straferkenntnis kann auch auf den zeitlichen oder dauernden Verlust der Fähigkeit eine Tiroler
  Fischerkarte oder Gastfischerkarte zu erlangen, erkannt werden.“

## Rechtsprechung

Zu § 18 Tiroler Fischereigesetz 2020 ist keine Entscheidung gefunden; zu § 16 (Nachweis der Eignung) gibt es LVwG Tirol
LVwG-2026/50/0987-4, siehe `TirFischG/Fischkarte.lean` (RIS-Abfragen am 22. Dezember 2026: VwGH und
LVwG zu ‚Tiroler Fischereigesetz § 18‘ und ‚FischereiG Tir 2020 §18‘; VwGH zu ‚FischereiG Tir 2002‘, 13 Rechtssätze, keiner
zu einer Versagung der Fischerkarte; Volltext ‚Fischerkarte UND Versagung‘ bei VwGH und LVwG).

## Befunde

* **Stand ab 1. Jänner 2021 (§ 66 Abs 1, `tirolVorStand`):** Für Stichtage davor, für eine Rechtskraft davor und für einen
  Ausspruch, der davor wirkt, ist das Ergebnis offen. § 65 enthält keine Übergangsregel dazu, ob und wie Entscheidungen
  unter dem Tiroler Fischereigesetz 2002 (damals Namens- und Gastkarten) zählen; das Modell rechnet sie nicht. § 16 Abs 2
  lautete in der Fassung vom 1. Juni 2021 wie heute.
* **Im ersten Jahr läuft die Dauer der Versagung immer (`laeuft_erstes_jahr`), nach der Höchstdauer nie (`laeuft_nach_hoechstdauer`):**
  Das betrifft nur die Dauer; ob zu versagen ist, hängt auch im ersten Jahr an der Ausnahme wegen Geringfügigkeit (§ 18 Abs 1
  letzter Satz, `versagt`).
  Dazwischen kommt es auf die bemessene Dauer an; ist sie nicht angegeben, ist das Ergebnis offen. Jede zulässige Bemessung
  stimmt mit der offenen Rechnung überein, wo diese feststeht (`bemessung_verfeinert`).
* **Die Höchstdauer hängt am Grund:** drei Jahre bei lit a und e, sechs bei lit c und d. Vier Jahre nach der Rechtskraft ist
  eine Versagung nach lit a sicher vorbei, eine nach lit c vielleicht noch nicht (Beispiele unten).
* **Nach der Einziehung beginnt die Frist neu (§ 18 Abs 2 Satz 2):** Wird die schon ausgestellte Karte eingezogen, zählt die
  Dauer ab der Rechtskraft dieser Entscheidung, auch wenn die Bestrafung Jahre zurückliegt (zum Beispiel `beispiel_einziehung`). Ob die
  Einziehung dann noch zulässig ist (ob nach Ablauf der Höchstdauer noch ein Versagungsgrund besteht), sagt der Text nicht;
  das Modell prüft es nicht und setzt die Einziehung als erfolgt voraus.
* **Mehrere Gründe (`versagtACDE_ja_gdw`):** Jeder Grund wird für sich gerechnet; versagt wird, solange nach wenigstens
  einem zu versagen ist. Ein weiterer Grund hebt eine Versagung nie auf (`versagtACDE_weiterer`).

## Annahmen und Lesarten

* **Dauer in Monaten:** Die bemessene Dauer ist eine Zahl ganzer Monate zwischen 12 und der Höchstdauer (`Bemessung`);
  eine Bemessung in Tagen ist nicht abgebildet. Eine Bemessung außerhalb des Rahmens kann nicht eingegeben werden.
* **Letzter Tag offen:** Gerechnet wird mit `Datum.plusMonate`. Ob der Tag, der durch seine Zahl dem Beginn entspricht, noch
  zur Versagung gehört, sagt § 18 nicht; dort ist das Ergebnis offen. § 32 Abs 2 AVG gilt nur für verfahrensrechtliche
  Fristen (VwGH 95/08/0240); die Dauer der Versagung ist keine. Analog zu § 902 Abs 2 ABGB (OGH RS0117587) fiele das Ende
  auf diesen Tag, er zählte dann noch mit; für Dauerzustände zählt VwGH 95/08/0240 aber den auslösenden Tag mit und lässt die
  Frist schon mit dem Anfang dieses Tages enden. Ob die Versagung ein solcher Dauerzustand ist, ist nicht entschieden.
* **Kein Verschieben auf den Werktag:** Das Ende ist ein bloßer Zeitablauf, an dem keine Handlung hängt; es bleibt am
  rechnerischen Tag (Lesart). Gegenlesart: Verschiebung eines Fristendes am Samstag, Sonntag oder Feiertag (§ 903 ABGB,
  § 33 Abs 2 AVG).
* **Zwischen Rechtskraft und Einziehung** (§ 18 Abs 2) ist das Ergebnis offen: Die Dauer zählt erst ab der Einziehung.
* **Zeitlicher Verlust (§ 62 Abs 5):** Beginn und letzter Tag stehen als Tatsachen aus dem Straferkenntnis. Er endet mit seinem
  letzten Tag, danach versagt lit b nicht mehr: § 62 Abs 5 unterscheidet den „zeitlichen oder dauernden Verlust“, und ein
  Weiterwirken machte den zeitlichen zum dauernden. Gegenlesart, nicht gerechnet: lit b stellt auf „aberkannt wurde“ ab und wirkt
  weiter; dann wäre nach dem Ablauf wie beim dauernden Verlust `ja` (Unterschied am Beispiel `litB_zeitlich_abgelaufen`). Ein letzter Tag vor der Wirksamkeit ist widersprüchlich, das
  Ergebnis offen.
* **Einziehung vor der Rechtskraft** ist eine widersprüchliche Eingabe; dort ist das Ergebnis offen.
* **Geburtstag:** § 16 Abs 2 ist eine Untergrenze für den Erwerb eines Rechts; das 14. Lebensjahr gilt nach der Konvention des
  Repos am 14. Geburtstag als vollendet (§ 903 Satz 1 ABGB, `Datum.vollendetAmAnfang`). VwGH 84/03/0354 lässt nur einen an die
  Vollendung anknüpfenden Rechtsverlust erst mit dem Ende des Tages eintreten.

## Nicht modelliert

* Ob ein Grund nach lit a, c, d oder e vorliegt (schwerwiegende oder wiederholte Übertretung, Verurteilung, Disziplinarstrafe,
  Gleichartigkeit der Versagung anderswo), und die Bemessung selbst (§ 18 Abs 1 vorletzter Satz).
* Die Pflicht zur Ungültigerklärung und Einziehung (§ 18 Abs 2 Satz 1) und die Verständigung durch die Gerichte (§ 18 Abs 3).
* § 16 Abs 3 (Nachweis der Eignung, hier die Tatsache `geeignet`); § 65 enthält keine Übergangsregel zu Versagungsgründen,
  wie Entscheidungen unter dem Tiroler Fischereigesetz 2002 zählen, ist nicht geprüft.
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 18, 62 Abs 5 (Dauer der Versagung je Grund) | `laeuft_erstes_jahr`, `bemessung_verfeinert`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gründe des § 18 Abs 1 mit bemessener Dauer. -/
inductive Grund where
  /-- lit a: schwerwiegende oder wiederholte fischereirechtliche Übertretung, bestraft. -/
  | litA
  /-- lit c: gerichtliche Verurteilung nach §§ 137 ff StGB. -/
  | litC
  /-- lit d: Disziplinarstrafe des strengen Verweises. -/
  | litD
  /-- lit e: Versagung oder Entzug in einem anderen Land oder Staat. -/
  | litE
  deriving DecidableEq, Repr

/-- § 18 Abs 1: „längstens jedoch für drei Jahre“ (lit a, e) bzw. „sechs Jahre“ (lit c, d), in Monaten. -/
def Grund.hoechstMonate : Grund → Nat
  | .litA | .litE => 36
  | .litC | .litD => 72

/-- Eine zulässige Bemessung: mindestens zwölf Monate, höchstens die Höchstdauer des Grundes. -/
structure Bemessung (g : Grund) where
  monate : Nat
  mindestens : 12 ≤ monate
  hoechstens : monate ≤ g.hoechstMonate

/-- Ein Versagungsgrund mit den Tatsachen, aus denen die Dauer gerechnet wird. -/
structure Versagungsfall where
  grund : Grund
  /-- Eintritt der Rechtskraft der Entscheidung, die der Buchstabe nennt (bei lit a der zuletzt ergangenen). -/
  rechtskraft : Datum
  /-- § 18 Abs 2: Rechtskraft der Ungültigerklärung und Einziehung, wenn der Grund erst nach Ausstellung der Karte eingetreten
  oder hervorgekommen ist; sonst `none`. -/
  einziehung : Option Datum
  /-- Die von der Behörde bemessene Dauer; `none`: nicht angegeben. -/
  bemessung : Option (Bemessung grund)
  /-- § 18 Abs 1 letzter Satz: Die Versagung stünde wegen Geringfügigkeit außer Verhältnis. -/
  ausserVerhaeltnis : Wertung := .offen

/-- Von wann die Dauer zählt (§ 18 Abs 1 lit a, c, d, e; Abs 2 Satz 2). -/
def Versagungsfall.beginn (f : Versagungsfall) : Datum := f.einziehung.getD f.rechtskraft

/-- Liegt der Tag vor dem gelesenen Stand (1. Jänner 2021, § 66 Abs 1)? Dafür rechnet das Modul nicht. -/
def tirolVorStand (d : Datum) : Bool := decide (d.jahr < 2021)

/-- § 18: Läuft die Dauer der Versagung am `stichtag`? Liegt der Stichtag, die Rechtskraft oder der Beginn vor dem 1. Jänner
2021, ist das Ergebnis offen. Vor der Rechtskraft `nein`; zwischen Rechtskraft und Einziehung `offen`;
ab dem Beginn nach der bemessenen Dauer (`ja` davor, `offen` am rechnerisch letzten Tag, `nein` danach), ohne Bemessung `ja`
im ersten Jahr, `nein` nach der Höchstdauer und `offen` dazwischen. -/
def laeuft (f : Versagungsfall) (stichtag : Datum) : Wertung :=
  if tirolVorStand stichtag || tirolVorStand f.rechtskraft || tirolVorStand f.beginn then offen
  else if Datum.toTag f.beginn < Datum.toTag f.rechtskraft then offen
  else if Datum.toTag stichtag < Datum.toTag f.beginn then
    if Datum.toTag stichtag < Datum.toTag f.rechtskraft then nein else offen
  else match f.bemessung with
    | some b =>
      if Datum.toTag stichtag < Datum.toTag (Datum.plusMonate f.beginn b.monate) then ja
      else if Datum.toTag (Datum.plusMonate f.beginn b.monate) < Datum.toTag stichtag then nein
      else offen
    | none =>
      if Datum.toTag stichtag < Datum.toTag (Datum.plusMonate f.beginn 12) then ja
      else if Datum.toTag (Datum.plusMonate f.beginn f.grund.hoechstMonate) < Datum.toTag stichtag then nein
      else offen

/-- § 18 Abs 1: Ist nach diesem Grund am `stichtag` zu versagen? Die Dauer läuft und die Versagung steht nicht außer
Verhältnis. -/
def versagt (f : Versagungsfall) (stichtag : Datum) : Wertung :=
  if tirolVorStand stichtag then offen else und (laeuft f stichtag) (nicht f.ausserVerhaeltnis)

/-- § 18 Abs 1: Ist nach irgendeinem der Gründe zu versagen? -/
def versagtACDE (faelle : List Versagungsfall) (stichtag : Datum) : Wertung :=
  if tirolVorStand stichtag then offen else faelle.foldr (fun f w => oder (versagt f stichtag) w) nein

/-- Ein Ausspruch nach § 62 Abs 5 im Straferkenntnis. -/
structure Verlust where
  /-- Ab wann der Ausspruch wirkt (Tatsache). -/
  wirksam : Datum
  /-- Letzter Tag des zeitlichen Verlusts; `none`: dauernder Verlust. -/
  letzterTag : Option Datum

/-- § 18 Abs 1 lit b: Versagt der Ausspruch nach § 62 Abs 5 am `stichtag`? Offen vor dem 1. Jänner 2021 (Stichtag oder
Wirksamkeit) und bei einem letzten Tag vor der Wirksamkeit. Ein zeitlicher Verlust endet mit seinem letzten Tag (Lesart,
Gegenlesart im Dateikopf). -/
def litB (verlust : Option Verlust) (stichtag : Datum) : Wertung :=
  if tirolVorStand stichtag then offen
  else match verlust with
    | none => nein
    | some v =>
      if tirolVorStand v.wirksam || v.letzterTag.any (fun e => Datum.lt e v.wirksam) then offen
      else if Datum.toTag stichtag < Datum.toTag v.wirksam then nein
      else match v.letzterTag with
        | none => ja
        | some e => if Datum.toTag stichtag ≤ Datum.toTag e then ja else nein

/-- § 16 Abs 2 und § 18 Abs 1 am `stichtag`: 14. Lebensjahr vollendet (am 14. Geburtstag schon, § 903 Satz 1 ABGB), fachlich
geeignet, kein Verlust nach lit b und keine Versagung nach lit a, c, d oder e. `ja` heißt nur das. Vor dem 1. Jänner 2021 und
für einen Stichtag vor der Geburt offen. -/
def tirolKarteAm (geb stichtag : Datum) (geeignet : Bool) (verlust : Option Verlust) (faelle : List Versagungsfall) :
    Wertung :=
  if tirolVorStand stichtag || Datum.lt stichtag geb then offen
  else und (und (ofBool geeignet) (ofBool (Datum.vollendetAmAnfang geb stichtag 14)))
    (und (nicht (litB verlust stichtag)) (nicht (versagtACDE faelle stichtag)))

/-- Im ersten Jahr ab dem Beginn läuft die Dauer der Versagung, was immer bemessen ist („zumindest für ein Jahr“). Die Ausnahme wegen
Geringfügigkeit ist hier nicht geprüft (`versagt`). -/
theorem laeuft_erstes_jahr (f : Versagungsfall) (s : Datum) (hd : f.beginn.gueltig = true) (hs : tirolVorStand s = false)
    (hv : tirolVorStand f.rechtskraft = false) (hb : tirolVorStand f.beginn = false)
    (hr : Datum.toTag f.rechtskraft ≤ Datum.toTag f.beginn) (h1 : Datum.toTag f.beginn ≤ Datum.toTag s)
    (h2 : Datum.toTag s < Datum.toTag (Datum.plusMonate f.beginn 12)) : laeuft f s = ja := by
  have h2000 : 2000 ≤ f.beginn.jahr := by
    have := hb; simp only [tirolVorStand, decide_eq_false_iff_not] at this; omega
  have h3 : ¬ Datum.toTag s < Datum.toTag f.beginn := by omega
  have h4 : ¬ Datum.toTag f.beginn < Datum.toTag f.rechtskraft := by omega
  unfold laeuft
  rw [hs, hv, hb]
  simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  rw [ite_eq_right h4, ite_eq_right h3]
  split
  · rename_i b _
    have := Datum.plusMonate_mono_monate f.beginn 12 b.monate hd h2000 b.mindestens
    exact ite_eq_left (by omega)
  · exact ite_eq_left h2

/-- Nach der Höchstdauer des Grundes läuft keine Versagung mehr, was immer bemessen ist („längstens jedoch“). -/
theorem laeuft_nach_hoechstdauer (f : Versagungsfall) (s : Datum) (hd : f.beginn.gueltig = true) (hs : tirolVorStand s = false)
    (hv : tirolVorStand f.rechtskraft = false) (hb : tirolVorStand f.beginn = false)
    (hr : Datum.toTag f.rechtskraft ≤ Datum.toTag f.beginn) (h1 : Datum.toTag f.beginn ≤ Datum.toTag s)
    (h2 : Datum.toTag (Datum.plusMonate f.beginn f.grund.hoechstMonate) < Datum.toTag s) : laeuft f s = nein := by
  have h2000 : 2000 ≤ f.beginn.jahr := by
    have := hb; simp only [tirolVorStand, decide_eq_false_iff_not] at this; omega
  have h3 : ¬ Datum.toTag s < Datum.toTag f.beginn := by omega
  have h4 : ¬ Datum.toTag f.beginn < Datum.toTag f.rechtskraft := by omega
  unfold laeuft
  rw [hs, hv, hb]
  simp only [Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  rw [ite_eq_right h4, ite_eq_right h3]
  split
  · rename_i b _
    have := Datum.plusMonate_mono_monate f.beginn b.monate _ hd h2000 b.hoechstens
    rw [ite_eq_right (by omega), ite_eq_left (by omega)]
  · have := Datum.plusMonate_mono_monate f.beginn 12 f.grund.hoechstMonate hd h2000 (by cases f.grund <;> decide)
    rw [ite_eq_right (by omega), ite_eq_left h2]

/-- Die Rechnung ohne Bemessung widerspricht keiner zulässigen Bemessung: Wo sie feststeht, gilt das für jede Dauer im
Rahmen. -/
theorem bemessung_verfeinert (f : Versagungsfall) (b : Bemessung f.grund) (s : Datum) (hd : f.beginn.gueltig = true) :
    Verfeinert (laeuft { f with bemessung := none } s) (laeuft { f with bemessung := some b } s) := by
  have hb : ({ f with bemessung := some b } : Versagungsfall).beginn = f.beginn := rfl
  have hn : ({ f with bemessung := none } : Versagungsfall).beginn = f.beginn := rfl
  unfold laeuft Verfeinert
  simp only [hb, hn]
  by_cases hg : (tirolVorStand s || tirolVorStand f.rechtskraft || tirolVorStand f.beginn) = true
  · left
    rw [ite_eq_left hg]
  have h2000 : 2000 ≤ f.beginn.jahr := by
    simp only [Bool.or_eq_true, not_or, Bool.not_eq_true] at hg
    have := hg.2; simp only [tirolVorStand, decide_eq_false_iff_not] at this; omega
  have h12 := Datum.plusMonate_mono_monate f.beginn 12 b.monate hd h2000 b.mindestens
  have hmax := Datum.plusMonate_mono_monate f.beginn b.monate _ hd h2000 b.hoechstens
  simp only [ite_eq_right hg]
  by_cases h0 : Datum.toTag f.beginn < Datum.toTag f.rechtskraft
  · simp [h0]
  simp only [ite_eq_right h0]
  by_cases h1 : Datum.toTag s < Datum.toTag f.beginn
  · simp [h1]
  · simp only [ite_eq_right h1]
    by_cases h2 : Datum.toTag s < Datum.toTag (Datum.plusMonate f.beginn 12)
    · right
      rw [ite_eq_left h2, ite_eq_left (by omega)]
    · by_cases h3 : Datum.toTag (Datum.plusMonate f.beginn f.grund.hoechstMonate) < Datum.toTag s
      · right
        rw [ite_eq_right h2, ite_eq_left h3, ite_eq_right (by omega), ite_eq_left (by omega)]
      · left
        rw [ite_eq_right h2, ite_eq_right h3]

/-- § 18 Abs 1: Die Zusammenfassung mehrerer Gründe ist genau dann `ja`, wenn nach einem von ihnen zu versagen ist. -/
theorem versagtACDE_ja_gdw (faelle : List Versagungsfall) (s : Datum) :
    versagtACDE faelle s = ja ↔ ∃ f ∈ faelle, versagt f s = ja := by
  by_cases hs : tirolVorStand s = true
  · simp [versagtACDE, versagt, hs]
  rw [Bool.not_eq_true] at hs
  have hfold : ∀ l : List Versagungsfall,
      l.foldr (fun f w => oder (versagt f s) w) nein = ja ↔ ∃ f ∈ l, versagt f s = ja := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      have h : ∀ x y : Wertung, oder x y = ja ↔ x = ja ∨ y = ja := by
        intro x y; cases x <;> cases y <;> decide
      rw [List.foldr_cons, h, ih]
      simp
  unfold versagtACDE
  rw [hs]
  exact hfold faelle

/-- Ein weiterer Grund hebt eine Versagung nicht auf. -/
theorem versagtACDE_weiterer (g : Versagungsfall) (faelle : List Versagungsfall) (s : Datum)
    (h : versagtACDE faelle s = ja) : versagtACDE (g :: faelle) s = ja := by
  obtain ⟨f, hf, hv⟩ := (versagtACDE_ja_gdw faelle s).mp h
  exact (versagtACDE_ja_gdw _ s).mpr ⟨f, List.mem_cons_of_mem _ hf, hv⟩

/-- Brücke zu `versagungACDE`: Die dortige Wertung `dauerLaeuft` wird hier aus den Daten gerechnet, für Stichtage ab dem
1. Jänner 2021 (ausgewiesen: entfaltet die Definitionen). -/
theorem versagt_eq_versagungACDE (f : Versagungsfall) (s : Datum) (hs : tirolVorStand s = false) :
    versagt f s = versagungACDE true (laeuft f s) f.ausserVerhaeltnis := by
  unfold versagt versagungACDE
  rw [hs]
  cases laeuft f s <;> cases f.ausserVerhaeltnis <;> rfl

/-- § 18 Abs 1 lit b mit § 62 Abs 5: Ein dauernder Verlust versagt ab seiner Wirksamkeit an jedem Tag (ab dem gelesenen Stand;
ausgewiesen: entfaltet `litB`). -/
theorem litB_dauernd (w s : Datum) (hs : tirolVorStand s = false) (hw : tirolVorStand w = false)
    (h : Datum.toTag w ≤ Datum.toTag s) : litB (some ⟨w, none⟩) s = ja := by
  have h1 : ¬ Datum.toTag s < Datum.toTag w := by omega
  simp [litB, hs, hw, h1]

/-- Ein zeitlicher Verlust versagt nach seinem letzten Tag nicht mehr, ein dauernder weiter (Beispiel: letzter Tag am
31. Dezember 2026; Lesart, siehe Dateikopf). -/
theorem litB_zeitlich_abgelaufen :
    litB (some ⟨⟨2025, 1, 1⟩, some ⟨2026, 12, 31⟩⟩) ⟨2027, 1, 1⟩ = nein ∧
    litB (some ⟨⟨2025, 1, 1⟩, none⟩) ⟨2027, 1, 1⟩ = ja := by
  decide

/-- Die Voraussetzungen liegen genau dann vor, wenn der Tag im gelesenen Stand nicht vor der Geburt liegt, die Person geeignet
ist, das 14. Lebensjahr vollendet hat und weder lit b noch ein anderer Grund entgegensteht (ausgewiesen: entfaltet die
Definition). -/
theorem tirolKarteAm_ja_gdw (geb s : Datum) (g : Bool) (v : Option Verlust) (fs : List Versagungsfall) :
    tirolKarteAm geb s g v fs = ja ↔ tirolVorStand s = false ∧ Datum.lt s geb = false ∧ g = true ∧
      Datum.vollendetAmAnfang geb s 14 = true ∧ litB v s = nein ∧ versagtACDE fs s = nein := by
  unfold tirolKarteAm
  cases tirolVorStand s <;> cases Datum.lt s geb <;> cases g <;> cases Datum.vollendetAmAnfang geb s 14 <;>
    cases litB v s <;> cases versagtACDE fs s <;> decide

/-- Brücke zu `tirolKarteVoraussetzungen` ohne Versagungsgrund nach lit a, c, d oder e: Für gültige Daten ab dem gelesenen
Stand, mit der Geburt vor oder am Stichtag, rechnen beide Funktionen dasselbe, auch am 14. Geburtstag. Ob der Verlust nach
lit b besteht (`a`), sagt `litB`. -/
theorem tirolKarteAm_ohne_grund (geb s : Datum) (g a : Bool) (v : Option Verlust) (d w : Wertung) (hg : geb.gueltig = true)
    (hle : Datum.le geb s = true) (hs : tirolVorStand s = false) (ha : litB v s = ofBool a) :
    tirolKarteAm geb s g v [] = tirolKarteVoraussetzungen (Datum.lebensalter geb s) g a false d w := by
  have h14 : Datum.vollendetAmAnfang geb s 14 = decide (14 ≤ Datum.lebensalter geb s) := by
    rw [Bool.eq_iff_iff, decide_eq_true_iff]
    exact Datum.lebensalter_charakterisierung geb s 14 hg hle
  unfold tirolKarteAm tirolKarteVoraussetzungen
  rw [hs, Datum.lt_eq_false_of_le s geb hle, ha, h14]
  simp only [versagtACDE, hs, versagungACDE, Bool.or_self, Bool.false_eq_true, ↓reduceIte, List.foldr_nil]
  cases g <;> cases a <;> cases decide (14 ≤ Datum.lebensalter geb s) <;> cases d <;> cases w <;> rfl

/-- Brücke zu `tirolKarteVoraussetzungen` mit einem Grund nach lit a, c, d oder e: dieselbe Rechnung, wobei `laeuft` die
Wertung `dauerLaeuft` liefert (Voraussetzungen wie bei `tirolKarteAm_ohne_grund`). -/
theorem tirolKarteAm_mit_grund (geb s : Datum) (g a : Bool) (v : Option Verlust) (f : Versagungsfall)
    (hg : geb.gueltig = true) (hle : Datum.le geb s = true) (hs : tirolVorStand s = false) (ha : litB v s = ofBool a) :
    tirolKarteAm geb s g v [f] =
      tirolKarteVoraussetzungen (Datum.lebensalter geb s) g a true (laeuft f s) f.ausserVerhaeltnis := by
  have h14 : Datum.vollendetAmAnfang geb s 14 = decide (14 ≤ Datum.lebensalter geb s) := by
    rw [Bool.eq_iff_iff, decide_eq_true_iff]
    exact Datum.lebensalter_charakterisierung geb s 14 hg hle
  unfold tirolKarteAm tirolKarteVoraussetzungen
  rw [hs, Datum.lt_eq_false_of_le s geb hle, ha, h14]
  simp only [versagtACDE, versagt, hs, versagungACDE, Bool.or_self, Bool.false_eq_true, ↓reduceIte, List.foldr_cons,
    List.foldr_nil]
  cases g <;> cases a <;> cases decide (14 ≤ Datum.lebensalter geb s) <;> cases laeuft f s <;>
    cases f.ausserVerhaeltnis <;> rfl

/-- Muster für die Beispiele: Bestrafung, rechtskräftig am 1. März 2023, Bemessung offen gelassen. -/
def musterFall : Versagungsfall :=
  { grund := .litA, rechtskraft := ⟨2023, 3, 1⟩, einziehung := none, bemessung := none, ausserVerhaeltnis := .nein }

/-- Muster: dieselbe Lage mit einem anderen Grund, Bemessung offen gelassen. -/
def musterMit (g : Grund) : Versagungsfall :=
  { grund := g, rechtskraft := ⟨2023, 3, 1⟩, einziehung := none, bemessung := none, ausserVerhaeltnis := .nein }

/-- Muster: dieselbe Lage mit 18 bemessenen Monaten (Ende rechnerisch 1. September 2024). -/
def musterBemessen : Versagungsfall := { musterFall with bemessung := some ⟨18, by decide, by decide⟩ }

/-- § 18 Abs 2 Satz 2: Wird die Karte erst mit Rechtskraft am 1. Juni 2027 eingezogen, läuft die Versagung nach der Bestrafung
von 2023 am 1. Jänner 2028 noch, ohne Einziehung wäre die Höchstdauer am 1. März 2026 abgelaufen. -/
theorem beispiel_einziehung :
    laeuft { musterFall with einziehung := some ⟨2027, 6, 1⟩ } ⟨2028, 1, 1⟩ = ja ∧
    laeuft musterFall ⟨2028, 1, 1⟩ = nein := by
  decide

example : laeuft musterFall ⟨2023, 2, 28⟩ = nein := by decide
example : laeuft musterFall ⟨2023, 3, 1⟩ = ja := by decide
example : laeuft musterFall ⟨2024, 2, 29⟩ = ja := by decide
example : laeuft musterFall ⟨2024, 3, 1⟩ = offen := by decide
example : laeuft musterFall ⟨2026, 3, 1⟩ = offen := by decide
example : laeuft musterFall ⟨2026, 3, 2⟩ = nein := by decide
example : laeuft musterBemessen ⟨2024, 8, 31⟩ = ja := by decide
example : laeuft musterBemessen ⟨2024, 9, 1⟩ = offen := by decide
example : laeuft musterBemessen ⟨2024, 9, 2⟩ = nein := by decide
-- Zwischen Rechtskraft und Einziehung offen, vor der Rechtskraft nein.
example : laeuft { musterFall with einziehung := some ⟨2027, 6, 1⟩ } ⟨2025, 1, 1⟩ = offen := by decide
example : laeuft { musterFall with einziehung := some ⟨2027, 6, 1⟩ } ⟨2023, 1, 1⟩ = nein := by decide
example : laeuft { musterFall with einziehung := some ⟨2027, 6, 1⟩ } ⟨2023, 3, 1⟩ = offen := by decide
-- Der letzte Tag der sechs Jahre (lit c und d) ist noch offen.
example : laeuft (musterMit .litC) ⟨2029, 3, 1⟩ = offen := by decide
-- Widersprüchliche Eingabe: Einziehung vor der Rechtskraft.
example : laeuft { musterFall with einziehung := some ⟨2022, 1, 1⟩ } ⟨2023, 6, 1⟩ = offen := by decide
example : litB (some ⟨⟨2025, 1, 1⟩, none⟩) ⟨2040, 1, 1⟩ = ja := litB_dauernd _ _ (by decide) (by decide) (by decide)
-- Vier Jahre nach der Rechtskraft: lit a und e vorbei, lit c und d offen.
example : laeuft musterFall ⟨2027, 3, 1⟩ = nein := by decide
example : laeuft (musterMit .litE) ⟨2027, 3, 1⟩ = nein := by decide
example : laeuft (musterMit .litC) ⟨2027, 3, 1⟩ = offen := by decide
example : laeuft (musterMit .litD) ⟨2029, 3, 2⟩ = nein := by decide
example : laeuft musterFall ⟨2023, 6, 1⟩ = ja :=
  laeuft_erstes_jahr _ _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
example : laeuft musterBemessen ⟨2026, 4, 1⟩ = nein :=
  laeuft_nach_hoechstdauer _ _ (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
example : Verfeinert (laeuft musterFall ⟨2023, 6, 1⟩) (laeuft musterBemessen ⟨2023, 6, 1⟩) :=
  bemessung_verfeinert musterFall ⟨18, by decide, by decide⟩ _ (by decide)
example : versagt { musterFall with ausserVerhaeltnis := .ja } ⟨2023, 6, 1⟩ = nein := by decide
example : versagt { musterFall with ausserVerhaeltnis := .offen } ⟨2023, 6, 1⟩ = offen := by decide
example : versagtACDE [] ⟨2023, 6, 1⟩ = nein := by decide
example : versagtACDE [musterFall, musterMit .litC] ⟨2027, 3, 1⟩ = offen := by decide
example : versagtACDE [musterFall, musterBemessen] ⟨2024, 6, 1⟩ = ja :=
  versagtACDE_weiterer _ [musterBemessen] _ (by decide)

/-- Muster: zeitlicher Verlust vom 1. Jänner 2025 bis 31. Dezember 2026. -/
def musterVerlust : Verlust := { wirksam := ⟨2025, 1, 1⟩, letzterTag := some ⟨2026, 12, 31⟩ }

example : litB (some musterVerlust) ⟨2024, 12, 31⟩ = nein := by decide
example : litB (some musterVerlust) ⟨2025, 1, 1⟩ = ja := by decide
example : litB (some musterVerlust) ⟨2026, 12, 31⟩ = ja := by decide
-- Nach dem letzten Tag: `nein`.
example : litB (some musterVerlust) ⟨2027, 1, 1⟩ = nein := by decide
example : litB (some { musterVerlust with letzterTag := none }) ⟨2040, 1, 1⟩ = ja := by decide
example : litB none ⟨2027, 1, 1⟩ = nein := by decide
-- Unmögliche Eingabe: letzter Tag vor der Wirksamkeit; derselbe Tag ist möglich.
example : litB (some ⟨⟨2025, 1, 1⟩, some ⟨2024, 12, 31⟩⟩) ⟨2024, 6, 1⟩ = offen := by decide
example : litB (some ⟨⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩⟩) ⟨2025, 1, 1⟩ = ja := by decide
example : tirolKarteAm ⟨2000, 1, 1⟩ ⟨2027, 6, 1⟩ true none [musterFall] = ja := by decide
example : tirolKarteAm ⟨2000, 1, 1⟩ ⟨2023, 6, 1⟩ true none [musterFall] = nein := by decide
example : tirolKarteAm ⟨2000, 1, 1⟩ ⟨2024, 6, 1⟩ true none [musterFall] = offen := by decide
example : tirolKarteAm ⟨2000, 1, 1⟩ ⟨2027, 6, 1⟩ true (some musterVerlust) [] = ja := by decide
example : tirolKarteAm ⟨2000, 1, 1⟩ ⟨2026, 6, 1⟩ true (some musterVerlust) [] = nein := by decide
-- 14. Geburtstag: am Tag davor nein, am Geburtstag ja.
example : tirolKarteAm ⟨2012, 6, 1⟩ ⟨2026, 5, 31⟩ true none [] = nein := by decide
example : tirolKarteAm ⟨2012, 6, 1⟩ ⟨2026, 6, 1⟩ true none [] = ja := by decide
example : tirolKarteAm ⟨2012, 6, 1⟩ ⟨2026, 6, 1⟩ false none [] = nein := by decide
-- Stichtag vor der Geburt.
example : tirolKarteAm ⟨2030, 1, 1⟩ ⟨2029, 12, 31⟩ true none [] = offen := by decide

-- Grenze des gelesenen Stands (1. Jänner 2021), auch für Daten vor 2000.
example : laeuft { musterFall with rechtskraft := ⟨2021, 1, 1⟩ } ⟨2021, 1, 1⟩ = ja := by decide
example : laeuft { musterFall with rechtskraft := ⟨2021, 1, 1⟩ } ⟨2020, 12, 31⟩ = offen := by decide
example : laeuft { musterFall with rechtskraft := ⟨2020, 12, 31⟩ } ⟨2021, 1, 1⟩ = offen := by decide
example : laeuft { musterFall with rechtskraft := ⟨1999, 12, 1⟩ } ⟨1998, 12, 1⟩ = offen := by decide
example : laeuft { musterFall with rechtskraft := ⟨1999, 12, 1⟩ } ⟨2000, 6, 1⟩ = offen := by decide
example : laeuft { musterFall with einziehung := some ⟨2020, 12, 31⟩ } ⟨2023, 6, 1⟩ = offen := by decide
example : versagt { musterFall with ausserVerhaeltnis := .ja } ⟨2020, 12, 31⟩ = offen := by decide
example : versagtACDE [] ⟨2020, 12, 31⟩ = offen := by decide
example : versagtACDE [] ⟨2021, 1, 1⟩ = nein := by decide
example : litB none ⟨2020, 12, 31⟩ = offen := by decide
example : litB none ⟨2021, 1, 1⟩ = nein := by decide
example : litB (some ⟨⟨1999, 12, 31⟩, none⟩) ⟨2000, 1, 1⟩ = offen := by decide
example : litB (some ⟨⟨2020, 12, 31⟩, none⟩) ⟨2021, 1, 1⟩ = offen := by decide
example : litB (some ⟨⟨2021, 1, 1⟩, none⟩) ⟨2021, 1, 1⟩ = ja := by decide
example : tirolKarteAm ⟨1990, 1, 1⟩ ⟨2020, 12, 31⟩ true none [] = offen := by decide
example : tirolKarteAm ⟨1990, 1, 1⟩ ⟨2021, 1, 1⟩ true none [] = ja := by decide
example : tirolKarteAm ⟨2012, 6, 1⟩ ⟨2026, 6, 1⟩ true none [] = tirolKarteVoraussetzungen (Datum.lebensalter ⟨2012, 6, 1⟩ ⟨2026, 6, 1⟩) true false false ja ja :=
  tirolKarteAm_ohne_grund _ _ _ _ _ _ _ (by decide) (by decide) (by decide) (by decide)
example : tirolKarteAm ⟨2000, 1, 1⟩ ⟨2023, 6, 1⟩ true none [musterFall] =
    tirolKarteVoraussetzungen (Datum.lebensalter ⟨2000, 1, 1⟩ ⟨2023, 6, 1⟩) true false true (laeuft musterFall ⟨2023, 6, 1⟩) musterFall.ausserVerhaeltnis :=
  tirolKarteAm_mit_grund _ _ _ _ _ _ (by decide) (by decide) (by decide) (by decide)

end AustrianLawLean.TirFischG
