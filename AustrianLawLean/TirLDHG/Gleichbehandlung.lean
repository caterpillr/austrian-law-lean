import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LehrerDiensthoheit.Sperren
import AustrianLawLean.TirLDHG.Stellvertretung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Gleichbehandlungskommission, Gleichbehandlungsbeauftragte, Schlichtung, Funktionen

Keine Rechtsauskunft. Siehe README.

**Daneben:** Neben dem Schlichtungsverfahren gelten die Fristen des Bundes-Gleichbehandlungsrechts für die Ansprüche selbst, auf das die
dienstrechtlichen Vorschriften Bezug nehmen (§ 22 Abs 1). Sie sind hier weder gelesen noch gerechnet.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts). § 20 `LTI40049889` (seit 1. 1. 2024), § 21 `LTI40056164` (seit 12. 11. 2026), § 22 `LTI40054387` (seit
1. 6. 2026), § 23 `LTI40054388`, § 27 `LTI40054392`, § 28 `LTI40054393` (alle seit 1. 6. 2026).

## Geltungsbeginn

* **§ 20:** Die Fassung 2015 bis 2023 (`LTI40036445`, gelesen) kennt weder die Videokonferenz (heute Abs 8) noch den Umlaufbeschluss (heute
  Abs 10). Die Regeln über Beschlussfähigkeit und Mehrheit (damals Abs 8, heute Abs 9) sind wortgleich und gelten seit 1. Jänner 2015.
* **§ 21 Abs 5:** 2015 bis 31. 5. 2026 (`LTI40036446`): keine Beteiligung an der Auswahl der Bediensteten. 1. 6. 2026 bis 11. 11. 2026
  (`LTI40054386`): die Gleichbehandlungsbeauftragte ist zu hören. Seit 12. 11. 2026 (LGBl. Nr. 89/2026): Vorschlagsrecht.
* **§§ 22, 23, 27, 28:** Die Fassungen 2015 bis 31. 5. 2026 (`LTI40042674`, `LTI40036448`, `LTI40036452`, `LTI40036453`, gelesen) nennen
  ‚Kontaktfrauen‘ statt ‚Kontaktpersonen‘ (§ 22: ‚Bundessozialamt‘ statt ‚Sozialministeriumservice‘); die hier gerechneten Regeln sind gleich.
  Die Funktionen über Kontaktpersonen gelten für Personen, die nach der damaligen Fassung Kontaktfrauen hießen, als dieselbe Rolle (Lesart).
* **Übergang (§ 35 Abs 5 und 7):** Die 2015 im Amt befindlichen Mitglieder, die Gleichbehandlungsbeauftragte und die Kontaktfrauen blieben für
  die restliche Funktionsdauer im Amt. Nicht gerechnet.

## Zitate

* **§ 20 Abs 9:** „Die Gleichbehandlungskommission ist beschlussfähig, wenn mindestens drei stimmberechtigte Mitglieder anwesend sind. Sie fasst
  ihre Beschlüsse mit einfacher Mehrheit der Stimmen der anwesenden stimmberechtigten Mitglieder. Stimmenthaltung gilt als Ablehnung. Bei
  Stimmengleichheit gibt die Stimme der (des) Vorsitzenden den Ausschlag.“
* **§ 20 Abs 10:** „In dringenden Fällen können Beschlüsse der Gleichbehandlungskommission auch im Umlaufweg gefasst werden.“ „Erfolgt keine
  Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“
* **§ 20 Abs 3 lit a:** „zwei Bediensteten des Amtes der Landesregierung, von denen zumindest eine weiblich und eine (einer) rechtskundig sein
  muss“
* **§ 21 Abs 5:** „Der Gleichbehandlungsbeauftragten bzw. dem Gleichbehandlungsbeauftragten kommt bei der Auswahl dieser Landesbediensteten ein
  Vorschlagsrecht zu.“
* **§ 27 Abs 1:** „… beträgt fünf Jahre. Sie bleiben auch nach dem Ablauf der Funktionsdauer bis zur Bestellung der neuen
  Funktionsträgerinnen oder Funktionsträger im Amt. Wiederbestellungen sind zulässig.“
