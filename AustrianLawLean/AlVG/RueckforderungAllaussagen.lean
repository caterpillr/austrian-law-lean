import AustrianLawLean.AlVG.Rueckforderung

/-!
# Einstellung, Widerruf und Rückforderung (§§ 24, 25 AlVG): Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `AlVG.Rueckforderung` für **alle** Eingaben, wo das Ausgangsmodul einzelne Werte mit `decide` prüft.
Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Dokumentnummern (`NOR40191789`, `NOR40280222`) und Fassungsdatum
(geltende Fassung 16. Dezember 2026) stehen im Kopf von `AlVG.Rueckforderung`. Neue wörtliche Zitate enthält dieses Modul nicht.

Alle Sätze gelten für das **Modell**, nicht unmittelbar für den Gesetzestext. Was ein Satz über das Gesetz sagt, steht in seinem Docstring.
Sätze, die nur eine Definition ausrollen, sind als ‚ausgewiesen‘ gekennzeichnet und zählen nicht als Befund. Die Wochen- und Sonderbeitragssätze sowie `dritte_gdw` und `dritte_offen_gdw` gelten unter Lesarten (Untergrenze als Wert, Umkehrschluss), die in ihren Docstrings stehen.

## Befunde

* **Ersatzpflicht ohne die Frist des § 25 Abs 6 (drei Jahre nach dem Leistungszeitraum, Verlängerung nach Satz 4), die `ersatzPflicht` nicht prüft (`ersatz_ja_bei_feststehendem_tatbestand`, `ersatz_nein_gdw`, `ersatz_offen_gdw`, `ersatz_offen_entscheidet`).**
  Im Modell gilt für jede Eingabe: Steht ein Tatbestand außer „erkennen musste“ fest, ist die Pflicht
  `ja`, auch wenn die Wertung „erkennen musste“ offen oder `nein` ist (feststehend schlägt offen); `nein` genau dann, wenn keine Maßnahme getroffen ist oder
  kein Tatbestand vorliegt und „erkennen musste“ `nein` ist; `offen` genau dann, wenn die Maßnahme getroffen ist, kein anderer Tatbestand feststeht und allein „erkennen
  musste“ offen ist. In diesem Fall entscheidet die Wertung das Ergebnis (`ja` und `nein` führen zu `ja` und `nein`): Der Offen-Ausgang ist exakt.
* **Rückforderungsbetrag (`rueckforderungsBetrag_deckel`).** Der Betrag übersteigt nie den unberechtigten Bezug und bei
  Rückforderung nur wegen des Steuerbescheids (Modell: der Höchstwert ist der Betrag) nie das erzielte Einkommen (Abs 1 Satz 3).
* **Wochen der Rückforderung (`rueckforderungWochen_grenzen`, `rueckforderungWochen_mono`).** Die Zahl der Wochen liegt im Modell stets bei sechs oder acht, und
  weitere Betretungen verkürzen sie nie (Abs 2 Satz 2; die Betretungen zählt das Grundmodul seit dem Erwerb der letzten Anwartschaft, Annahme).
* **Sonderbeitrag (`sonderbeitrag_nur_bei_verspaeteter_meldung`, `sonderbeitrag_hoehe`).** Der Sonderbeitrag fällt nur im Fall bei fehlender oder verspäteter
  Meldung an und ist dann das Doppelte der Summe der Anteile (Abs 2 Satz 3).
* **Aufrechnung (`aufrechnung_maximal`, `aufrechnung_mono`, `aufrechnung_scharf`).** Die Hälfte der Leistung (abgerundet) ist die **größte** aufrechenbare Zahl,
  deren Rest mindestens ebenso groß bleibt (Abs 4 Satz 1: „die Hälfte des Leistungsbezuges freibleiben muß“); der Rest ist höchstens einen Cent größer als die Hälfte.
* **Dritte Person (`dritte_vorsatz_oder_grobe_gleich`).** Vorsatz und grobe Fahrlässigkeit wirken im Modell gleich (Abs 3 „oder“).
* **Frist (`nichtLaenger_ja_bis_gleiches_datum`).** Bis zum Tag gleichen Datums drei Jahre nach dem Leistungstag ist der Tag stets `ja` (alle Tage, nicht nur die
  Beispiele des Ausgangsmoduls).

