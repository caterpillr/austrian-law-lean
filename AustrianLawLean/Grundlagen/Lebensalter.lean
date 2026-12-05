/-!
# Lebensalter und Vollendung von Lebensjahren (§§ 902, 903 ABGB)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 902 ABGB: NOR12018626, § 903 ABGB: NOR12018627.

§ 902 Abs 2 ABGB: „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen
Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des
Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat
fehlt, auf den letzten Tag dieses Monats.“

§ 903 ABGB: „Ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang
dieses Tages erworben. Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines
Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein. […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0103987** (11Os85/96; 11Os86/96; 12Ns33/22g, `ECLI:AT:OGH0002:1996:RS0103987`):
  „Die Strafmündigkeit beginnt mit dem Ende jenes Tages, an dem das 14. Lebensjahr vollendet wird,
  also mit Ablauf des 14. Geburtstages.“
* **VwGH 95/08/0240** (Rechtssatz, 19. 3. 1996, `ECLI:AT:VWGH:1996:1995080240.X02`; ebenso 94/08/0041):
  „Nach dem der Verkehrsauffassung entsprechenden allgemeinen Sprachgebrauch ist der Tag der Geburt der
  erste Tag des ersten Lebensjahres des Kindes, der zweite Geburtstag als der erste Tag des dritten
  Lebensjahres. Demnach ist das zweite Lebensjahr des Kindes mit Ablauf des dem zweiten Geburtstag
  VORANGEHENDEN Tages vollendet.“ Und: „in die Berechnung von Fristen in Dauerschuldverhältnissen (zB
  Mietverhältnissen und Arbeitsverhältnissen) und betreffend Dauerzustände (Ersitzungsbesitz, aber auch
  das Alter) der fristauslösende Tag einzubeziehen ist“. Das ist derselbe Zeitpunkt wie der Anfang des
  Geburtstags (`vollendetAmAnfang`).
* **VwGH 84/03/0354** (Rechtssatz, 13. 3. 1985, `ECLI:AT:VWGH:1985:1984030354.X02`, Stammrechtssatz
  aus 2601/77): „Ein Lebensjahr wird am Geburtstag vollendet, sodaß der an die Vollendung des
  Geburtsjahres anknüpfende Rechtsverlust erst mit Ende dieses Tages (24 Uhr) eintritt“. Das gilt für
  Rechtsverlust und entspricht § 903 Satz 2 ABGB und der Lesart des OGH zum JGG; VwGH 95/08/0240
  weicht für das Alter als Dauerzustand davon ab.
* **OGH RS0117587** (1Ob9/03k; 10ObS90/20p; 10ObS184/21p, `ECLI:AT:OGH0002:2003:RS0117587`):
  „Der Ablauf einer materiell-rechtlichen Frist des Verwaltungsrechts ist an sich in analoger Anwendung
  der §§ 902f ABGB zu ermitteln, soweit es an spezifischen verwaltungsrechtlichen Regeln mangelt.“

## Befunde

* Wann jemand ein Lebensjahr „vollendet“ hat, hängt vom Rechtsgebiet ab: Für den Erwerb von Rechten
  im Zivilrecht (§ 903 Satz 1 ABGB) zählt der **Anfang** des Geburtstags (`vollendetAmAnfang`), im
  Jugendstrafrecht nach OGH RS0103987 erst der **Ablauf** des Geburtstags, also der Tag danach
  (`vollendetNachAblauf`). Genau am 14. Geburtstag ist man zivilrechtlich schon mündig, nach dem JGG
  aber noch nicht strafmündig (`geburtstag_zivil_vs_jgg`).
* **Die Konvention des Repositories (Stand 5. 12. 2026, Querschnittsreview):** Alle Module, die eine
  Mindestaltersgrenze oder ‚ab Vollendung des n. Lebensjahres‘ aus einem Geburtsdatum berechnen,
  verwenden `vollendetAmAnfang` beziehungsweise `lebensalter`: Am Geburtstag gilt das Alter schon. Das
  ist der Zeitpunkt „mit Ablauf des Vortags“ (VwGH 95/08/0240, gleicher Zeitpunkt wie der Anfang des
  Geburtstags nach § 903 Satz 1 ABGB). Nur die Strafmündigkeit im JGG hat wegen OGH RS0103987 eine
  eigene Regel (`vollendetNachAblauf`, Ablauf des Geburtstags). Für Höchstgrenzen (‚bis zur Vollendung
  des n. Lebensjahres‘) nutzen die Module `!vollendetAmAnfang`, das heißt, die Rechtsfolge endet schon am
  Geburtstag. Das trägt VwGH 95/08/0240 (das Alter als Dauerzustand: der fristauslösende Tag zählt mit);
  der ältere VwGH 84/03/0354 (Stammrechtssatz aus 2601/77, zu § 5 FamLAG) ließ den Rechtsverlust erst
  mit dem Ende des Geburtstags eintreten, und 95/08/0240 nennt 2601/77 ausdrücklich als abweichend.
  Offen bleibt, ob die strengere Regel für belastende Altersgrenzen (OGH RS0103987) über das JGG hinaus
  gilt (Issue-Kandidat im Review `reviews/2026-12-05-ap65-ap86-lebensalter.md`).
* **Stichtage wie ‚bis zum 31. August vollendet‘ (`vollendetBisAblauf`):** Wer ein Lebensjahr
  ‚bis zum‘ Tag `d` vollendet haben muss, hat es spätestens mit dem Ablauf von `d` vollendet, also
  spätestens am Anfang des Tages danach. Für den 31. August heißt das: Geburtstag am oder vor dem
  1. September (`bis_31_august`). Wer am 1. September geboren ist, vollendet das Lebensjahr mit Ablauf
  des 31. August und erfüllt damit ‚bis zum 31. August vollendet‘ (`vollendetBisAblauf_erster_september`).
* Schalttag-Regel (§ 902 Abs 2 letzter Halbsatz ABGB): Wer am 29. Februar geboren ist, vollendet ein
  Lebensjahr in einem Nicht-Schaltjahr am **28. Februar**, weil der 29. Februar in diesem Monat fehlt
  (`schaltjahr_29_februar`).
* `lebensalter geb stichtag` entspricht exakt der Frage, welche Geburtstage bis zum Stichtag erreicht
  wurden (`lebensalter_charakterisierung`), und steigt mit späterem Stichtag nie ab (`lebensalter_monoton`).

## Nicht modelliert

* Uhrzeiten innerhalb eines Tages (etwa Geburtsstunde oder Tatzeitpunkt am Geburtstag). Das Modell
  rechnet in ganzen Kalendertagen.
* Sonn- und Feiertagsregelung des § 903 Satz 3 ABGB (gilt für Erklärungen und Leistungen, nicht für
  den Erwerb von Lebensalter).
* Zeitzonen und historische Kalenderwechsel (das Modell verwendet den gregorianischen Kalender).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Ein Kalendertag im gregorianischen Kalender. -/
structure Datum where
  jahr : Nat
  monat : Nat
  tag : Nat
  deriving DecidableEq, Repr

namespace Datum

/-- Gregorianische Schaltjahrregel. -/
def schaltjahr (j : Nat) : Bool :=
  (j % 4 == 0 && j % 100 != 0) || j % 400 == 0

/-- Zahl der Tage im Monat `m` des Jahres `j` (0 für ungültige Monatsnummern). -/
def tageImMonat (j m : Nat) : Nat :=
  match m with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if schaltjahr j then 29 else 28
  | _ => 0

/-- Ein gültiger Kalendertag. -/
def gueltig (d : Datum) : Bool :=
  1 ≤ d.monat && d.monat ≤ 12 && 1 ≤ d.tag && d.tag ≤ tageImMonat d.jahr d.monat

/-- Kalendarische Ordnung: `a` liegt vor `b` oder ist gleich `b`. -/
def le (a b : Datum) : Bool :=
  a.jahr < b.jahr ||
    (a.jahr == b.jahr && (a.monat < b.monat || (a.monat == b.monat && a.tag ≤ b.tag)))

/-- Strenge kalendarische Ordnung: `a` liegt vor `b`. -/
def lt (a b : Datum) : Bool :=
  a.jahr < b.jahr ||
    (a.jahr == b.jahr && (a.monat < b.monat || (a.monat == b.monat && a.tag < b.tag)))

/-- Hilfszahl zur linearen Ordnung auf Daten (für gültige Daten streng ordnungserhaltend). -/
def schluessel (d : Datum) : Nat := d.jahr * 400 + d.monat * 32 + d.tag

theorem le_iff_schluessel (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) :
    le a b = true ↔ a.schluessel ≤ b.schluessel := by
  simp only [gueltig, tageImMonat, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  have ham : a.monat ≤ 12 := ha.1.1.2
  have hbm : b.monat ≤ 12 := hb.1.1.2
  have hat : a.tag ≤ 31 := by
    have h := ha.2
    match hm : a.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  have hbt : b.tag ≤ 31 := by
    have h := hb.2
    match hm : b.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  simp only [le, schluessel, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

theorem lt_iff_schluessel (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) :
    lt a b = true ↔ a.schluessel < b.schluessel := by
  simp only [gueltig, tageImMonat, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  have ham : a.monat ≤ 12 := ha.1.1.2
  have hbm : b.monat ≤ 12 := hb.1.1.2
  have hat : a.tag ≤ 31 := by
    have h := ha.2
    match hm : a.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  have hbt : b.tag ≤ 31 := by
    have h := hb.2
    match hm : b.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm] at h; omega
    | 4 | 6 | 9 | 11 => simp [hm] at h; omega
    | 2 => simp [hm] at h; split at h <;> omega
    | 0 => omega
    | n + 13 => omega
  simp only [lt, schluessel, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-- Der `n`-te Geburtstag nach § 902 Abs 2 ABGB: derselbe Monat und derselbe Tag im Jahr
    `geb.jahr + n`; fehlt dieser Tag im Monat (29. Februar in einem Nicht-Schaltjahr), der letzte Tag
    dieses Monats (28. Februar). -/
def geburtstag (geb : Datum) (n : Nat) : Datum :=
  let j := geb.jahr + n
  let t := min geb.tag (tageImMonat j geb.monat)
  ⟨j, geb.monat, t⟩

/-- Ein Geburtstag eines gültigen Geburtsdatums ist wieder ein gültiges Datum. -/
theorem geburtstag_gueltig (geb : Datum) (n : Nat) (h : geb.gueltig = true) :
    (geburtstag geb n).gueltig = true := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  dsimp only [geburtstag]
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]
  have h1 : 1 ≤ tageImMonat (geb.jahr + n) geb.monat := by
    match hm : geb.monat with
    | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [tageImMonat]
    | 4 | 6 | 9 | 11 => simp [tageImMonat]
    | 2 => simp [tageImMonat]; split <;> omega
    | 0 => omega
    | k + 13 => omega
  exact ⟨⟨⟨h.1.1.1, h.1.1.2⟩, by omega⟩, Nat.min_le_right _ _⟩

/-- Außer im Februar fällt der Geburtstag auf denselben Tag des Monats wie die Geburt (für ein gültiges
    Geburtsdatum). -/
theorem geburtstag_tag_eq (geb : Datum) (n : Nat) (hg : geb.gueltig = true) (hne : geb.monat ≠ 2) :
    (geburtstag geb n).tag = geb.tag := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have h := hg.2
  dsimp only [geburtstag]
  apply Nat.min_eq_left
  match hm : geb.monat with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => simp [hm, tageImMonat] at h ⊢; omega
  | 4 | 6 | 9 | 11 => simp [hm, tageImMonat] at h ⊢; omega
  | 2 => exact absurd hm hne
  | 0 => omega
  | k + 13 => omega

/-- Spätere Geburtstage liegen kalendarisch später (oder gleich, wenn `m = n`). -/
theorem geburtstag_monoton (geb : Datum) {m n : Nat} (hmn : m ≤ n) :
    le (geburtstag geb m) (geburtstag geb n) = true := by
  by_cases heq : m = n
  · subst heq
    simp [le]
  · have hlt : geb.jahr + m < geb.jahr + n := by omega
    simp [le, geburtstag, hlt]

/-- § 902 Abs 2 + § 903 Satz 1 ABGB: Ist das `n`-te Lebensjahr am `stichtag` (mit Beginn des
    Geburtstages) vollendet? -/
def vollendetAmAnfang (geb stichtag : Datum) (n : Nat) : Bool :=
  le (geburtstag geb n) stichtag

/-- OGH RS0103987 (JGG): Ist das `n`-te Lebensjahr am `stichtag` bereits *mit Ablauf* des `n`-ten
    Geburtstages vollendet (also erst ab dem Tag nach dem Geburtstag)? -/
def vollendetNachAblauf (geb stichtag : Datum) (n : Nat) : Bool :=
  lt (geburtstag geb n) stichtag

/-- Der Tag nach `d` (Kalendertag, mit Monats- und Jahreswechsel). -/
def folgetag (d : Datum) : Datum :=
  if d.tag < tageImMonat d.jahr d.monat then ⟨d.jahr, d.monat, d.tag + 1⟩
  else if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩
  else ⟨d.jahr + 1, 1, 1⟩

/-- Ist das `n`-te Lebensjahr „bis zum Tag `d`“ vollendet, das heißt spätestens mit dem Ablauf von `d`
    (nach VwGH 95/08/0240 vollendet man das Lebensjahr mit Ablauf des Vortags des Geburtstags)? Das ist
    gleichwertig mit `vollendetAmAnfang geb (folgetag d) n`. Verwenden, wo das Gesetz einen Stichtag mit
    „bis zum“ nennt (Art. 5 Abs 1 der Elementarpädagogik-Vereinbarung: „bis zum 31. August“). -/
def vollendetBisAblauf (geb d : Datum) (n : Nat) : Bool :=
  le (geburtstag geb n) (folgetag d)

/-- Vollendete Lebensjahre am `stichtag` nach der zivilrechtlichen Regel (§ 903 Satz 1 ABGB: ab
    Beginn des Geburtstags). Liegt der Stichtag vor der Geburt, ist das Ergebnis 0. -/
def lebensalter (geb stichtag : Datum) : Nat :=
  if stichtag.jahr ≤ geb.jahr then 0
  else
    let diff := stichtag.jahr - geb.jahr
    if le (geburtstag geb diff) stichtag then diff else diff - 1

/-- Wer das `n`-te Lebensjahr nach Ablauf des Geburtstags vollendet hat, hat es erst recht am Anfang
    dieses Tages vollendet. -/
theorem nach_ablauf_impliziert_am_anfang (geb stichtag : Datum) (n : Nat)
    (h : vollendetNachAblauf geb stichtag n = true) :
    vollendetAmAnfang geb stichtag n = true := by
  simp only [vollendetNachAblauf, vollendetAmAnfang, lt, le, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-- Genau am `n`-ten Geburtstag gilt das Lebensjahr nach § 903 Satz 1 ABGB bereits als vollendet,
    nach der Ablaufregel (OGH RS0103987 für das JGG) aber noch nicht. -/
theorem am_geburtstag_unterschied (geb : Datum) (n : Nat) :
    vollendetAmAnfang geb (geburtstag geb n) n = true ∧
    vollendetNachAblauf geb (geburtstag geb n) n = false := by
  simp [vollendetAmAnfang, vollendetNachAblauf, le, lt]

/-- Schalttag-Befund (§ 902 Abs 2 ABGB): Wer am 29. Februar 2008 geboren ist, vollendet im
    Nicht-Schaltjahr 2026 das 18. Lebensjahr am 28. Februar 2026: am 27. Februar noch 17, am
    28. Februar bereits 18. -/
theorem schaltjahr_29_februar :
    geburtstag ⟨2008, 2, 29⟩ 18 = ⟨2026, 2, 28⟩ ∧
    lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 27⟩ = 17 ∧
    lebensalter ⟨2008, 2, 29⟩ ⟨2026, 2, 28⟩ = 18 := by
  decide

/-- Befund zu OGH RS0103987: Wer am 15. Mai 2012 geboren ist, ist am 15. Mai 2026 (seinem 14.
    Geburtstag) nach Zivilrecht schon 14, nach der Rechtsprechung zum JGG aber erst am 16. Mai 2026
    strafmündig. -/
theorem geburtstag_zivil_vs_jgg :
    vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false ∧
    vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 16⟩ 14 = true := by
  decide

/-- ‚Bis zum 31. August vollendet‘ heißt: Geburtstag am oder vor dem 1. September (Ablauf des
    31. August gleich Anfang des 1. September). -/
theorem bis_31_august (geb : Datum) (y n : Nat) :
    vollendetBisAblauf geb ⟨y, 8, 31⟩ n = vollendetAmAnfang geb ⟨y, 9, 1⟩ n := by
  simp [vollendetBisAblauf, vollendetAmAnfang, folgetag, tageImMonat]

/-- Befund: Wer am 1. September 2021 geboren ist, hat das fünfte Lebensjahr bis zum 31. August 2026
    (mit dessen Ablauf) vollendet, wer am 2. September 2021 geboren ist, nicht. Am 31. August 2026
    selbst gilt es noch nicht als vollendet (`vollendetAmAnfang`), erst am 1. September 2026. -/
theorem vollendetBisAblauf_erster_september :
    vollendetBisAblauf ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ 5 = true ∧
    vollendetBisAblauf ⟨2021, 9, 2⟩ ⟨2026, 8, 31⟩ 5 = false ∧
    vollendetAmAnfang ⟨2021, 9, 1⟩ ⟨2026, 8, 31⟩ 5 = false ∧
    vollendetAmAnfang ⟨2021, 9, 1⟩ ⟨2026, 9, 1⟩ 5 = true := by
  decide

/-- Charakterisierung von `lebensalter`: Ab der Geburt gilt `n ≤ lebensalter geb stichtag` genau
    dann, wenn der `n`-te Geburtstag am oder vor dem Stichtag liegt. -/
theorem lebensalter_charakterisierung (geb stichtag : Datum) (n : Nat)
    (hgeb : geb.gueltig = true) (hgeb_le : le geb stichtag = true) :
    vollendetAmAnfang geb stichtag n = true ↔ n ≤ lebensalter geb stichtag := by
  have hgeb0 : geburtstag geb 0 = geb := by
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hgeb
    simp [geburtstag, Nat.min_eq_left hgeb.2]
  dsimp only [vollendetAmAnfang, lebensalter]
  by_cases hj : stichtag.jahr ≤ geb.jahr
  · simp only [hj, ite_true]
    constructor
    · intro h
      dsimp only [geburtstag] at h
      simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
      omega
    · intro hn
      have : n = 0 := by omega
      subst this
      rw [hgeb0]
      exact hgeb_le
  · simp only [hj, ite_false]
    by_cases hd : le (geburtstag geb (stichtag.jahr - geb.jahr)) stichtag = true
    · simp only [hd, ite_true]
      constructor
      · intro h
        dsimp only [geburtstag] at h
        simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
        omega
      · intro hn
        by_cases hlt : n < stichtag.jahr - geb.jahr
        · dsimp only [geburtstag]
          simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
          omega
        · have : n = stichtag.jahr - geb.jahr := by omega
          subst this
          exact hd
    · simp only [hd, Bool.false_eq_true, ite_false]
      constructor
      · intro h
        by_cases hlt : n < stichtag.jahr - geb.jahr
        · omega
        · by_cases heq : n = stichtag.jahr - geb.jahr
          · subst heq; exact absurd h hd
          · dsimp only [geburtstag] at h
            simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
            omega
      · intro hn
        dsimp only [geburtstag]
        simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
        omega

/-- Monotonie: Ein späterer Stichtag bedeutet nie ein geringeres Lebensalter. -/
theorem lebensalter_monoton (geb s1 s2 : Datum)
    (hgeb : geb.gueltig = true) (hs1 : s1.gueltig = true) (hs2 : s2.gueltig = true)
    (h12 : le s1 s2 = true) :
    lebensalter geb s1 ≤ lebensalter geb s2 := by
  by_cases h0 : le geb s1 = true
  · have hgeb2 : le geb s2 = true := by
      rw [le_iff_schluessel geb s2 hgeb hs2]
      rw [le_iff_schluessel geb s1 hgeb hs1] at h0
      rw [le_iff_schluessel s1 s2 hs1 hs2] at h12
      omega
    rw [← lebensalter_charakterisierung geb s2 (lebensalter geb s1) hgeb hgeb2]
    have hself : vollendetAmAnfang geb s1 (lebensalter geb s1) = true :=
      (lebensalter_charakterisierung geb s1 (lebensalter geb s1) hgeb h0).mpr (Nat.le_refl _)
    simp only [vollendetAmAnfang] at hself ⊢
    have hgg := geburtstag_gueltig geb (lebensalter geb s1) hgeb
    rw [le_iff_schluessel _ s2 hgg hs2]
    rw [le_iff_schluessel _ s1 hgg hs1] at hself
    rw [le_iff_schluessel s1 s2 hs1 hs2] at h12
    omega
  · -- s1 liegt vor geb, also lebensalter geb s1 = 0
    have hlt : s1.jahr ≤ geb.jahr := by
      simp only [le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h0
      omega
    simp [lebensalter, hlt]

end Datum
end AustrianLawLean.Grundlagen
