import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Verwaltungspraktikum (§§ 72a bis 72c)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
28. Dezember 2026, CC BY 4.0. § 72a (`LOO40005768`, seit 1. Juni 2005), § 72b (`LOO40005769`, seit 1. Juni 2005), § 72c
(`LOO40000936`, seit 1. Jänner 2001).

Zitate:
* **§ 72a Abs 2**: „höchstens neun Monate dauern.“
* **§ 72b Abs 1**: „in der Höhe von 74% des Gehalts der Funktionslaufbahn (LD) 16, Gehaltsstufe 1.“
* **§ 72b Abs 3**: „im Gesamtausmaß von 20 Arbeitstagen“
* **§ 72b Abs 5**: „bis zur Dauer von höchstens 20 Kalendertagen besteht.“
* **§ 72c Abs 2**: „spätestens zehn Arbeitstage vor der beabsichtigten Beendigung des Verwaltungspraktikums bekanntzugeben.“

## Geltungsbeginn

Die Aufnahme-, Urlaubs-, Krankheits- und Beendigungsfunktionen nehmen den Tag der Aufnahme, des Anspruchs bzw. der Erklärung
und geben vor dem 1. Juni 2005 (§ 72c: vor dem 1. Jänner 2001) `none`. `ausgenommen`, `ausbildungsbeitrag`, `sonderzahlung` und
`anrechnungBeiWiederantritt` kennen keinen Tag und rechnen nach der oben genannten Fassung.

## Rechtsprechung