**Annahmen:** Die Wertung „erkennen musste“ (RS0050739) bleibt Eingabe. Die Tatsache `unwahreAngaben` heißt: unwahre Angaben oder Verschweigung mit zumindest bedingtem Vorsatz, die den Bezug herbeigeführt haben (VwGH 20. 8. 2025, Ra 2025/08/0044; das Modell prüft den Vorsatz nicht selbst). Alle Sätze gelten unter den Lesarten, die `AlVG.Rueckforderung` im Kopf nennt.

## Nicht modelliert

Nichts über das Ausgangsmodul hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25 AlVG (Allaussagen) | `ersatz_ja_bei_feststehendem_tatbestand`, `ersatz_offen_entscheidet`, `aufrechnung_maximal`, `rueckforderungWochen_mono`

namespace AustrianLawLean.AlVG.Rueckforderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 25 Abs 1: Ersatzpflicht -/

/-- Ausgewiesen (Entfaltung der Definition). **Ohne Maßnahme keine Ersatzpflicht:** Für jede Belegung der Tatbestände ist das Ergebnis `nein`, wenn keine Einstellung, Herabsetzung, Widerruf oder
    Berichtigung getroffen ist (Abs 1 Satz 1 „bei Einstellung, Herabsetzung, Widerruf oder Berichtigung“; Lesart des Modells: die Maßnahme ist Voraussetzung). -/
theorem ersatz_ohne_massnahme (t : Tatbestaende) : ersatzPflicht false t = .nein := by
  simp [ersatzPflicht, Wertung.ofBool, Wertung.und]

/-- **Feststehend schlägt offen:** Steht bei getroffener Maßnahme ein Tatbestand mit Tatsachenfeststellung fest (unwahre Angaben, Beschäftigung, Steuerbescheid,
    Anrechnung nach § 21a, aufschiebende Wirkung), ist die Ersatzpflicht `ja`, gleichgültig, wie die Wertung „erkennen musste“ steht. -/
