import AustrianLawLean.TSchischG.Vorbehalt
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Schischulgesetz 1995: Welche Pflichtverletzung ist strafbar? (§ 57 Abs 1 lit b bis h und j, Abs 2)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 25. Dezember 2026 (Gesetzesnummer 10000183).
Dokumentnummern: § 57 `LTI40043251` (ab 1. Jänner 2020), § 2 `LTI40053632`, § 8 `LTI40029388`, § 9 `LTI40041911`, § 10 `LTI40041912`,
§ 11 `LTI40035718`.

* **§ 57 Abs 1 lit b bis h und j TSchischG:** „b) im geschäftlichen Verkehr die Bezeichnung „Schischule“ oder „Tiroler Schischule“ führt, ohne Inhaber
  einer Schischulbewilligung zu sein, c) als Schischulinhaber den Verpflichtungen nach § 8 Abs. 1, 2, 3, 4, 6 und 7 oder § 9 Abs. 4 nicht
  nachkommt, d) als Schischulinhaber Lehrkräfte an seiner Schischule verwendet, die nicht die jeweiligen Voraussetzungen nach § 9 Abs. 1, 2
  und 2a erfüllen, e) als Lehrkraft an einer Schischule seine Tätigkeit ausübt, ohne dazu nach § 9 Abs. 1 berechtigt zu sein, f) als
  Lehrkraft oder Kinderbetreuungsperson an einer Schischule den Verpflichtungen nach § 9 Abs. 3 oder 5 und § 10 Abs. 2 nicht nachkommt,
  g) als Fortbetriebsberechtigter der Verpflichtung nach § 11 Abs. 2 dritter Satz nicht nachkommt, h) einen der im § 36 Abs. 2 bis 6
  genannten Titel führt oder eines der dort genannten Abzeichen trägt, ohne dazu berechtigt zu sein, […] j) als Lehrkraft einer
  Jugendorganisation, eines Sportvereins oder eines alpinen Vereins der Verpflichtung nach § 2 Abs. 2 in Verbindung mit § 9 Abs. 5 oder als
  Lehrkraft im Rahmen des Ausflugsverkehrs der Verpflichtung nach § 4b Abs. 4 in Verbindung mit § 9 Abs. 5 nicht nachkommt, begeht eine
  Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 3.000,– Euro zu bestrafen.“
* **§ 57 Abs 2 TSchischG:** „Der Versuch ist strafbar.“
* **§ 2 Abs 2 TSchischG:** „Für die Ausübung von Tätigkeiten nach § 1 Abs. 1 im Fall des Abs. 1 lit. d gelten jedoch § 8 Abs. 4 und § 9 Abs. 5
  und 6 sinngemäß.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`ahndungAm` und `bezeichnungAm` rechnen ab dem 1. Jänner 2020 (Stichtag ist der Tag der Tat) und sagen davor `none`. Die früheren Fassungen weichen ab: Die am
1. Juni 2019 geltende (`LTI40039747`) nennt in lit d nur § 9 Abs 1 und 2 und in lit f nicht § 10 Abs 2; die am 1. Jänner 2015 geltende
(`LTI40032345`) stellt die Taten überdies unter den Vorbehalt, dass sie nicht in die Zuständigkeit der Gerichte fallen. § 58 (`LTI40053637`)
enthält keine Übergangsregel zu § 57.

## Rechtsprechung

Volltextsuche wie im Modul `TSchischG/Pflichten.lean` (25. 12. 2026). Entscheidungen eines Landesverwaltungsgerichts binden nur den entschiedenen
Fall.

* **LVwG Tirol LVwG-2013/31/2488-3, 31. 3. 2015 (`ECLI:AT:LVWGTI:2015:LVwG.2013.31.2488.3`), zur damaligen Fassung:** Wer selbst keine
  Bewilligung hat und im Internet als Verantwortlicher einer ‚Skischule‘ auftritt, verstößt gegen lit b; die Bezeichnung ‚Schischule‘ dürfen
  im geschäftlichen Verkehr nur Inhaber einer Bewilligung führen. Die Schreibweise ‚Skischule‘ erörtert das Gericht nicht eigens.

## Befunde

