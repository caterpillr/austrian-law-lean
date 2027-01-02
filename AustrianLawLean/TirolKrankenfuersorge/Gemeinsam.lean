import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Krankenfürsorge: gemeinsame Bausteine (Landeslehrer, Landesbeamte)

Keine Rechtsauskunft. Siehe README.

Die beiden Verordnungen der Verwaltungskommission (Landeslehrer-Krankenfürsorgeordnung, Gesetzesnummer `20001062`; Landesbeamten-
Krankenfürsorgeordnung, Gesetzesnummer `20001063`) haben in den hier gerechneten Teilen denselben Bau. Die Prozentsätze,
Beträge und Zeitgrenzen stehen in den Modulen `Landeslehrer.lean` und `Landesbeamte.lean`; hier stehen nur die Bausteine, die
beide gleich brauchen. Der Text ist die Fassung vom 2. Jänner 2027 (RIS, Landesrecht Tirol); die Verordnungen sind Tiroler
Verordnungen (VBl.) und stützen sich auf das Beamten- und Lehrer-Kranken- und Unfallfürsorgegesetz 1998 (BLKUFG 1998). Das
Bundesgesetz ist nicht gelesen und wird hier nur genannt; seine Vorschriften stehen unter ‚Nicht modelliert‘ in den Modulen.

Zitate (Landeslehrer-Krankenfürsorgeordnung, Wortlaut unverändert):
* § 3 Abs 2: „Kein Kostenersatz wird geleistet, wenn der Kassenpreis unter der Rezeptgebühr liegt.“
* § 12 Abs 2: „Fahrtkosten werden für notwendige Fahrten zur/von der nächstgelegenen geeigneten Behandlungsstelle ersetzt, wenn die Entfernung mehr als 20 Kilometer in eine Fahrtrichtung beträgt.“
* § 14 Abs 5: „Kuraufenthalte werden innerhalb eines Jahres einmal und innerhalb von fünf Jahren zweimal gewährt.“
* § 14 Abs 6: „Die Anzahl der Kuranwendungen gilt jedenfalls als angemessen, wenn mindestens 20 Anwendungen in drei Wochen erfolgen.“

Geltung: die Fassung der Verordnung vom 2. Jänner 2027 (Landeslehrer seit 7. Juli 2026, Landesbeamte seit 14. Juli 2026). Die Vorfassungen
(VBl. Nr. 5/2026 und Nr. 9/2026) sind nicht gelesen; die Funktionen kennen kein Datum außer dem, das die Module selbst angeben.

## Geltungsbeginn

Die Bausteine gelten für die Fassungen der beiden Verordnungen vom 2. Jänner 2027 (Landeslehrer seit 7. Juli 2026, Landesbeamte seit 14. Juli 2026).
Die Funktionen hier kennen kein Datum; die Stichtagsfunktionen stehen in den Modulen der Verordnungen (`kostenersatzAm`).

## Rechtsprechung

Abfrage zu den beiden Verordnungen und dem Gesetz (Stand 2. Jänner 2027): kein Rechtssatz gefunden (Entscheidungstexte und Einzelbestimmungen nicht abgefragt).

## Befunde

* Die Prozentsätze sind verschieden: Landeslehrer 90 v.H., Landesbeamte 95 v.H. für den Grundsatz (§ 3 Abs 1). Ein Vergleich beider Verordnungen
  zeigt deshalb jede Kostenersatzrechnung in zwei Fassungen; `Gemeinsam` rechnet nur mit dem Prozentsatz, den der Aufrufer nennt.
* Ein Satz mit `offen` wird nicht entschieden: ein Prozentsatz mit einem Ergebnis, das keine ganzen Cent ergibt, wird nicht gerundet
  (`nichtGanzCent`), weil der Text nicht rundet.

## Annahmen

* Beträge in Cent, Entfernungen in Metern, Dioptrien in Hundertstel, Alter in vollendeten Jahren (das genügt für „bis zur Vollendung des 15. Lebensjahres“).
* `Wertung`-Eingaben (`ja`, `nein`, `offen`) sind Tatsachen oder Befunde, die nicht aus den Zahlen folgen (z. B. eine Festlegung durch die Verwaltungskommission).
* Die Zahl der Kuraufenthalte „innerhalb eines Jahres“ zählt die Aufenthalte in den zwölf Monaten vor dem Antritt (Lesart).

