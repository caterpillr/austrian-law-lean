import AustrianLawLean.Grundlagen.Lebensalter

/-!
# NÖ Fischereigesetz 2001: Fischerkarte, Fischergastkarte, Lizenz (§§ 9, 11, 14, 15, 16)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). NÖ Fischereigesetz 2001, Gesetzesnummer
20001025: § 9 (`LNO40010854`), § 11 (`LNO40010856`), § 14 (`LNO40015318`), § 15 (`LNO40010860`), § 16
(`LNO40010861`); ABGB § 21 (`NOR40192976`).

Zitate:
* **§ 9 Abs 1:** „Wer fischt, muss - eine gültige Fischerkarte (§ 14), oder - eine gültige Fischergastkarte
  (§ 16) und einen amtlichen Lichtbildausweis und - wenn er nicht selbst Fischereiausübungsberechtigter ist,
  eine Lizenz (§ 11) mit sich führen.“
* **§ 9 Abs 2 Satz 1:** „Abweichend von Abs. 1 erster und zweiter Punkt genügt im Fall der Gegenseitigkeit eine
  amtlich ausgestellte gültige Fischerlegitimation - eines anderen Bundeslandes oder - aus dem Ausland,
  sofern der Besitzer seinen Hauptwohnsitz im Ausland hat, und - der eindeutig zuordenbare Nachweis über die
  Einzahlung der Fischerkartenabgabe und des Verbandsbeitrages (§ 15) für das laufende Jahr.“
* **§ 9 Abs 4:** „Unmündige benötigen eine Lizenz und dürfen nur unter Aufsicht und Anwesenheit einer
  volljährigen Person fischen, die Fischereidokumente mit sich führt.“
* **§ 11 Abs 1:** „Die Fischereiausübungsberechtigten dürfen anderen Personen die Erlaubnis zum Fischen nur durch
  Vergabe von Lizenzen erteilen. Sie dürfen Lizenzen nur dann vergeben , wenn - der Lizenznehmer
  Fischereidokumente besitzt und - dadurch die Höchstanzahl der für das Fischereirevier festgesetzten Lizenzen
  (Abs. 4) nicht überschritten wird.“
* **§ 11 Abs 3:** „Die Lizenz ist nicht übertragbar.“
* **§ 14 Abs 2 und 3:** „Der Antragsteller muss die für die Ausübung des Fischfangs erforderlichen rechtlichen,
  theoretischen und praktischen Kenntnisse besitzen. Die Kenntnisse sind durch Vorlage einer vom NÖ
  Landesfischereiverband ausgestellten Bescheinigung über den erfolgreichen Besuch eines Kurses (Fischerkurs)
  nachzuweisen.“ und „Der Nachweis nach Abs. 2 gilt auch als erbracht durch - den erfolgreichen Abschluss einer
  einschlägigen Berufsausbildung oder - die Absolvierung einer gleichwertigen Ausbildung in einem anderen Land.“
* **§ 14 Abs 6, 7 und 9 (Auszug):** „Die Fischerkarte ist nicht übertragbar . Sie ist nur in Verbindung mit dem
  Nachweis über die Einzahlung der Fischerkartenabgabe und des Verbandsbeitrages (§ 15) für das laufende Jahr
  gültig .“ und „Die Gültigkeit der Fischerkarte ruht , solange die Fischerkartenabgabe und der Verbandsbeitrag
  nicht entrichtet sind.“ und „Eine unlesbare oder unvollständige Fischerkarte ist ungültig .“
* **§ 15 Abs 2 Satz 1 und 2, Abs 3 und 4:** „Der NÖ Landesfischereiverband hat durch Verordnung jährlich die Höhe
  der Fischerkartenabgabe und des Verbandsbeitrages unter Berücksichtigung der Verbraucherpreise ausgehend von
  € 15,– für die Fischerkartenabgabe und € 5,– für den Verbandsbeitrag zum 1. Jänner 2002 festzusetzen. Bei der
  Festsetzung sind Schwankungen der Verbraucherpreise bis zu 5 % nicht zu berücksichtigen.“ und „Der NÖ
  Landesfischereiverband hat 40 % der eingehobenen Fischerkartenabgabe an das Land Niederösterreich
  abzuführen .“ und „Der NÖ Landesfischereiverband hat je 2,4 % der eingehobenen Fischerkartenabgabe an die 5
  Fischereirevierverbände weiterzugeben .“
