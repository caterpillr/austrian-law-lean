import AustrianLawLean.EAG.Herkunftsnachweis

/-!
# Verwaltungsstrafen nach dem Erneuerbaren-Ausbau-Gesetz (§ 98 EAG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, zuletzt geändert
durch BGBl. I Nr. 47/2026, Gesetzesnummer 20011619): § 98 (`NOR40236752`, in Kraft seit 1. Jänner 2022). Für § 98 ist im RIS keine
spätere Fassung kundgemacht (Abfrage der Liste mit `--datum 2027-01-01` und `--datum 2030-01-01`: dieselbe Dokumentnummer).

Zitate:
* **§ 98 Abs 1 EAG:** „Wer seiner Verpflichtung zur Auskunft und Gewährung der Einsichtnahme gemäß § 8 nicht nachkommt, begeht eine
  Verwaltungsübertretung und ist mit Geldstrafe bis zu 20 000 Euro zu bestrafen, sofern die Tat nach anderen
  Verwaltungsstrafbestimmungen nicht mit strengerer Strafe bedroht ist.“
* **§ 98 Abs 2 EAG:** „Wer seinen Verpflichtungen gemäß § 74 Abs. 1 und 3, § 75 Abs. 3 und 6 sowie § 76 Abs. 3 und 6 nicht nachkommt,
  begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 75 000 Euro zu bestrafen, sofern die Tat nach anderen
  Verwaltungsstrafbestimmungen nicht mit strengerer Strafe bedroht ist.“
* **§ 98 Abs 3 EAG:** „Wer 1. seiner Verpflichtung gemäß § 11 Abs. 8 nicht nachkommt; 2. nach vorangegangener Mahnung durch die
  Regulierungsbehörde der Verpflichtung zur Registrierung in der Herkunftsnachweisdatenbank gemäß § 81 und § 82 nicht nachkommt; 3. der
  Verpflichtung zur Anforderung der Ausstellung von Herkunftsnachweisen gemäß § 81 Abs. 3 nicht nachkommt; 4. der Meldepflicht nach § 82
  Abs. 4 nicht nachkommt; 5. seiner Verpflichtung gemäß § 89 nicht nachkommt; begeht eine Verwaltungsübertretung und ist mit Geldstrafe
  bis zu 10 000 Euro zu bestrafen, sofern die Tat nach anderen Verwaltungsstrafbestimmungen nicht mit strengerer Strafe bedroht ist.“
* **§ 98 Abs 4 EAG:** „Geldstrafen, die auf Grund dieses Bundesgesetzes verhängt werden, fließen dem im Rahmen der
  EAG-Förderabwicklungsstelle eingerichteten Konto gemäß § 77 zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §98"` (Justiz, Verwaltungsgerichtshof): kein Treffer. Keine Rechtsprechung zu den Strafbestimmungen des
EAG; alles folgt dem Wortlaut.

## Befunde

* **Drei Strafrahmen, der höchste für die Abgaben (`hoechststrafe_hoechstens_75000_euro`, `abgabenpflicht_am_hoechsten`):** Die Verletzung der
  Auskunftspflicht kostet bis zu 20 000 Euro, die Verletzung der Pflichten zur Erneuerbaren-Förderpauschale, zum Erneuerbaren-Förderbeitrag
  und zum Grüngas-Förderbeitrag (§§ 74 bis 76) bis zu 75 000 Euro und die übrigen genannten Pflichten (Daten der Marktprämie, Registrierung nach
  Mahnung, Anforderung der Herkunftsnachweise, jährliche Meldung der Zählerstände, Preistransparenz bei der Fernwärme) bis zu 10 000 Euro.
  Das ist jeweils die Obergrenze; die Strafbemessung nennt § 98 nicht.
* **Die Registrierung ist nur nach vorangegangener Mahnung strafbar (`registrierung_ohne_mahnung_straflos`):** Wer sich nicht registriert hat, wird
  nach § 98 Abs 3 Z 2 erst bestraft, nachdem die Regulierungsbehörde gemahnt hat; die Pflicht selbst besteht davor schon (§ 81 Abs 2 und § 82,
  Letzteres im Modell `Herkunftsnachweis.registrierung`). „Straflos“ im Satznamen heißt: keine Strafe nach § 98; andere Strafbestimmungen sind nicht geprüft.
* **Eine strengere Strafe nach anderen Vorschriften geht vor (`strengere_strafe_geht_vor`):** § 98 gilt in jedem Absatz nur, „sofern die Tat nach
  anderen Verwaltungsstrafbestimmungen nicht mit strengerer Strafe bedroht ist“; das Modell gibt dann `Folge.andereVorschriftGeht` aus und keine Zahl.

**Annahmen:** (1) Beträge in Cent. (2) „Strengere Strafe bedroht“ ist ein Wahrheitswert (der Aufrufer vergleicht die Strafdrohungen); wie die
Strafdrohungen zu vergleichen sind (Höchstbetrag, Ersatzfreiheitsstrafe), sagt das Gesetz nicht und ist nicht modelliert. (3) Die
Zuordnung der Pflichten (§ 8, § 11 Abs 8, § 74, § 75, § 76, § 81 Abs 3, § 89) ist der Verweis im § 98 selbst; der Inhalt dieser Pflichten ist nicht
gelesen (außer § 82, siehe `Herkunftsnachweis`).

## Nicht modelliert

