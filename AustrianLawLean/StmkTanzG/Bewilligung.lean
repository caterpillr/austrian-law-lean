/-!
# Steiermärkisches Tanzschulgesetz 2014: Ausschluss, Untersagung, Geschäftsführung, Fortbetrieb (§§ 5, 7, 9, 14, 15)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001173, Fassung vom 14. Dezember 2026
(LGBl. Nr. 65/2014 in der Fassung LGBl. Nr. 68/2025, geltend ab 1. September 2025).

Zitate (Dokumentnummern `LST…`):
* **§ 5 Abs 1 Z 1** (`LST40016826`, Auszug): „Gewerbsmäßiger Tanzunterricht darf nicht erteilt werden,
  wenn 1. die/der Anzeigende wegen einer gerichtlich strafbaren Handlung zu einer drei Monate
  übersteigenden Freiheitsstrafe oder zu einer Geldstrafe von mehr als 180 Tagessätzen verurteilt wurde
  und die Verurteilung nicht getilgt ist.“
* **§ 7 Abs 2** (`LST40016828`, Auszug): „… hat die Bezirksverwaltungsbehörde Überprüfungen
  durchzuführen und im Fall der Nichterfüllung die Erteilung von Tanzunterricht binnen vier Monaten nach
  Erhalt der vollständigen Anzeige mit Bescheid zu untersagen.“
* **§ 7 Abs 1** (`LST40016828`): „Bei Vorliegen einer gemäß § 3 vollständigen Anzeige ist die/der
  Anzeigende berechtigt, Tanzunterricht in der angezeigten Form zu erteilen.“
* **§ 9 Abs 5** (`LST40016830`): „Scheidet die Geschäftsführerin/der Geschäftsführer aus, so ist binnen
  3 Monaten eine neue Geschäftsführerin/ein neuer Geschäftsführer zu bestellen.“
* **§ 14 Abs 1 Satz 4 und 5** (`LST40016835`, Auszug): „Der Rechtsübergang ist der
  Bezirksverwaltungsbehörde innerhalb einer Frist von sechs Monaten anzuzeigen. Die Berechtigung der
  Rechtsnachfolgerin/des Rechtsnachfolgers endigt nach Ablauf von sechs Monaten ab Eintragung der
  Umgründung im Firmenbuch, wenn der Rechtsübergang innerhalb dieser Frist nicht angezeigt wurde.“
* **§ 15 Abs 1 Z 3** (`LST40016836`, Auszug): „Kindern, Wahlkindern und Enkeln und Kindern der
  Wahlkinder bis zur Vollendung des 24. Lebensjahres unter den Voraussetzungen der Z. 2“.
* **§ 24 Abs 2** (`LST40016845`): „… mit Geldstrafen bis zu 2200 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Tanzschule" --gericht Vwgh` (9 Treffer, siehe Dateikopf von
`WrTanzG/Bewilligung.lean`; keiner betrifft das Steiermärkische Tanzschulgesetz 2014 erkennbar) und
`--suchworte "Tanzschulgesetz" --gericht Lvwg` (1 Treffer, anderer Gegenstand). Die Modelle sind aus dem
Wortlaut gebildet.

## Befunde

* **Ausschluss ohne Vorsatzerfordernis (`ausgeschlossen`):** Anders als § 4 Abs 1 Z 1 des Wiener
  Tanzschulgesetzes 1996 nennt § 5 Abs 1 Z 1 keinen Vorsatz. Nach dem Wortlaut schließt auch eine
  fahrlässige Verurteilung zu zwölf Monaten Freiheitsstrafe aus (`fahrlaessig_ausschluss`). Ob der
  Gesetzgeber das so meint, ist eine Frage der Auslegung; der Befund stellt nur den Wortlaut fest.
* **Grenzen beidseitig (`drei_monate_kein_ausschluss`, `vier_monate_ausschluss`, `_180_kein_ausschluss`,
  `_181_ausschluss`):** Genau drei Monate und genau 180 Tagessätze schließen nicht aus, der nächste Wert
  schließt aus.
* **Vier Monate Untersagungsfrist (`untersagung_rechtzeitig`):** Eine Untersagung innerhalb von vier
  Monaten nach der vollständigen Anzeige ist rechtzeitig, eine nach vier Monaten nicht mehr. Die Frist
  ist länger als im Wiener Tanzschulgesetz (ein Monat) und kürzer als im Oberösterreichischen (keine).