* **§ 28 Abs 1 lit c:** „während eines Urlaubs oder sonstiger Zeiten, in denen keine Pflicht zur Dienstleistung besteht, jeweils in der Dauer von
  mehr als drei Monaten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Quorum:** § 20 Abs 9 nennt drei anwesende Stimmberechtigte als Bedingung der Beschlussfähigkeit (‚ist beschlussfähig, wenn‘).
  Weniger gilt als nicht beschlussfähig: Lesart als notwendige Bedingung, wie sie der Sinn einer Anwesenheitsregel nahelegt.
  Stimmberechtigt sind die Mitglieder nach Abs 3 lit a bis c, also höchstens vier; die Gleichbehandlungsbeauftragte hat nur beratende Stimme.
  Mehr als vier stimmberechtigte Anwesende sind eine unmögliche Eingabe (`none`).
* **Lesart Gleichstand:** ‚Bei Stimmengleichheit‘ heißt gleich viele Ja wie Ablehnungen (Nein und Enthaltungen). Dann entscheidet die Stimme
  des Vorsitzes; enthält er sich, ist das eine Ablehnung.
* **Lesart Personenidentität (Abs 3 lit a):** Ob die weibliche und die rechtskundige Person dieselbe sein dürfen, sagt der Text nicht: Ist es
  nur eine Person, die beides erfüllt, und die andere keines von beiden, ist die Zusammensetzung `offen`.
* **Lesart Frist beim Ruhen:** ‚Mehr als drei Monate‘ wird vom ersten Tag der Zeit an gezählt: Sie ist länger, wenn ihr letzter Tag nach dem
  Tag liegt, der drei Monate nach dem ersten liegt, und höchstens so lang, wenn er vor diesem Tag liegt. Der Tag selbst ist `offen`.

## Befunde

* **Die Gleichbehandlungsbeauftragte zählt nicht mit.** Sie hat nur beratende Stimme und ist weder für das Quorum noch für die Mehrheit erheblich.
* **Enthaltung wirkt wie ein Nein** (`enthaltung_wie_nein`).
* **Die Beteiligung bei der Personalauswahl hat sich 2026 zweimal geändert** (`auswahlrecht`): zuerst Anhörung, seit 12. November 2026
  Vorschlagsrecht.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (VwGH, LVwG, VfGH): Die Normsuche ‚LDHG Tir 2014‘ hat keinen Treffer. In den Entscheidungstexten nennt eine
Entscheidung des LVwG Tirol (LVwG-2017/37/2119-10) das Gesetz, zu § 2. Zum Vorgänger ‚LDHG Tir 1998‘ führt die Normsuche des VwGH zwei
Rechtssätze zu dessen §§ 2 und 10. Unter diesen Suchen keine Rechtsprechung zu §§ 20 bis 23, 27 und 28 des geltenden Gesetzes, soweit die Funktionen hier rechnen.

## Nicht modelliert

* **§ 20 Abs 2, 7, 11 bis 13 (Aufgaben, Wahl des Vorsitzes, Sachverständige, Geschäftsordnung, Kanzlei); Abs 8 lit b bis d (Ablauf der
  Videokonferenz).**
* **§ 21 Abs 1, 2, 4, 6 (Bestellung aus dem Dreiervorschlag, Aufgaben, Vertretung, Kontaktpersonen nach Bundesrecht).**
* **§ 22 Abs 1, 3 (Zuständigkeit, Schlichtungsgespräch) und der Verweis auf § 8 Zustellgesetz in Abs 4.** Die Fristen dort folgen §§ 32, 33 AVG.
* **§§ 24 bis 26 (Rechtsstellung, Verschwiegenheit, Befangenheit, Weisungsfreiheit):** eigenes Modul `TirLDHG.Rechtsstellung`.
-/

-- Modultabelle: §§ 20, 21, 22, 23, 27, 28 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Gleichbehandlungskommission, Beschluss, Schlichtung, Ruhen und Ende | `enthaltung_wie_nein`, `beschlussGleichbehandlung_kommt_auf_vorsitz`

namespace AustrianLawLean.TirLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Videokonferenz und des Umlaufbeschlusses in § 20: 1. Jänner 2024 (`LTI40049889`). -/
def geltungsbeginn20neu : Datum := ⟨2024, 1, 1⟩

