/-!
# Wiener Tanzschulgesetz 1996: Zuverlässigkeit, Befugnis nach Anzeige, Fortführung (§§ 2, 4, 13, 29)

Fassung: RIS, Landesrecht Wien, Gesetzesnummer 20000174, Fassung vom 14. Dezember 2026. Die zitierten
Bestimmungen gelten in der Fassung LGBl. Nr. 40/2024 (§ 2 seit 5. März 2025, § 4 seit 5. März 2025,
§ 13 seit 5. März 2025, § 29 seit 5. März 2025).

Zitate (Dokumentnummern `LWI…`):
* **§ 2 Abs 1** (`LWI40017086`): „Liegen die persönlichen Voraussetzungen (§ 3) vor und ist die
  Unterrichtsstätte zur Erteilung von Tanzunterricht geeignet (§ 14), so ist die Tanzschulwerberin bzw.
  der Tanzschulwerber zur Erteilung von Tanzunterricht befugt, wenn die Behörde die Erteilung von
  Tanzunterricht nicht binnen einem Monat ab Einlangen der vollständigen Anzeige untersagt.“
* **§ 4 Abs 1 Z 1** (`LWI40017088`, Auszug): „Die Zuverlässigkeit einer natürlichen Person ist nicht
  gegeben, wenn: 1. sie von einem Gericht wegen einer mit Vorsatz begangenen strafbaren Handlung zu einer
  drei Monate übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen
  rechtskräftig verurteilt wurde und die Verurteilung noch nicht getilgt ist, …“
* **§ 13 Abs 1 Z 3** (`LWI40017097`, Auszug): „den Kindern und Wahlkindern sowie den Kindern der
  Wahlkinder der Tanzschulinhaberin bzw. des Tanzschulinhabers bis zur Vollendung des 24. Lebensjahres
  unter den Voraussetzungen der Z 2“. Die Voraussetzungen der Z 2 (Rechtsnachfolge von Todes wegen oder
  Schenkung auf den Todesfall) sind nicht modelliert.
* **§ 29 Abs 1 und 2** (`LWI40017104`, Auszug): Abs 1 „… mit einer Geldstrafe bis zu 3 500 Euro …“,
  Abs 2 „… mit einer Geldstrafe bis zu 2 100 Euro …“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer; die gezeigten betreffen
andere Gesetze, etwa das NÖ Veranstaltungsgesetz 2007 und das Tanzlehranstaltengesetz 1923) und
`--suchworte "Tanzschulgesetz" --gericht Lvwg` (1 Treffer, Straßenkunst, Wiener Veranstaltungsgesetz).
Keine Entscheidung zu den hier modellierten Paragraphen gefunden. Die Modelle sind deshalb aus dem
Wortlaut gebildet.

## Befunde

* **Ausschluss nur bei vollen Voraussetzungen (`zuverlaessigkeitAusgeschlossen`):** Eine Verurteilung
  schließt die Zuverlässigkeit nur aus, wenn sie vorsätzlich, rechtskräftig und nicht getilgt ist und
  die Strafe über drei Monate Freiheit oder über 180 Tagessätze liegt. Fahrlässige, getilgte oder
  nicht rechtskräftige Verurteilungen schließen nach diesem Satz nicht aus.
* **Die Grenzen liegen beidseitig (`drei_monate_kein_ausschluss`, `vier_monate_ausschluss`,
  `_180_tagessaetze_kein_ausschluss`, `_181_tagessaetze_ausschluss`):** Genau drei Monate und genau
  180 Tagessätze genügen noch, der jeweils nächste Wert schließt aus.
* **Befugnis nach Anzeige (`tanzlehrbefugt`):** Ohne Untersagung binnen eines Monats ist die Befugnis
  erteilt, wenn die Voraussetzungen vorliegen. Eine Untersagung am Ende des ersten Monats kommt noch
  rechtzeitig, eine Untersagung im zweiten Monat nicht mehr.
* **Fortführung durch Kinder (`kindFortfuehrungAlter`, `kind_23_fortfuehrung`, `kind_24_keine_fortfuehrung`):**
  Das Alter ist die einzige Bedingung des § 13 Abs 1 Z 3, die hier modelliert ist. Das Modell zählt
  vollendete Jahre: Bei 23 vollendeten Jahren läuft das 24. Lebensjahr noch, die Fortführung gilt. Mit
  der Vollendung des 24. Lebensjahres (24 vollendete Jahre) endet sie.

