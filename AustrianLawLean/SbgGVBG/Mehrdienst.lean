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

**§ 32 Gem-VBG (LSB40022075, seit 1. Jänner 2002).** Abs 1: Mehr als sechs Stunden Tagesdienstzeit: „eine Ruhepause von einer halben
Stunde“; zwei Viertelstunden oder drei mal zehn Minuten, wenn im Interesse der Bediensteten oder dienstlich notwendig.

**§ 34 Gem-VBG (LSB40003602, seit 1. Jänner 2002).** Abs 1: Nachtarbeit ist regelmäßiger Dienst von mindestens drei Stunden zwischen
22 und 6 Uhr; er darf je 24 Stunden „im Durchschnitt von 14 Kalendertagen acht Stunden nicht überschreiten.“ Abs 2:
Nachtschwerarbeit: in jedem 24-Stunden-Zeitraum mit Nachtarbeit höchstens acht Stunden. Abs 3: Untersuchung auf Wunsch in
Abständen „von nicht mehr als drei Jahren“.

**§ 36 Gem-VBG (LSB40003604, seit 1. Jänner 2002).** Abs 3: „Rufbereitschaft gilt nicht als Dienstzeit.“

**§ 37 Gem-VBG (LSB40027301, seit 8. Juli 2023).** Abs 2: Teilzeitbeschäftigte „dürfen nur dann“ zu Mehrdienst herangezogen werden,
wenn er „zur Aufrechterhaltung des Dienstbetriebes dringend erforderlich ist und Vollzeitbeschäftigte nicht ausreichend zur
Verfügung stehen.“

Fassung: Gesetzesnummer 20000153, Landesrecht Salzburg: § 30 (`LSB40026940`), § 32 (`LSB40022075`), § 34 (`LSB40003602`), § 36 (`LSB40003604`), § 37 (`LSB40027301`).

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
* **Vierteljahr (§ 30 Abs 4):** ein Zeitraum nach Abs 4a (ein bis neun Monate) wird nicht gerechnet.
* **Durchschnitt (§ 34 Abs 1):** Summe der Dienstzeit von 14 Kalendertagen, geteilt durch 14.

## Befunde

* **Sonntag nie Freizeit (`sonntag_nie_freizeit`):** An Sonn- und Feiertagen gibt es für keine Art Zeitausgleich.
* **Alte Stunden (`alte_stunden`):** Für Leistungen bis 2020 endet der Ausgleich spätestens am 31. Dezember 2024, auch bei
  Erstreckung.

## Rechtsprechung

Abfragen (RIS, 28. 12. 2026, Rechtssätze VwGH und Justiz): ‚Gemeinde-Vertragsbedienstetengesetz‘ und ‚GdVBG Slbg 2001‘:
keine Treffer.

## Nicht modelliert

* §§ 28 und 29 (Begriffe, Dienstplan, Gleitzeit); § 31, § 33, § 35 (`SbgGVBG.Ruhezeit`); § 30 Abs 4a; Geldabgeltung (§ 92,
  `SbgGVBG.Nebengebuehren`); § 34 Abs 4, § 36 Abs 1 und 2.
@nicht-modelliert 20000153/p30/abs4a: Der Zeitraum kann auf ein bis neun Monate geändert werden.
@nicht-modelliert 20000153/p32/abs2: Ruhepausen zählen nicht zur Dienstzeit, günstigere Regeln möglich.
@nicht-modelliert 20000153/p34/abs4: Versetzung bei Gesundheitsbeschwerden, Wertung ohne Maß.
@nicht-modelliert 20000153/p36/abs1: Verpflichtung zur Dienststellenbereitschaft, Ermächtigung.
@nicht-modelliert 20000153/p36/abs2: Verpflichtung zur Wohnungsbereitschaft, Ermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 32, 34, 36, 37 Gem-VBG (Salzburg) | `sonntag_nie_freizeit`, `alte_stunden`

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

