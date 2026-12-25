import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Schischulgesetz 1995: Titel, Abzeichen und Ausweis (§ 36 Abs 1 bis 7, § 58 Abs 2)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 25. Dezember 2026 (Gesetzesnummer 10000183).
Dokumentnummern: § 36 `LTI40053634` (ab 3. Jänner 2026), § 58 `LTI40053637`.

* **§ 36 Abs 1 Sätze 1 bis 3 TSchischG:** „Der Tiroler Schilehrerverband hat Personen, die eine Prüfung nach § 20, § 22, § 24, § 28, § 32, § 32b
  oder § 33 erfolgreich abgelegt haben oder deren erfolgreich abgelegte sonstige Prüfung oder fachliche Befähigung als eine entsprechende
  Prüfung anerkannt wurde (§ 37 Abs. 4 oder 5 oder Tiroler EU-Berufsangelegenheiten-Gesetz), einen Ausweis auszustellen. Personen, die eine
  Prüfung nach § 37 Abs. 3 erfolgreich abgelegt haben, ist ein Ausweis nur auf deren Antrag oder, wenn sie eine Tätigkeit als Lehrkraft
  ausüben, auszustellen. Personen, die eine Prüfung nach § 18, § 26 oder § 30 erfolgreich abgelegt haben oder deren erfolgreich abgelegte
  sonstige Prüfung als eine entsprechende Prüfung anerkannt wurde, ist ein Ausweis nur auszustellen, wenn sie eine Tätigkeit als Lehrkraft
  ausüben.“
* **§ 36 Abs 2 TSchischG:** „Personen, die die Landesschilehrerprüfung erfolgreich abgelegt haben, sind berechtigt, den Titel „Landesschilehrer“
  zu führen und ein entsprechendes Abzeichen zu tragen.“
* **§ 36 Abs 3 TSchischG:** „Personen, die die Diplomschilehrerprüfung erfolgreich abgelegt haben, sind berechtigt, den Titel
  „Diplomschilehrer“ zu führen und ein entsprechendes Abzeichen zu tragen. Wurde die Diplomschilehrerprüfung jedoch im Bereich Snowboard
  ablegt, so darf nur der Titel „Diplomsnowboardlehrer“ geführt und ein entsprechendes Abzeichen getragen werden. Wurde über die
  Diplomschilehrerprüfung hinaus die Schiführerprüfung erfolgreich abgelegt, so sind die betreffenden Personen berechtigt, den Titel
  „Diplomschilehrer und Schiführer“ zu führen und ein entsprechendes Abzeichen zu tragen. Wurden die Diplomschilehrerprüfung und die
  Schiführerprüfung jedoch im Bereich Snowboard ablegt, so darf nur der Titel „Diplomsnowboardlehrer und Snowboardführer“ geführt und ein
  entsprechendes Abzeichen getragen werden.“
* **§ 36 Abs 4 bis 6 TSchischG:** „Personen, die die Snowboardlehrerprüfung erfolgreich abgelegt haben, sind berechtigt, den Titel
  „Snowboardlehrer“ zu führen und ein entsprechendes Abzeichen zu tragen.“ „Personen, die die Langlauflehrerprüfung erfolgreich abgelegt
  haben, sind berechtigt, den Titel „Langlauflehrer“ zu führen und ein entsprechendes Abzeichen zu tragen.“ „Personen, die die
  Diplomlanglauflehrerprüfung erfolgreich abgelegt haben, sind berechtigt, den Titel „Diplomlanglauflehrer“ zu führen und ein entsprechendes
  Abzeichen zu tragen.“
* **§ 36 Abs 7 Satz 2 TSchischG:** „Personen, deren berufliche Qualifikation nach dem Tiroler EU-Berufsangelegenheiten-Gesetz unter der
  Bedingung der Ablegung einer Ergänzungsprüfung anerkannt wurde, dürfen erst dann den entsprechenden Titel führen und ein entsprechendes
  Abzeichen tragen, wenn sie die Ergänzungsprüfung erfolgreich abgelegt haben.“