* Der Inhalt der Pflichten nach §§ 8, 11 Abs 8, 74, 75, 76, 81 Abs 3 und 89 EAG; Zuständigkeit, Verfahren, Verjährung und Strafbemessung nach
  dem Verwaltungsstrafgesetz 1991 (VStG); die Ersatzfreiheitsstrafe; die Konkurrenz mehrerer Übertretungen.
* Der Zufluss der Geldstrafen zum Konto nach § 77 (Abs 4): Text ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAG.Strafen

/-- Die Pflichtverletzungen, die § 98 mit Strafe bedroht. -/
inductive Verstoss where
  /-- Abs 1: Auskunft und Gewährung der Einsichtnahme (§ 8). -/
  | auskunft
  /-- Abs 2: Pflichten zur Erneuerbaren-Förderpauschale, zum Erneuerbaren-Förderbeitrag und zum Grüngas-Förderbeitrag (§ 74 Abs 1
      und 3, § 75 Abs 3 und 6, § 76 Abs 3 und 6). -/
  | abgabenpflicht
  /-- Abs 3 Z 1: Pflicht nach § 11 Abs 8 (Daten der Netzbetreiber für die Marktprämie). -/
  | marktpraemieDaten
  /-- Abs 3 Z 2: Registrierung in der Herkunftsnachweisdatenbank (§§ 81, 82); `mahnungVorangegangen`: die Regulierungsbehörde hat
      vorher gemahnt. -/
  | registrierung (mahnungVorangegangen : Bool)
  /-- Abs 3 Z 3: Anforderung der Ausstellung von Herkunftsnachweisen (§ 81 Abs 3). -/
  | anforderungHerkunftsnachweis
  /-- Abs 3 Z 4: jährliche Meldung der Zählerstände (§ 82 Abs 4). -/
  | meldungZaehlerstand
  /-- Abs 3 Z 5: Pflicht nach § 89 (Preistransparenz bei Fernwärme und Fernkälte). -/
  | preistransparenz
  deriving DecidableEq, Repr

/-- Die Folge einer Pflichtverletzung nach § 98. -/
inductive Folge where
  /-- Keine Strafe nach § 98 (hier: Registrierung ohne vorangegangene Mahnung). -/
  | keineStrafe
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | strafbarBis (cent : Nat)
  /-- Die Tat ist nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht; § 98 gilt nicht. -/
  | andereVorschriftGeht
  deriving DecidableEq, Repr

/-- Der Strafrahmen (Höchstbetrag in Cent) der Pflichtverletzung nach § 98 Abs 1 bis 3, ohne Prüfung der Mahnung. -/
def hoechststrafeCent : Verstoss → Nat
  | .auskunft => 2000000
  | .abgabenpflicht => 7500000
  | _ => 1000000

/-- § 98: Die Folge einer Pflichtverletzung. `strengereAndere`: Die Tat ist nach anderen Verwaltungsstrafbestimmungen mit strengerer
    Strafe bedroht. -/
def folge (v : Verstoss) (strengereAndere : Bool) : Folge :=
  if strengereAndere then .andereVorschriftGeht
  else match v with
    | .registrierung false => .keineStrafe
    | _ => .strafbarBis (hoechststrafeCent v)

/-- Keine Strafe übersteigt 75 000 Euro. -/
theorem hoechststrafe_hoechstens_75000_euro (v : Verstoss) : hoechststrafeCent v ≤ 7500000 := by
  cases v <;> simp [hoechststrafeCent]

/-- Die Pflichten zu den Abgaben haben den höchsten Strafrahmen. -/
theorem abgabenpflicht_am_hoechsten (v : Verstoss) : hoechststrafeCent v ≤ hoechststrafeCent .abgabenpflicht := by
  cases v <;> simp [hoechststrafeCent]

/-- Die Registrierung ist ohne vorangegangene Mahnung nach § 98 Abs 3 Z 2 nie strafbar (andere Strafbestimmungen sind nicht geprüft). (ausgewiesen: entfaltet die Definition) -/
theorem registrierung_ohne_mahnung_straflos : folge (.registrierung false) false = .keineStrafe := by
  simp [folge]

/-- Eine strengere Strafe nach anderen Vorschriften geht immer vor (ausgewiesen: entfaltet die Definition). -/
theorem strengere_strafe_geht_vor (v : Verstoss) : folge v true = .andereVorschriftGeht := by
  simp [folge]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Jeder Ausgang von `folge`: Auskunft 20 000 Euro; Abgaben 75 000 Euro; Registrierung nach Mahnung 10 000 Euro; ohne Mahnung keine
    Strafe; mit strengerer Strafe nach anderen Vorschriften geht diese vor. -/
theorem beispiel_folge :
    folge .auskunft false = .strafbarBis 2000000 ∧ folge .abgabenpflicht false = .strafbarBis 7500000 ∧
    folge (.registrierung true) false = .strafbarBis 1000000 ∧ folge (.registrierung false) false = .keineStrafe ∧
    folge .meldungZaehlerstand false = .strafbarBis 1000000 ∧ folge .auskunft true = .andereVorschriftGeht := by
  decide

/-- Beispiele für alle Z des Abs 3: gleicher Strafrahmen von 10 000 Euro. -/
example : hoechststrafeCent .marktpraemieDaten = 1000000 ∧ hoechststrafeCent .anforderungHerkunftsnachweis = 1000000 ∧
    hoechststrafeCent .preistransparenz = 1000000 ∧ hoechststrafeCent (.registrierung false) = 1000000 := by decide

end AustrianLawLean.EAG.Strafen
