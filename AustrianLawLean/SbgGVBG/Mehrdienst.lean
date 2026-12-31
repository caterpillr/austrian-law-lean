import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gem-VBG): Mehrdienstleistung, Freizeitausgleich, Ruhepause, Nachtarbeit

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
28. Dezember 2026.

**§ 30 Gem-VBG (LSB40026940, in Kraft seit 1. Jänner 2023).** Abs 1: Nicht angeordneter Mehrdienst ist gleichzuhalten, wenn
(Z 1) die zur Anordnung befugte Person nicht erreicht werden konnte, (Z 2) er zur Abwehr eines Schadens unverzüglich notwendig war,
(Z 3) die Notwendigkeit nicht vermeidbar war „und“ (Z 4) er „spätestens innerhalb einer Woche nach der Erbringung schriftlich“
gemeldet wird; bei unverschuldeter Verhinderung „verlängert sie sich um die Dauer der Verhinderung.“ Abs 2: „Mehrdienstleistungen
an Sonn- und Feiertagen sind nicht durch Freizeit auszugleichen, sondern nach besoldungsrechtlichen Vorschriften abzugelten.“
Abs 3: Werktagsüberstunden: Freizeit „im Verhältnis 1 : 1,5“, Geld, oder Freizeit 1 : 1 und Geld; Mitteilung „bis zum Ende des auf
die Leistung der Überstunden folgenden Kalendermonats“. Abs 4: Zusätzlicher Dienst Teilbeschäftigter bis zur vollen
Wochendienstzeit wird 1 : 1 im selben Kalendervierteljahr ausgeglichen, sonst Mehrstunden (Freizeit 1 : 1,25, Geld, oder 1 : 1
und Geld); Mitteilung „bis zum Ende des auf das Kalendervierteljahr folgenden Kalendermonats“. Abs 5: Freizeitausgleich „bis zum
Ende des 6. auf den Kalendermonat der Leistung folgenden Monats“, für Mehrstunden ab Ende des Vierteljahres; Erstreckung „bis zum
Ende des auf die Entstehung des Freizeitausgleichs folgenden Kalenderjahres“, soweit nicht dienstliche Interessen entgegenstehen.

Abs 6: Wunschdienst außerhalb des Dienstplans (Z 1), Gleitzeitguthaben bis zur Obergrenze (Z 2) und pauschal angerechnete
Fortbildungszeiten (Z 3) sind kein Mehrdienst; „Diese Zeiten sind, soweit dies nicht bereits erfolgt ist, ausschließlich im
Verhältnis 1 : 1 in Freizeit auszugleichen.“

**§ 32 Gem-VBG (LSB40022075, seit 1. Jänner 2002).** Abs 1: Mehr als sechs Stunden Tagesdienstzeit: „eine Ruhepause von einer halben
Stunde“; zwei Viertelstunden oder drei mal zehn Minuten, wenn im Interesse der Bediensteten oder dienstlich notwendig.

**§ 34 Gem-VBG (LSB40003602, seit 1. Jänner 2002).** Abs 1: Nachtarbeit ist regelmäßiger Dienst von mindestens drei Stunden zwischen
22 und 6 Uhr; er darf je 24 Stunden „im Durchschnitt von 14 Kalendertagen acht Stunden nicht überschreiten.“ Abs 2:
Nachtschwerarbeit: in jedem 24-Stunden-Zeitraum mit Nachtarbeit höchstens acht Stunden. Abs 3: Untersuchung auf Wunsch in
Abständen „von nicht mehr als drei Jahren“.

**§ 35 Gem-VBG (LSB40013213, Fassung seit 1. Jänner 2012).** Abs 1: §§ 31 bis 33 und 34 Abs 1 und 2 gelten nicht für
Gemeinde- und Stadtamtsleitungen; Abs 2 und 4 nehmen weitere Beschäftigte von §§ 31 bis 34 aus. Die Ergebnisse beruhen außerdem
auf § 70 Abs 4, § 92 Abs 7 und § 130 Abs 19.

**§ 36 Gem-VBG (LSB40003604, seit 1. Jänner 2002).** Abs 3: „Rufbereitschaft gilt nicht als Dienstzeit.“