* **§ 58 Abs 2 Sätze 2 und 3 TSchischG:** „Die nach den bisherigen schischulrechtlichen Vorschriften erfolgreich abgelegten Prüfungen gelten
  jeweils als jene Prüfung nach diesem Gesetz, der sie hinsichtlich des Prüfungsstoffes entsprechen. Personen, die eine solche Prüfung
  erfolgreich abgelegt haben, sind berechtigt, den entsprechenden Titel nach § 36 Abs. 2 bis 5 zu führen und ein entsprechendes Abzeichen zu
  tragen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`darfTitelAm` rechnet ab dem 3. Jänner 2026 (angewandte Fassung des § 36) und sagt davor `none`; frühere Fassungen sind nicht modelliert. Alte
Prüfungen wirken über § 58 Abs 2 fort (`Nachweis.altesRecht`).

## Rechtsprechung

Volltextsuche wie im Modul `TSchischG/Pflichten.lean` (25. 12. 2026): keine Entscheidung zu § 36 gefunden.

## Befunde

* **Snowboard-Diplom gibt nur den Snowboard-Titel (`snowboard_diplom_nicht_diplomschilehrer`):** Abs 3 Satz 2 („nur“).
* **Alte Prüfungen tragen den Diplomlanglauftitel nicht (`altes_recht_ohne_diplomlanglauf`):** § 58 Abs 2 Satz 3 nennt nur § 36 Abs 2 bis 5;
  Abs 6 (Diplomlanglauflehrer) fehlt. Das ist der Wortlaut; das Modell sagt dafür nein.
* **Die Ergänzungsprüfung sperrt (`ergaenzungspruefung_sperrt`):** Bedingt Anerkannte führen den Titel erst nach bestandener Ergänzungsprüfung.

## Nicht modelliert

