import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Umgebungslärmschutzverordnung: Pegelklassen, Schwellenwert, ruhige Fassade und Tageszeiten (§§ 2, 3, 6, 8)

NÖ Umgebungslärmschutzverordnung, Gesetzesnummer `20001280`, Landesrecht Niederösterreich. Quelle: RIS (CC BY 4.0).
Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Verordnung gilt seit 8. April 2020 (RIS, erste Fassung der meisten Paragraphen). Die hier modellierten Regeln sind seit diesem Tag
unverändert: § 2 Z 7 (`LNO40046869`), § 3 (`LNO40046870`), § 8 Abs 2 (`LNO40046875`). Von § 6 gibt es eine Fassung seit 24. März 2022
(`LNO40061494`); in Abs 1, 2 und 4 sind die Wertebereiche gleich; die Regelung über Personen in Gebäuden mit besonderer Schalldämmung
ist in der Fassung 2020 Abs 6 und seit 2022 Abs 5. Ob diese Änderung inhaltlich mehr war, ist nicht geprüft und nicht modelliert. Vor dem 8. April 2020 gilt diese
Verordnung nicht; die Funktionen sagen dafür nichts.

## Einheiten

Pegel stehen in Zehntel-Dezibel (dB × 10): 59,9 dB ist `599`. Die Schwellen des Gesetzes sind ganze Dezibel und daher ganze Zehntel.

## Lesarten

* **Pegel an der Fassade.** § 6 Abs 1 und 2 ordnen Wohnungen und Einwohner nach dem Lärm an der Fassade. Nach § 6 Abs 3 zählt die
  am stärksten belastete Fassade. Das Modell nimmt den Pegel, den die Eingabe nennt, und prüft die Klasse nicht an einer Fassade.
* **Pegelklassen ohne Rundung.** Der Text sagt nicht, wie ein Pegel zwischen zwei Klassen gerundet wird. Die Klassen sind
  halboffen (untere Grenze einschließlich, obere ausgeschlossen), wie der Text sie schreibt.
* **Schwellenwert nur ohne besondere Grenzwerte.** § 8 Abs 2 gilt „sofern nicht nach anderen Verwaltungsvorschriften besondere
  Grenzwerte bestehen“. Ob solche bestehen, ist eine Eingabe (`Wertung`); ist sie offen oder ja, bleibt das Ergebnis `offen`.
* **Ruhige Fassade (§ 2 Z 7).** Die Betrachtungshöhe von 4 m gilt für die Fassade und die exponierteste Fassade (Lesart: beide in
  derselben Höhe).
* **Tageszeiten (§ 3 Abs 2).** Die Grenzen sind wie im Text: 06:00 bis 19:00 Tag, 19:00 bis 22:00 Abend, 22:00 bis 06:00 Nacht.
  Mitternacht gehört zur Nacht.

## Rechtsprechung

Für den Titel ‚NÖ Umgebungslärmschutzverordnung‘ wurde in den Rechtssätzen von VwGH, LVwG und VfGH keine Entscheidung gefunden. Die
Suche nach `Umgebungslärmschutzverordnung` ergab 0 Treffer (Vwgh, Lvwg, Vfgh). Das ist kein Beleg dafür, dass keine Entscheidung besteht.

## Befunde

* Der Schwellenwert für Lden (60 dB) und für Lnight (50 dB) fällt genau auf die untere Grenze einer Pegelklasse von § 6
  (`standardSchwelle`, Beispiele unten). Über dem Schwellenwert liegt also eine Klasse, nicht eine Lücke.
* Die Lden-Klassen von § 6 Abs 1 decken alle Pegel ab 55 dB lückenlos ab; unter 55 dB ist der Pegel nicht erfasst (`none`).
* Eine ruhige Fassade liegt nach § 2 Z 7 mindestens 5 dB unter dem Schwellenwert und mindestens 20 dB unter der exponiertesten
  Fassade (`ruhigeFassade`). Der Satz `ruhig_unter_exponierter` beweist davon nur, dass sie unter der exponiertesten Fassade liegt.

## Nicht modelliert

* § 3 Abs 1: die Gleichung für Lden aus den Teilpegeln Lday, Levening und Lnight (Formel steht in der Anlage der Richtlinie 2002/49/EG,
  nicht im RIS-Text hier). Die Teilpegel sind Eingaben.