/-- § 20 Abs 9 Satz 1: Ist die Gleichbehandlungskommission bei `anwesendStimmberechtigt` Stimmberechtigten beschlussfähig? Vor dem 1. Jänner
    2015 und bei mehr als vier `none`.
    @key 20000562/p20@LTI40049889/abs9/satz1
    @key 20000562/p20@LTI40049889/abs3/satz1
    @key 20000562/p20@LTI40049889/abs3/litb
    @key 20000562/p20@LTI40049889/abs3/litc
    @key 20000562/p20@LTI40049889/abs3/litd -/
def beschlussfaehigGleichbehandlung (am : Datum) (anwesendStimmberechtigt : Nat) : Option Bool :=
  if Datum.lt am geltungsbeginnGesetz then none
  else if 4 < anwesendStimmberechtigt then none
  else some (3 ≤ anwesendStimmberechtigt)

/-- Ausgewiesen: Zwei Stimmberechtigte sind zu wenig, drei reichen, fünf gibt es nicht. -/
example : beschlussfaehigGleichbehandlung ⟨2026, 1, 1⟩ 2 = some false ∧ beschlussfaehigGleichbehandlung ⟨2026, 1, 1⟩ 3 = some true ∧
    beschlussfaehigGleichbehandlung ⟨2026, 1, 1⟩ 5 = none ∧ beschlussfaehigGleichbehandlung ⟨2014, 12, 31⟩ 3 = none := by decide

/-- § 20 Abs 9 Satz 2 bis 4: Beschluss mit den Stimmen `ja`, `nein`, `enthaltung` der anwesenden Stimmberechtigten; `vorsitzJa` ist die
    Stimme des Vorsitzes (Ja oder nicht). Fehlt die Beschlussfähigkeit oder ist die Zahl unmöglich, `none`. Bei Gleichstand (`ja` gleich der
    Summe aus `nein` und `enthaltung`) entscheidet der Vorsitz.
    @key 20000562/p20@LTI40049889/abs9/satz2-4 -/
def beschlussGleichbehandlung (am : Datum) (ja nein enthaltung : Nat) (vorsitzJa : Bool) : Option Bool :=
  match beschlussfaehigGleichbehandlung am (ja + nein + enthaltung) with
  | some true =>
    if nein + enthaltung < ja then some true
    else if ja < nein + enthaltung then some false
    else some vorsitzJa
  | _ => none

/-- Ausgewiesen: Zwei Ja, eine Enthaltung, ein Nein sind Gleichstand; dann entscheidet der Vorsitz. -/
example : beschlussGleichbehandlung ⟨2026, 1, 1⟩ 2 1 1 true = some true ∧ beschlussGleichbehandlung ⟨2026, 1, 1⟩ 2 1 1 false = some false ∧
    beschlussGleichbehandlung ⟨2026, 1, 1⟩ 2 0 1 false = some true ∧ beschlussGleichbehandlung ⟨2026, 1, 1⟩ 1 2 0 true = some false := by
  decide

/-- Eine Enthaltung wirkt genau wie eine Nein-Stimme. -/
theorem enthaltung_wie_nein (am : Datum) (ja nein enthaltung : Nat) (v : Bool) :
    beschlussGleichbehandlung am ja nein enthaltung v = beschlussGleichbehandlung am ja (nein + enthaltung) 0 v := by
  unfold beschlussGleichbehandlung
  simp [Nat.add_assoc]

/-- Ausgewiesen: Der Satz an zwei Enthaltungen. -/
example : beschlussGleichbehandlung ⟨2026, 1, 1⟩ 2 0 2 false = some false := by decide

/-- Der Vorsitz entscheidet nur bei Gleichstand: Ist die Zahl der Ja-Stimmen nicht gleich der der Ablehnungen, ist seine Stimme für das
    Ergebnis ohne Bedeutung. -/
theorem beschlussGleichbehandlung_kommt_auf_vorsitz (am : Datum) (ja nein enthaltung : Nat) (h : ja ≠ nein + enthaltung) :
    beschlussGleichbehandlung am ja nein enthaltung true = beschlussGleichbehandlung am ja nein enthaltung false := by
  unfold beschlussGleichbehandlung
  split
  · split
    · rfl
    · split
      · rfl
      · exact absurd (by omega) h
  · rfl