* Ob eine Prüfung anerkannt ist (§§ 37, 38) und ihr ‚Entsprechen‘ nach § 58 Abs 2 (Tatsache der Eingabe); Inhalt und Form des Ausweises und
  der Abzeichen (§ 36 Abs 1 Satz 4 ff., Abs 8); der Schiführer ohne Diplomschilehrerprüfung (§ 36 nennt für ihn keinen Titel; sein Titel kann
  sich aus dem Tiroler Bergsportführergesetz ergeben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36 Abs 1 bis 7, § 58 Abs 2 Tiroler Schischulgesetz 1995 | `snowboard_diplom_nicht_diplomschilehrer`, `altes_recht_ohne_diplomlanglauf`, `ergaenzungspruefung_sperrt`, `ausweis_anwaerter_nur_bei_taetigkeit`

namespace AustrianLawLean.TSchischG.Titel

open AustrianLawLean.Grundlagen

/-- Die angewandte Fassung des § 36 (ab 3. Jänner 2026). -/
def fassungAb : Datum := ⟨2026, 1, 3⟩

/-- Die Prüfungen, an die § 36 Abs 2 bis 6 Titel knüpft. -/
inductive Pruefung where
  | landesschilehrer
  | diplomschilehrerAlpin
  | diplomschilehrerSnowboard
  | schifuehrerAlpin
  | schifuehrerSnowboard
  | snowboardlehrer
  | langlauflehrer
  | diplomlanglauflehrer
  deriving DecidableEq, Repr

/-- Die Titel des § 36 Abs 2 bis 6. -/
inductive Titel where
  | landesschilehrer
  | diplomschilehrer
  | diplomsnowboardlehrer
  | diplomschilehrerUndSchifuehrer
  | diplomsnowboardlehrerUndSnowboardfuehrer
  | snowboardlehrer
  | langlauflehrer
  | diplomlanglauflehrer
  deriving DecidableEq, Repr

/-- Woraus sich eine Prüfung ergibt (§ 36 Abs 2 bis 7, § 58 Abs 2). -/
inductive Nachweis where
  /-- Nach diesem Gesetz abgelegt oder nach § 37 Abs 3, 4 oder § 38 als entsprechend anerkannt. -/
  | abgelegtOderAnerkannt
  /-- Nach dem EU-Berufsangelegenheiten-Gesetz unter der Bedingung einer Ergänzungsprüfung anerkannt. -/
  | bedingtAnerkannt (ergaenzungBestanden : Bool)
  /-- Nach den bisherigen schischulrechtlichen Vorschriften erfolgreich abgelegt und entsprechend (§ 58 Abs 2). -/
  | altesRecht
  deriving DecidableEq, Repr

/-- Eine Prüfung samt Nachweis. -/
structure Abschluss where
  pruefung : Pruefung
  nachweis : Nachweis
  deriving DecidableEq, Repr

/-- § 36 Abs 7 Satz 2 und § 58 Abs 2 Satz 3: Trägt dieser Abschluss einen Titel des Abs 2 bis 6? Die Alt-Prüfung trägt Abs 2 bis 5, nicht Abs 6. -/
def Abschluss.zaehlt (a : Abschluss) : Bool :=
  match a.nachweis with
  | .abgelegtOderAnerkannt => true
  | .bedingtAnerkannt bestanden => bestanden
  | .altesRecht => a.pruefung != .diplomlanglauflehrer

/-- Liegt die Prüfung in zählender Form vor? -/
def hat (liste : List Abschluss) (p : Pruefung) : Bool := liste.any fun a => a.pruefung == p && a.zaehlt

/-- § 36 Abs 2 bis 6: Darf der Titel geführt (und das Abzeichen getragen) werden? Die beiden Verbindungstitel brauchen beide Prüfungen im selben
    Bereich; eine gemischte Kombination (Diplom alpin, Schiführer Snowboard) gibt den Verbindungstitel nicht. -/
def darfTitel (liste : List Abschluss) : Titel → Bool
  | .landesschilehrer => hat liste .landesschilehrer
  | .diplomschilehrer => hat liste .diplomschilehrerAlpin
  | .diplomsnowboardlehrer => hat liste .diplomschilehrerSnowboard
  | .diplomschilehrerUndSchifuehrer => hat liste .diplomschilehrerAlpin && hat liste .schifuehrerAlpin
  | .diplomsnowboardlehrerUndSnowboardfuehrer => hat liste .diplomschilehrerSnowboard && hat liste .schifuehrerSnowboard
  | .snowboardlehrer => hat liste .snowboardlehrer
  | .langlauflehrer => hat liste .langlauflehrer
  | .diplomlanglauflehrer => hat liste .diplomlanglauflehrer

/-- § 36 mit Stichtag: vor der angewandten Fassung `none`. -/
def darfTitelAm (liste : List Abschluss) (t : Titel) (stichtag : Datum) : Option Bool :=
  if Datum.le fassungAb stichtag then some (darfTitel liste t) else none

/-- **Satz (§ 36 Abs 3 Satz 2):** Wer die Diplomschilehrerprüfung nur im Bereich Snowboard abgelegt hat, darf sich nicht ‚Diplomschilehrer‘
    nennen. -/
theorem snowboard_diplom_nicht_diplomschilehrer (n : Nachweis) :
    darfTitel [⟨.diplomschilehrerSnowboard, n⟩] .diplomschilehrer = false := by
  simp [darfTitel, hat]

/-- **Satz (§ 58 Abs 2 Satz 3):** Eine Alt-Prüfung zum Diplomlanglauflehrer gibt den Titel des Abs 6 nicht, die Alt-Prüfung zum
    Langlauflehrer den Titel des Abs 5. -/
theorem altes_recht_ohne_diplomlanglauf :
    darfTitel [⟨.diplomlanglauflehrer, .altesRecht⟩] .diplomlanglauflehrer = false ∧
    darfTitel [⟨.langlauflehrer, .altesRecht⟩] .langlauflehrer = true := by decide

/-- **Satz (§ 36 Abs 7 Satz 2):** Vor bestandener Ergänzungsprüfung gibt eine bedingte Anerkennung keinen Titel, nach ihr denselben. -/
theorem ergaenzungspruefung_sperrt (p : Pruefung) (t : Titel) :
    darfTitel [⟨p, .bedingtAnerkannt false⟩] t = false ∧
    darfTitel [⟨p, .bedingtAnerkannt true⟩] t = darfTitel [⟨p, .abgelegtOderAnerkannt⟩] t := by
  cases p <;> cases t <;> decide

/-- **Beispiel (§ 36 Abs 3 Satz 3):** Diplom und Schiführer alpin: beide Titel; gemischt kein Verbindungstitel. -/
theorem verbindungstitel_beispiele :
    darfTitel [⟨.diplomschilehrerAlpin, .abgelegtOderAnerkannt⟩, ⟨.schifuehrerAlpin, .abgelegtOderAnerkannt⟩] .diplomschilehrerUndSchifuehrer = true ∧
    darfTitel [⟨.diplomschilehrerAlpin, .abgelegtOderAnerkannt⟩, ⟨.schifuehrerSnowboard, .abgelegtOderAnerkannt⟩] .diplomschilehrerUndSchifuehrer = false := by decide

example : darfTitelAm [⟨.landesschilehrer, .abgelegtOderAnerkannt⟩] .landesschilehrer ⟨2026, 1, 3⟩ = some true := by decide
example : darfTitelAm [⟨.landesschilehrer, .abgelegtOderAnerkannt⟩] .landesschilehrer ⟨2026, 1, 2⟩ = none := by decide

/-! ## Der Ausweis (§ 36 Abs 1) -/

/-- Auf welcher Grundlage ein Ausweis verlangt wird (§ 36 Abs 1 Sätze 1 bis 3). -/
inductive Grundlage where
  /-- Prüfung nach § 20, § 22, § 24, § 28, § 32, § 32b, § 33 oder Anerkennung nach § 37 Abs 4, 5 bzw. EU-Berufsangelegenheiten-Gesetz. -/
  | hoeherePruefung
  /-- Prüfung nach § 37 Abs 3. -/
  | pruefung37a3
  /-- Anwärterprüfung nach § 18, § 26 oder § 30 oder als entsprechend anerkannt. -/
  | anwaerter
  deriving DecidableEq, Repr

/-- § 36 Abs 1: Ist der Ausweis auszustellen? -/
def ausweisAuszustellen (g : Grundlage) (antrag taetigAlsLehrkraft : Bool) : Bool :=
  match g with
  | .hoeherePruefung => true
  | .pruefung37a3 => antrag || taetigAlsLehrkraft
  | .anwaerter => taetigAlsLehrkraft

/-- **Satz (§ 36 Abs 1 Satz 3):** Beim Anwärter hilft der Antrag nicht, nur die Tätigkeit. -/
theorem ausweis_anwaerter_nur_bei_taetigkeit (antrag taetig : Bool) : ausweisAuszustellen .anwaerter antrag taetig = taetig := rfl

/-- **Satz (§ 36 Abs 1):** Wer als Lehrkraft tätig ist, bekommt den Ausweis auf jeder Grundlage. -/
theorem lehrkraft_bekommt_ausweis (g : Grundlage) (antrag : Bool) : ausweisAuszustellen g antrag true = true := by
  cases g <;> simp [ausweisAuszustellen]

/-- **Beispiel:** § 37 Abs 3 ohne Antrag und Tätigkeit: nein, mit Antrag ja. -/
theorem ausweis_37a3_beispiel :
    ausweisAuszustellen .pruefung37a3 false false = false ∧ ausweisAuszustellen .pruefung37a3 true false = true := by decide

end AustrianLawLean.TSchischG.Titel