**§ 37 Gem-VBG (LSB40027301, seit 8. Juli 2023).** Abs 2: Teilzeitbeschäftigte „dürfen nur dann“ zu Mehrdienst herangezogen werden,
wenn er „zur Aufrechterhaltung des Dienstbetriebes dringend erforderlich ist und Vollzeitbeschäftigte nicht ausreichend zur
Verfügung stehen.“

**§ 28 Abs 1 Z 1 Gem-VBG (LSB40026938, seit 1. Jänner 2023).** Dienstzeit sind auch die Zeit „einer Dienststellenbereitschaft“,
„eines Journaldienstes“ und „einer Mehrdienstleistung“.

Fassung: Gesetzesnummer 20000153, Landesrecht Salzburg: § 28 (`LSB40026938`), § 30 (`LSB40026940`), § 32 (`LSB40022075`), § 34 (`LSB40003602`), § 36 (`LSB40003604`), § 37 (`LSB40027301`).

**Geltungsbereich (§ 1, § 2):** Gemeinden und Gemeindeverbände im Land Salzburg ohne die Landeshauptstadt Salzburg, mit den
Ausnahmen des § 1 Abs 4 und allfälliger Verordnungen nach § 2. Ob jemand darunter fällt, prüft das Modell nicht.

## Geltungsbeginn

Funktionen mit Stichtag geben vor der genannten Fassung `none`. § 130 Abs 19: Für Über- und Mehrstunden aus Leistungen vor dem
Jahr 2021 endet der Ausgleichszeitraum des § 30 Abs 5 am 31. Dezember 2024 (`ausgleichBis`); die übrigen Regeln des § 30 gelten
erst für Leistungen seit 2023 (frühere Fassungen nicht modelliert).

## Lesarten

* **Wochenfrist (§ 30 Abs 1 Z 4):** eine Woche endet am gleichnamigen Tag (§ 902 Abs 2 ABGB); ob ein Ende am Samstag, Sonntag oder
  Feiertag auf den nächsten Werktag rückt (§ 903 ABGB), bleibt `offen`. Die Verhinderung wird in Tagen angehängt.
* **Entstehung (§ 30 Abs 5):** als Jahr der Leistung (Überstunden) bzw. Jahr des Vierteljahresendes (Mehrstunden) gelesen.
* **Vierteljahr (§ 30 Abs 4):** ein Zeitraum nach Abs 4a (ein bis neun Monate) wird nicht gerechnet (`none`).
* **Durchschnitt (§ 34 Abs 1):** Summe der Dienstzeit von 14 Kalendertagen, geteilt durch 14.

## Befunde

* **Erstreckung verkürzt nie (`erstreckung_nie_kuerzer`):** Der erstreckte Ausgleichszeitraum endet nie vor dem gewöhnlichen.
* **Wunschdienst 1 : 1:** Zeiten nach § 30 Abs 6 sind kein Mehrdienst, aber 1 : 1 in Freizeit auszugleichen, auch an Sonn- und
  Feiertagen (Lesart: Der Schlussteil kennt keine Sonntagsausnahme).

## Rechtsprechung

Abfragen (RIS, 28. 12. 2026, Rechtssätze VwGH und Justiz): ‚Gemeinde-Vertragsbedienstetengesetz‘ und ‚GdVBG Slbg 2001‘:
keine Treffer.

## Nicht modelliert

* § 28 Abs 2 und 3 und Abs 1 Z 2 bis 5, § 29 (Dienstplan, Gleitzeit), § 31, § 33, die Fristen des § 30 bei einem Zeitraum nach
  Abs 4a, Geldabgeltung (§ 92), der Zulagen- und Nebengebührenkatalog der Gemeinde (§ 70 Abs 4), § 34 Abs 4, § 36 Abs 1 und 2.
* § 30 Abs 2 Satz 1 (Reihenfolge des Ausgleichs: außerhalb der Nachtzeit zuerst), § 32 Abs 2 Satz 1 (Ruhepausen zählen nicht
  zur Dienstzeit).