* § 3 Abs 3: die Datenbasis „nicht älter als drei Jahre“: der Bezugszeitpunkt ist im Text nicht genannt, daher keine Rechnung.
* § 4, § 5, § 7, § 8a, § 10 bis § 14 und Anlagen 1 bis 4: Berechnungsverfahren, Darstellung, Ballungsraum, ruhige Gebiete,
  Datenformate und Farben. Keine Rechtsfolge, die hier zu prüfen wäre.
* § 9: Inhalt der Aktionspläne, darunter nach Abs 3 die Maßnahmen bei Überschreitung der Schwellenwerte; das ist eine Folge von
  `ueberschreitetVerkehr`, die das Modell nicht weiter rechnet.
* § 6 Abs 5 (Fassung 2020: Abs 6): die Personen in Gebäuden mit besonderer Schalldämmung oder ruhiger Fassade sind nur auf Auswertungen gestützt.
* § 6 Abs 2: die optionale Klasse 45 bis 50 dB für Lnight.
* § 6 Abs 3 Satz 2 verweist auf „§ 4 Abs. 2 Z 2“; § 4 Abs 2 hat keine Ziffern. Vermutlich ist § 4 Abs 1 Z 2 gemeint (Quelle für Straßenverkehr).
  Das ist ein Fehler im Gesetzestext, nicht im Modell; nicht gerechnet.


## Zuordnung der Absätze (Prüfung)

@nicht-modelliert p2/t1: Einleitung der Begriffsbestimmungen: die Begriffe sind Eingaben, nur Z 7 wird gerechnet.
@nicht-modelliert p2/z1: Berechnungsgebiet: Darstellung, keine Rechtsfolge mit Zahl.
@nicht-modelliert p2/z2: Modellgebiet: wie Z 1, keine Zahl.
@nicht-modelliert p2/z3: Lärmindizes: Definition; die Berechnung steht in § 3 und ist Eingabe.
@nicht-modelliert p2/z4: Bewertung: Berechnungsmethode, nicht gerechnet.
@nicht-modelliert p2/z5: Schwellenwerte für die Aktionsplanung: Eingabe, keine Zahl im Text.
@nicht-modelliert p2/z6: Gebäude im Sinne des Meldegesetzes: Begriff ohne Rechtsfolge hier.
@nicht-modelliert p2/z8: besondere Schalldämmung: Begriff für die Zählung nach § 6 Abs 5, nicht gerechnet.
@nicht-modelliert p2/z9: Einwohner nach dem Meldegesetz: Begriff für die Zählung, nicht gerechnet.
@nicht-modelliert p2/z10: ruhige Gebiete: nach dem Raumordnungsrecht, nicht gerechnet.
@nicht-modelliert p3/abs1: Gleichung für Lden aus Lday, Levening und Lnight: die Formel steht nicht im RIS-Text; die Teilpegel sind Eingaben.
@nicht-modelliert p3/abs3: Datenbasis nicht älter als drei Jahre: der Bezugszeitpunkt fehlt im Text (Lesart offen).
@nicht-modelliert p6/abs3: Zuordnung nach der am stärksten belasteten Fassade: die Fassade ist Eingabe, nicht gerechnet.
@nicht-modelliert p6/abs4: Fläche in km² nach Gemeinden: Statistik ohne Rechtsfolge.
@nicht-modelliert p6/abs5: Personen mit besonderer Schalldämmung oder ruhiger Fassade: nur bei vorhandenen Auswertungen, keine Rechnung.
@nicht-modelliert p8/abs1: Schwellenwertlinien als Teil der Lärmkarte: Darstellung.
@nicht-modelliert p8/abs3: Konfliktzonenpläne und ihre Farbskala: Darstellung.
-/
-- Modultabelle: NÖ Umgebungslärmschutzverordnung: Pegelklassen, Schwellenwert, ruhige Fassade, Tageszeiten (§§ 2, 3, 6, 8) | `lden_lueckenlos`, `nacht_am_rand`

namespace AustrianLawLean.NOeUmgebungslaerm.Verordnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Pegelklasse nach § 6 Abs 1 für den Lden in Zehntel-dB: 55 bis unter 60 (Klasse 1), 60 bis unter 65 (2), 65 bis unter 70 (3),
70 bis unter 75 (4), ab 75 (5). Unter 55 dB nennt die Verordnung keine Klasse: `none`.

@key p6/abs1 -/
def ldenKlasse (p : Nat) : Option Nat :=
  if p < 550 then none
  else if p < 600 then some 1
  else if p < 650 then some 2
  else if p < 700 then some 3
  else if p < 750 then some 4
  else some 5