/-- Ausgewiesen: Bei drei zu einer Stimme ändert die Stimme des Vorsitzes nichts. -/
example : beschlussGleichbehandlung ⟨2026, 1, 1⟩ 3 1 0 true = beschlussGleichbehandlung ⟨2026, 1, 1⟩ 3 1 0 false :=
  beschlussGleichbehandlung_kommt_auf_vorsitz _ _ _ _ (by decide)

/-- § 20 Abs 6 Satz 1: Tritt die Kommission rechtzeitig zur ersten Sitzung zusammen? Binnen vier Wochen nach der Bestellung aller Mitglieder
    (`bestellt`: Tag der letzten Bestellung). Ob ein Ende an einem freien Tag verschoben wird, sagt das Gesetz nicht; gerechnet wird mit
    § 33 Abs 2 AVG und Art 5 EuFrÜb, dazwischen `offen`. Die Regel steht seit 2015 gleichlautend (früher Abs 6 der Fassung
    `LTI40036445`); vor dem 1. Jänner 2015 `offen`, ebenso für eine Sitzung vor der Bestellung. Berührt die Frist die Zeit vom 22. März bis
    30. April 2020, ist statt `nein` nur `offen` (COVID-19-Gesetze nicht geprüft).
    @key 20000562/p20@LTI40049889/abs6/satz1 -/
def ersteSitzungRechtzeitig (bestellt sitzung : Datum) : Wertung :=
  if Datum.lt bestellt geltungsbeginnGesetz || Datum.lt sitzung bestellt then .offen
  else
    match (Fristende.endeAvgOderArt5 (Datum.plusTage bestellt 28)).rechtzeitig sitzung.toTag with
    | .nein =>
      if Datum.le bestellt ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (Datum.plusTage bestellt 28) then .offen else .nein
    | w => w

/-- Ausgewiesen: Alle bestellt am 1. Juni 2026: am Montag, 29. Juni, rechtzeitig, am 30. Juni nicht mehr. -/
example : ersteSitzungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = .ja ∧ ersteSitzungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
    ersteSitzungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ = .offen ∧ ersteSitzungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 30⟩ = .offen := by
  decide +kernel

/-- § 20 Abs 11 Satz 2: Muss die oder der Vorsitzende Sachverständige beiziehen? Bei begründetem Verlangen von mindestens zwei
    stimmberechtigten Mitgliedern (`mitglieder`) oder der Gleichbehandlungsbeauftragten. Sonst folgt aus Satz 2 keine Pflicht (Satz 1 lässt
    die Beiziehung nach Ermessen zu).
    @key 20000562/p20@LTI40049889/abs11 -/
def beiziehungPflicht (mitglieder : Nat) (beauftragteVerlangt begruendet : Bool) : Bool :=
  begruendet && (decide (2 ≤ mitglieder) || beauftragteVerlangt)

/-- Ausgewiesen: Ein Mitglied allein genügt nicht, zwei genügen, die Beauftragte allein genügt; unbegründet nie. -/
example : beiziehungPflicht 1 false true = false ∧ beiziehungPflicht 2 false true = true ∧ beiziehungPflicht 0 true true = true ∧
    beiziehungPflicht 4 true false = false := by decide

/-- Die beiden Zentralausschüsse nach § 20 Abs 3 lit c. -/
inductive Ausschuss where
  | berufsbildend
  | landwirtschaftlich
  deriving DecidableEq, Repr

/-- § 20 Abs 5 Satz 2: Für das Ersatzmitglied des Mitglieds nach Abs 3 lit c hat der Ausschuss das Vorschlagsrecht, der das Mitglied nicht
    nominiert hat.
    @key 20000562/p20@LTI40049889/abs5/satz2 -/
def ausschussFuerErsatz : Ausschuss → Ausschuss
  | .berufsbildend => .landwirtschaftlich
  | .landwirtschaftlich => .berufsbildend

/-- Nie schlägt derselbe Ausschuss Mitglied und Ersatzmitglied vor. -/
theorem ersatz_vom_anderen_ausschuss (a : Ausschuss) : ausschussFuerErsatz a ≠ a := by cases a <;> decide