* **Sechs Monate nach einer Umgründung (`umgruendungRechtzeitig`):** Der Übergang ist innerhalb von
  sechs Monaten anzuzeigen; ist er nicht angezeigt, endet die Berechtigung der Rechtsnachfolgerin nach
  Ablauf dieser Frist (§ 14 Abs 1). Der Befund stellt nur die Frist fest, nicht die Folgen der Anzeige.
* **Kinder im Fortbetrieb bis 24 (`fortbetriebKind`, `kind_23_fortbetrieb`, `kind_24_kein_fortbetrieb`):**
  Das Modell zählt vollendete Jahre: Bei 23 vollendeten Jahren läuft das 24. Lebensjahr noch, bei 24
  vollendeten Jahren ist es vorbei. Anders als im Wiener Recht gilt die Regel auch für Enkel (§ 15 Abs 1 Z 3).

**Annahmen und Lesarten:**
* *Lesart (Monate):* Fristen in Kalendermonaten ohne Tagesgenauigkeit; die Berechnung nach dem AVG ist
  nicht modelliert.
* *Lesart (Verurteilung):* Der Wortlaut sagt „verurteilt“ ohne Rechtskraft und ohne Vorsatz. Das Modell
  nimmt die Verurteilung als Tatsache, die die Behörde festgestellt hat.
* *Lesart (`none`):* Bei `berechtigt` heißt `none`: bis zum Ende der Frist keine Untersagung. Ein Ergebnis
  vor Fristende ist nicht modelliert.
* *Rechtsprechung:* Gezeigt wurden 4 von 9 Vwgh-Treffern zu „Tanzschule“; die gezeigten betreffen andere
  Gesetze, die übrigen 5 sind nicht geprüft. Keine Abfrage des LVwG Steiermark.
* *Tatsachen als Eingabe:* Verurteilung, Strafe und Tilgung sind Eingaben.

## Nicht modelliert

* § 2 Abs 2 (Formen des Unterrichts), § 3 (Nachweis der Eignung, Ziviltechniker-Gutachten, Aufenthalt),
  § 4 (Fachliche Eignung, Befähigung im Einzelnen), § 5 Abs 1 Z 2 (sonstige schwerwiegende Verstöße,
  Wertung) und Z 3 (Insolvenz), § 5 Abs 2 und 3 (juristische Personen), § 6 (Unterrichtsort), § 7 Abs 1
  Satz 2 und Abs 2 (Überprüfung im Einzelnen), § 8 (Bezeichnung), § 9 Abs 1 bis 4 und 6 (Geschäftsführer
  im Einzelnen), § 10 und § 11 (Lehrberechtigte, Verordnung), § 12 (Fortbildung), § 13 (Titel und
  Abzeichen), § 14 Abs 2 (Personengesellschaften), § 15 Abs 1 Z 1, 2, 4, 5 und Abs 2 bis 5 (Fortbetrieb
  im Einzelnen), § 16 (Ruhendmeldung, drei Wochen), § 17 (Endigung), § 24 (Strafbestimmungen; der
  Höchstbetrag 2 200 Euro ist nur zitiert), §§ 18 bis 26 (Anerkennung, Verband, EU-Recht, Übergang).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkTanzG.Bewilligung

/-- Strafe aus einer Verurteilung nach § 5 Abs 1 Z 1. -/
inductive Strafe where
  | freiheit (monate : Nat)
  | geld (tagessaetze : Nat)
  deriving DecidableEq, Repr

/-- Eine Verurteilung nach § 5 Abs 1 Z 1. Alle Felder sind Tatsachen aus den Eingaben. -/
structure Verurteilung where
  /-- Die Verurteilung ist getilgt (`true`) oder nicht getilgt (`false`) (§ 5 Abs 1 Z 1). -/
  getilgt : Bool
  /-- Die verhängte Strafe. -/
  strafe : Strafe
  deriving Repr

/-- § 5 Abs 1 Z 1: Tanzunterricht darf nicht erteilt werden, wenn die Verurteilung nicht getilgt ist und
    die Strafe über drei Monate Freiheit oder über 180 Tagessätze Geld liegt. Ein Vorsatzerfordernis
    steht im Wortlaut nicht. -/
def ausgeschlossen (v : Verurteilung) : Bool :=
  !v.getilgt &&
    (match v.strafe with
      | .freiheit monate => decide (3 < monate)
      | .geld tagessaetze => decide (180 < tagessaetze))

/-- § 7 Abs 1 und 2: Berechtigung nach vollständiger Anzeige, bis die Bezirksverwaltungsbehörde
    innerhalb von vier Monaten untersagt. `untersagung` ist die Zahl der Monate nach der vollständigen
    Anzeige, nach der untersagt wird; `none` heißt: bis zum Ende der Frist keine Untersagung. Eine
    Untersagung nach dem vierten Monat ist verspätet. -/