@nicht-modelliert 20000153/p30/abs2/satz1: Reihenfolge des Ausgleichs.
@nicht-modelliert 20000153/p32/abs2/satz1: Ruhepausen zählen nicht zur Dienstzeit.
@nicht-modelliert 20000153/p28/abs2: Reisezeiten als Dienstzeit, abweichende Vereinbarung.
@nicht-modelliert 20000153/p28/abs3: Anrechnung von Fortbildungszeiten.
@nicht-modelliert 20000153/p37/abs1: Änderung des Beschäftigungsausmaßes auf Wunsch.
@nicht-modelliert 20000153/p37/abs3: Leitungsfunktion bei herabgesetzter Beschäftigung.
@nicht-modelliert 20000153/p37/abs4: Dauer der Teilbeschäftigung.
@nicht-modelliert 20000153/p30/abs4a: Die Fristen bei geändertem Zeitraum werden nicht gerechnet.
@nicht-modelliert 20000153/p30/abs5a: Außer Kraft getreten mit 31. Dezember 2021.
@nicht-modelliert 20000153/p34/abs4: Versetzung bei Gesundheitsbeschwerden, Wertung ohne Maß.
@nicht-modelliert 20000153/p36/abs1: Verpflichtung zur Dienststellenbereitschaft, Ermächtigung.
@nicht-modelliert 20000153/p36/abs2: Verpflichtung zur Wohnungsbereitschaft, Ermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 32, 34, 36, 37 Gem-VBG (Salzburg) | `erstreckung_nie_kuerzer`

namespace AustrianLawLean.SbgGVBG.Mehrdienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassung des § 30 (LGBl. Nr. 118/2022). -/
def seit2023 : Datum := ⟨2023, 1, 1⟩

/-! ## Mehrdienst ohne Anordnung (§ 30 Abs 1) -/

/-- § 30 Abs 1 Z 4: Ist die schriftliche Meldung am `meldung` rechtzeitig? Eine Woche nach der Erbringung, verlängert um
`verhinderungTage`. `ja` bis zum rechnerischen Ende, `nein` nach dem auf den nächsten Werktag verschobenen, dazwischen `offen`.
`none` vor 2023.

@key 20000153/p30/abs1 -/
def meldungRechtzeitig (leistung meldung : Datum) (verhinderungTage : Nat) : Option Wertung :=
  if Datum.lt leistung seit2023 then none
  else
    let t := (Datum.plusTage leistung (7 + verhinderungTage)).toTag
    let spaet := (Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) t).spaet
    some ((Fristende.Ende.aus t spaet).rechtzeitig meldung.toTag)

/-- § 30 Abs 1 und 6: Gilt nicht angeordneter Mehrdienst als Mehrdienstleistung? Alle vier Ziffern des Abs 1 müssen erfüllt sein,
und kein Fall des Abs 6 darf vorliegen (`ausgenommen`, siehe `keinMehrdienst`). `none` vor 2023.

@key 20000153/p30/abs1 -/
def gleichgehalten (leistung meldung : Datum) (verhinderungTage : Nat) (unerreichbar schadenAbwehr unvermeidbar : Wertung)
    (ausgenommen : Bool) : Option Wertung :=
  (meldungRechtzeitig leistung meldung verhinderungTage).map
    (fun m => Wertung.und (Wertung.ofBool (!ausgenommen))
      (Wertung.und unerreichbar (Wertung.und schadenAbwehr (Wertung.und unvermeidbar m))))

example : meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 0 = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 1 = some .ja := by decide +kernel
/- 6. März 2027 ist ein Samstag: Meldung am Montag danach bleibt offen. -/
example : meldungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 8⟩ 0 = some .offen := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 .ja .ja .ja false = some .ja := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 .ja .ja .ja true = some .nein := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 .ja .nein .ja false = some .nein := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 0 .ja .ja .ja false = some .nein := by decide +kernel
example : gleichgehalten ⟨2022, 12, 31⟩ ⟨2023, 1, 2⟩ 0 .ja .ja .ja false = none := by decide +kernel

/-! ## Abgeltung (§ 30 Abs 2 bis 4 und 6) -/