/-- Ausgewiesen: Der Satz am berufsbildenden Ausschuss. -/
example : ausschussFuerErsatz .berufsbildend ≠ .berufsbildend := ersatz_vom_anderen_ausschuss _

/-- § 20 Abs 3 lit a: Zusammensetzung der zwei Bediensteten des Amtes. `aW`, `aR`: die erste Person ist weiblich bzw. rechtskundig, `bW`,
    `bR`: die zweite. `ja`, wenn die eine weiblich und die andere rechtskundig sein kann; `offen`, wenn eine Person beides ist und die andere
    keines; sonst `nein`.
    @key 20000562/p20@LTI40049889/abs3/lita -/
def zusammensetzungAmt (aW aR bW bR : Bool) : Wertung :=
  if (aW && bR) || (bW && aR) then .ja
  else if (aW && aR) || (bW && bR) then .offen
  else .nein

/-- Ausgewiesen: Eine Frau und ein Jurist: erfüllt. Eine Juristin und ein Nichtjurist: offen. Zwei Männer: nicht erfüllt. -/
example : zusammensetzungAmt true false false true = .ja ∧ zusammensetzungAmt true true false false = .offen ∧
    zusammensetzungAmt false true false true = .nein := ⟨rfl, rfl, rfl⟩

/-- § 20 Abs 8 lit a: Gilt ein per Video zugeschaltetes Mitglied als anwesend? Seit 1. Jänner 2024 `ja`; davor regelt das Gesetz die
    Videokonferenz nicht (`offen`).
    @key 20000562/p20@LTI40049889/abs8 -/
def videoZaehltAnwesend (am : Datum) : Wertung :=
  if Datum.lt am geltungsbeginn20neu then .offen else .ja

/-- Ausgewiesen: Ab dem 1. Jänner 2024 `ja`, am Vortag `offen`. -/
example : videoZaehltAnwesend ⟨2024, 1, 1⟩ = .ja ∧ videoZaehltAnwesend ⟨2023, 12, 31⟩ = .offen := by decide

/-- § 20 Abs 10: Gilt das Schweigen eines Mitglieds im Umlauf als Ablehnung? Ohne Dringlichkeit ist der Umlauf nicht zulässig (`nein`); ohne
    Zuleitung an alle übrigen Mitglieder sagt Abs 10 nichts (`offen`); mit Stimmabgabe binnen offener Frist `nein`; bis zum spätesten Ende der
    Frist `offen`, danach `ja`. Vor dem 1. Jänner 2024 kennt das Gesetz den Umlauf nicht (`offen`).
    @key 20000562/p20@LTI40049889/abs10 -/