theorem ersatz_ja_bei_feststehendem_tatbestand (t : Tatbestaende)
    (h : (t.unwahreAngaben || t.beschaeftigungFestgestellt || t.steuerbescheid || t.anrechnungNach21a || t.aufschiebendeWirkung) = true) :
    ersatzPflicht true t = .ja := by
  obtain ⟨u, e, b, s, a, w⟩ := t
  cases e <;> cases u <;> cases b <;> cases s <;> cases a <;> cases w <;>
    simp_all [ersatzPflicht, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- **Wann die Ersatzpflicht `nein` ist:** genau dann, wenn keine Maßnahme getroffen ist oder (bei getroffener Maßnahme) kein Tatbestand vorliegt und „erkennen
    musste“ verneint ist. -/
theorem ersatz_nein_gdw (m : Bool) (t : Tatbestaende) :
    ersatzPflicht m t = .nein ↔
      (m = false ∨ ((t.unwahreAngaben || t.beschaeftigungFestgestellt || t.steuerbescheid || t.anrechnungNach21a || t.aufschiebendeWirkung) = false
        ∧ t.erkennenMusste = .nein)) := by
  obtain ⟨u, e, b, s, a, w⟩ := t
  cases m <;> cases e <;> cases u <;> cases b <;> cases s <;> cases a <;> cases w <;>
    simp [ersatzPflicht, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- **Wann die Ersatzpflicht `offen` ist:** genau dann, wenn die Maßnahme getroffen ist, kein anderer Tatbestand feststeht und allein „erkennen musste“ offen ist. -/
theorem ersatz_offen_gdw (m : Bool) (t : Tatbestaende) :
    ersatzPflicht m t = .offen ↔
      (m = true ∧ (t.unwahreAngaben || t.beschaeftigungFestgestellt || t.steuerbescheid || t.anrechnungNach21a || t.aufschiebendeWirkung) = false
        ∧ t.erkennenMusste = .offen) := by
  obtain ⟨u, e, b, s, a, w⟩ := t
  cases m <;> cases e <;> cases u <;> cases b <;> cases s <;> cases a <;> cases w <;>
    simp [ersatzPflicht, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- **Der Offen-Ausgang ist exakt:** Ist die Ersatzpflicht offen, so führt jede Entscheidung der Wertung „erkennen musste“ zu einem bestimmten Ergebnis, und
    beide Entscheidungen führen zu verschiedenen: `ja` zu `ja`, `nein` zu `nein`. -/
theorem ersatz_offen_entscheidet (m : Bool) (t : Tatbestaende) (h : ersatzPflicht m t = .offen) :
    ersatzPflicht m { t with erkennenMusste := .ja } = .ja ∧ ersatzPflicht m { t with erkennenMusste := .nein } = .nein := by
  obtain ⟨u, e, b, s, a, w⟩ := t
  cases m <;> cases e <;> cases u <;> cases b <;> cases s <;> cases a <;> cases w <;>
    simp_all [ersatzPflicht, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- Beispiel zu `ersatz_offen_entscheidet`: Maßnahme getroffen, kein Tatbestand außer der offenen Wertung. -/
example :
    ersatzPflicht true ⟨false, .offen, false, false, false, false⟩ = .offen ∧
    ersatzPflicht true ⟨false, .ja, false, false, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨false, .nein, false, false, false, false⟩ = .nein := by decide

/-! ## § 25 Abs 1 Satz 3: Rückforderungsbetrag -/

/-- Ausgewiesen (Entfaltung der Definition). **Nie mehr als der unberechtigte Bezug** (für jede Eingabe). -/
theorem rueckforderungsBetrag_le (n : Bool) (u e : Nat) : rueckforderungsBetrag n u e ≤ u := by
  unfold rueckforderungsBetrag; split <;> omega

/-- **Deckel beim Steuerbescheid:** Beruht die Rückforderung nur auf dem Steuerbescheid, übersteigt der Betrag das erzielte Einkommen nie (und ist
    das Minimum beider); sonst bleibt er der unberechtigte Bezug. -/
theorem rueckforderungsBetrag_deckel (u e : Nat) :
    rueckforderungsBetrag true u e ≤ e ∧ rueckforderungsBetrag true u e = min u e ∧ rueckforderungsBetrag false u e = u := by
  simp [rueckforderungsBetrag]; omega

example : rueckforderungsBetrag true 5000 3000 ≤ 3000 ∧ rueckforderungsBetrag false 5000 3000 = 5000 := by decide

/-! ## § 25 Abs 2: Wochen und Sonderbeitrag -/

/-- **Sechs oder acht Wochen (Lesart des Modells):** Der Text sagt ‚zumindest‘ sechs Wochen und nennt keine Obergrenze; `rueckforderungWochen` führt die Untergrenze als Wert. Im Modell ist die Zahl deshalb stets sechs oder acht; über das Gesetz sagt der Satz nichts. Ohne Betretung gibt es keine Angabe (`none`). -/
theorem rueckforderungWochen_grenzen (n w : Nat) (h : rueckforderungWochen n = some w) : w = 6 ∨ w = 8 := by
  unfold rueckforderungWochen at h
  split at h <;> try simp at h
  split at h <;> simp at h <;> omega

/-- **Weitere Betretungen verkürzen im Modell nie:** Die Wochenzahl ist schwach monoton in der Zahl der Betretungen (Modell der Untergrenzen, siehe `rueckforderungWochen_grenzen`). -/
theorem rueckforderungWochen_mono (n m w1 w2 : Nat) (hnm : n ≤ m) (h1 : rueckforderungWochen n = some w1)
    (h2 : rueckforderungWochen m = some w2) : w1 ≤ w2 := by
  unfold rueckforderungWochen at h1 h2
  by_cases a : n = 0 <;> by_cases b : n = 1 <;> by_cases c : m = 0 <;> by_cases d : m = 1 <;>
    simp [a, b, c, d] at h1 h2 <;> omega

example : rueckforderungWochen 1 = some 6 ∧ rueckforderungWochen 7 = some 8 := by decide

/-- **Sonderbeitrag nur bei fehlender oder verspäteter Meldung (Lesart: Abs 2 Satz 3 ‚ist vorzuschreiben‘ wird als einzige Rechtsgrundlage gelesen, ein Umkehrschluss):** Im Modell gibt es ohne diesen Fall oder bei zeitgerechter Meldung keinen Sonderbeitrag. -/
theorem sonderbeitrag_nur_bei_verspaeteter_meldung (fall meldung : Bool) (d n : Nat) (h : sonderbeitragsHoehe fall meldung d n ≠ none) :
    fall = true ∧ meldung = false := by
  cases fall <;> cases meldung <;> simp_all [sonderbeitragsHoehe]

/-- **Höhe des Sonderbeitrags im Modell:** Ist er vorzuschreiben, beträgt er das Doppelte der Summe beider Anteile (insbesondere eine gerade Zahl). Die eingegebenen Anteile sind die für die acht Wochen des Abs 2 Satz 3; das Modell vervielfacht keinen Wochenbetrag. -/
theorem sonderbeitrag_hoehe (d n h : Nat) (hh : sonderbeitragsHoehe true false d n = some h) : h = 2 * (d + n) ∧ h % 2 = 0 := by
  simp [sonderbeitragsHoehe] at hh; omega

example : sonderbeitragsHoehe true false 40 25 = some 130 ∧ sonderbeitragsHoehe true true 40 25 = none := by decide

/-! ## § 25 Abs 3: dritte Person -/

/-- **Vorsatz und grobe Fahrlässigkeit wirken gleich** (Abs 3 „oder“): Vertauscht man beide, bleibt das Ergebnis. -/
theorem dritte_vorsatz_oder_grobe_gleich (a f v g b : Bool) :
    drittePersonErsatzMoeglich a f v g b = drittePersonErsatzMoeglich a f g v b := by
  cases a <;> cases f <;> cases v <;> cases g <;> cases b <;> rfl

/-- **Ausgewiesen (Entfaltung der Definition; Lesart: Abs 3 ‚kann‘ nennt hinreichende Gründe, die Umkehr ist ein Umkehrschluss):** Der Ersatz ist genau dann möglich (`ja`), wenn der Bezug verursacht ist, die Anzeige unterlassen oder
    eine falsche Angabe gemacht wurde und Vorsatz oder grobe Fahrlässigkeit vorliegen. -/
theorem dritte_gdw (a f v g b : Bool) :
    drittePersonErsatzMoeglich a f v g b = .ja ↔ (b = true ∧ (a = true ∨ f = true) ∧ (v = true ∨ g = true)) := by
  cases a <;> cases f <;> cases v <;> cases g <;> cases b <;> simp [drittePersonErsatzMoeglich, Wertung.ofBool]

/-- **Ausgewiesen (Entfaltung der Definition; Lesart):** `offen` ist das Ergebnis genau bei falschen Angaben ohne Vorsatz und ohne grobe Fahrlässigkeit, die den Bezug verursacht haben: Der Satzbau sagt nicht, ob das Verschulden auch für die falschen Angaben
    verlangt ist. -/
theorem dritte_offen_gdw (a f v g b : Bool) :
    drittePersonErsatzMoeglich a f v g b = .offen ↔ (b = true ∧ f = true ∧ v = false ∧ g = false) := by
  cases a <;> cases f <;> cases v <;> cases g <;> cases b <;> simp [drittePersonErsatzMoeglich, Wertung.ofBool]

/-! ## § 25 Abs 4: Aufrechnung -/

/-- **Die Hälfte ist das Maximum:** Jeder Betrag, bei dem mindestens ebenso viel freibleibt, wie aufgerechnet wird, ist höchstens der aufrechenbare Betrag
    (Lesart: ‚die Hälfte bleibt frei‘ als ‚der freibleibende Rest ist mindestens so groß wie die Aufrechnung‘). -/
theorem aufrechnung_maximal (l a : Nat) (h : a ≤ l - a) : a ≤ hoechstensAufrechenbar l := by
  unfold hoechstensAufrechenbar; omega

/-- **Der aufrechenbare Betrag wächst mit der Leistung.** -/
theorem aufrechnung_mono (l l' : Nat) (h : l ≤ l') : hoechstensAufrechenbar l ≤ hoechstensAufrechenbar l' := by
  unfold hoechstensAufrechenbar; omega

/-- **Scharf:** Der Rest nach der Aufrechnung ist höchstens einen Cent größer als der aufgerechnete Betrag -/
theorem aufrechnung_scharf (l : Nat) :
    hoechstensAufrechenbar l ≤ l - hoechstensAufrechenbar l ∧ l - hoechstensAufrechenbar l ≤ hoechstensAufrechenbar l + 1 := by
  unfold hoechstensAufrechenbar; omega

example : hoechstensAufrechenbar 3001 = 1500 ∧ 3001 - hoechstensAufrechenbar 3001 = 1501 ∧ ¬ (1501 ≤ 3001 - 1501) := by decide

/-! ## § 24 Abs 2 Satz 4 und § 25 Abs 6 Satz 2 und 3: Frist von drei Jahren -/

/-- **Bis zum Tag gleichen Datums immer `ja`:** Für jeden Leistungstag ist die Maßnahme (der Antrag) an jedem Tag bis einschließlich des Tages gleichen Datums drei Jahre
    danach rechtzeitig. Gilt für alle Tage (die Klemmung am 29. Februar liegt in `Datum.plusJahre`, im Kopf von `AlVG.Rueckforderung` nicht als Annahme genannt), auch wenn das Fristende auf einen freien Tag fällt (dann beginnt erst nach diesem Tag das Offene). -/
theorem nichtLaenger_ja_bis_gleiches_datum (tag zeitpunkt : Datum) (h : zeitpunkt.toTag ≤ (Datum.plusJahre tag 3).toTag) :
    nichtLaengerAlsDreiJahreZurueck tag zeitpunkt = .ja := by
  unfold nichtLaengerAlsDreiJahreZurueck rechtzeitigMitOderOhneVerschiebung
  exact rechtzeitig_ja_wenn_le_frueh _ _ (by rw [aus_frueh]; exact h)

example : nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 31⟩ ⟨2026, 5, 31⟩ = .ja := by decide +kernel

/-! ## Anwendungsbeispiele

Jeder allgemeine Satz wird hier mit konkreten Werten angewandt; so sind auch seine Voraussetzungen erfüllbar. -/

example := ersatz_ohne_massnahme ⟨true, .ja, true, false, false, false⟩
example := ersatz_ja_bei_feststehendem_tatbestand ⟨true, .offen, false, false, false, false⟩ (by decide)
example := ersatz_nein_gdw true ⟨false, .nein, false, false, false, false⟩
example := ersatz_offen_gdw true ⟨false, .offen, false, false, false, false⟩
example := ersatz_offen_entscheidet true ⟨false, .offen, false, false, false, false⟩ (by decide)
example := rueckforderungsBetrag_le true 120000 80000
example := rueckforderungsBetrag_deckel 120000 80000
example := rueckforderungWochen_grenzen 1 6 (by decide)
example := rueckforderungWochen_mono 1 3 6 8 (by decide) (by decide) (by decide)
example := sonderbeitrag_nur_bei_verspaeteter_meldung true false 5000 3000 (by decide)
example := sonderbeitrag_hoehe 5000 3000 16000 (by decide)
example := dritte_vorsatz_oder_grobe_gleich true false false true true
example := dritte_gdw true false true false true
example := dritte_offen_gdw false true false false true
example := aufrechnung_maximal 100001 50000 (by decide)
example := aufrechnung_mono 100000 120001 (by decide)
example := aufrechnung_scharf 100001
example := nichtLaenger_ja_bis_gleiches_datum ⟨2023, 3, 15⟩ ⟨2026, 3, 15⟩ (by decide +kernel)

end AustrianLawLean.AlVG.Rueckforderung
