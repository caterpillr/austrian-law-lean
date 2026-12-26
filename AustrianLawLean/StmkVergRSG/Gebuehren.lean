import AustrianLawLean.LandesVergabe.Gebuehren
import AustrianLawLean.StmkVergRSG.Nachpruefung

/-!
# Steiermärkisches Vergaberechtsschutzgesetz 2018: Gebühr, Gebührenersatz, Mutwillensstrafe (§§ 30 bis 32)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001432, Gesamtfassung vom 25. Dezember 2026. Dokumentnummern: § 30
`LST40022674`, § 31 `LST40022675`, § 32 `LST40022676`; Übergang § 36.

**§ 30 Abs 1 StVergRG 2018**: „Für Anträge gemäß § 5 Abs. 1, § 12 Abs. 1 und § 18 Abs. 1 und 3 ist von der
Antragstellerin/dem Antragsteller eine Pauschalgebühr zu entrichten.“

**§ 31 Abs 1 StVergRG 2018** (Auszug): „Vor dem Landesverwaltungsgericht – wenn auch nur teilweise – obsiegende
Antragstellerinnen/Antragsteller haben Anspruch auf Ersatz ihrer gemäß § 30 entrichteten Gebühren“.

**§ 31 Abs 2 Z 2 StVergRG 2018**: „dem Antrag auf einstweilige Verfügung stattgegeben wurde, im Falle der Klaglosstellung
stattzugeben gewesen wäre oder der Antrag nur wegen einer Interessenabwägung abgewiesen wurde.“

**§ 32 StVergRG 2018** (Auszug): Höchstgrenze „ein Prozent des geschätzten Auftragswertes, bei Konzessionsvergabeverfahren
jedoch höchstens 40.000 Euro, ansonsten höchstens 20.000 Euro“, ohne Einschränkung auf ein Verfahren.

## Geltungsbeginn

Das Gesetz gilt seit dem 10. Juli 2018 (§ 37; `StmkVergRSG.Nachpruefung.inkraft`). Auf bei Inkrafttreten laufende
Vergabeverfahren ist das StVergRG 2012 anzuwenden (§ 36): kein Ergebnis für früher eingeleitete Verfahren.

## Lesarten

* Das Gesetz selbst sieht keine ermäßigte Gebühr und keine Rückerstattung bei Zurückziehung vor. Die Verordnung tut es aber:
  Nach § 3 Abs 5 der Steiermärkischen Vergabe-Pauschalgebührenverordnung 2018 werden bei Zurückziehung vor der mündlichen
  Verhandlung (ohne Verhandlung: vor der Entscheidung) 25 % der entrichteten Gebühr zurückerstattet; § 3 Abs 1 bis 4 ermäßigt
  die Gebühr für die einstweilige Verfügung und weitere Anträge. Die Verordnung ist nicht modelliert.
* § 31 Abs 2 Z 2 nennt nicht den Fall ‚im Fall der Klaglosstellung abzuweisen gewesen wäre‘ (anders Kärnten und Salzburg).

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergRG Stmk 2018 §30‘ und ‚§31‘): keine Treffer. Die
Übertragung der Salzburger Rechtsprechung zur Klaglosstellung ist eine **Analogie** (`LandesVergabe.Gebuehren`).

EuGH 14. Juli 2022, C-274/21 und C-275/21 (EPIC Financial Consulting), Spruchpunkt 6: Art. 47 der Charta steht einer Regelung
entgegen, nach der bei einem Verfahren ohne vorherige Bekanntmachung »Pauschalgebühren in nicht absehbarer Höhe zu entrichten«
sind. Spruchpunkt 5 betrifft Ermittlungen zur Gebühr vor der Entscheidung über den Eilantrag. Die Steiermärkische Vergabe-Pauschalgebührenverordnung 2018 (§§ 1 und 2) staffelt nach
Art des Verfahrens und des Auftrags und nach dem Auftragswert im Vielfachen des Schwellenwerts; eine
Ersatzregel wie § 340 Abs 6 BVergG 2018 für unbekannte Angaben haben wir darin nicht gefunden. Ob die Höhe bei einem Verfahren
ohne Bekanntmachung vorhersehbar ist, ist damit zweifelhaft; entschieden haben wir das nicht.

## Nicht modelliert

* Die Folge einer nicht entrichteten Gebühr für den Antrag (Zulässigkeit, Verbesserungsauftrag).
* Eine bewilligte Verfahrenshilfe (für Feststellungsanträge; § 8a VwGVG): ob sie von der Pauschalgebühr befreit, ist nicht modelliert;
  alle Beträge gelten ohne Verfahrenshilfe.
* § 30 Abs 2 (Höhe durch Verordnung), Abs 3 bis 5 (einmal je Gemeinschaft, Entrichtung, Verwaltung).
* § 31 Abs 3 (Zuständigkeit), § 35 AVG und die Bemessung nach § 19 VStG.
-/

-- Modultabelle: §§ 30 bis 32 StVergRG 2018: Gebührenpflicht, Ersatz, Mutwillensstrafe in allen Verfahren | `stmk_mutwillen_ohne_verfahrensart`

namespace AustrianLawLean.StmkVergRSG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Gebuehren
open AustrianLawLean.LandesVergabe.Nachpruefung (abInkraft)

/-- § 30 Abs 1. `none`: nicht genannt. -/
def gebuehrenpflichtig : Antragsart → Option Bool
  | .nachpruefung | .einstweiligeVerfuegung | .feststellung => some true
  | _ => none

/-- § 31 Abs 1: Ersatz für den Nachprüfungs- oder Feststellungsantrag. -/
def ersatz (eingeleitet : Datum) (e : Erfolg) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (ersatzHauptAnalogie e)

/-- § 31 Abs 2: Ersatz für den Antrag auf einstweilige Verfügung. -/
def ersatzEV (eingeleitet : Datum) (l : EvLage) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (evErsatz false false l)

/-- § 32: Höchstgrenze der Mutwillensstrafe in Cent, in jedem Verfahren nach diesem Gesetz. -/
def mutwillenHoechst (eingeleitet : Datum) (konzession : Bool) (auftragswertCent : Nat) : Option Nat :=
  abInkraft Nachpruefung.inkraft eingeleitet
    (mutwillenHoechstCent auftragswertCent (if konzession then 4000000 else 2000000))

/-- § 32 nennt (anders als in Kärnten, Salzburg und Burgenland) kein Verfahren, die Funktion unterscheidet daher keines: 1 Million
Euro Auftragswert, Höchstgrenze 10.000 Euro. -/
theorem stmk_mutwillen_ohne_verfahrensart : mutwillenHoechst ⟨2026, 1, 5⟩ false 100000000 = some 1000000 := by decide +kernel

example :
    mutwillenHoechst ⟨2026, 1, 5⟩ true 1000000000 = some 4000000 ∧
    mutwillenHoechst ⟨2018, 7, 9⟩ false 100000000 = none ∧ mutwillenHoechst ⟨2018, 7, 10⟩ false 100000000 = some 1000000 ∧
    ersatz ⟨2026, 1, 5⟩ ⟨false, false, .ja, .ja⟩ = some .nein ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨.stattgegeben, false, .nurAbwaegung, .offen, .offen, .offen, .offen⟩ = some .ja ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .nein ∧
    gebuehrenpflichtig .feststellung = some true ∧ gebuehrenpflichtig .verfahrenshilfe = none := by decide +kernel

end AustrianLawLean.StmkVergRSG.Gebuehren
