import AustrianLawLean.LandesVergabe.Gebuehren
import AustrianLawLean.BgldVergRSG.Nachpruefung

/-!
# Burgenländisches Vergaberechtsschutzgesetz: Gebühr, Rückerstattung, Gebührenersatz, Mutwillensstrafe (§§ 21 bis 23)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000601, Gesamtfassung vom 25. Dezember 2026. Dokumentnummern: § 21
`LBG40020127`, § 22 `LBG40020128`, § 23 `LBG40020129`; Übergang § 25 Abs 4 (mit § 26 Abs 4).

**§ 22 Abs 1 Bgld. VergRSG** (Auszug): „Für Anträge gemäß § 3 Abs. 1, § 8 Abs. 1 und § 12 Abs. 1 und 2 ist von der
Antragstellerin oder vom Antragsteller jeweils eine Pauschalgebühr zu entrichten.“ Anträge auf Überführung eines
Nachprüfungsverfahrens in ein Feststellungsverfahren, auf Erstreckung einer einstweiligen Verfügung und auf Bewilligung der
Verfahrenshilfe „unterliegen keiner Gebühr“.

**§ 23 Abs 1 Bgld. VergRSG**: „Das Landesverwaltungsgericht hat die Hälfte der Gebühr rückzuerstatten, wenn der Antrag vor der
Entscheidung des Landesverwaltungsgerichtes zurückgezogen wird.“

**§ 23 Abs 3 Z 2 Bgld. VergRSG**: „dem Antrag auf einstweilige Verfügung stattgegeben wurde oder im Falle der Klaglosstellung
stattzugeben gewesen wäre oder der Antrag auf Erlassung einer einstweiligen Verfügung nur wegen einer Interessensabwägung
abgewiesen wurde.“

**§ 21 Bgld. VergRSG** (Auszug): Höchstgrenze „ein Prozent des geschätzten Auftragswertes, bei Konzessionsvergabeverfahren
höchstens 40 000 Euro, ansonsten höchstens jedoch 20 000 Euro“, im Nachprüfungsverfahren und im Verfahren zur Erlassung einer
einstweiligen Verfügung.

## Geltungsbeginn

Diese Fassung gilt seit dem 22. August 2018 (`BgldVergRSG.Nachpruefung.inkraft`); für früher eingeleitete Vergabeverfahren kein
Ergebnis (§ 25 Abs 4).

## Lesarten

* Die Gebührensätze sind ganze Euro; die Hälfte wird in Cent gerechnet.
* **Rückerstattung und Klaglosstellung zugleich** (`bgld_rueckzug_nach_klaglosstellung`): Wird nach der Klaglosstellung
  zurückgezogen, erstattet das Gericht die Hälfte (Abs 1), und der Ersatzanspruch bleibt (Abs 2; so zu Salzburg VwGH
  ECLI:AT:VWGH:2023:RO2021040036.J07, hier **Analogie**). Ob sich der Ersatz um die Erstattung mindert, sagt der Wortlaut nicht:
  Das Modell gibt für den Auftraggeber eine Spanne: bei feststehendem Ersatz von der Hälfte bis zur ganzen Gebühr, bei offenem
  Ersatz ab null.
* Für die Feststellungsverfahren nennt § 21 keine Höchstgrenze der Mutwillensstrafe: ‚nicht geregelt‘.
* § 23 Abs 3 Z 2 nennt nicht den Fall ‚im Fall der Klaglosstellung abzuweisen gewesen wäre‘ (anders Kärnten und Salzburg).

* Für das Feststellungsverfahren dürfte über die Verweisung auf das AVG die Höchstgrenze des § 35 AVG selbst gelten; das ist nicht
  modelliert.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergRG Bgld 2006 §22‘ und ‚§23‘): keine Treffer. Die
Übertragung der Salzburger Rechtsprechung zur Klaglosstellung ist eine **Analogie** (`LandesVergabe.Gebuehren`).

EuGH 14. Juli 2022, C-274/21 und C-275/21 (EPIC Financial Consulting), Spruchpunkt 6: Art. 47 der Charta steht einer Regelung
entgegen, nach der bei einem Verfahren ohne vorherige Bekanntmachung »Pauschalgebühren in nicht absehbarer Höhe zu entrichten«
sind. Spruchpunkt 5 betrifft Ermittlungen zur Gebühr vor der Entscheidung über den Eilantrag. Die Burgenländische Vergabe-Pauschalgebührenverordnung (§ 1) staffelt nach Art des
Verfahrens und des Auftrags; eine
Ersatzregel wie § 340 Abs 6 BVergG 2018 für unbekannte Angaben haben wir darin nicht gefunden. Ob die Höhe bei einem Verfahren
ohne Bekanntmachung vorhersehbar ist, ist damit zweifelhaft; entschieden haben wir das nicht.

## Befunde

* **Erstattung und Ersatz zugleich (`bgld_rueckzug_nach_klaglosstellung`):** Ob der Antragsteller nach Klaglosstellung und
  Zurückziehung zusammen mehr als die Gebühr zurückbekommen kann (Hälfte vom Gericht, dazu Ersatz vom Auftraggeber), sagt der
  Wortlaut nicht.

## Nicht modelliert

* Die Folge einer nicht entrichteten Gebühr für den Antrag (Zulässigkeit, Verbesserungsauftrag).
* Eine bewilligte Verfahrenshilfe (für Feststellungsanträge; § 8a VwGVG): ob sie von der Pauschalgebühr befreit, ist nicht modelliert;
  alle Beträge gelten ohne Verfahrenshilfe.
* § 22 Abs 3 (Sätze durch Verordnung), Abs 4 (Anpassung an den Verbraucherpreisindex durch Verordnung), die Entrichtung
  (Abs 2: einmal für Bietergemeinschaften).