## Nicht modelliert

* Die Tarife der Anlagen (Abschnitte I bis VII) und die Höchstgrenzen je Leistung sind Eingaben; die Anlagen selbst sind im Text leer.
* Die Umsatzsteuer und der Vorsteuerausgleichszuschlag nach BGBl. Nr. 746/1996 (§ 3 Abs 10); die Privatleistung ohne Kostenersatz (§ 3 Abs 10 Satz 3).
* Kuraufenthalt ohne Direktverrechnung: die angemessene Zahl der Anwendungen ist nur als Eingabe und für das Zeitfenster von 21 Tagen berücksichtigt; die Grundregel bleibt `offen`.
* § 14 Abs 5 Satz 2 (ärztlich verordnete Kuranwendungen trotz Sperre); § 12 Abs 2 Satz 2 bis 4 (billigstes Verkehrsmittel, halber amtlicher Kilometersatz, Begleitperson).
-/

namespace AustrianLawLean.TirolKrankenfuersorge.Gemeinsam

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis eines Kostenersatzes: ein Betrag in Cent, oder der Grund, warum es keinen gibt oder keine Zahl. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Der Text sagt, dass kein Kostenersatz geleistet wird. -/
  | keinErsatz
  /-- Nicht entschieden (eine Voraussetzung ist offen oder die Regel passt nicht). -/
  | offen
  /-- `p` v.H. ergeben keinen ganzen Cent, und der Text rundet nicht. -/
  | nichtGanzCent
  deriving DecidableEq, Repr

/-- `p` v.H. eines Betrages in Cent. Ergibt sich kein ganzer Cent, ist das Ergebnis `nichtGanzCent` (der Text rundet nicht). -/
def anteil (p kosten : Nat) : Ergebnis :=
  if (p * kosten) % 100 = 0 then .betrag (p * kosten / 100) else .nichtGanzCent

/-- `p` v.H. der nachgewiesenen Kosten, höchstens `p` v.H. des Tarifbetrages (so steht es in § 3 Abs 1 Satz 1 der Verordnungen).
Das ist `anteil p (min kosten tarif)`: der Anteil an der kleineren Summe ist der kleinere der beiden Anteile. -/
def hoechstens (p kosten tarif : Nat) : Ergebnis :=
  anteil p (min kosten tarif)

/-- Zwei Sätze nebeneinander, der kleinere Betrag gilt (etwa § 8 Abs 6: „90 v. H. des Rechnungsbetrages, höchstens jedoch 50 v. H. des Tarifes“).
Ist einer der beiden Anteile kein ganzer Cent, ist das Ergebnis `nichtGanzCent`. -/
def zweiSaetze (p kosten q tarif : Nat) : Ergebnis :=
  match anteil p kosten, anteil q tarif with
  | .betrag a, .betrag b => .betrag (min a b)
  | _, _ => .nichtGanzCent

/-- Stichtag der Fassung: an einem Tag vor `fassungAb` gilt die Vorfassung, deren Wortlaut nicht gelesen ist; dann ist das Ergebnis `offen`,
sonst das Ergebnis `f`. -/
def amStichtag (fassungAb stichtag : Datum) (f : Ergebnis) : Ergebnis :=
  if Datum.lt stichtag fassungAb then .offen else f

/-- § 3 Abs 2 Satz 1 und letzter Satz: Kostenersatz für Heilmittel ist die Differenz aus Kassenpreis und Rezeptgebühr; liegt der Kassenpreis
unter der Rezeptgebühr, wird kein Kostenersatz geleistet. Die Rezeptgebühr ist Eingabe, weil sie ab 1. Jänner jedes Jahres angepasst wird. -/
def heilmittel (kassenpreis rezeptgebuehr : Nat) : Ergebnis :=
  if kassenpreis < rezeptgebuehr then .keinErsatz else .betrag (kassenpreis - rezeptgebuehr)