Abgefragt am 28. 12. 2026 (‚Oö. LVBG §72b und §72c‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Kein Karenzurlaub zur Pflege, kein Freijahr, kein Urlaubsvorgriff** (`ausgenommen_beispiele`): § 72a Abs 3 nimmt §§ 24 bis 28, 38 bis 40
  und 48 bis 50 aus.
* **Ohne Dienstunfall höchstens 20 Krankheitstage** Ausbildungsbeitrag, Fortsetzungserkrankungen mitgerechnet
  (`krank_hoechstens_zwanzig`).

## Lesarten

* Die Krankheitstage (§ 72b Abs 5) setzen wie § 29 Abs 1 voraus, dass der Dienst angetreten ist; das ist keine Eingabe.
* „in den ersten vier Monaten … zwei Arbeitstage pro Monat“ für jeden begonnenen Kalendermonat; ab dem fünften Monat ist der
  Gesamtanspruch von 20 Arbeitstagen erreicht.
* § 72a Abs 3 wendet nur den 1. Abschnitt an: Die Abschnitte 1a (§§ 60a bis 60g) und 2 (§§ 61 bis 72) gelten nicht; für die
  Bestimmungen ab § 73 ist es `offen`.
* § 29 Abs 6 (Dienstunfall: Leistungen über die Zeiträume hinaus) ist für Praktikantinnen und Praktikanten nicht ausgenommen; wie
  er zur Höchstdauer von 20 Tagen steht, ist `offen`.
* Eine Erklärung, die nicht schriftlich ist, beendet nach § 72c Abs 1 Z 2 und 3 nicht; in der Probezeit genügt jede Erklärung. Ob
  eine Erklärung mit weniger als zehn Arbeitstagen Frist später wirkt oder unwirksam ist, sagt das Gesetz nicht: `offen`.

## Nicht modelliert

* Fahrtkostenzuschuss, Kinderbeihilfe als solche und Reisegebühren (§ 72b Abs 2).
* Die Auszahlungstermine der Sonderzahlung (§ 72b Abs 2 mit dem sinngemäß geltenden § 21 Abs 2).
* Die Gründe des § 53 Abs 2 selbst und die Entlassung nach § 55 (§ 72c Abs 3, 4).
* § 72a Abs 3: die „sinngemäße“ Anwendung der übrigen Bestimmungen.
* @nicht-modelliert 10000420/p72b/abs2/satz1-3: Kinderbeihilfe und Fahrtkostenzuschuss richten sich nach dem Oö. LGG.
* @nicht-modelliert 10000420/p72b/abs2/satz4-6: Reisegebührenvorschrift.
* @nicht-modelliert 10000420/p72c/abs3: Beendigung des karenzierten Dienstverhältnisses mit.
* @nicht-modelliert 10000420/p72c/abs4: Landesbeamtinnen und Landesbeamte.
-/

-- Modultabelle: §§ 72a–72c Oö. LVBG (Verwaltungspraktikum: Aufnahme, Bezug, Urlaub, Krankheit, Beendigung) | `krank_hoechstens_zwanzig`, `ausgenommen_beispiele`

namespace AustrianLawLean.OoeLVBG.Praktikum

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- § 72a Abs 1 und 2: ob ein Verwaltungspraktikum mit dieser Dauer (Monate, einschließlich Probezeit) eingegangen werden kann;
nie `ja`, weil „kann“: `offen` heißt nicht ausgeschlossen.
@key 10000420/p72a/abs1
@key 10000420/p72a/abs2 -/
def aufnehmbar (stichtag : Datum) (universitaet : Wertung) (monate : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2005, 6, 1⟩ then none
  else some (Wertung.und universitaet (Wertung.und (Wertung.ofBool (decide (monate ≤ 9))) .offen))

/-- Universitätsabschluss und höchstens neun Monate, sonst ausgeschlossen. -/
theorem praktikum_aufnahme_grenzen :
    aufnehmbar ⟨2026, 1, 1⟩ .ja 9 = some .offen ∧ aufnehmbar ⟨2026, 1, 1⟩ .ja 10 = some .nein ∧
    aufnehmbar ⟨2026, 1, 1⟩ .nein 6 = some .nein ∧ aufnehmbar ⟨2005, 5, 31⟩ .ja 6 = none := by decide

/-- § 72a Abs 3: ob eine Bestimmung des 1. Abschnitts (§ `n` mit Buchstabe `z`) für Praktikantinnen und Praktikanten
**nicht** gilt. Für § 29 ist es `offen`, weil nur die Abs 2, 3 und 9 ausgenommen sind. §§ 60a bis 60g und 61 bis 72 liegen in
anderen Abschnitten (`ja`), §§ 72a bis 72c sind dieser Abschnitt (`nein`), ab § 73 `offen`.
@key 10000420/p72a/abs3 -/
def ausgenommen (n : Nat) (z : String) : Wertung :=
  if n == 29 || 73 ≤ n then .offen
  else if 61 ≤ n then Wertung.ofBool (!(n == 72 && z != ""))
  else Wertung.ofBool
    ((n == 10 && (z == "" || z == "a")) || (15 ≤ n && n ≤ 20 && z == "") || n == 22 && z == "" ||
      (24 ≤ n && n ≤ 28) || (30 ≤ n && n ≤ 30 && (z == "" || z == "a" || z == "b" || z == "c" || z == "d")) ||
      (32 ≤ n && n ≤ 36) || (38 ≤ n && n ≤ 41) || n == 45 || (48 ≤ n && n ≤ 50) || (n == 53 && z == "") ||
      (n == 54 && z == "") || (n == 55 && z == "a") || (56 ≤ n && n ≤ 60))

/-- Der Karenzurlaub zur Pflege (§ 49), das Freijahr (§ 25b), der Urlaubsvorgriff (§ 40) und die Vorrückung (§ 22) gelten nicht; die
Unterbrechung des Urlaubs (§ 43), die Geschenkannahme (§ 9a) und § 55 gelten. -/
theorem ausgenommen_beispiele :
    ausgenommen 49 "" = .ja ∧ ausgenommen 25 "b" = .ja ∧ ausgenommen 40 "" = .ja ∧ ausgenommen 22 "" = .ja ∧
    ausgenommen 43 "" = .nein ∧ ausgenommen 9 "a" = .nein ∧ ausgenommen 55 "" = .nein ∧ ausgenommen 55 "a" = .ja ∧
    ausgenommen 23 "a" = .nein ∧ ausgenommen 60 "f" = .ja ∧ ausgenommen 60 "" = .ja ∧ ausgenommen 10 "b" = .nein ∧
    ausgenommen 29 "" = .offen ∧ ausgenommen 62 "" = .ja ∧ ausgenommen 72 "" = .ja ∧ ausgenommen 72 "b" = .nein ∧
    ausgenommen 74 "" = .offen := by
  decide

/-- § 72b Abs 1: monatlicher Ausbildungsbeitrag, 74 % des Gehalts LD 16 Stufe 1 (`gehaltCent`, Rundung nicht geregelt).
@key 10000420/p72b/abs1 -/
def ausbildungsbeitrag (gehaltCent : Nat) : Rat := (gehaltCent : Rat) * 74 / 100

/-- § 72b Abs 2 Satz 3 und 4: Sonderzahlung je Kalendervierteljahr, 50 % des Ausbildungsbeitrags und der Kinderbeihilfe des
Monats der Auszahlung; nach dem sinngemäß geltenden § 15 Abs 3 nur der entsprechende Teil, wenn nicht das ganze Vierteljahr der
volle Anspruch bestand (`anteil`, 1 = ganz).
@key 10000420/p72b/abs2/satz7-8 -/
def sonderzahlung (beitragCent kinderbeihilfeCent anteil : Rat) : Rat := (beitragCent + kinderbeihilfeCent) / 2 * anteil

/-- Zum Beispiel: Gehalt 3 000 Euro, Beitrag 2 220 Euro, Sonderzahlung bei 30 Euro Kinderbeihilfe 1 125 Euro, für zwei von
drei Monaten 750 Euro. -/
theorem bezug_beispiel :
    ausbildungsbeitrag 300000 = 222000 ∧ sonderzahlung 222000 3000 1 = 112500 ∧ sonderzahlung 222000 3000 (2 / 3) = 75000 := by
  unfold ausbildungsbeitrag sonderzahlung; exact ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩

/-- § 72b Abs 3 und 4: Urlaubsanspruch in Arbeitstagen nach `begonnenMonate` begonnenen Kalendermonaten; bei Karenzierten
(§ 48 bzw. Landesbeamte) gilt Abs 3 nicht (`none`).
@key 10000420/p72b/abs3
@key 10000420/p72b/abs4 -/
def urlaubTage (stichtag : Datum) (karenziert : Bool) (begonnenMonate : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2005, 6, 1⟩ || karenziert then none
  else some (if begonnenMonate ≤ 4 then 2 * begonnenMonate else 20)

/-- Zwei Tage je begonnenem Monat in den ersten vier, danach 20; vom vierten auf den fünften Monat springt der Anspruch von 8 auf
20. -/
theorem praktikum_urlaub_grenzen :
    urlaubTage ⟨2026, 1, 1⟩ false 1 = some 2 ∧ urlaubTage ⟨2026, 1, 1⟩ false 4 = some 8 ∧
    urlaubTage ⟨2026, 1, 1⟩ false 5 = some 20 ∧ urlaubTage ⟨2026, 1, 1⟩ true 5 = none := by decide

/-- § 72b Abs 5 mit § 29 Abs 1, 5 und 6: Tage des Ausbildungsbeitrags und der Kinderbeihilfe bei Krankheit oder Unfall:
höchstens 20 Kalendertage. `vorher` sind die Tage einer früheren Verhinderung, als deren Fortsetzung diese nach Abs 5 gilt. Angenommen ist, dass der Dienst angetreten ist (§ 29 Abs 1). Bei
Vorsatz oder grober Fahrlässigkeit keiner. Über 20 Tage hinaus ist es bei einem Dienstunfall (Abs 6) nicht geregelt (`none`).
@key 10000420/p72b/abs5 -/
def krankTage (tag : Datum) (vorsatzOderGrob dienstunfall : Wertung) (vorher kalenderTage : Nat) : Option (Option Nat) :=
  if Datum.lt tag ⟨2005, 6, 1⟩ then none
  else some (match vorsatzOderGrob with
    | .ja => some 0
    | .offen => if kalenderTage = 0 then some 0 else none
    | .nein =>
      if vorher + kalenderTage ≤ 20 then some kalenderTage
      else match dienstunfall with
        | .nein => some (20 - vorher)
        | _ => none)

/-- **Ohne Dienstunfall nie mehr als 20 Tage**, frühere Tage derselben Verhinderung eingerechnet. -/
theorem krank_hoechstens_zwanzig (t : Datum) (v : Wertung) (vorher n m : Nat)
    (h : krankTage t v .nein vorher n = some (some m)) : m ≤ 20 - vorher := by
  unfold krankTage at h
  split at h
  · cases h
  cases v
  · simp at h; omega
  · simp only [Option.some.injEq] at h
    split at h <;> simp at h <;> omega
  · simp only [Option.some.injEq] at h
    split at h <;> simp at h <;> omega

example : krankTage ⟨2026, 1, 1⟩ .nein .nein 0 25 = some (some 20) ∧ krankTage ⟨2026, 1, 1⟩ .nein .nein 15 10 = some (some 5) ∧
    krankTage ⟨2026, 1, 1⟩ .nein .nein 0 7 = some (some 7) ∧ krankTage ⟨2026, 1, 1⟩ .nein .ja 0 25 = some none ∧
    krankTage ⟨2026, 1, 1⟩ .ja .nein 0 7 = some (some 0) ∧ krankTage ⟨2026, 1, 1⟩ .offen .nein 0 7 = some none := by decide

/-- § 72b Abs 6: Für Vertragsbedienstete, die für das Praktikum karenziert waren, zählt die Zeit beim Wiederantritt zur Gänze.
@key 10000420/p72b/abs6 -/
def anrechnungBeiWiederantritt (karenziert : Bool) (monate : Nat) : Option Nat :=
  if karenziert then some monate else none

/-- Acht Monate Praktikum zählen für Karenzierte voll; für andere sagt Abs 6 nichts. -/
theorem praktikum_anrechnung_beispiel :
    anrechnungBeiWiederantritt true 8 = some 8 ∧ anrechnungBeiWiederantritt false 8 = none := by decide

/-- Wer erklärt. -/
inductive Erklaerende where
  /-- Die Praktikantin oder der Praktikant. -/
  | praktikant
  /-- Der Dienstgeber; `grund53`: einer der Gründe des § 53 Abs 2 Z 1, 2, 3, 5 oder 6. -/
  | dienstgeber (grund53 : Wertung)
  deriving DecidableEq, Repr

/-- § 72c Abs 1 und 2: ob die Erklärung das Praktikum (zum beabsichtigten Tag) beendet. Zeitablauf (Z 1) und die Gründe des § 51
stehen daneben; `nein` heißt nur, dass § 72c es nicht beendet.
@key 10000420/p72c/abs1
@key 10000420/p72c/abs2 -/
def beendet (stichtag : Datum) (wer : Erklaerende) (probezeit schriftlich : Bool) (arbeitstageVorher : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2001, 1, 1⟩ then none
  else some <|
    if probezeit then .ja
    else if !schriftlich then .nein
    else
      let grund := match wer with
        | .praktikant => Wertung.ja
        | .dienstgeber g => g
      Wertung.und grund (if 10 ≤ arbeitstageVorher then .ja else .offen)

/-- **Zehn Arbeitstage:** die schriftliche Erklärung der Praktikantin wirkt mit zehn, mit neun ist offen. In der Probezeit genügt
jede Erklärung. -/
theorem zehn_arbeitstage :
    beendet ⟨2026, 3, 1⟩ .praktikant false true 10 = some .ja ∧
    beendet ⟨2026, 3, 1⟩ .praktikant false true 9 = some .offen ∧
    beendet ⟨2026, 3, 1⟩ .praktikant false false 30 = some .nein ∧
    beendet ⟨2026, 3, 1⟩ .praktikant true false 0 = some .ja ∧
    beendet ⟨2026, 3, 1⟩ (.dienstgeber .ja) false true 10 = some .ja ∧
    beendet ⟨2026, 3, 1⟩ (.dienstgeber .nein) false true 30 = some .nein ∧
    beendet ⟨2026, 3, 1⟩ (.dienstgeber .offen) false true 30 = some .offen ∧
    beendet ⟨2000, 12, 31⟩ .praktikant true false 0 = none := by decide

end AustrianLawLean.OoeLVBG.Praktikum