def berechtigt (vollstaendig : Bool) (untersagung : Option Nat) : Bool :=
  vollstaendig &&
    (match untersagung with
      | none => true
      | some monate => decide (4 < monate))

/-- § 14 Abs 1: Der Rechtsübergang nach einer Umgründung ist innerhalb von sechs Monaten anzuzeigen
    (Lesart: Kalendermonate). -/
def umgruendungRechtzeitig (monate : Nat) : Bool := decide (monate ≤ 6)

/-- § 15 Abs 1 Z 3: Kinder und Enkel können bis zur Vollendung des 24. Lebensjahres fortführen. -/
def fortbetriebKind (alter : Nat) : Bool := decide (alter < 24)

/-- § 9 Abs 5: Ersatz einer ausgeschiedenen Geschäftsführung binnen drei Monaten (Lesart: Kalendermonate). -/
def ersatzGeschaeftsfuehrerRechtzeitig (monate : Nat) : Bool := decide (monate ≤ 3)

/-! ## Beispiele und Sätze -/

/-- Eine Verurteilung mit der angegebenen Freiheitsstrafe, nicht getilgt. -/
def freiheitsFall (monate : Nat) : Verurteilung := { getilgt := false, strafe := .freiheit monate }

/-- Eine Verurteilung mit der angegebenen Geldstrafe, nicht getilgt. -/
def geldFall (tagessaetze : Nat) : Verurteilung := { getilgt := false, strafe := .geld tagessaetze }

/-- Befund: Genau drei Monate schließen nicht aus, vier Monate schon. -/
theorem drei_monate_kein_ausschluss : ausgeschlossen (freiheitsFall 3) = false := by decide

theorem vier_monate_ausschluss : ausgeschlossen (freiheitsFall 4) = true := by decide

/-- Befund: Genau 180 Tagessätze schließen nicht aus, 181 schon. -/
theorem _180_kein_ausschluss : ausgeschlossen (geldFall 180) = false := by decide

theorem _181_ausschluss : ausgeschlossen (geldFall 181) = true := by decide

/-- Befund: Der Wortlaut verlangt keinen Vorsatz (anders als § 4 Abs 1 Z 1 des Wiener Tanzschulgesetzes
    1996). Beispiel: zwölf Monate Freiheitsstrafe, nicht getilgt, schließt aus, ohne dass nach dem
    Vorsatz gefragt wird. -/
theorem fahrlaessig_ausschluss : ausgeschlossen { getilgt := false, strafe := .freiheit 12 } = true := by
  decide

/-- Befund: Eine getilgte Verurteilung schließt nicht aus. -/
theorem getilgt_kein_ausschluss : ausgeschlossen { getilgt := true, strafe := .geld 200 } = false := by
  decide

/-- Befund: Vier Monate genügen für die Untersagung, nach vier Monaten ist keine Untersagung mehr möglich. -/
theorem untersagung_rechtzeitig : berechtigt true (some 4) = false := by decide

theorem untersagung_nach_vier_monaten_verspaetet : berechtigt true (some 5) = true := by decide

/-- Befund: Ohne Untersagung und mit vollständiger Anzeige ist die Berechtigung erteilt. -/
theorem ohne_untersagung_berechtigt : berechtigt true none = true := by decide

/-- Befund (allgemein): Ohne vollständige Anzeige ist niemand berechtigt. -/
theorem unvollstaendig_nie_berechtigt (u : Option Nat) : berechtigt false u = false := by
  cases u <;> rfl

/-- Befund: Sechs Monate für die Anzeige der Umgründung, sieben nicht mehr. -/
theorem umgruendung_sechs_monate : umgruendungRechtzeitig 6 = true := by decide

theorem umgruendung_sieben_monate : umgruendungRechtzeitig 7 = false := by decide

/-- Befund: Bei 23 vollendeten Jahren gilt der Fortbetrieb noch, bei 24 nicht mehr. -/
theorem kind_23_fortbetrieb : fortbetriebKind 23 = true := by decide

theorem kind_24_kein_fortbetrieb : fortbetriebKind 24 = false := by decide

/-- Befund: Drei Monate für die neue Geschäftsführung, vier nicht mehr. -/
theorem geschaeftsfuehrer_drei_monate : ersatzGeschaeftsfuehrerRechtzeitig 3 = true := by decide

theorem geschaeftsfuehrer_vier_monate : ersatzGeschaeftsfuehrerRechtzeitig 4 = false := by decide

end AustrianLawLean.StmkTanzG.Bewilligung