/-- Art der zusätzlichen Zeit. -/
inductive Art where
  /-- Werktagsüberstunde (Abs 3). -/
  | ueberstunde
  /-- Zusätzlicher Dienst Teilbeschäftigter bis zur vollen Wochendienstzeit, noch im selben Vierteljahr ausgleichbar (Abs 4). -/
  | zusatzdienst
  /-- Mehrstunde: nicht im Vierteljahr ausgeglichen (Abs 4). -/
  | mehrstunde
  /-- Zeit nach § 30 Abs 6 (Wunschdienst, Gleitzeitguthaben, pauschal angerechnete Fortbildung), noch nicht ausgeglichen. -/
  | abs6
  deriving DecidableEq, Repr

/-- § 30 Abs 2 bis 4: Minuten Freizeit für `minuten` geleisteten Dienst, wenn in Freizeit ausgeglichen wird. `mitGeld`: die
dritte Variante (1 : 1 und zusätzlich Geld). Zeiten nach Abs 6 (`abs6`) sind, außer bei Empfängen (§ 92 Abs 7), 1 : 1 auszugleichen (Lesart: auch an Sonn-
und Feiertagen und trotz Verwendungszulage, weil sie kein Mehrdienst sind). Sonst kein Freizeitausgleich (`some 0`) an Sonn- und Feiertagen, wenn die Mehrleistung mit
der Verwendungszulage abgegolten ist (`abgegolten`, § 70 Abs 4, ein Grenzwert des Zulagenkatalogs ist nicht überschritten) und
für die Teilnahme an Empfängen und gesellschaftlichen Veranstaltungen (`empfang`, § 92 Abs 7). `none` vor 2023.

@key 20000153/p30/abs2
@key 20000153/p30/abs3
@key 20000153/p30/abs4
@key 20000153/p30/abs6/s1 -/
def freizeitMinuten (stichtag : Datum) (art : Art) (sonnOderFeiertag mitGeld abgegolten empfang : Bool) (minuten : Nat) :
    Option Rat :=
  if Datum.lt stichtag seit2023 then none
  else if empfang || (art != .abs6 && (sonnOderFeiertag || abgegolten)) then some 0
  else some <| match art with
    | .zusatzdienst => minuten
    | .abs6 => minuten
    | .ueberstunde => if mitGeld then minuten else (3 * minuten : Rat) / 2
    | .mehrstunde => if mitGeld then minuten else (5 * minuten : Rat) / 4

/-- Ausgewiesen: entfaltet nur die Definition. An Sonn- und Feiertagen ist für keine Art des Mehrdienstes Freizeit vorgesehen. -/
theorem sonntag_nie_freizeit_sbg_gemeinde (s : Datum) (a : Art) (g z e : Bool) (m : Nat) (h : Datum.lt s seit2023 = false)
    (ha : a ≠ .abs6) : freizeitMinuten s a true g z e m = some 0 := by
  cases a <;> simp_all [freizeitMinuten]

example : freizeitMinuten ⟨2027, 1, 1⟩ .abs6 false false false false 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .abs6 true false true false 60 = some 60 := by decide +kernel

example : freizeitMinuten ⟨2027, 1, 1⟩ .mehrstunde true true false false 480 = some 0 := sonntag_nie_freizeit_sbg_gemeinde _ _ _ _ _ _ (by decide) (by decide)

example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde false false false false 60 = some 90 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde false true false false 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .mehrstunde false false false false 60 = some 75 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .mehrstunde false true false false 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .zusatzdienst false false false false 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde true false false false 60 = some 0 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde false false true false 60 = some 0 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde false false false true 60 = some 0 := by decide +kernel
example : freizeitMinuten ⟨2022, 12, 31⟩ .ueberstunde false false false false 60 = none := by decide +kernel

/-- § 30 Abs 6: Gründe, aus denen Zeit jedenfalls nicht als Mehrdienstleistung gilt. `gleitzeitInnerhalbObergrenze`: Z 2;
`fortbildungPauschal`: Z 3.

@key 20000153/p30/abs6 -/
def keinMehrdienst (aufEigenenWunsch gleitzeitInnerhalbObergrenze fortbildungPauschal : Bool) : Bool :=
  aufEigenenWunsch || gleitzeitInnerhalbObergrenze || fortbildungPauschal

example : keinMehrdienst false false false = false := by decide
example : keinMehrdienst true false false = true := by decide
example : keinMehrdienst false true false = true := by decide
example : keinMehrdienst false false true = true := by decide