/-- § 30 Abs 1: Gilt nicht angeordneter Mehrdienst als Mehrdienstleistung? Alle vier Ziffern müssen erfüllt sein. `none` vor 2023.

@key 20000153/p30/abs1 -/
def gleichgehalten (leistung meldung : Datum) (verhinderungTage : Nat) (unerreichbar schadenAbwehr unvermeidbar : Wertung) :
    Option Wertung :=
  (meldungRechtzeitig leistung meldung verhinderungTage).map
    (fun m => Wertung.und unerreichbar (Wertung.und schadenAbwehr (Wertung.und unvermeidbar m)))

example : meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 0 = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 1 = some .ja := by decide +kernel
/- 6. März 2027 ist ein Samstag: Meldung am Montag danach bleibt offen. -/
example : meldungRechtzeitig ⟨2027, 2, 27⟩ ⟨2027, 3, 8⟩ 0 = some .offen := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 .ja .ja .ja = some .ja := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 10⟩ 0 .ja .nein .ja = some .nein := by decide +kernel
example : gleichgehalten ⟨2027, 3, 3⟩ ⟨2027, 3, 11⟩ 0 .ja .ja .ja = some .nein := by decide +kernel
example : gleichgehalten ⟨2022, 12, 31⟩ ⟨2023, 1, 2⟩ 0 .ja .ja .ja = none := by decide +kernel

/-! ## Abgeltung (§ 30 Abs 2 bis 4 und 6) -/

/-- Art der zusätzlichen Zeit. -/
inductive Art where
  /-- Werktagsüberstunde (Abs 3). -/
  | ueberstunde
  /-- Zusätzlicher Dienst Teilbeschäftigter bis zur vollen Wochendienstzeit, noch im selben Vierteljahr ausgleichbar (Abs 4). -/
  | zusatzdienst
  /-- Mehrstunde: nicht im Vierteljahr ausgeglichen (Abs 4). -/
  | mehrstunde
  deriving DecidableEq, Repr

/-- § 30 Abs 2 bis 4: Minuten Freizeit für `minuten` geleisteten Dienst, wenn in Freizeit ausgeglichen wird. `mitGeld`: die
dritte Variante (1 : 1 und zusätzlich Geld). An Sonn- und Feiertagen gibt es keinen Freizeitausgleich (`some 0`).
`none` vor 2023.

@key 20000153/p30/abs2
@key 20000153/p30/abs3
@key 20000153/p30/abs4 -/
def freizeitMinuten (stichtag : Datum) (art : Art) (sonnOderFeiertag mitGeld : Bool) (minuten : Nat) : Option Rat :=
  if Datum.lt stichtag seit2023 then none
  else if sonnOderFeiertag then some 0
  else some <| match art with
    | .zusatzdienst => minuten
    | .ueberstunde => if mitGeld then minuten else (3 * minuten : Rat) / 2
    | .mehrstunde => if mitGeld then minuten else (5 * minuten : Rat) / 4

/-- An Sonn- und Feiertagen ist für keine Art Freizeit vorgesehen. -/
theorem sonntag_nie_freizeit (s : Datum) (a : Art) (g : Bool) (m : Nat) (h : Datum.lt s seit2023 = false) :
    freizeitMinuten s a true g m = some 0 := by
  simp [freizeitMinuten, h]

example : freizeitMinuten ⟨2027, 1, 1⟩ .mehrstunde true true 480 = some 0 := sonntag_nie_freizeit _ _ _ _ (by decide)

example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde false false 60 = some 90 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde false true 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .mehrstunde false false 60 = some 75 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .mehrstunde false true 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .zusatzdienst false false 60 = some 60 := by decide +kernel
example : freizeitMinuten ⟨2027, 1, 1⟩ .ueberstunde true false 60 = some 0 := by decide +kernel
example : freizeitMinuten ⟨2022, 12, 31⟩ .ueberstunde false false 60 = none := by decide +kernel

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
Überstunden nicht gerechnet)? Für Zusatzdienst, der noch auszugleichen ist, nennt der Text keine Mitteilung (`none`), ebenso vor 2023.