/-- Pegelklasse nach § 6 Abs 2 für den Lnight in Zehntel-dB: 50 bis unter 55 (Klasse 1), 55 bis unter 60 (2), 60 bis unter 65 (3),
65 bis unter 70 (4), ab 70 (5). Unter 50 dB: `none` (die optionale Klasse 45 bis 50 ist nicht modelliert).

@key p6/abs2 -/
def lnightKlasse (p : Nat) : Option Nat :=
  if p < 500 then none
  else if p < 550 then some 1
  else if p < 600 then some 2
  else if p < 650 then some 3
  else if p < 700 then some 4
  else some 5

/-- Der Index, für den ein Schwellenwert gilt (§ 2 Z 3 und § 8 Abs 2). -/
inductive Index where
  | lden
  | lnight
  deriving DecidableEq, Repr

/-- Der Schwellenwert nach § 8 Abs 2 in Zehntel-dB: Lden 60 dB, Lnight 50 dB (Straßenverkehr auf Hauptverkehrsstraßen). -/
def standardSchwelle : Index → Nat
  | .lden => 600
  | .lnight => 500

/-- Überschreitet der Pegel den Schwellenwert nach § 8 Abs 2 (für Lärm durch Verkehr auf Hauptverkehrsstraßen; für andere Straßen gilt er
nicht, das muss die Anwendung vorher feststellen)? `besondere` sagt, ob nach anderen Verwaltungsvorschriften besondere
Grenzwerte bestehen. Nur bei `nein` gilt der Standardwert: dann `ja` bei strenger Überschreitung, sonst `nein`. Bei `ja` oder `offen`
kennt das Modell den besonderen Wert nicht, daher `offen`.

@key p8/abs2 -/
def ueberschreitetVerkehr (i : Index) (p : Nat) (besondere : Wertung) : Wertung :=
  match besondere with
  | .nein => if standardSchwelle i < p then .ja else .nein
  | _ => .offen

/-- Ruhige Fassade nach § 2 Z 7: der Lärm an der Fassade (in Zehntel-dB, Höhe 4 m) unterschreitet den Schwellenwert um mindestens
5 dB, und an der exponiertesten Fassade ist er um mindestens 20 dB höher.

@key p2/z7 -/
def ruhigeFassade (schwelle fassade exponiert : Nat) : Bool :=
  decide (fassade + 50 ≤ schwelle) && decide (fassade + 200 ≤ exponiert)

/-- Die Tageszeiten des § 3 Abs 2. -/
inductive Zeitraum where
  | tag
  | abend
  | nacht
  deriving DecidableEq, Repr

/-- Tageszeit nach § 3 Abs 2. `minute` sind die Minuten seit Mitternacht (0 bis 1439). Tag von 06:00 bis 19:00, Abend von 19:00 bis
22:00, Nacht von 22:00 bis 06:00.

@key p3/abs2 -/
def zeitraum (minute : Nat) : Zeitraum :=
  if 360 ≤ minute ∧ minute < 1140 then .tag
  else if 1140 ≤ minute ∧ minute < 1320 then .abend
  else .nacht

/-- Gilt die Verordnung am Stichtag (Geltungsbeginn 8. April 2020, Kopf)? -/
def gilt (stichtag : Datum) : Bool := Datum.le ⟨2020, 4, 8⟩ stichtag

/-- Lden-Klasse am Stichtag: vor dem Geltungsbeginn `none`. -/
def ldenKlasseAm (stichtag : Datum) (p : Nat) : Option Nat :=
  if gilt stichtag then ldenKlasse p else none

/-- Lnight-Klasse am Stichtag: vor dem Geltungsbeginn `none`. -/
def lnightKlasseAm (stichtag : Datum) (p : Nat) : Option Nat :=
  if gilt stichtag then lnightKlasse p else none

/-- Überschreitung am Stichtag: vor dem Geltungsbeginn gibt es keinen Schwellenwert dieser Verordnung, also `offen`. -/
def ueberschreitetVerkehrAm (stichtag : Datum) (i : Index) (p : Nat) (besondere : Wertung) : Wertung :=
  if gilt stichtag then ueberschreitetVerkehr i p besondere else .offen

/-! ## Sätze -/

/-- Vor dem Geltungsbeginn antworten die Stichtagsfunktionen nicht; am 8. April 2020 gelten sie. -/
example : ldenKlasseAm ⟨2020, 4, 7⟩ 599 = none := by decide
example : ldenKlasseAm ⟨2020, 4, 8⟩ 599 = some 1 := by decide
example : ueberschreitetVerkehrAm ⟨2020, 4, 7⟩ .lden 610 .nein = .offen := by decide
example : ueberschreitetVerkehrAm ⟨2027, 1, 1⟩ .lden 610 .nein = .ja := by decide