/-! ## Fristen für Mitteilung und Ausgleich (§ 30 Abs 3 bis 5) -/

/-- Letzter Tag des Monats, der `n` Monate auf den Monat von `d` folgt. -/
def monatsende (d : Datum) (n : Nat) : Datum :=
  let m := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ n
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- Letzter Monat des Kalendervierteljahres von `d`, als Datum des ersten Tages. -/
def vierteljahresMonat (d : Datum) : Datum := ⟨d.jahr, ((d.monat - 1) / 3 + 1) * 3, 1⟩

/-- § 30 Abs 3 und 4: Bis wann ist mitzuteilen, wie abgegolten wird (rechnerisches Ende; Erstreckung mit Zustimmung bei
Überstunden nicht gerechnet)? `geaendert`: der Zeitraum des Abs 4 ist nach Abs 4a anders festgelegt; dann rechnet das Modell die
Frist für Mehrstunden nicht (`none`). Für Zusatzdienst nennt der Text keine Mitteilung (`none`), ebenso vor 2023.

@key 20000153/p30/abs3
@key 20000153/p30/abs4 -/
def mitteilungBis (leistung : Datum) (geaendert : Bool) : Art → Option Datum
  | .ueberstunde => if Datum.lt leistung seit2023 then none else some (monatsende leistung 1)
  | .mehrstunde =>
    if Datum.lt leistung seit2023 || geaendert then none else some (monatsende (vierteljahresMonat leistung) 1)
  | .zusatzdienst | .abs6 => none

example : mitteilungBis ⟨2027, 1, 31⟩ false .ueberstunde = some ⟨2027, 2, 28⟩ := by decide +kernel
example : mitteilungBis ⟨2027, 1, 31⟩ false .mehrstunde = some ⟨2027, 4, 30⟩ := by decide +kernel
example : mitteilungBis ⟨2027, 10, 1⟩ false .mehrstunde = some ⟨2028, 1, 31⟩ := by decide +kernel
example : mitteilungBis ⟨2027, 1, 31⟩ true .mehrstunde = none := by decide +kernel
example : mitteilungBis ⟨2027, 1, 31⟩ false .zusatzdienst = none := by decide +kernel

/-- § 30 Abs 5 mit § 130 Abs 19: Bis wann darf Freizeit ausgeglichen werden? `erstreckt`: die Frist wurde erstreckt, weil keine
dienstlichen Interessen entgegenstehen; `geaendert`: Zeitraum nach Abs 4a (für Mehrstunden dann `none`). Leistungen vor 2021:
31. Dezember 2024. Leistungen 2021 und 2022: `none` (nicht modelliert). Zusatzdienst hat keine eigene Frist (`none`). Danach ist in
Geld abzugelten.

@key 20000153/p30/abs5 -/
def ausgleichBis (leistung : Datum) (art : Art) (erstreckt geaendert : Bool) : Option Datum :=
  match art with
  | .zusatzdienst | .abs6 => none
  | _ =>
    if leistung.jahr < 2021 then some ⟨2024, 12, 31⟩
    else if Datum.lt leistung seit2023 || (decide (art = .mehrstunde) && geaendert) then none
    else
      let basis := if art = .mehrstunde then vierteljahresMonat leistung else leistung
      some (if erstreckt then ⟨basis.jahr + 1, 12, 31⟩ else monatsende basis 6)