* **Nicht jede Pflicht ist mit Strafe bewehrt (`rettung_und_betriebsordnung_nicht_im_katalog`):** § 8 Abs 5, 8 und 9 (Sicherheit, Verständigung
  bei Unfällen, Betriebsordnung), § 9 Abs 6 für Lehrkräfte und die Ausstellung der Bestätigung nach § 10 Abs 3 nennt der Katalog des § 57
  Abs 1 nicht. Das sagt nichts über andere Folgen (Entzug nach § 11 Abs 3, Disziplinarrecht nach § 50, gerichtliches Strafrecht).
* **Die Vereinsausnahme übernimmt Pflichten, aber nur eine Strafe (`verein_nur_sorgfalt`):** § 2 Abs 2 erklärt § 8 Abs 4 (Gruppengröße) und
  § 9 Abs 5 und 6 sinngemäß für anwendbar; lit j nennt nur § 9 Abs 5.
* **Kinderbetreuung und Hilfeleistung (`kinderbetreuung_hilfe_offen`):** § 9 Abs 6 steht für Lehrkräfte nicht im Katalog; für
  Kinderbetreuungspersonen gilt er über § 10 Abs 2 sinngemäß, den lit f nennt. Ob das eine Strafe trägt, ist offen.

## Nicht modelliert

* Der Strafrahmen (bis 3.000,– Euro) steht in `TSchischG.Vorbehalt.imStrafrahmen`.
* lit a steht in `TSchischG/Vorbehalt.lean`, lit i (Ausflugsverkehr) in `TSchischG/Ausflugsverkehr.lean`; die Verjährung und die Strafbemessung
  nach dem VStG; die Zusammenrechnung mehrerer Übertretungen (§ 22 VStG).
* Ob eine Pflicht im Einzelfall verletzt ist (`Eingabe` des Aufrufers).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 57 Abs 1 lit b bis h und j, Abs 2 Tiroler Schischulgesetz 1995 | `rettung_und_betriebsordnung_nicht_im_katalog`, `verein_nur_sorgfalt`, `kinderbetreuung_hilfe_offen`, `skischule_offen`

namespace AustrianLawLean.TSchischG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die angewandte Fassung des § 57 (ab 1. Jänner 2020). -/
def fassungAb : Datum := ⟨2020, 1, 1⟩

/-- Die Literae des § 57 Abs 1, die dieses Modul zuordnet (lit a: `Vorbehalt`; lit h: Titel; lit i: `Ausflugsverkehr`). -/
inductive Litera where
  | b | c | d | e | f | g | h | i | j
  deriving DecidableEq, Repr

/-- In welcher Rolle jemand handelt. -/
inductive Taeter where
  | schischulinhaber
  | lehrkraft
  | kinderbetreuung
  | fortbetriebsberechtigt
  /-- Lehrkraft eines Vereins oder einer Jugendorganisation in der Ausnahme des § 2 Abs 1 lit d. -/
  | vereinslehrkraft
  /-- Lehrkraft im Rahmen des Ausflugsverkehrs (§ 4b Abs 4). -/
  | ausflugslehrkraft
  deriving DecidableEq, Repr

/-- Eine Pflicht (Paragraph und Absatz), deren Verletzung geprüft wird. -/
inductive Pflicht where
  | p8a1 | p8a2 | p8a3 | p8a4 | p8a5 | p8a6 | p8a7 | p8a8 | p8a9
  /-- § 9 Abs 1, 2, 2a: nur Lehrkräfte mit den Voraussetzungen verwenden (Inhaber), nur berechtigt tätig werden (Lehrkraft). -/
  | p9a1
  | p9a3 | p9a4 | p9a5 | p9a6
  /-- § 10 Abs 2 Satz 1: Abzeichen, Bestätigung, Lichtbildausweis. -/
  | p10a2
  /-- § 10 Abs 3: Bestätigung über die Tätigkeit ausstellen. -/
  | p10a3
  /-- § 10 Abs 2 Satz 2 iVm § 9 Abs 4: die Kinderbetreuungspersonen melden. -/
  | p10a2meldung
  /-- § 11 Abs 2 Satz 3: Geschäftsführer bestellen und Fortbetrieb anzeigen. -/
  | p11a2
  deriving DecidableEq, Repr

