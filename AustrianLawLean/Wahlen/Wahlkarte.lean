import AustrianLawLean.Grundlagen.Bundesland

/-!
# Wahlkarte und vorgezogener Wahltag bei Landtags- und Gemeinderatswahlen

Fassung: RIS, Fassung vom 26. Dezember 2026, CC BY 4.0. In jedem Land gelten für Landtag und Gemeinderat dieselben Fristen; ein
Schema (`Fristen`), eine Instanz je Land. Alle Tage zählen vor dem Wahltag.

Zitate (je Land zuerst der Landtag, dann der Gemeinderat):
* **Burgenland, § 34 Abs 1 LTWO (`LBG40026893`):** „bis spätestens am vierten Tag vor dem Wahltag schriftlich oder spätestens am zweiten Tag vor dem Wahltag, 12 Uhr, mündlich durch persönliches Erscheinen zu beantragen“
* **Burgenland, § 30b Abs 1 GemWO (`LBG40027751`):** „bis spätestens am vierten Tag vor dem Wahltag unter Angabe des Grundes gemäß § 30a schriftlich oder spätestens am zweiten Tag vor dem Wahltag, 12 Uhr, mündlich durch persönliches Erscheinen zu beantragen“
* **Burgenland, § 54b Abs 1 LTWO (`LBG40024414`) und § 55b Abs 1 GemWO (`LBG40024289`):** „am neunten Tag vor dem Wahltag zur Stimmabgabe zur Verfügung steht“
* **Kärnten, § 37 Abs 1 K-LTWO (`LKT40021257`) und § 37 Abs 1 K-GBWO (`LKT40021197`):** „Der Antrag muss spätestens am vierten Tag vor dem Wahltag bei der zuständigen Behörde einlangen. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, gestellt werden.“
* **Kärnten, § 68b Abs 1 K-LTWO (`LKT40014955`) und § 69a Abs 1 K-GBWO (`LKT40014993`):** „am neunten Tag vor dem Wahltag“
* **Niederösterreich, § 39 Abs 1 NÖ LWO (`LNO40057734`):** „bis spätestens am vierten Tag vor dem Wahltage schriftlich oder spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, mündlich“
* **Niederösterreich, § 39 Abs 1 NÖ GRWO (`LNO40067527`):** „bis spätestens am vierten Tag vor dem Wahltag schriftlich oder spätestens am zweiten Tag vor dem Wahltag, bis 12.00 Uhr, mündlich zu beantragen“
* **Oberösterreich, § 44 Abs 3 Oö. LWO (`LOO40021903`) und § 48 Abs 3 Oö. KWO (`LOO40021627`):** „Der Antrag muss spätestens am vierten Tag vor dem Wahltag bei der zuständigen Behörde einlangen. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12:00 Uhr, gestellt werden.“
* **Salzburg, § 35 Abs 1 LTWO (`LSB40026602`):** „Der Antrag muss spätestens am 3. Tag vor dem Wahltag während der Amtsstunden bei der zuständigen Behörde einlangen.“
* **Salzburg, § 34 Abs 1 SGWO (`LSB40027472`):** „Der Antrag muss bei der Gemeinde spätestens am 3. Tag vor dem Wahltag während der Amtsstunden einlangen.“
* **Steiermark, § 35 LTWO (`LST40031766`) und § 39 GWO (`LST40031839`):** „Der Antrag muss spätestens am vierten Tag vor dem Wahltag bei der zuständigen Gemeinde einlangen. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12 Uhr, gestellt werden.“
* **Graz, § 34 GWO Graz (`LST40035514`):** „Der Antrag kann schriftlich bis spätestens am vierten Tag vor dem Wahltag gestellt werden. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12:00 Uhr, gestellt werden. Ebenfalls bis zum letztgenannten Zeitpunkt kann ein Antrag schriftlich gestellt werden, wenn eine persönliche Übergabe der Wahlkarte an eine von der Antragstellerin/vom Antragsteller bevollmächtigte Person möglich ist.“
* **Tirol, § 26 Abs 2 TLWO (`LTI40055504`), § 34a Abs 2 TGWO (`LTI40055547`) und § 35 Abs 2 IWO (`LTI40055604`):** „schriftlich bis spätestens am fünften Tag vor dem Wahltag oder mündlich bis spätestens am zweiten Tag vor dem Wahltag, 14.00 Uhr“
* **Vorarlberg, § 6 LTWG (`LVB40044087`) und § 5 GWG (`LVB40044140`):** „bis spätestens am Mittwoch vor dem Wahltag schriftlich oder spätestens am Freitag vor dem Wahltag, 12.00 Uhr, mündlich“
* **Wien, § 40 GWO (`LWI40017250`):** „Der Antrag kann schriftlich bis spätestens am vierten Tag vor dem Wahltag gestellt werden. Mündlich kann der Antrag bis spätestens am zweiten Tag vor dem Wahltag, 12.00 Uhr, gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Fristen nicht abgefragt.

## Befunde

* **Salzburg hat nur eine Frist, Vorarlberg rechnet in Wochentagen (`wahlkarte_fristen`):** In Salzburg endet auch der mündliche Antrag am
  dritten Tag vor der Wahl; in Vorarlberg heißt es Mittwoch und Freitag davor.