@key 20000153/p30/abs3
@key 20000153/p30/abs4 -/
def mitteilungBis (leistung : Datum) : Art → Option Datum
  | .ueberstunde => if Datum.lt leistung seit2023 then none else some (monatsende leistung 1)
  | .mehrstunde => if Datum.lt leistung seit2023 then none else some (monatsende (vierteljahresMonat leistung) 1)
  | .zusatzdienst => none

example : mitteilungBis ⟨2027, 1, 31⟩ .ueberstunde = some ⟨2027, 2, 28⟩ := by decide +kernel
example : mitteilungBis ⟨2027, 1, 31⟩ .mehrstunde = some ⟨2027, 4, 30⟩ := by decide +kernel
example : mitteilungBis ⟨2027, 10, 1⟩ .mehrstunde = some ⟨2028, 1, 31⟩ := by decide +kernel
example : mitteilungBis ⟨2027, 1, 31⟩ .zusatzdienst = none := by decide +kernel

/-- § 30 Abs 5 mit § 130 Abs 19: Bis wann darf Freizeit ausgeglichen werden? `erstreckt`: die Frist wurde erstreckt, weil keine
dienstlichen Interessen entgegenstehen. Leistungen vor 2021: 31. Dezember 2024. Zusatzdienst hat keine eigene Frist (`none`).
Danach ist in Geld abzugelten.

@key 20000153/p30/abs5 -/
def ausgleichBis (leistung : Datum) (art : Art) (erstreckt : Bool) : Option Datum :=
  match art with
  | .zusatzdienst => none
  | _ =>
    if leistung.jahr < 2021 then some ⟨2024, 12, 31⟩
    else
      let basis := if art = .mehrstunde then vierteljahresMonat leistung else leistung
      some (if erstreckt then ⟨basis.jahr + 1, 12, 31⟩ else monatsende basis 6)

/-- Stunden aus Leistungen vor 2021 sind bis spätestens 31. Dezember 2024 auszugleichen, auch bei Erstreckung. -/
theorem alte_stunden (l : Datum) (e : Bool) (h : l.jahr < 2021) :
    ausgleichBis l .ueberstunde e = some ⟨2024, 12, 31⟩ ∧ ausgleichBis l .mehrstunde e = some ⟨2024, 12, 31⟩ := by
  simp [ausgleichBis, h]

example : ausgleichBis ⟨2019, 7, 1⟩ .mehrstunde true = some ⟨2024, 12, 31⟩ := (alte_stunden _ _ (by decide)).2

example : ausgleichBis ⟨2027, 3, 15⟩ .ueberstunde false = some ⟨2027, 9, 30⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 3, 15⟩ .ueberstunde true = some ⟨2028, 12, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 2, 15⟩ .mehrstunde false = some ⟨2027, 9, 30⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 4, 1⟩ .mehrstunde false = some ⟨2027, 12, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2020, 12, 31⟩ .ueberstunde true = some ⟨2024, 12, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2021, 1, 1⟩ .ueberstunde false = some ⟨2021, 7, 31⟩ := by decide +kernel
example : ausgleichBis ⟨2027, 3, 15⟩ .zusatzdienst false = none := by decide +kernel

/-! ## Ruhepause, Nachtarbeit, Bereitschaft (§§ 32, 34, 36) -/

/-- § 32 Abs 1: Mindestpause in Minuten bei einer Tagesdienstzeit von `minuten`. `none` vor 2002.