/-- Was § 57 Abs 1 zu einer Verletzung sagt. -/
inductive Ahndung where
  /-- Verwaltungsübertretung nach dieser Litera. -/
  | strafbar (l : Litera)
  /-- § 57 Abs 1 nennt diese Verletzung in dieser Rolle nicht (andere Folgen bleiben möglich). -/
  | nichtImKatalog
  /-- Der Wortlaut lässt es offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 57 Abs 1 lit c bis g und j (und lit i zu den Gruppen): Zuordnung der Verletzung. **Lesarten:** Für den Inhaber, der selbst unterrichtet
    (§ 9 Abs 7 ordnet § 9 Abs 3 und 5 sinngemäß an), bleibt lit f offen; für Fortbetriebsberechtigte bleiben die Pflichten des § 8 offen
    (lit c nennt den ‚Schischulinhaber‘); ob lit c auch die Meldung der Kinderbetreuungspersonen erfasst (§ 10 Abs 2 Satz 2 ordnet § 9 Abs 4
    sinngemäß an, lit c nennt nur § 9 Abs 4), bleibt offen. Der Versuch ist bei jeder Tat strafbar (Abs 2) und wird nicht unterschieden. -/
def ahndung : Taeter → Pflicht → Ahndung
  | .schischulinhaber, .p8a1 | .schischulinhaber, .p8a2 | .schischulinhaber, .p8a3 | .schischulinhaber, .p8a4
  | .schischulinhaber, .p8a6 | .schischulinhaber, .p8a7 | .schischulinhaber, .p9a4 => .strafbar .c
  | .schischulinhaber, .p9a1 => .strafbar .d
  | .schischulinhaber, .p9a3 | .schischulinhaber, .p9a5 => .offen
  | .schischulinhaber, .p10a2meldung => .offen
  | .lehrkraft, .p9a1 => .strafbar .e
  | .lehrkraft, .p9a3 | .lehrkraft, .p9a5 => .strafbar .f
  | .kinderbetreuung, .p9a5 | .kinderbetreuung, .p10a2 => .strafbar .f
  | .kinderbetreuung, .p9a6 => .offen
  | .fortbetriebsberechtigt, .p11a2 => .strafbar .g
  | .fortbetriebsberechtigt, .p8a1 | .fortbetriebsberechtigt, .p8a2 | .fortbetriebsberechtigt, .p8a3
  | .fortbetriebsberechtigt, .p8a4 | .fortbetriebsberechtigt, .p8a6 | .fortbetriebsberechtigt, .p8a7
  | .fortbetriebsberechtigt, .p9a4 => .offen
  | .vereinslehrkraft, .p9a5 => .strafbar .j
  | .ausflugslehrkraft, .p9a5 => .strafbar .j
  | .ausflugslehrkraft, .p8a4 => .strafbar .i
  | _, _ => .nichtImKatalog

/-- § 57 Abs 1 mit Tag der Tat: vor der angewandten Fassung `none`. -/
def ahndungAm (t : Taeter) (p : Pflicht) (stichtag : Datum) : Option Ahndung :=
  if Datum.le fassungAb stichtag then some (ahndung t p) else none

/-- **Satz (§ 57 Abs 1):** § 8 Abs 5, 8 und 9 und § 10 Abs 3 sind in keiner Rolle mit einer Litera bewehrt. -/
theorem rettung_und_betriebsordnung_nicht_im_katalog (t : Taeter) :
    ahndung t .p8a5 = .nichtImKatalog ∧ ahndung t .p8a8 = .nichtImKatalog ∧ ahndung t .p8a9 = .nichtImKatalog ∧
    ahndung t .p10a3 = .nichtImKatalog := by
  cases t <;> exact ⟨rfl, rfl, rfl, rfl⟩

/-- **Satz (§ 2 Abs 2 iVm § 57 Abs 1 lit j):** Für die Vereinslehrkraft ist von den sinngemäß geltenden Pflichten nur § 9 Abs 5 bewehrt. -/
theorem verein_nur_sorgfalt :
    ahndung .vereinslehrkraft .p9a5 = .strafbar .j ∧ ahndung .vereinslehrkraft .p9a6 = .nichtImKatalog ∧
    ahndung .vereinslehrkraft .p8a4 = .nichtImKatalog := ⟨rfl, rfl, rfl⟩