/-- Der erstreckte Ausgleichszeitraum (§ 30 Abs 5) endet nie vor dem gewöhnlichen. -/
theorem erstreckung_nie_kuerzer (l : Datum) (a : Art) (g : Bool) (x y : Datum) (h1 : 1 ≤ l.monat) (h2 : l.monat ≤ 12)
    (hx : ausgleichBis l a false g = some x) (hy : ausgleichBis l a true g = some y) : Datum.lt y x = false := by
  have key : ∀ b : Datum, b.jahr = l.jahr → 1 ≤ b.monat → b.monat ≤ 12 →
      Datum.lt ⟨b.jahr + 1, 12, 31⟩ (monatsende b 6) = false := by
    intro b _ hb1 hb2
    have ht : Datum.tageImMonat (monatsende b 6).jahr (monatsende b 6).monat ≤ 31 := by
      unfold Datum.tageImMonat; split <;> (try split) <;> omega
    have hj : (monatsende b 6).jahr = b.jahr + (b.monat - 1 + 6) / 12 := rfl
    have hm : (monatsende b 6).monat = (b.monat - 1 + 6) % 12 + 1 := rfl
    have hd : (monatsende b 6).tag ≤ 31 := ht
    simp [Datum.lt]
    omega
  have hv1 : 1 ≤ (vierteljahresMonat l).monat := by simp [vierteljahresMonat]; omega
  have hv2 : (vierteljahresMonat l).monat ≤ 12 := by simp [vierteljahresMonat]; omega
  by_cases c : l.jahr < 2021
  · cases a <;> simp [ausgleichBis, c] at hx hy <;> subst hx hy <;> decide
  · by_cases c2 : Datum.lt l seit2023 = true ∨ (a = .mehrstunde ∧ g = true)
    · cases a <;> simp [ausgleichBis, c] at hx hy <;> simp_all
    · have c3 : Datum.lt l seit2023 = false := by
        cases h : Datum.lt l seit2023 <;> simp_all
      cases a <;> simp [ausgleichBis, c, c3] at hx hy
      · subst hx hy; exact key l rfl h1 h2
      · cases g <;> simp at hx hy c2
        subst hx hy; exact key (vierteljahresMonat l) rfl hv1 hv2

/-- Ausgewiesen: entfaltet nur die Definition. Stunden aus Leistungen vor 2021 sind bis spätestens 31. Dezember 2024 auszugleichen, auch bei Erstreckung. -/
theorem alte_stunden (l : Datum) (e g : Bool) (h : l.jahr < 2021) :
    ausgleichBis l .ueberstunde e g = some ⟨2024, 12, 31⟩ ∧ ausgleichBis l .mehrstunde e g = some ⟨2024, 12, 31⟩ := by
  simp [ausgleichBis, h]

example : ausgleichBis ⟨2019, 7, 1⟩ .mehrstunde true false = some ⟨2024, 12, 31⟩ := (alte_stunden _ _ _ (by decide)).2

example : ausgleichBis ⟨2027, 3, 15⟩ .ueberstunde false false = some ⟨2027, 9, 30⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 3, 15⟩ .ueberstunde true false = some ⟨2028, 12, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 2, 15⟩ .mehrstunde false false = some ⟨2027, 9, 30⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 4, 1⟩ .mehrstunde false false = some ⟨2027, 12, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 4, 1⟩ .mehrstunde false true = none := by decide +kernel
example : ausgleichBis ⟨2020, 12, 31⟩ .ueberstunde true false = some ⟨2024, 12, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2022, 12, 31⟩ .ueberstunde false false = none := by decide +kernel
example : ausgleichBis ⟨2023, 1, 1⟩ .ueberstunde false false = some ⟨2023, 7, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 3, 15⟩ .zusatzdienst false false = none := by decide +kernel

/-! ## Ruhepause, Nachtarbeit, Bereitschaft (§§ 32, 34, 36) -/

/-- § 35: Sind die §§ 32 und 34 Abs 1 und 2 anzuwenden? Nicht auf Gemeinde- oder Stadtamtsleitungen (Abs 1) und Beschäftigte in
Betrieben oder unter dem Krankenanstalten-Arbeitszeitgesetz (Abs 4); nicht, soweit unaufschiebbare Tätigkeiten zwingend
entgegenstehen (Abs 2, `entgegen`). -/
def anwendbar (amtsleitung betrieb : Bool) (entgegen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!amtsleitung && !betrieb)) (Wertung.nicht entgegen)

example : anwendbar false false .nein = .ja := by decide
example : anwendbar true false .nein = .nein := by decide
example : anwendbar false true .nein = .nein := by decide
example : anwendbar false false .offen = .offen := by decide

/-- § 32 Abs 1: Mindestpause in Minuten bei einer Tagesdienstzeit von `minuten`. `none` vor 2012 (frühere Fassung des § 35 nicht
geprüft) und wenn nicht feststeht, dass
die Bestimmung nach § 35 anzuwenden ist.

