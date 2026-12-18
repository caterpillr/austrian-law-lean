/-!
# Tiroler Stadt- und Ortsbildschutzgesetz 2021 (SOG 2021): Strafbestimmungen (§ 43)

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 20000845 (LGBl. Nr. 124/2020, zuletzt geändert durch
LGBl. Nr. 51/2026), Abruf am 16. Dezember 2026; § 43 mit der Dokumentnummer `LTI40048025`.
Das RIS-Abrufdatum ist der 16. Dezember 2026; Gesetzesstand ist die Fassung dieses Tages.

Zitat § 43 (Auszug, wörtlich): „Wer a) ein charakteristisches Gebäude entgegen der Bestimmung des § 4 Abs. 1
oder ein Gebäude, … entgegen dieser Bestimmung abbricht, b) … c) … d) als Inhaber einer Bewilligung … im
Bewilligungsbescheid vorgeschriebene Auflagen nicht erfüllt, e) einem Auftrag zur Herstellung des
gesetzmäßigen Zustandes … nicht nachkommt, f) … einem Instandsetzungsauftrag nach § 25 zweiter Satz … nicht
nachkommt, g) einem behördlichen Auftrag nach § 4 Abs. 2, mit dem ihm die sofortige Einstellung der
Abbrucharbeiten aufgetragen wird, nicht nachkommt, begeht eine Verwaltungsübertretung und ist von der
Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 40.000,- Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Modell:** Die sieben Buchstaben a) bis g) sind die Verstöße. Jeder hat dieselbe Höchststrafe. Das Gesetz
nennt keine Ersatzfreiheitsstrafe; das VStG ist nicht gelesen und nicht modelliert (`none`).
Ob ein Verstoß nach lit. b und c vorliegt, hängt an Tatsachen (Schutzzone, charakteristisches Gebäude), die das
Modell nicht berechnet; es modelliert nur die Strafdrohung je Verstoß.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Ortsbildschutzgesetz" --gericht Vwgh` und `--gericht Vfgh` (je 0 Treffer).
Keine Rechtssätze zitiert.

## Befunde

* **Eine Höchststrafe für alle sieben Verstöße (`tirolHoechststrafe_einheitlich`):** Die Strafdrohung
  unterscheidet nicht zwischen dem Abbruch eines charakteristischen Gebäudes und der Nichtbefolgung eines
  Auftrags. Gegenüber den anderen Ländern des Vergleichs (`AustrianLawLean.Ortsbild.Vergleich`) ist das die
  höchste Drohung.

## Nicht modelliert

* § 5 und § 6 (Bewilligungspflicht, vorläufige Rechtswirkungen), § 4 (Abbruchverbot), § 17 und § 18
  (Schutzzonen und Ensembleschutzzonen), § 25 (Instandsetzung): die Tatbestände werden nur als Verstoß
  bezeichnet, nicht berechnet.
* § 44 (Mitwirkung der Bundespolizei) und die Ersatzfreiheitsstrafe (VStG).
-/

-- Modultabelle: § 43 SOG 2021 (Tirol) | `tirolHoechststrafe_einheitlich`, `tirolErsatz_nicht_geregelt`

namespace AustrianLawLean.TirOBG.Strafen

/-- Die sieben Verstöße des § 43 lit. a bis g SOG 2021. -/
inductive Verstoss where
  /-- lit. a: Abbruch eines charakteristischen Gebäudes entgegen § 4 Abs 1 (oder eines Gebäudes nach § 6 Abs 1). -/
  | abbruch
  /-- lit. b: bewilligungspflichtiges Vorhaben an einem charakteristischen Gebäude, oder an einem Gebäude, das zu einem
      solchen erklärt werden soll, ohne Bewilligung nach § 5 oder § 6 Abs 1. -/
  | vorhabenOhneBewilligung
  /-- lit. c: bewilligungspflichtiges Vorhaben in einer Schutzzone, Ensembleschutzzone oder in einem Bereich, der zur
      Schutzzone oder Ensembleschutzzone erklärt werden soll, ohne Bewilligung nach § 17 Abs 1 oder § 18 Abs 1. -/
  | schutzzoneOhneBewilligung
  /-- lit. d: Auflage aus dem Bewilligungsbescheid nicht erfüllt. -/
  | auflageNichtErfuellt
  /-- lit. e: Auftrag zur Herstellung des gesetzmäßigen Zustandes nicht befolgt. -/
  | herstellungsauftrag
  /-- lit. f: Instandsetzungsauftrag nach § 25 zweiter Satz nicht befolgt, bei einem charakteristischen Gebäude, einem
      Gebäude oder einer sonstigen baulichen Anlage in einer Ensembleschutzzone. -/
  | instandsetzungsauftrag
  /-- lit. g: Auftrag zur sofortigen Einstellung der Abbrucharbeiten (§ 4 Abs 2) nicht befolgt. -/
  | einstellungsauftrag
  deriving DecidableEq, Repr

/-- Höchststrafe in Euro: „Geldstrafe bis zu 40.000,- Euro“ (§ 43, gilt für jeden Verstoß). -/
def geldstrafeBis : Verstoss → Nat
  | _ => 40000

/-- Ersatzfreiheitsstrafe: das Gesetz nennt keine; `none` heißt: im Landesgesetz nicht geregelt. -/
def ersatzfreiheitsstrafe : Verstoss → Option Nat
  | _ => none

/-- **Satz:** Alle sieben Verstöße haben dieselbe Höchststrafe von 40 000 Euro. -/
theorem tirolHoechststrafe_einheitlich (v : Verstoss) : geldstrafeBis v = 40000 := by
  cases v <;> rfl

/-- **Satz:** Keiner der Verstöße hat im Landesgesetz eine Ersatzfreiheitsstrafe. -/
theorem tirolErsatz_nicht_geregelt (v : Verstoss) : ersatzfreiheitsstrafe v = none := by
  cases v <;> rfl

/-- Beispiel: der Abbruch eines charakteristischen Gebäudes ist mit bis zu 40 000 Euro bedroht. -/
example : geldstrafeBis .abbruch = 40000 := rfl

/-- Beispiel: die Nichtbefolgung eines Einstellungsauftrags kostet ebenfalls bis zu 40 000 Euro. -/
example : geldstrafeBis .einstellungsauftrag = 40000 := rfl

end AustrianLawLean.TirOBG.Strafen