@key 20000153/p32/abs1 -/
def pauseMinuten (stichtag : Datum) (minuten : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none else some (if 360 < minuten then 30 else 0)

/-- § 32 Abs 1 Satz 2: Ist die Teilung der Pause (Längen in Minuten) zulässig? Eine halbe Stunde immer, zwei Viertelstunden oder
dreimal zehn Minuten nur im Interesse der Bediensteten oder bei dienstlicher Notwendigkeit (`grund`).

@key 20000153/p32/abs1 -/
def teilungZulaessig (teile : List Nat) (grund : Wertung) : Wertung :=
  if teile = [30] then .ja
  else if teile = [15, 15] ∨ teile = [10, 10, 10] then grund
  else .nein

example : pauseMinuten ⟨2027, 1, 1⟩ 360 = some 0 := by decide +kernel
example : pauseMinuten ⟨2027, 1, 1⟩ 361 = some 30 := by decide +kernel
example : pauseMinuten ⟨2001, 12, 31⟩ 600 = none := by decide +kernel
example : teilungZulaessig [30] .nein = .ja := by decide
example : teilungZulaessig [15, 15] .ja = .ja := by decide
example : teilungZulaessig [10, 10, 10] .nein = .nein := by decide
example : teilungZulaessig [20, 10] .ja = .nein := by decide

/-- § 34 Abs 1: Nachtarbeit: regelmäßig mindestens drei Stunden (180 Minuten) Dienst zwischen 22 und 6 Uhr.

@key 20000153/p34/abs1 -/
def nachtarbeit (regelmaessig : Bool) (nachtMinuten : Nat) : Bool := regelmaessig && decide (180 ≤ nachtMinuten)

/-- § 34 Abs 1: Ist der Durchschnitt eingehalten? `summeMinuten`: Dienstzeit in 14 Kalendertagen; Grenze 14 mal 8 Stunden.

@key 20000153/p34/abs1 -/
def durchschnittEingehalten (summeMinuten : Nat) : Bool := decide (summeMinuten ≤ 14 * 480)

/-- § 34 Abs 2: Nachtschwerarbeit: jeder 24-Stunden-Zeitraum mit Nachtarbeit höchstens acht Stunden.

@key 20000153/p34/abs2 -/
def schwerarbeitEingehalten (zeitraumMinuten : List Nat) : Bool := zeitraumMinuten.all (fun m => decide (m ≤ 480))

/-- § 34 Abs 3: Ist die Untersuchung auf Wunsch wieder fällig? Die Abstände dürfen drei Jahre nicht übersteigen: am dritten
Jahrestag noch nicht überschritten.

@key 20000153/p34/abs3 -/
def untersuchungAbstandEingehalten (letzte naechste : Datum) : Bool := Datum.le naechste (Datum.plusJahre letzte 3)

example : nachtarbeit true 180 = true := by decide
example : nachtarbeit true 179 = false := by decide
example : nachtarbeit false 480 = false := by decide
example : durchschnittEingehalten 6720 = true := by decide
example : durchschnittEingehalten 6721 = false := by decide
example : schwerarbeitEingehalten [480, 400] = true := by decide
example : schwerarbeitEingehalten [480, 481] = false := by decide
example : untersuchungAbstandEingehalten ⟨2027, 5, 1⟩ ⟨2030, 5, 1⟩ = true := by decide +kernel
example : untersuchungAbstandEingehalten ⟨2027, 5, 1⟩ ⟨2030, 5, 2⟩ = false := by decide +kernel

/-- § 36: Art der Bereitschaft. -/
inductive Bereitschaft where
  | dienststelle
  | journaldienst
  | wohnung
  | ruf
  deriving DecidableEq, Repr

/-- §§ 28 Abs 1 Z 1 und 36 Abs 3: Zählt die Bereitschaft als Dienstzeit? Dienststellenbereitschaft und Journaldienst ja
(§ 28), Rufbereitschaft nein (§ 36 Abs 3). Zur Wohnungsbereitschaft sagen die Bestimmungen nichts (`none`).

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