@key 20000153/p32/abs1 -/
def pauseMinuten (stichtag : Datum) (gilt : Wertung) (minuten : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2012, 1, 1⟩ then none
  else if gilt = .ja then some (if 360 < minuten then 30 else 0)
  else none

/-- § 32 Abs 1 Satz 2 und Abs 2: Ist die Teilung der Pause (Längen in Minuten) zulässig? Eine halbe Stunde immer, zwei
Viertelstunden oder dreimal zehn Minuten im Interesse der Bediensteten oder bei dienstlicher Notwendigkeit (`grund`); anderes nur,
wenn eine für die Bediensteten günstigere Festlegung es trägt (`guenstiger`, Abs 2). `none`, wenn nicht feststeht, dass § 32
nach § 35 anzuwenden ist (`gilt`).

@key 20000153/p32/abs1
@key 20000153/p32/abs2 -/
def teilungZulaessig (gilt : Wertung) (teile : List Nat) (grund guenstiger : Wertung) : Option Wertung :=
  if gilt = .ja then
    some (Wertung.oder guenstiger
      (if teile = [30] then .ja
       else if teile = [15, 15] ∨ teile = [10, 10, 10] then grund
       else .nein))
  else none

example : pauseMinuten ⟨2027, 1, 1⟩ .ja 360 = some 0 := by decide +kernel
example : pauseMinuten ⟨2027, 1, 1⟩ .ja 361 = some 30 := by decide +kernel
example : pauseMinuten ⟨2027, 1, 1⟩ (anwendbar true false .nein) 400 = none := by decide +kernel
example : pauseMinuten ⟨2011, 12, 31⟩ .ja 600 = none := by decide +kernel
example : teilungZulaessig (anwendbar true false .nein) [10, 10, 10] .nein .nein = none := by decide
example : teilungZulaessig .ja [30] .nein .nein = some .ja := by decide
example : teilungZulaessig .ja [15, 15] .ja .nein = some .ja := by decide
example : teilungZulaessig .ja [10, 10, 10] .nein .nein = some .nein := by decide
example : teilungZulaessig .ja [45] .nein .ja = some .ja := by decide
example : teilungZulaessig .ja [20, 10] .ja .offen = some .offen := by decide

/-- § 34 Abs 1: Nachtarbeit: regelmäßig mindestens drei Stunden (180 Minuten) Dienst zwischen 22 und 6 Uhr.

@key 20000153/p34/abs1 -/
def nachtarbeit (regelmaessig : Bool) (nachtMinuten : Nat) : Bool := regelmaessig && decide (180 ≤ nachtMinuten)

/-- § 34 Abs 1: Ist bei Nachtarbeit (`nacht`, siehe `nachtarbeit`) der Durchschnitt eingehalten? `summeMinuten`: Dienstzeit in
14 Kalendertagen; Grenze 14 mal 8 Stunden. `none` ohne Nachtarbeit oder wenn die Anwendbarkeit (§ 35) nicht feststeht.

@key 20000153/p34/abs1 -/
def durchschnittEingehalten (gilt : Wertung) (nacht : Bool) (summeMinuten : Nat) : Option Bool :=
  if gilt = .ja ∧ nacht = true then some (decide (summeMinuten ≤ 14 * 480)) else none

/-- § 34 Abs 2: Bei Nachtschwerarbeit (`schwer`): jeder 24-Stunden-Zeitraum mit Nachtarbeit höchstens acht Stunden. `none`, wenn
Nachtschwerarbeit oder Anwendbarkeit (§ 35) nicht feststehen.

@key 20000153/p34/abs2 -/
def schwerarbeitEingehalten (gilt schwer : Wertung) (zeitraumMinuten : List Nat) : Option Bool :=
  if gilt = .ja ∧ schwer = .ja then some (zeitraumMinuten.all (fun m => decide (m ≤ 480))) else none

/-- § 34 Abs 3: Hält der nächste Untersuchungstermin den Abstand von höchstens drei Jahren ein? Am dritten Jahrestag noch ja.
Untersucht werden nur Nachtarbeiterinnen und Nachtarbeiter (`nacht`, siehe `nachtarbeit`) auf eigenen Wunsch (`gewuenscht`),
sonst `none`. `gilt`: die Bestimmung ist nach § 35 Abs 2 und 4 anzuwenden; Abs 1 nimmt Amtsleitungen von Abs 3 nicht aus, also
`anwendbar false betrieb entgegen`.

@key 20000153/p34/abs3 -/
def untersuchungAbstandEingehalten (gilt : Wertung) (nacht gewuenscht : Bool) (letzte naechste : Datum) : Option Bool :=
  if gilt = .ja ∧ nacht = true ∧ gewuenscht = true then some (Datum.le naechste (Datum.plusJahre letzte 3)) else none

example : nachtarbeit true 180 = true := by decide
example : nachtarbeit true 179 = false := by decide
example : nachtarbeit false 480 = false := by decide
example : durchschnittEingehalten .ja true 6720 = some true := by decide
example : durchschnittEingehalten .ja true 6721 = some false := by decide
example : durchschnittEingehalten .ja false 6721 = none := by decide
example : schwerarbeitEingehalten .ja .ja [480, 400] = some true := by decide
example : schwerarbeitEingehalten .ja .ja [480, 481] = some false := by decide
example : schwerarbeitEingehalten .ja .offen [481] = none := by decide
example : untersuchungAbstandEingehalten .ja true true ⟨2027, 5, 1⟩ ⟨2030, 5, 1⟩ = some true := by decide +kernel
example : untersuchungAbstandEingehalten .ja true true ⟨2027, 5, 1⟩ ⟨2030, 5, 2⟩ = some false := by decide +kernel
example : untersuchungAbstandEingehalten .nein true true ⟨2027, 5, 1⟩ ⟨2030, 5, 2⟩ = none := by decide +kernel
example : untersuchungAbstandEingehalten .ja false true ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ = none := by decide +kernel
example : untersuchungAbstandEingehalten .ja true false ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ = none := by decide +kernel
/- Für die Amtsleitung gilt Abs 3 (§ 35 Abs 1 nennt ihn nicht). -/
example : untersuchungAbstandEingehalten (anwendbar false false .nein) true true ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ = some false := by
  decide +kernel

/-- § 36: Art der Bereitschaft. -/
inductive Bereitschaft where
  | dienststelle
  | journaldienst
  | wohnung
  | ruf
  deriving DecidableEq, Repr

/-- §§ 28 Abs 1 Z 1 und 36 Abs 3: Zählt die Bereitschaft als Dienstzeit? Dienststellenbereitschaft und Journaldienst ja
(§ 28), Rufbereitschaft nein (§ 36 Abs 3). Zur Wohnungsbereitschaft sagen die Bestimmungen nichts (`none`).

@key 20000153/p28/abs1
@key 20000153/p36/abs3 -/
def istDienstzeit : Bereitschaft → Option Bool
  | .dienststelle | .journaldienst => some true
  | .ruf => some false
  | .wohnung => none

example : istDienstzeit .ruf = some false := by decide
example : istDienstzeit .journaldienst = some true := by decide
example : istDienstzeit .wohnung = none := by decide

/-! ## Mehrdienst Teilbeschäftigter (§ 37 Abs 2) -/

/-- § 37 Abs 2: Sind die beiden notwendigen Voraussetzungen für die Heranziehung Teilzeitbeschäftigter erfüllt? `ja` heißt nur,
dass diese Bestimmung nicht entgegensteht. `none` vor dem 8. Juli 2023.

@key 20000153/p37/abs2 -/
def teilzeitMehrdienstNichtGehindert (stichtag : Datum) (dringend vollzeitNichtAusreichend : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2023, 7, 8⟩ then none else some (Wertung.und dringend vollzeitNichtAusreichend)

example : teilzeitMehrdienstNichtGehindert ⟨2027, 1, 1⟩ .ja .nein = some .nein := by decide +kernel
example : teilzeitMehrdienstNichtGehindert ⟨2027, 1, 1⟩ .ja .ja = some .ja := by decide +kernel
example : teilzeitMehrdienstNichtGehindert ⟨2023, 7, 7⟩ .ja .ja = none := by decide +kernel

end AustrianLawLean.SbgGVBG.Mehrdienst