/-- Grenzfälle der Lden-Klassen: 59,9 dB ist noch Klasse 1, 60,0 dB ist Klasse 2, 54,9 dB ist nicht erfasst. -/
example : ldenKlasse 599 = some 1 := by decide
example : ldenKlasse 600 = some 2 := by decide
example : ldenKlasse 549 = none := by decide

/-- Nicht-Leerheit der Lnight-Klassen: 50,0 dB ist Klasse 1, 70,0 dB ist Klasse 5. -/
example : lnightKlasse 500 = some 1 := by decide
example : lnightKlasse 700 = some 5 := by decide

/-- Lückenlos ab 55 dB: jeder Lden von 55 dB an liegt in genau einer Klasse nach § 6 Abs 1. -/
theorem lden_lueckenlos (p : Nat) (h : 550 ≤ p) : ∃ k, ldenKlasse p = some k := by
  unfold ldenKlasse
  split
  · exfalso
    omega
  · split
    · exact ⟨1, rfl⟩
    · split
      · exact ⟨2, rfl⟩
      · split
        · exact ⟨3, rfl⟩
        · split
          · exact ⟨4, rfl⟩
          · exact ⟨5, rfl⟩

/-- Schwellenwert und Klassengrenze fallen zusammen: der Standardschwellenwert für Lden ist die Grenze zur Klasse 2. -/
example : standardSchwelle .lden = 600 ∧ ldenKlasse (standardSchwelle .lden) = some 2 := by decide

/-- Schwellenwert Lnight: 50 dB, die Grenze zur Klasse 1 von § 6 Abs 2. -/
example : standardSchwelle .lnight = 500 ∧ lnightKlasse (standardSchwelle .lnight) = some 1 := by decide

/-- Beispiel § 8 Abs 2: ohne besondere Grenzwerte überschreitet ein Lden von 60,1 dB den Schwellenwert; 60,0 dB überschreitet nicht. -/
example : ueberschreitetVerkehr .lden 601 .nein = .ja := by decide
example : ueberschreitetVerkehr .lden 600 .nein = .nein := by decide

/-- Ausgewiesen (entfaltet nur die Definition): Ist nach anderen Vorschriften ein besonderer Grenzwert möglich, bleibt die Überschreitung offen, nie `ja` oder `nein`. -/
theorem besondere_grenzwerte_offen (i : Index) (p : Nat) : ueberschreitetVerkehr i p .offen = .offen := rfl

/-- Ruhige Fassade: genau an der Grenze von 5 dB (Schwelle 600, Fassade 550) und 20 dB (exponiert 750) ist sie ruhig; ein Zehntel
mehr auf der Fassade ist sie nicht. -/
example : ruhigeFassade 600 550 750 = true := by decide
example : ruhigeFassade 600 551 750 = false := by decide
example : ruhigeFassade 600 550 749 = false := by decide

/-- Eine ruhige Fassade liegt immer unter der exponiertesten Fassade (um mindestens 20 dB, also nie gleich). Der Schwellenwert-Teil
von § 2 Z 7 steckt in `ruhigeFassade` selbst. -/
theorem ruhig_unter_exponierter (s f e : Nat) (h : ruhigeFassade s f e = true) : f < e := by
  unfold ruhigeFassade at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Tageszeiten an den Grenzen: 05:59 ist Nacht, 06:00 Tag; 18:59 Tag, 19:00 Abend; 21:59 Abend, 22:00 Nacht. -/
example : zeitraum 359 = .nacht := by decide
example : zeitraum 360 = .tag := by decide
example : zeitraum 1139 = .tag := by decide
example : zeitraum 1140 = .abend := by decide
example : zeitraum 1319 = .abend := by decide
example : zeitraum 1320 = .nacht := by decide
example : zeitraum 0 = .nacht := by decide

/-- Die Nacht reicht über Mitternacht: jede Minute vor 06:00 und ab 22:00 ist Nacht. -/
theorem nacht_am_rand (m : Nat) (h : m < 360 ∨ 1320 ≤ m) : zeitraum m = .nacht := by
  unfold zeitraum
  split
  · exfalso
    omega
  · split
    · exfalso
      omega
    · rfl

end AustrianLawLean.NOeUmgebungslaerm.Verordnung