**Annahmen und Lesarten:**
* *Lesart (Monat):* „binnen einem Monat“ ist als Kalendermonat ohne Tagesgenauigkeit gelesen. Die
  Berechnung der Frist nach dem AVG ist nicht modelliert.
* *Lesart (`none`):* `none` bei der Untersagung bedeutet: bis zum Ende des Monats ist keine Untersagung
  ergangen. Ein Ergebnis vor Fristende ist nicht modelliert.
* *Tatsachen als Eingabe:* Vorsatz, Rechtskraft und Tilgung sind Eingaben, keine Voreinstellungen.

## Nicht modelliert

* § 2 Abs 2 und 3 (Umfang der Befugnis, Verantwortlichkeit des Inhabers), §§ 3, 5 (persönliche
  Voraussetzungen, Befähigung und Tanzlehrprüfung), § 4 Abs 1 Z 2 (Insolvenz) und Abs 3, §§ 6, 8, 10
  (Anzeige, Geschäftsführer), § 12 (Erlöschen und Entziehung), § 13 Abs 1 Z 1, 2, 4, 5 und Abs 3,
  §§ 14 bis 15a (Unterrichtsstätte), §§ 16 bis 26 (Anerkennung ausländischer Qualifikationen,
  Dienstleistungsfreiheit), § 29 Abs 2 bis auf den Höchstbetrag von 2 100 Euro und Abs 3 (Strafen der
  Geschäftsführung), § 30 (Datenschutz),
  § 31 (Übergangsbestimmungen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrTanzG.Bewilligung

/-- Strafe aus einer Verurteilung nach § 4 Abs 1 Z 1: Freiheitsstrafe in Monaten oder Geldstrafe in
    Tagessätzen. -/
inductive Strafe where
  | freiheit (monate : Nat)
  | geld (tagessaetze : Nat)
  deriving DecidableEq, Repr

/-- Eine gerichtliche Verurteilung. Alle Felder sind Tatsachen aus den Eingaben und haben keine
    Voreinstellung. -/
structure Verurteilung where
  /-- Die Tat wurde mit Vorsatz begangen (§ 4 Abs 1 Z 1). -/
  vorsaetzlich : Bool
  /-- Die Verurteilung ist rechtskräftig (§ 4 Abs 1 Z 1). -/
  rechtskraeftig : Bool
  /-- Die Verurteilung ist getilgt (`true`) oder nicht getilgt (`false`) (§ 4 Abs 1 Z 1). -/
  getilgt : Bool
  /-- Die verhängte Strafe. -/
  strafe : Strafe
  deriving Repr

/-- § 4 Abs 1 Z 1: Die Zuverlässigkeit ist ausgeschlossen, wenn die Verurteilung vorsätzlich,
    rechtskräftig und nicht getilgt ist und die Strafe über drei Monate Freiheit oder über 180
    Tagessätze Geld liegt. -/
def zuverlaessigkeitAusgeschlossen (v : Verurteilung) : Bool :=
  v.vorsaetzlich && v.rechtskraeftig && !v.getilgt &&
    (match v.strafe with
      | .freiheit monate => decide (3 < monate)
      | .geld tagessaetze => decide (180 < tagessaetze))

/-- § 2 Abs 1: Befugnis nach Anzeige. `voraussetzungen` fasst § 3 und § 14 zusammen (Tatsache).
    `untersagung` ist die Zahl der Monate ab vollständiger Anzeige, nach der die Behörde untersagt;
    `none` heißt: bis zum Ende des Monats keine Untersagung. Untersagung bis zum Ende des ersten
    Monats (1) ist rechtzeitig, danach nicht mehr. -/
def tanzlehrbefugt (voraussetzungen : Bool) (untersagung : Option Nat) : Bool :=
  voraussetzungen &&
    (match untersagung with
      | none => true
      | some monate => decide (1 < monate))

/-- § 13 Abs 1 Z 3: Kinder können bis zur Vollendung des 24. Lebensjahres fortführen (nur das Alter). -/
def kindFortfuehrungAlter (alter : Nat) : Bool := decide (alter < 24)

/-- § 29 Abs 1 und 2: Höchstbeträge der Geldstrafe in Cent. -/
def strafeMax (abs1 : Bool) : Nat := if abs1 then 350000 else 210000

/-! ## Beispiele und Sätze -/

/-- Ein vorsätzlicher, rechtskräftiger, nicht getilgter Fall mit der angegebenen Freiheitsstrafe. -/
def freiheitsFall (monate : Nat) : Verurteilung :=
  { vorsaetzlich := true, rechtskraeftig := true, getilgt := false, strafe := .freiheit monate }

/-- Ein vorsätzlicher, rechtskräftiger, nicht getilgter Fall mit der angegebenen Geldstrafe. -/
def geldFall (tagessaetze : Nat) : Verurteilung :=
  { vorsaetzlich := true, rechtskraeftig := true, getilgt := false, strafe := .geld tagessaetze }

/-- Befund: Genau drei Monate Freiheitsstrafe schließen nicht aus, vier Monate schon. -/
theorem drei_monate_kein_ausschluss : zuverlaessigkeitAusgeschlossen (freiheitsFall 3) = false := by
  decide

theorem vier_monate_ausschluss : zuverlaessigkeitAusgeschlossen (freiheitsFall 4) = true := by
  decide

/-- Befund: Genau 180 Tagessätze schließen nicht aus, 181 schon. -/
theorem _180_tagessaetze_kein_ausschluss : zuverlaessigkeitAusgeschlossen (geldFall 180) = false := by
  decide

theorem _181_tagessaetze_ausschluss : zuverlaessigkeitAusgeschlossen (geldFall 181) = true := by
  decide

/-- Befund: Eine fahrlässige Tat (Vorsatz fehlt) schließt nach § 4 Abs 1 Z 1 nicht aus, auch bei
    langer Strafe. Beispiel: zwölf Monate Freiheitsstrafe. -/
theorem fahrlaessig_kein_ausschluss :
    zuverlaessigkeitAusgeschlossen
      { vorsaetzlich := false, rechtskraeftig := true, getilgt := false, strafe := .freiheit 12 } = false := by
  decide

/-- Befund: Eine getilgte Verurteilung schließt nicht aus. Beispiel: 200 Tagessätze, getilgt. -/
theorem getilgt_kein_ausschluss :
    zuverlaessigkeitAusgeschlossen
      { vorsaetzlich := true, rechtskraeftig := true, getilgt := true, strafe := .geld 200 } = false := by
  decide

/-- Befund: Nicht rechtskräftig schließt nicht aus (Beispiel). -/
theorem nicht_rechtskraeftig_kein_ausschluss :
    zuverlaessigkeitAusgeschlossen
      { vorsaetzlich := true, rechtskraeftig := false, getilgt := false, strafe := .freiheit 12 } = false := by
  decide

/-- Befund (allgemein): Ist die Verurteilung nicht rechtskräftig, schließt sie nie aus. -/
theorem nicht_rechtskraeftig_nie_ausschluss (v : Verurteilung) (h : v.rechtskraeftig = false) :
    zuverlaessigkeitAusgeschlossen v = false := by
  simp [zuverlaessigkeitAusgeschlossen, h]

/-- Befund: Untersagung im ersten Monat kommt noch rechtzeitig, im zweiten Monat nicht mehr. -/
theorem untersagung_erster_monat : tanzlehrbefugt true (some 1) = false := by decide

theorem untersagung_zweiter_monat : tanzlehrbefugt true (some 2) = true := by decide

/-- Befund: Ohne Untersagung und mit erfüllten Voraussetzungen ist die Befugnis erteilt. -/
theorem ohne_untersagung_befugt : tanzlehrbefugt true none = true := by decide

/-- Befund (allgemein): Ohne erfüllte Voraussetzungen ist niemand befugt, bei keiner Untersagungsfrist. -/
theorem ohne_voraussetzungen_nie_befugt (u : Option Nat) : tanzlehrbefugt false u = false := by
  cases u <;> rfl

/-- Befund: Bei 23 vollendeten Jahren gilt die Fortführung noch, bei 24 nicht mehr. -/
theorem kind_23_fortfuehrung : kindFortfuehrungAlter 23 = true := by decide

theorem kind_24_keine_fortfuehrung : kindFortfuehrungAlter 24 = false := by decide

/-- Befund: Der Höchstbetrag nach § 29 Abs 1 liegt über dem nach Abs 2. -/
theorem abs1_hoeher_als_abs2 : strafeMax true > strafeMax false := by decide

end AustrianLawLean.WrTanzG.Bewilligung