/-- Die Arten der Heilbehelfe der Tabelle in § 8 Abs 1 (Nummern 1 bis 15 des Wortlauts). -/
inductive Heilbehelf where
  | armBeinprothese
  | augenprothese
  | blutdruckBlutzucker
  | brustprothese
  | hoerapparat
  | implantat
  | inhalationsgeraet
  | kompressionsstrumpf
  | kontaktlinse
  | lichtschutz
  | orthopaedisch
  | perucke
  | rollstuhl
  | sehbehelf
  | zahnprothese
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Tabelle: die Mindestgebrauchsdauer in Monaten (Zeile 1 bis 15). Bei Sehbehelfen (Zeile 14) gilt der Satz „sofern sich die Sehstärke
nicht wenigstens um 0,5 Dioptrien ändert“: dieser Zusatz ist nicht geprüft, das Modell rechnet mit der Grundzahl. -/
def monate : Heilbehelf → Nat
  | .armBeinprothese => 60
  | .augenprothese => 12
  | .blutdruckBlutzucker => 60
  | .brustprothese => 12
  | .hoerapparat => 60
  | .implantat => 120
  | .inhalationsgeraet => 60
  | .kompressionsstrumpf => 3
  | .kontaktlinse => 12
  | .lichtschutz => 24
  | .orthopaedisch => 6
  | .perucke => 12
  | .rollstuhl => 60
  | .sehbehelf => 24
  | .zahnprothese => 60

/-- § 8 Abs 2: die Mindestgebrauchsdauer für Sehbehelfe beträgt bis zur Vollendung des 15. Lebensjahres sechs Monate. Der Text verweist auf
„Abs. 1 Z 9 und 13“. In der Tabelle sind die Sehbehelfe die Zeilen 9 (Kontaktlinsen) und 14; Zeile 13 sind Rollstühle und Rollatoren. Das Modell
liest den Verweis als Zeilen 9 und 14 (Lesart, siehe Kopf von `Landeslehrer.lean`). -/
def gebrauchsdauerMonate (b : Heilbehelf) (vollendeteJahre : Nat) : Nat :=
  if vollendeteJahre < 15 ∧ (b = .kontaktlinse ∨ b = .sehbehelf) then 6 else monate b

/-- § 9 Abs 1 Satz 2: Personen mit einer Minderung der Sehkraft von mindestens 5 Dioptrien oder einer Differenz von mindestens 2,5 Dioptrien
erhalten Kostenersatz für beide Sehbehelfe. Eingabe in Hundertstel Dioptrien. Lesart: wer die Grenze nicht erreicht, bekommt einen Sehbehelf
(`nein` heißt „nur einen“). -/
def beideSehbehelfe (minderung differenz : Nat) : Wertung :=
  ofBool (decide (500 ≤ minderung ∨ 250 ≤ differenz))

/-- § 14 Abs 1, 4 und 5: Kostenersatz für einen Kuraufenthalt. Die Zahl der Kuraufenthalte im Jahr und in fünf Jahren ist Eingabe. Dauer genau
drei Wochen (21 Tage) ist die Grundregel; eine andere Dauer braucht besonders berücksichtigungswürdige Gründe (`beruecksichtigungswuerdig`).
Der Nachweis vor dem Antritt (§ 14 Abs 2 Satz 1) ist eine Voraussetzung. Ohne Direktverrechnung (`direktverrechnung` nicht `ja`) ist die
Grundregel nicht geprüft: § 14 Abs 6 verlangt dort eine angemessene Zahl an Anwendungen; das ergibt `offen`. -/
def kuraufenthalt (tage : Nat) (beruecksichtigungswuerdig nachweis direktverrechnung : Wertung) (kurImJahr kurInFuenfJahren : Nat) : Wertung :=
  if 1 ≤ kurImJahr ∨ 2 ≤ kurInFuenfJahren then nein
  else und nachweis (und (if tage = 21 then ja else beruecksichtigungswuerdig) (if direktverrechnung = ja then ja else offen))

/-- § 14 Abs 6 Satz 2: mindestens 20 Anwendungen in drei Wochen gelten „jedenfalls“ als angemessen (hinreichende Bedingung). `tage` ist die Dauer des Aufenthalts in Tagen; über 21 Tage gilt der Satz nicht und das Ergebnis ist `offen`. Weniger Anwendungen ergeben `offen`. -/
def kuranwendungenAngemessen (anwendungen tage : Nat) : Wertung :=
  if 20 ≤ anwendungen ∧ tage ≤ 21 then ja else offen