def umlaufGbkGiltAlsAblehnung (am frist : Datum) (dringend allenZugeleitet abgegeben : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn20neu || Datum.lt frist geltungsbeginn20neu then .offen
  else if !dringend then .nein
  else if !allenZugeleitet then .offen
  else if abgegeben then .nein
  else if (Fristende.endeAvgOderArt5 frist).rechtzeitig am.toTag ≠ .nein then .offen
  else .ja

/-- Ausgewiesen: Frist Freitag, 10. Juli 2026: an ihm noch nichts, am Montag, 13. Juli, gilt das Schweigen als Ablehnung. Ohne Dringlichkeit
    kein Umlauf. -/
example : umlaufGbkGiltAlsAblehnung ⟨2026, 7, 10⟩ ⟨2026, 7, 10⟩ true true false = .offen ∧
    umlaufGbkGiltAlsAblehnung ⟨2026, 7, 13⟩ ⟨2026, 7, 10⟩ true true false = .ja ∧
    umlaufGbkGiltAlsAblehnung ⟨2026, 7, 13⟩ ⟨2026, 7, 10⟩ false true false = .nein ∧
    umlaufGbkGiltAlsAblehnung ⟨2023, 7, 13⟩ ⟨2023, 7, 10⟩ true true false = .offen := by decide +kernel

/-- Wer bei der Auswahl der Bediensteten der Gleichbehandlungsbeauftragten mitredet (§ 21 Abs 5). -/
inductive Auswahlrecht where
  /-- Keine Beteiligung im Gesetzestext. -/
  | keine
  /-- Die Gleichbehandlungsbeauftragte ist zu hören. -/
  | anhoerung
  /-- Ihr kommt ein Vorschlagsrecht zu. -/
  | vorschlag
  deriving DecidableEq, Repr

/-- § 21 Abs 5: Beteiligung an der Auswahl am Tag `am`. Vor dem 1. Jänner 2015 `none`.
    @key 20000562/p21@LTI40056164/abs5 -/
def auswahlrecht (am : Datum) : Option Auswahlrecht :=
  if Datum.lt am geltungsbeginnGesetz then none
  else if Datum.lt am ⟨2026, 6, 1⟩ then some .keine
  else if Datum.lt am ⟨2026, 11, 12⟩ then some .anhoerung
  else some .vorschlag

/-- Ausgewiesen: Die Grenzen 1. Juni und 12. November 2026. -/
example : auswahlrecht ⟨2026, 5, 31⟩ = some .keine ∧ auswahlrecht ⟨2026, 6, 1⟩ = some .anhoerung ∧
    auswahlrecht ⟨2026, 11, 11⟩ = some .anhoerung ∧ auswahlrecht ⟨2026, 11, 12⟩ = some .vorschlag ∧ auswahlrecht ⟨2014, 1, 1⟩ = none := by
  decide

/-- § 23: Strafsperre für die Organe der Gleichbehandlung (Kommissionsmitglieder, Beauftragte, Stellvertretung, Kontaktpersonen), wie § 13:
    innerhalb von drei Jahren nach einer Disziplinarstrafe `nein`, sonst `offen`; vor dem 1. Jänner 2015 `offen`.
    @key 20000562/p23@LTI40054388/t1 -/
def strafSperreGleichbehandlung (strafe am : Datum) : Wertung :=
  AustrianLawLean.LehrerDiensthoheit.Sperren.strafSperreWertung geltungsbeginnGesetz strafe am

/-- Ausgewiesen: Strafe am 15. Mai 2024: am 14. Mai 2027 gesperrt, am 15. Mai 2027 nicht mehr durch diese Sperre. -/
example : strafSperreGleichbehandlung ⟨2024, 5, 15⟩ ⟨2027, 5, 14⟩ = .nein ∧ strafSperreGleichbehandlung ⟨2024, 5, 15⟩ ⟨2027, 5, 15⟩ = .offen := by
  decide

/-- § 22 Abs 2 Satz 1 und 2: Beginnt das Schlichtungsverfahren? Nur mit einem schriftlich eingebrachten Anbringen der Lehrperson (Bewerberin,
    Bewerber), die eine Diskriminierung behauptet (`vonBetroffener`). `angebracht` meint ein Anbringen, mit dem eine Schlichtung
    begehrt wird.
    @key 20000562/p22@LTI40054387/abs2 -/
def schlichtungBeginnt (angebracht schriftlich vonBetroffener : Bool) : Bool :=
  angebracht && schriftlich && vonBetroffener

/-- § 22 Abs 4 Satz 1: Das Verfahren endet mit der Einigung oder mit der Zustellung der Bestätigung, dass keine gütliche Einigung erzielt
    werden konnte. `false` heißt nur, dass keiner dieser beiden Gründe vorliegt; eine Zurückziehung regelt der Satz nicht.
    @key 20000562/p22@LTI40054387/abs4/satz1 -/
def schlichtungBeendet (einigung bestaetigungZugestellt : Bool) : Bool :=
  einigung || bestaetigungZugestellt

/-- Ausgewiesen: Ein mündliches Anbringen beginnt kein Verfahren; die Ausstellung der Bestätigung ohne Zustellung beendet es nicht. -/
example : schlichtungBeginnt true false true = false ∧ schlichtungBeginnt true true true = true ∧ schlichtungBeginnt true true false = false ∧
    schlichtungBeendet false false = false ∧ schlichtungBeendet false true = true := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- § 27 Abs 1 Satz 1: Funktionsdauer fünf Jahre (60 Monate) ab `beginn`; der erste Tag danach. Die Person bleibt bis zur Neubestellung im Amt
    (Satz 2), das rechnet die Funktion nicht.
    @key 20000562/p27@LTI40054392/abs1/satz1 -/
def funktionsperiodeAblaufGbk (beginn : Datum) : Datum := Datum.plusMonate beginn 60

/-- Ausgewiesen: Beginn 1. März 2024, erster Tag danach 1. März 2029. -/
example : funktionsperiodeAblaufGbk ⟨2024, 3, 1⟩ = ⟨2029, 3, 1⟩ := by decide

/-- Tatsachen zum Ruhen der Funktion nach § 28 Abs 1. Urlaub oder dienstfreie Zeit mit erstem und letztem Tag. -/
structure RuhenGbk where
  /-- Lit a: Disziplinarverfahren eingeleitet und nicht rechtskräftig abgeschlossen. -/
  disziplinarverfahrenOffen : Bool
  /-- Lit b: Suspendierung oder Außerdienststellung. -/
  suspendiertOderAusser : Bool
  /-- Lit b: Präsenz-, Ausbildungs- oder Zivildienst. -/
  praesenzAusbildungOderZivil : Bool
  /-- Lit c: erster und letzter Tag eines Urlaubs oder sonst dienstfreier Zeit, wenn es eine gibt. -/
  freiVonBis : Option (Datum × Datum)

/-- § 28 Abs 1 lit c: Dauert die freie Zeit mehr als drei Monate? `ja`, wenn der letzte Tag nach dem Tag liegt, der drei Monate nach dem ersten
    liegt, `nein`, wenn er davor liegt, sonst `offen`. -/
def mehrAlsDreiMonate (von_ bis_ : Datum) : Wertung :=
  if Datum.lt (Datum.plusMonate von_ 3) bis_ then .ja
  else if Datum.lt bis_ (Datum.plusMonate von_ 3) then .nein
  else .offen

/-- § 28 Abs 1: Ruht die Funktion (als Mitglied, Beauftragte, Stellvertretung oder Kontaktperson; sinngemäß auch als
    Landesarbeitsinspektor oder dessen Stellvertreter, § 29 Abs 6 Satz 1)? Ein Grund genügt.
    @key 20000562/p28@LTI40054393/abs1 -/
def ruhtGbk (f : RuhenGbk) : Wertung :=
  if f.disziplinarverfahrenOffen || f.suspendiertOderAusser || f.praesenzAusbildungOderZivil then .ja
  else
    match f.freiVonBis with
    | none => .nein
    | some (a, b) => mehrAlsDreiMonate a b

/-- Ausgewiesen: Karenz vom 1. Februar bis 1. Mai 2026 ist der Grenzfall (`offen`); bis 2. Mai mehr als drei Monate. -/
example : ruhtGbk ⟨false, false, false, some (⟨2026, 2, 1⟩, ⟨2026, 5, 1⟩)⟩ = .offen ∧
    ruhtGbk ⟨false, false, false, some (⟨2026, 2, 1⟩, ⟨2026, 5, 2⟩)⟩ = .ja ∧
    ruhtGbk ⟨false, false, false, some (⟨2026, 2, 1⟩, ⟨2026, 4, 30⟩)⟩ = .nein ∧
    ruhtGbk ⟨true, false, false, none⟩ = .ja ∧ ruhtGbk ⟨false, false, false, none⟩ = .nein := by decide

/-- Die Organe, deren Funktion nach § 28 Abs 2 endet. -/
inductive Funktion where
  | mitglied
  | beauftragte
  | stellvertretung
  | kontaktperson
  deriving DecidableEq, Repr

/-- Tatsachen nach § 28 Abs 2. -/
structure EndeGbk where
  neuBestelltNachAblauf : Bool
  disziplinarstrafeRechtskraeftig : Bool
  ausDemDienststand : Bool
  verzicht : Bool
  /-- Lit e: Ausscheiden aus dem Personalstand der Dienststelle(n), für die bestellt wurde. -/
  ausDemPersonalstand : Bool

/-- § 28 Abs 2: Endet die Funktion? Lit a bis d für alle, lit e nur für Kontaktpersonen.
    @key 20000562/p28@LTI40054393/abs2
    @key 20000562/p27@LTI40054392/abs1/satz2 -/
def endetGbk (f : Funktion) (t : EndeGbk) : Bool :=
  t.neuBestelltNachAblauf || t.disziplinarstrafeRechtskraeftig || t.ausDemDienststand || t.verzicht
    || (f == .kontaktperson && t.ausDemPersonalstand)

/-- Ausgewiesen: Das Ausscheiden aus dem Personalstand der Dienststelle beendet nur die Funktion der Kontaktperson. -/
example : endetGbk .kontaktperson ⟨false, false, false, false, true⟩ = true ∧ endetGbk .mitglied ⟨false, false, false, false, true⟩ = false ∧
    endetGbk .beauftragte ⟨false, false, false, true, false⟩ = true := ⟨rfl, rfl, rfl⟩

/-- § 28 Abs 3 Satz 1: Endet eine Funktion vorzeitig, so ist für den Rest der Funktionsdauer neu zu bestellen. `ende` ist der Tag des Endes,
    `ablauf` der erste Tag nach der Funktionsdauer.
    @key 20000562/p28@LTI40054393/abs3/satz1 -/
def nachbestellungFuerRest (ende ablauf : Datum) : Bool := Datum.lt ende ablauf

/-- Ausgewiesen: Verzicht am 3. Mai 2026 bei Ablauf am 1. März 2029: Nachbestellung; ein Ende am Tag des Ablaufs ist kein vorzeitiges. -/
example : nachbestellungFuerRest ⟨2026, 5, 3⟩ ⟨2029, 3, 1⟩ = true ∧ nachbestellungFuerRest ⟨2029, 3, 1⟩ ⟨2029, 3, 1⟩ = false := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000562/p20@LTI40049889/abs1-2: Einrichtung und Aufgaben der Kommission.
@nicht-modelliert 20000562/p20@LTI40049889/abs4/satz1-2: Wer bestellt und wessen Vorschlag; Satz 2 lässt das Vorschlagsrecht für lit c abwechseln, wer zuerst an der Reihe ist, sagt er nicht.
@nicht-modelliert 20000562/p20@LTI40049889/abs5/satz1: Je ein Ersatzmitglied.
@nicht-modelliert 20000562/p20@LTI40049889/abs5/satz3: Vertretung durch das Ersatzmitglied im Verhinderungsfall.
@nicht-modelliert 20000562/p20@LTI40049889/abs6/satz2: Wer die erste Sitzung einberuft (das älteste Mitglied).
@nicht-modelliert 20000562/p20@LTI40049889/abs7: Wahl des Vorsitzes und Einberufung nach Bedarf.
@nicht-modelliert 20000562/p20@LTI40049889/abs12-13: Geschäftsordnung und Kanzlei.
@nicht-modelliert 20000562/p21@LTI40056164/abs1-2: Bestellung aus einem Dreiervorschlag und Aufgaben nach Bundesdienstrecht.
@nicht-modelliert 20000562/p21@LTI40056164/abs3/satz2: Eignungsgesichtspunkte für die Auswahl.
@nicht-modelliert 20000562/p21@LTI40056164/abs4: Stellvertretung der Beauftragten.
@nicht-modelliert 20000562/p21@LTI40056164/abs6: Kontaktpersonen nach Bundesdienstrecht.
@nicht-modelliert 20000562/p22@LTI40054387/abs1: Ersetzung des Schlichtungsverfahrens des Sozialministeriumservice.
@nicht-modelliert 20000562/p22@LTI40054387/abs3: Schlichtungsgespräch und Teilnahme einer namhaft gemachten Person.
@nicht-modelliert 20000562/p22@LTI40054387/abs4/satz2: Für eine geänderte Abgabestelle gilt § 8 ZustG (Verweis auf Zustellrecht ohne eigene Folge hier).
@nicht-modelliert 20000562/p27@LTI40054392/abs1/satz3: Wiederbestellungen sind zulässig; Erlaubnis ohne Bedingung.
@nicht-modelliert 20000562/p27@LTI40054392/abs2: Funktionsdauer der Kontaktpersonen nach Bundesrecht.
@nicht-modelliert 20000562/p28@LTI40054393/abs3/satz2: Für die Nachbestellung gelten die Bestimmungen über die Bestellung des jeweiligen Organs sinngemäß; Verweis ohne eigene Folge.
-/

end AustrianLawLean.TirLDHG