* Ob der Mutwille vorliegt (§ 35 AVG) und die Bemessung nach § 19 VStG.
-/

-- Modultabelle: §§ 21 bis 23 Bgld. VergRSG: Gebühr, Rückerstattung der Hälfte, Ersatz, Mutwillensstrafe | `bgld_rueckzug_nach_klaglosstellung`

namespace AustrianLawLean.BgldVergRSG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Gebuehren
open AustrianLawLean.LandesVergabe.Nachpruefung (abInkraft)

/-- § 22 Abs 1: Gebühr, ausdrücklich keine Gebühr, oder vom Gesetz nicht genannt (`none`). -/
def gebuehrenpflichtig : Antragsart → Option Bool
  | .nachpruefung | .einstweiligeVerfuegung | .feststellung => some true
  | .ueberfuehrung | .erstreckung | .verfahrenshilfe => some false
  | .unwirksamerklaerung => none

/-- § 23 Abs 1: Rückerstattung durch das Gericht in Cent: die Hälfte, wenn vor der Entscheidung zurückgezogen wird. -/
def rueckerstattung (eingeleitet : Datum) (vorEntscheidungZurueckgezogen : Bool) (satz : Nat) : Option Nat :=
  abInkraft Nachpruefung.inkraft eingeleitet (if vorEntscheidungZurueckgezogen then satz * 50 else 0)

/-- § 23 Abs 2: Ersatz für den Nachprüfungs- oder Feststellungsantrag. -/
def ersatz (eingeleitet : Datum) (e : Erfolg) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (ersatzHauptAnalogie e)

/-- § 23 Abs 3: Ersatz für den Antrag auf einstweilige Verfügung (ohne die Variante „abzuweisen gewesen wäre“). -/
def ersatzEV (eingeleitet : Datum) (l : EvLage) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (evErsatz false false l)

/-- § 23 Abs 1 und 2 zusammen, bei Zurückziehung vor der Entscheidung: was der Auftraggeber an Gebühren ersetzt, als Spanne in
Cent (Lesart, siehe Kopf). Ohne Anspruch nach `ersatzHauptAnalogie` nichts. `none` auch für `obsiegt = true`: Wer vor der
Entscheidung zurückzieht, hat nicht obsiegt. -/
def ersatzBetragNachRueckzug (eingeleitet : Datum) (e : Erfolg) (satz : Nat) : Option (Nat × Nat) :=
  if e.obsiegt then none else
  abInkraft Nachpruefung.inkraft eingeleitet
    (match ersatzHauptAnalogie e with
      | .ja => (satz * 50, satz * 100)
      | .offen => (0, satz * 100)
      | .nein => (0, 0))

/-- § 21: Höchstgrenze der Mutwillensstrafe in Cent. -/
def mutwillenHoechst (eingeleitet : Datum) (art : Antragsart) (konzession : Bool) (auftragswertCent : Nat) : Option Nat :=
  match art with
  | .nachpruefung | .einstweiligeVerfuegung =>
    abInkraft Nachpruefung.inkraft eingeleitet
      (mutwillenHoechstCent auftragswertCent (if konzession then 4000000 else 2000000))
  | _ => none

/-- Bei 3.000 Euro Gebühr, klaglos gestellt und zurückgezogen: 1.500 Euro vom Gericht, und der Auftraggeber schuldet zwischen
1.500 und 3.000 Euro. -/
theorem bgld_rueckzug_nach_klaglosstellung :
    rueckerstattung ⟨2026, 1, 5⟩ true 3000 = some 150000 ∧
    ersatzBetragNachRueckzug ⟨2026, 1, 5⟩ ⟨false, true, .ja, .ja⟩ 3000 = some (150000, 300000) ∧
    ersatzBetragNachRueckzug ⟨2026, 1, 5⟩ ⟨false, true, .offen, .offen⟩ 3000 = some (0, 300000) ∧
    ersatzBetragNachRueckzug ⟨2026, 1, 5⟩ ⟨false, false, .offen, .offen⟩ 3000 = some (0, 0) ∧
    ersatzBetragNachRueckzug ⟨2026, 1, 5⟩ ⟨true, false, .offen, .offen⟩ 3000 = none ∧
    ersatz ⟨2026, 1, 5⟩ ⟨false, true, .ja, .ja⟩ = some .ja := by decide +kernel

/-- Die Erstattung ist nie mehr als die Gebühr; ohne Zurückziehung nichts. -/
theorem rueckerstattung_hoechstens_haelfte (satz : Nat) (z : Bool) :
    ∀ r, rueckerstattung ⟨2026, 1, 5⟩ z satz = some r → r ≤ satz * 100 / 2 ∧ (z = false → r = 0) := by
  intro r h
  have h0 : rueckerstattung ⟨2026, 1, 5⟩ z satz = some (if z then satz * 50 else 0) := rfl
  rw [h0] at h
  injection h with h
  subst h
  cases z <;> simp <;> omega

example :
    rueckerstattung ⟨2026, 1, 5⟩ false 3000 = some 0 ∧
    rueckerstattung ⟨2018, 8, 21⟩ true 3000 = none ∧ rueckerstattung ⟨2018, 8, 22⟩ true 3000 = some 150000 ∧
    ersatz ⟨2026, 1, 5⟩ ⟨true, false, .offen, .offen⟩ = some .ja ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .nein ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .nachpruefung true 1000000000 = some 4000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .einstweiligeVerfuegung false 1000000000 = some 2000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .feststellung false 1000000000 = none ∧
    gebuehrenpflichtig .ueberfuehrung = some false ∧ gebuehrenpflichtig .unwirksamerklaerung = none := by decide +kernel

end AustrianLawLean.BgldVergRSG.Gebuehren