* **§ 16 Abs 6, 7 und 8:** „Die Fischergastkarte ist nicht übertragbar . Die Ausübung der Fischerei mit einer
  Fischergastkarte ist pro Kalenderjahr nur für einen Zeitraum von 30 Tagen , gerechnet ab dem Tag der
  Ausfolgung , zulässig.“ und „Die Fischergastkarte berechtigt nicht, ohne Lizen z (§ 11) zu fischen.“ und
  „Eine unlesbare oder unvollständige Fischergastkarte ist ungültig .“
* **ABGB § 21 Abs 2 Halbsatz 2:** „haben sie das vierzehnte Lebensjahr noch nicht vollendet, so sind sie
  unmündig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "NÖ Fischereigesetz 2001 §9" --gericht Vwgh` (und `--gericht Lvwg`, ebenso mit
dem Kurztitel „NÖ FischG 2001“): jeweils 0 Treffer. Keine Rechtsprechung zitiert.

## Befunde

* **Karte allein genügt nicht (`karte_ohne_lizenz_genuegt_nicht`):** Wer weder selbst Fischereiausübungsberechtigter
  ist noch eine Lizenz hat, darf auch mit gültiger Fischerkarte nicht fischen (§ 9 Abs 1 dritter Punkt, § 14
  Abs 8). Die Gastkarte allein auch nicht; zusätzlich braucht der Gast den amtlichen Lichtbildausweis
  (`gastkarte_braucht_lichtbildausweis`).
* **Unmündige (`unmuendige_brauchen_lizenz_und_aufsicht`):** Unter 14 Jahren (ABGB § 21 Abs 2) zählt nur
  Lizenz mit volljähriger Aufsicht, die Dokumente bei sich hat; am 14. Geburtstag endet die Unmündigkeit
  (`vierzehnter_geburtstag`).
* **Ruhende Karte (`unbezahlte_karte_ungueltig`):** Ohne bezahlte Fischerkartenabgabe samt Verbandsbeitrag ist die
  Fischerkarte ungültig; ebenso, wenn sie unlesbar oder unvollständig ist.
* **Gastkarte 30 Tage (`gastkarte_30_tage`):** Mit der Gastkarte darf pro Kalenderjahr nur 30 Tage, gerechnet
  ab dem Tag der Ausfolgung, gefischt werden (im Modell: Ausfolgungstag zählt als erster Tag).
* **Verteilung der Abgabe (`anteile_hoechstens_ganz`):** 40 % an das Land und je 2,4 % an fünf Revierverbände
  (12 %) ergeben höchstens die ganze Abgabe; der Rest von 48 % bleibt beim Landesfischereiverband (bei
  Beträgen, die durch 1 000 teilbar sind, `rest_48_prozent`).

## Nicht modelliert

* Höhe der Fischerkartenabgabe und des Verbandsbeitrages für das laufende Jahr (jährliche Verordnung, nur der
  Ausgangswert von 2002 ist im Gesetz), Rundung auf volle 10 Cent.
* Ob Unmündige selbst eine Fischerkarte brauchen: § 9 Abs 4 nennt nur Lizenz und Aufsicht, § 11 Abs 1 verlangt
  für Lizenzen aber Fischereidokumente des Lizenznehmers. Das Modell prüft für Unmündige nur Lizenz und
  Aufsicht. Ein Mindestalter für die Fischerkarte steht im Gesetz nicht.
* Das Verfahren der Ausstellung (Zuständigkeit, Ermächtigung Dritter), Kursinhalt und Kursbeitrag (Verordnung
  des Landesfischereiverbandes), Duplikate, die Höchstzahl der Lizenzen je Revier, der Inhalt der Lizenz
  (§ 11 Abs 2), die Anerkennung ausländischer Dokumente im Einzelnen (Gegenseitigkeit, Übersetzung).
* Das Kalenderjahr in § 16 Abs 6: Das Modell zählt nur die Tage ab der Ausfolgung (`Gastkarte.gueltig`) und kennt weder
  die Grenze des Kalenderjahres (Ausfolgung im Dezember) noch eine Höchstzahl von Gastkarten je Jahr; ob mehrere Gastkarten
  im Jahr 30 Tage je Karte oder insgesamt ergeben, sagt der Wortlaut nicht ausdrücklich.
* Die Fischergastkarte als solche (Ausstellung durch Revierverband, Glaubhaftmachen der fischereifachlichen
  Eignung, Unterschrift) außer der Gültigkeit.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeFischG.Fischerkarte

open Grundlagen

/-- Eine Fischerkarte (§ 14). `abgabeBezahlt`: Nachweis der Einzahlung von Fischerkartenabgabe und
    Verbandsbeitrag für das laufende Jahr (Abs 6 Satz 2, Abs 7); `lesbarUndVollstaendig`: Abs 9. -/
structure Fischerkarte where
  abgabeBezahlt : Bool
  lesbarUndVollstaendig : Bool
  deriving DecidableEq, Repr

/-- § 14 Abs 6 Satz 2, Abs 7 und 9: Die Fischerkarte ist gültig, wenn die Abgabe für das laufende Jahr
    bezahlt (sonst ruht sie) und die Karte lesbar und vollständig ist. -/
def Fischerkarte.gueltig (k : Fischerkarte) : Bool := k.abgabeBezahlt && k.lesbarUndVollstaendig

/-- Eine Fischergastkarte (§ 16). `tageSeitAusfolgung`: Tage seit dem Tag der Ausfolgung (der Tag der
    Ausfolgung selbst ist 0). -/
structure Gastkarte where
  lesbarUndVollstaendig : Bool
  tageSeitAusfolgung : Nat
  deriving DecidableEq, Repr

/-- Zahl der Tage, für die mit der Gastkarte pro Kalenderjahr gefischt werden darf: § 16 Abs 6 Satz 2. -/
def gastkarteTage : Nat := 30

/-- § 16 Abs 6 Satz 2 und Abs 8: Die Gastkarte ist gültig, wenn sie lesbar und vollständig ist und seit dem
    Tag der Ausfolgung nicht mehr als 30 Tage vergangen sind. Lesart: der Tag der Ausfolgung zählt als erster
    der 30 Tage (also Tage 0 bis 29). -/
def Gastkarte.gueltig (g : Gastkarte) : Bool :=
  g.lesbarUndVollstaendig && decide (g.tageSeitAusfolgung < gastkarteTage)

/-- Die Dokumente, die jemand beim Fischen bei sich hat (§ 9 Abs 1 und 2). `fremdeLegitimation`: amtlich
    ausgestellte gültige Fischerlegitimation eines anderen Landes oder des Auslands samt Einzahlungsnachweis
    (Abs 2, bei Gegenseitigkeit). `ausuebungsberechtigt`: er ist selbst Fischereiausübungsberechtigter. -/
structure Dokumente where
  fischerkarte : Option Fischerkarte
  gastkarte : Option Gastkarte
  lichtbildausweis : Bool
  fremdeLegitimation : Bool
  lizenz : Bool
  ausuebungsberechtigt : Bool
  deriving DecidableEq, Repr

/-- Hat die Person eine gültige Fischerkarte? -/
def Dokumente.hatKarte (d : Dokumente) : Bool :=
  match d.fischerkarte with
  | some k => k.gueltig
  | none => false

/-- Hat die Person eine gültige Gastkarte? -/
def Dokumente.hatGastkarte (d : Dokumente) : Bool :=
  match d.gastkarte with
  | some g => g.gueltig
  | none => false

/-- § 9 Abs 1 und 2: Genügen die Dokumente einer volljährigen Person? Gültige Fischerkarte, oder gültige
    Gastkarte mit amtlichem Lichtbildausweis, oder (Abs 2) fremde Legitimation; dazu die Lizenz, wenn die
    Person nicht selbst Fischereiausübungsberechtigter ist. -/
def dokumenteGenuegen (d : Dokumente) : Bool :=
  (d.hatKarte || (d.hatGastkarte && d.lichtbildausweis) || d.fremdeLegitimation) &&
    (d.ausuebungsberechtigt || d.lizenz)

/-- § 9 Abs 4 mit ABGB § 21 Abs 2: Unmündig ist, wer am `stichtag` das 14. Lebensjahr noch nicht vollendet
    hat (zivilrechtliche Regel, § 903 Satz 1 ABGB: ab Beginn des Geburtstags). -/
def unmuendig (geb stichtag : Datum) : Bool := !Datum.vollendetAmAnfang geb stichtag 14

/-- Das Ergebnis der Prüfung, ob jemand nach § 9 fischen darf. -/
inductive Pruefung where
  /-- Die Voraussetzungen des § 9 sind im Modell erfüllt. -/
  | zulaessig
  /-- Dokumente (Karte, Gastkarte mit Ausweis, Lizenz) fehlen oder genügen nicht (Abs 1 und 2). -/
  | dokumenteFehlen
  /-- Ein Unmündiger hat keine Lizenz (Abs 4). -/
  | lizenzFehlt
  /-- Ein Unmündiger fischt ohne Aufsicht und Anwesenheit einer volljährigen Person mit Dokumenten (Abs 4). -/
  | aufsichtFehlt
  deriving DecidableEq, Repr

/-- § 9 Abs 1, 2 und 4: Darf die Person am `stichtag` fischen? Unmündige brauchen eine Lizenz und die
    Aufsicht einer volljährigen Person, die Fischereidokumente mit sich führt (`aufsicht`); alle anderen die
    Dokumente nach Abs 1 und 2. -/
def pruefung (geb stichtag : Datum) (d : Dokumente) (aufsicht : Bool) : Pruefung :=
  if unmuendig geb stichtag then
    if !d.lizenz then .lizenzFehlt
    else if !aufsicht then .aufsichtFehlt
    else .zulaessig
  else if dokumenteGenuegen d then .zulaessig
  else .dokumenteFehlen

/-- § 14 Abs 2 und 3: Die Kenntnisse für die Fischerkarte sind nachgewiesen. -/
structure Kenntnisse where
  /-- Bescheinigung über den erfolgreichen Besuch des Fischerkurses (Abs 2). -/
  kurs : Bool
  /-- Abschluss einer einschlägigen Berufsausbildung (Abs 3 erster Punkt). -/
  berufsausbildung : Bool
  /-- Gleichwertige Ausbildung in einem anderen Land (Abs 3 zweiter Punkt). -/
  gleichwertigeAusbildung : Bool
  deriving DecidableEq, Repr

/-- § 14 Abs 2 und 3: Der Antragsteller kann die Kenntnisse durch den Kurs oder einen der beiden
    gleichgestellten Abschlüsse nachweisen. -/
def kenntnisseNachgewiesen (k : Kenntnisse) : Bool :=
  k.kurs || k.berufsausbildung || k.gleichwertigeAusbildung

/-- Ausgangswert der Fischerkartenabgabe in Cent zum 1. Jänner 2002: § 15 Abs 2 (15 Euro). Die Höhe für
    das laufende Jahr setzt der Landesfischereiverband durch Verordnung fest. -/
def abgabeAusgangswert2002 : Nat := 1500

/-- Ausgangswert des Verbandsbeitrags in Cent zum 1. Jänner 2002: § 15 Abs 2 (5 Euro). -/
def beitragAusgangswert2002 : Nat := 500

/-- § 15 Abs 3: Anteil des Landes Niederösterreich: 40 % der eingehobenen Fischerkartenabgabe (Cent,
    abgerundet; die Rundung regelt das Gesetz nicht). -/
def landAnteil (abgabe : Nat) : Nat := abgabe * 40 / 100

/-- § 15 Abs 4: Anteil je eines der fünf Fischereirevierverbände: 2,4 % der eingehobenen Abgabe (Cent,
    abgerundet). -/
def revierverbandAnteil (abgabe : Nat) : Nat := abgabe * 24 / 1000

/-- Was nach Abs 3 und 4 beim Landesfischereiverband bleibt: Abgabe abzüglich Landesanteil und der
    fünf Anteile der Revierverbände. -/
def landesverbandRest (abgabe : Nat) : Nat := abgabe - landAnteil abgabe - 5 * revierverbandAnteil abgabe

/-- Beispiel: Fischerkarte, Gastkarte und Lizenz in allen Ausgängen. Ein 30-jähriger Gast mit gültiger
    Gastkarte, Ausweis und Lizenz darf fischen; ohne Lizenz nicht; ein Zehnjähriger mit Lizenz nur mit
    Aufsicht. -/
example :
    let d : Dokumente := { fischerkarte := none, gastkarte := some ⟨true, 5⟩, lichtbildausweis := true,
                           fremdeLegitimation := false, lizenz := true, ausuebungsberechtigt := false }
    pruefung ⟨1996, 5, 1⟩ ⟨2026, 12, 4⟩ d false = .zulaessig ∧
    pruefung ⟨1996, 5, 1⟩ ⟨2026, 12, 4⟩ { d with lizenz := false } false = .dokumenteFehlen ∧
    pruefung ⟨2016, 5, 1⟩ ⟨2026, 12, 4⟩ d false = .aufsichtFehlt ∧
    pruefung ⟨2016, 5, 1⟩ ⟨2026, 12, 4⟩ d true = .zulaessig ∧
    pruefung ⟨2016, 5, 1⟩ ⟨2026, 12, 4⟩ { d with lizenz := false } true = .lizenzFehlt := by
  decide

/-- Befund: Auch mit gültiger Fischerkarte darf nicht fischen, wer weder Fischereiausübungsberechtigter
    ist noch eine Lizenz hat (volljährig). -/
theorem karte_ohne_lizenz_genuegt_nicht (geb stichtag : Datum) (d : Dokumente)
    (_hk : d.hatKarte = true) (hl : d.lizenz = false) (hb : d.ausuebungsberechtigt = false)
    (hm : unmuendig geb stichtag = false) :
    pruefung geb stichtag d true = .dokumenteFehlen := by
  simp [pruefung, hm, dokumenteGenuegen, hl, hb]

/-- Nicht-Leerheit zu `karte_ohne_lizenz_genuegt_nicht`: Ein Beispiel, das alle Annahmen erfüllt. -/
example : ∃ geb stichtag d,
    Dokumente.hatKarte d = true ∧ d.lizenz = false ∧ d.ausuebungsberechtigt = false ∧
    unmuendig geb stichtag = false := by
  exact ⟨⟨1990, 1, 1⟩, ⟨2026, 12, 4⟩,
    { fischerkarte := some ⟨true, true⟩, gastkarte := none, lichtbildausweis := true,
      fremdeLegitimation := false, lizenz := false, ausuebungsberechtigt := false }, by decide⟩

/-- Befund: Die Gastkarte allein genügt nicht, wenn der amtliche Lichtbildausweis fehlt (und es keine
    Fischerkarte und keine fremde Legitimation gibt). -/
theorem gastkarte_braucht_lichtbildausweis (d : Dokumente)
    (hk : d.hatKarte = false) (hf : d.fremdeLegitimation = false) (hl : d.lichtbildausweis = false) :
    dokumenteGenuegen d = false := by
  simp [dokumenteGenuegen, hk, hf, hl]

/-- Befund (§ 9 Abs 4): Wer unmündig ist und keine Lizenz hat, darf nicht fischen, was immer er sonst bei
    sich hat; mit Lizenz fehlt dann nur die Aufsicht. -/
theorem unmuendige_brauchen_lizenz_und_aufsicht (geb stichtag : Datum) (d : Dokumente) (a : Bool)
    (h : unmuendig geb stichtag = true) :
    (pruefung geb stichtag d a = .zulaessig ↔ d.lizenz = true ∧ a = true) := by
  cases hl : d.lizenz <;> cases a <;> simp [pruefung, h, hl]

/-- Befund: Wer am 4. Mai 2012 geboren ist, ist am Tag vor dem 14. Geburtstag noch unmündig, am 14.
    Geburtstag (4. Mai 2026) nicht mehr. -/
theorem vierzehnter_geburtstag :
    unmuendig ⟨2012, 5, 4⟩ ⟨2026, 5, 3⟩ = true ∧ unmuendig ⟨2012, 5, 4⟩ ⟨2026, 5, 4⟩ = false := by
  decide

/-- Befund: Eine Fischerkarte, für die die Abgabe nicht bezahlt wurde (sie ruht), und eine unlesbare
    oder unvollständige Karte sind nie gültig. -/
theorem unbezahlte_karte_ungueltig (k : Fischerkarte) :
    (k.abgabeBezahlt = false → k.gueltig = false) ∧ (k.lesbarUndVollstaendig = false → k.gueltig = false) := by
  cases k with
  | mk a l => cases a <;> cases l <;> simp [Fischerkarte.gueltig]

/-- Befund (§ 16 Abs 6): Eine Gastkarte gilt am 29. Tag nach der Ausfolgung noch, am 30. nicht mehr. -/
theorem gastkarte_30_tage :
    Gastkarte.gueltig ⟨true, 29⟩ = true ∧ Gastkarte.gueltig ⟨true, 30⟩ = false ∧
    Gastkarte.gueltig ⟨false, 0⟩ = false := by
  decide

/-- Befund (§ 15 Abs 3 und 4): Land und fünf Revierverbände bekommen zusammen höchstens die ganze Abgabe. -/
theorem anteile_hoechstens_ganz (a : Nat) :
    landAnteil a + 5 * revierverbandAnteil a ≤ a := by
  unfold landAnteil revierverbandAnteil
  omega

/-- Befund: Bei einer durch 1 000 teilbaren Abgabe bleiben genau 48 % beim Landesfischereiverband. -/
theorem rest_48_prozent (k : Nat) : landesverbandRest (1000 * k) = 480 * k := by
  unfold landesverbandRest landAnteil revierverbandAnteil
  omega

end AustrianLawLean.NOeFischG.Fischerkarte