/-- **Satz (§ 9 Abs 6 iVm § 10 Abs 2, offen):** Bei der Lehrkraft nicht im Katalog, bei der Kinderbetreuung offen. -/
theorem kinderbetreuung_hilfe_offen :
    ahndung .lehrkraft .p9a6 = .nichtImKatalog ∧ ahndung .kinderbetreuung .p9a6 = .offen := ⟨rfl, rfl⟩

/-- **Ausgewiesen:** Die Zuordnung je Litera an Beispielen. -/
theorem zuordnung_beispiele :
    ahndung .schischulinhaber .p8a4 = .strafbar .c ∧ ahndung .schischulinhaber .p9a1 = .strafbar .d ∧
    ahndung .lehrkraft .p9a1 = .strafbar .e ∧ ahndung .lehrkraft .p9a3 = .strafbar .f ∧
    ahndung .kinderbetreuung .p10a2 = .strafbar .f ∧ ahndung .fortbetriebsberechtigt .p11a2 = .strafbar .g ∧
    ahndung .ausflugslehrkraft .p8a4 = .strafbar .i := ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz (Geltungsbeginn):** Vor dem 1. Jänner 2020 sagt das Modell nichts. -/
theorem vor_2020_keine_antwort (t : Taeter) (p : Pflicht) (tat : Datum) (h : Datum.le fassungAb tat = false) :
    ahndungAm t p tat = none := by simp [ahndungAm, h]

example : ahndungAm .lehrkraft .p9a3 ⟨2019, 12, 31⟩ = none := vor_2020_keine_antwort _ _ _ (by decide)
example : ahndungAm .lehrkraft .p9a3 ⟨2020, 1, 1⟩ = some (.strafbar .f) := by decide

/-! ## Die Bezeichnung ‚Schischule‘ (§ 57 Abs 1 lit b) -/

/-- Welche Bezeichnung jemand führt. -/
inductive Bezeichnung where
  | schischule
  | tirolerSchischule
  /-- ‚Skischule‘ oder ‚Tiroler Skischule‘: § 5 Abs 9 stellt die Schreibweise beim Namen gleich, lit b nennt sie nicht. -/
  | skischule
  /-- Eine andere Bezeichnung (etwa ‚Snowboardschule‘). -/
  | andere
  deriving DecidableEq, Repr

/-- § 57 Abs 1 lit b: Erfüllt das Führen der Bezeichnung den Tatbestand? Nur im geschäftlichen Verkehr und ohne Bewilligung. Die Schreibweise
    ‚Skischule‘ und andere Bezeichnungen nennt der Wortlaut nicht: ‚Skischule‘ ist offen (siehe Rechtsprechung), andere nein. -/
def bezeichnung (b : Bezeichnung) (imGeschaeftsverkehr inhaberEinerBewilligung : Bool) : Wertung :=
  if inhaberEinerBewilligung || !imGeschaeftsverkehr then .nein
  else match b with
    | .schischule | .tirolerSchischule => .ja
    | .skischule => .offen
    | .andere => .nein

/-- § 57 Abs 1 lit b mit Tag der Tat: vor der angewandten Fassung `none`. -/
def bezeichnungAm (b : Bezeichnung) (imGeschaeftsverkehr inhaberEinerBewilligung : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.le fassungAb stichtag then some (bezeichnung b imGeschaeftsverkehr inhaberEinerBewilligung) else none

/-- **Satz (lit b):** Der Inhaber einer Bewilligung erfüllt den Tatbestand nie, ebenso wer nicht im geschäftlichen Verkehr auftritt. -/
theorem inhaber_oder_privat_nie (b : Bezeichnung) (x : Bool) :
    bezeichnung b x true = .nein ∧ bezeichnung b false x = .nein := by
  cases b <;> cases x <;> exact ⟨rfl, rfl⟩

/-- **Satz (lit b):** ‚Skischule‘ ohne Bewilligung im Geschäftsverkehr bleibt offen, ‚Schischule‘ erfüllt den Tatbestand. -/
theorem skischule_offen : bezeichnung .skischule true false = .offen ∧ bezeichnung .schischule true false = .ja := ⟨rfl, rfl⟩

end AustrianLawLean.TSchischG.Strafen