* **Vorher wählen kann man nur im Burgenland und in Kärnten (`vorwahltag_nur_burgenland_kaernten`):** am neunten Tag vor der Wahl. In
  den Gesamtfassungen der übrigen Landtags- und Gemeindewahlordnungen wurde kein vorgezogener Wahltag gefunden (nur eine Erwähnung in
  einer Strafbestimmung der Grazer Wahlordnung ohne Tag).

## Nicht modelliert

Die Verschiebung eines Fristendes auf einem Feiertag oder Wochenende, die Zusendung und Rücksendung der Karte, die Bedingung, dass
beim späteren schriftlichen Antrag die Karte persönlich übergeben werden kann, besondere Wahlbehörden und amtswegige Zustellung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wahlkarte und vorgezogener Wahltag bei Landtags- und Gemeinderatswahlen, alle neun Länder | `wahlkarte_fristen`, `vorwahltag_nur_burgenland_kaernten`

namespace AustrianLawLean.Wahlen.Wahlkarte

open AustrianLawLean.Grundlagen (Bundesland)

/-- Wochentage, an die eine Frist anknüpft. -/
inductive Wochentag where
  | mittwoch
  | freitag
  deriving DecidableEq, Repr

/-- Bis wann ein Antrag gestellt werden kann. -/
inductive Zeitpunkt where
  /-- Am `tage`-ten Tag vor dem Wahltag, mit `uhr` bis zu dieser Stunde. -/
  | tagVor (tage : Nat) (uhr : Option Nat)
  /-- Am `tage`-ten Tag vor dem Wahltag während der Amtsstunden. -/
  | tagVorAmtsstunden (tage : Nat)
  /-- Am genannten Wochentag vor dem Wahltag. -/
  | wochentagDavor (tag : Wochentag) (uhr : Option Nat)
  deriving DecidableEq, Repr

/-- Das gemeinsame Schema je Land. -/
structure Fristen where
  /-- Antrag schriftlich. -/
  schriftlich : Zeitpunkt
  /-- Antrag mündlich (persönlich). -/
  muendlich : Zeitpunkt
  /-- Tage vor dem Wahltag, an denen man vorher wählen kann; `none`: kein solcher Tag gefunden. -/
  vorwahltag : Option Nat
  deriving DecidableEq, Repr

def burgenland : Fristen := ⟨.tagVor 4 none, .tagVor 2 (some 12), some 9⟩

def kaernten : Fristen := ⟨.tagVor 4 none, .tagVor 2 (some 12), some 9⟩

def niederoesterreich : Fristen := ⟨.tagVor 4 none, .tagVor 2 (some 12), none⟩

def oberoesterreich : Fristen := ⟨.tagVor 4 none, .tagVor 2 (some 12), none⟩

def salzburg : Fristen := ⟨.tagVorAmtsstunden 3, .tagVorAmtsstunden 3, none⟩

def steiermark : Fristen := ⟨.tagVor 4 none, .tagVor 2 (some 12), none⟩

def tirol : Fristen := ⟨.tagVor 5 none, .tagVor 2 (some 14), none⟩

def vorarlberg : Fristen := ⟨.wochentagDavor .mittwoch none, .wochentagDavor .freitag (some 12), none⟩

def wien : Fristen := ⟨.tagVor 4 none, .tagVor 2 (some 12), none⟩

/-- Die Fristen je Land. -/
def fristen : Bundesland → Fristen
  | .burgenland => burgenland
  | .kaernten => kaernten
  | .niederoesterreich => niederoesterreich
  | .oberoesterreich => oberoesterreich
  | .salzburg => salzburg
  | .steiermark => steiermark
  | .tirol => tirol
  | .vorarlberg => vorarlberg
  | .wien => wien

/-! ## Sätze -/

/-- **Satz (die Fristen aller Länder):** Meist schriftlich bis zum vierten und mündlich bis zum zweiten Tag, 12 Uhr; Tirol fünfter
    Tag und 14 Uhr, Salzburg dritter Tag zu den Amtsstunden, Vorarlberg Mittwoch und Freitag davor. -/
theorem wahlkarte_fristen :
    [Bundesland.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .steiermark, .wien].map
        (fun l => ((fristen l).schriftlich, (fristen l).muendlich))
      = List.replicate 6 (.tagVor 4 none, .tagVor 2 (some 12)) ∧
      (fristen .salzburg).schriftlich = .tagVorAmtsstunden 3 ∧ (fristen .salzburg).muendlich = .tagVorAmtsstunden 3 ∧
      (fristen .tirol).schriftlich = .tagVor 5 none ∧ (fristen .tirol).muendlich = .tagVor 2 (some 14) ∧
      (fristen .vorarlberg).schriftlich = .wochentagDavor .mittwoch none ∧
      (fristen .vorarlberg).muendlich = .wochentagDavor .freitag (some 12) := by
  decide

/-- **Satz (vorgezogener Wahltag):** Nur im Burgenland und in Kärnten, am neunten Tag vor der Wahl. -/
theorem vorwahltag_nur_burgenland_kaernten (l : Bundesland) :
    (fristen l).vorwahltag = if l = .burgenland ∨ l = .kaernten then some 9 else none := by
  cases l <;> rfl

end AustrianLawLean.Wahlen.Wahlkarte