/-- § 12 Abs 2 Satz 1: Fahrtkosten zur nächstgelegenen geeigneten Behandlungsstelle werden ersetzt, wenn die Entfernung mehr als 20 Kilometer in
eine Fahrtrichtung beträgt (Entfernung in Metern). Die Notwendigkeit und die Nähe sind Eingabe. -/
def fahrtkosten (entfernungMeter : Nat) (notwendigUndNaechstgelegen : Wertung) : Wertung :=
  und (ofBool (decide (20000 < entfernungMeter))) notwendigUndNaechstgelegen

/-- Verlust oder Beschädigung eines Heilbehelfs innerhalb der Mindestgebrauchsdauer (§ 8 Abs 6 Satz 1 und 2): Zwei Sätze nebeneinander.
Außerhalb der Dauer sagt der Absatz nichts Festes (Satz 3 betrifft den Ermessensfall), daher `offen`. -/
def verlustErsatz (p rechnung q tarif : Nat) (innerhalbDauer : Wertung) : Ergebnis :=
  match innerhalbDauer with
  | ja => zweiSaetze p rechnung q tarif
  | _ => .offen

theorem anteil_ganz (p k : Nat) (h : (p * k) % 100 = 0) : anteil p k = .betrag (p * k / 100) := by
  simp [anteil, h]

theorem anteil_krumm (p k : Nat) (h : ¬ (p * k) % 100 = 0) : anteil p k = .nichtGanzCent := by
  simp [anteil, h]

/-- Der Deckel „höchstens“ ist symmetrisch: Kosten und Tarif dürfen vertauscht werden, der kleinere Betrag gilt. -/
theorem hoechstens_vertauschbar (p k t : Nat) : hoechstens p k t = hoechstens p t k := by
  unfold hoechstens
  rw [Nat.min_comm]

/-- Heilmittel: der Kostenersatz übersteigt nie den Kassenpreis. -/
theorem heilmittel_nie_ueber_kassenpreis (kp rg c : Nat) (h : heilmittel kp rg = .betrag c) : c ≤ kp := by
  unfold heilmittel at h
  split at h
  · cases h
  · injection h with hc
    omega

/-- Eine Fahrt über 20 Kilometer ist Voraussetzung: bei höchstens 20 Kilometern gibt es keine Fahrtkostenerstattung nach dieser Regel. -/
theorem fahrtkosten_verlangt_entfernung (e : Nat) (w : Wertung) (h : fahrtkosten e w = ja) : 20000 < e := by
  by_cases hc : 20000 < e
  · exact hc
  · have hn : ¬ (20000 < e) := by omega
    cases w <;> simp [fahrtkosten, und, ofBool, hn] at h

/-- Der zweite Kuraufenthalt innerhalb eines Jahres ist ausgeschlossen, egal wie berücksichtigungswürdig er wäre (§ 14 Abs 5 Satz 1). -/
theorem kur_ein_jahr_sperrt (t : Nat) (b n d : Wertung) (j f : Nat) (h : 1 ≤ j) :
    kuraufenthalt t b n d j f = nein := by
  simp [kuraufenthalt, h]

/-- Beispiele: 90 v.H. von 10 000 Cent sind 9 000 Cent; bei 10 Cent sind 90 v.H. nicht ganz, der Text rundet nicht. -/
example : anteil 90 10000 = .betrag 9000 := by decide
example : anteil 90 10 = .betrag 9 := by decide
example : anteil 90 1 = .nichtGanzCent := by decide

/-- Beispiel: die Kosten von 30 000 Cent und ein Tarif von 20 000 Cent ergeben 90 v.H. von 20 000, also 18 000 Cent. -/
example : hoechstens 90 30000 20000 = .betrag 18000 := by decide

/-- Beispiel: Kosten unter dem Tarif, 90 v.H. der Kosten. -/
example : hoechstens 90 10000 20000 = .betrag 9000 := by decide

/-- Beispiel: Heilmittel: Kassenpreis 10,00 Euro, Rezeptgebühr 7,55 Euro ergeben 2,45 Euro; ein Kassenpreis unter der Rezeptgebühr gibt nichts. -/
example : heilmittel 1000 755 = .betrag 245 := by decide
example : heilmittel 500 755 = .keinErsatz := by decide
example : heilmittel 755 755 = .betrag 0 := by decide

/-- Beispiel: Zwei Sätze: 90 v.H. von 30 000 Cent (27 000) und 50 v.H. von 10 000 Cent (5 000): der kleinere, 5 000 Cent. -/
example : verlustErsatz 90 30000 50 10000 ja = .betrag 5000 := by decide

/-- Beispiel: innerhalb der Dauer, die Kosten unter dem Tarif: 9 000 Cent. Außerhalb der Dauer: offen. -/
example : verlustErsatz 90 10000 50 20000 ja = .betrag 9000 := by decide
example : verlustErsatz 90 10000 50 20000 nein = .offen := by decide

/-- Beispiel: Zwei Dioptrien Minderung und eine Differenz von 2,5 Dioptrien genügen für beide Sehbehelfe. -/
example : beideSehbehelfe 500 0 = ja := by decide
example : beideSehbehelfe 499 249 = nein := by decide

/-- Beispiel: Kontaktlinsen und Sehbehelfe bis zum vollendeten 15. Lebensjahr: sechs Monate; ab 15 die Grundzahl. -/
example : gebrauchsdauerMonate .kontaktlinse 14 = 6 := by decide
example : gebrauchsdauerMonate .kontaktlinse 15 = 12 := by decide
example : gebrauchsdauerMonate .sehbehelf 14 = 6 := by decide
example : gebrauchsdauerMonate .rollstuhl 14 = 60 := by decide

/-- Beispiel: drei Wochen (21 Tage), Nachweis vorhanden, kein Kuraufenthalt in den letzten Jahren: Kostenersatz. -/
example : kuraufenthalt 21 offen ja ja 0 0 = ja := by decide
example : kuraufenthalt 21 offen ja nein 0 0 = offen := by decide
/-- Beispiel: ein Aufenthalt in den zwölf Monaten vor dem Antritt schließt einen zweiten aus. -/
example : kuraufenthalt 21 offen ja ja 1 0 = nein := by decide
/-- Beispiel: zwei in fünf Jahren schließen einen dritten aus. -/
example : kuraufenthalt 21 offen ja ja 0 2 = nein := by decide
/-- Beispiel: zehn Tage: nur mit besonders berücksichtigungswürdigen Gründen; ohne Befund bleibt es offen. -/
example : kuraufenthalt 10 offen ja ja 0 0 = offen := by decide
example : kuraufenthalt 10 ja ja nein 0 0 = offen := by decide
example : kuraufenthalt 10 nein ja ja 0 0 = nein := by decide

/-- Beispiel: 20 Anwendungen in drei Wochen sind angemessen, 19 bleiben offen. -/
example : kuranwendungenAngemessen 20 21 = ja := by decide
example : kuranwendungenAngemessen 19 21 = offen := by decide
example : kuranwendungenAngemessen 20 22 = offen := by decide

/-- Beispiel: 20 000 Meter sind nicht mehr als 20 Kilometer; 20 001 Meter schon. -/
example : fahrtkosten 20000 ja = nein := by decide
example : fahrtkosten 20001 ja = ja := by decide
example : fahrtkosten 30000 offen = offen := by decide

/-- Beispiel: am Vortag des Geltungsbeginns (6. Juli 2026) ist das Ergebnis `offen`, am 7. Juli 2026 gilt die Zahl. -/
example : amStichtag (⟨2026, 7, 7⟩ : Datum) (⟨2026, 7, 6⟩ : Datum) (.betrag 5) = .offen := by decide
example : amStichtag (⟨2026, 7, 7⟩ : Datum) (⟨2026, 7, 7⟩ : Datum) (.betrag 5) = .betrag 5 := by decide

example : anteil 80 1000 = .betrag (80 * 1000 / 100) := anteil_ganz 80 1000 (by decide)
example : anteil 80 1001 = .nichtGanzCent := anteil_krumm 80 1001 (by decide)
example : hoechstens 80 1000 900 = hoechstens 80 900 1000 := hoechstens_vertauschbar 80 1000 900
example : 500 ≤ 1200 := heilmittel_nie_ueber_kassenpreis 1200 700 500 (by decide)
example : 20000 < 25000 := fahrtkosten_verlangt_entfernung 25000 .ja (by decide)
example : kuraufenthalt 21 .ja .ja .ja 1 0 = .nein := kur_ein_jahr_sperrt 21 .ja .ja .ja 1 0 (by decide)

end AustrianLawLean.TirolKrankenfuersorge.Gemeinsam
