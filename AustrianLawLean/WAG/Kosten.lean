import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WAG.Beratung

/-!
# Kosteninformation und Geeignetheitserklärung (§ 48 Abs 1 Z 3 und Abs 3, § 60 WAG 2018)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wertpapieraufsichtsgesetz 2018 (WAG 2018), Gesetzesnummer `20009943`: § 48 (`NOR40244331`), § 60 (`NOR40244334`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser zwei Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 48 Abs 1 Z 3 WAG 2018:** „marktbedingte Preisschwankungen sind keine Kosten in diesem Sinne“
* **§ 48 Abs 1 Z 3 WAG 2018:** „Während der Laufzeit der Anlage sind solche Informationen dem Kunden regelmäßig, mindestens aber jährlich, zur Verfügung zu stellen.“
* **§ 48 Abs 3 Satz 2 WAG 2018:** „sofern a) der Kunde eingewilligt hat, die Informationen unverzüglich nach dem Geschäftsabschluss zu erhalten, und b) der Rechtsträger dem Kunden die Möglichkeit eingeräumt hat, den Geschäftsabschluss aufzuschieben, bis er die Informationen erhalten hat.“
* **§ 60 Abs 2 WAG 2018:** „hat dem Kunden vor Durchführung des Geschäfts eine Erklärung zur Geeignetheit auf einem dauerhaften Datenträger zu übermitteln“
* **§ 60 Abs 3 WAG 2018:** „1. Der Kunde hat der Übermittlung der Geeignetheitserklärung unverzüglich nach Geschäftsabschluss zugestimmt und 2. der Rechtsträger hat den Kunden die Option eingeräumt, das Geschäft zu verschieben, um die Geeignetheitserklärung vorher zu erhalten.“
* **§ 60 Abs 5 Satz 1 WAG 2018:** „Die Bestimmungen in Abs. 1 bis 4 gelten nicht für Dienstleistungen, die professionellen Kunden gemäß § 66 erbracht werden, es sei denn diese Kunden erklären in elektronischer Form oder auf Papier, dass sie von dieser Ausnahmebestimmung nicht Gebrauch machen möchten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `WAG.Beratung` (die Dienstleistung), `WAG.Kundeneinstufung` (professioneller Kunde nach § 66), `WAG.Aufzeichnung` (§ 60 Abs 5 Satz 2: Erklärungen sind aufzuzeichnen).

## Rechtsprechung

Abgefragt: `ris.py judikatur "WAG 2018 §47"` beim OGH (`Justiz`); 0 Treffer, kein Rechtssatz. Zu § 48 und § 60 wurde nicht gesondert abgefragt; es wird keine Rechtsprechung zitiert.

## Befunde

* **Gesamtkosten (`gesamtkosten`, `gesamtkosten_summe`):** § 48 Abs 1 Z 3 verlangt die Zusammenfassung der Kosten und Nebenkosten, damit der Kunde die Gesamtkosten versteht. Das Modell summiert die vier Kostengruppen, die der Wortlaut nennt: Wertpapierdienstleistung, Nebendienstleistungen, Beratung und das empfohlene Finanzinstrument. Die Zahlungen Dritter nennt der Wortlaut als Teil der Information, nicht als Kostengruppe;
  das Modell weist sie getrennt aus und rechnet sie nicht in die Summe (`drittzahlungen_aendern_gesamtkosten_nicht`). **Lesart:** Ob Zahlungen Dritter in die Gesamtkosten einzurechnen sind, sagt der Wortlaut nicht ausdrücklich; die Delegierte Verordnung zu MiFID II regelt das genauer und wird hier nicht modelliert.
  Marktbedingte Preisschwankungen sind keine Kosten; das Modell hat dafür kein Feld.
* **Jährliche Information (`spaetestensNaechsteKosteninfo`):** „mindestens aber jährlich“ ist hier als spätestens ein Jahr nach der letzten Information gelesen (`plusJahre`, Klemmregel am 29. Februar). **Lesart:** Das Gesetz sagt nicht, wie die Jahresfrist zu rechnen ist; es regelt auch nicht, ob die Frist am Ausführungsdatum oder am Jahrestag der Anlage beginnt.
* **Nachholen bei Fernkommunikation (`zeitpunkt_nachholen`):** Die Kosteninformation darf nach dem Geschäftsabschluss kommen, wenn das Fernkommunikationsmittel die vorherige Übermittlung verhindert und der Kunde eingewilligt hat und die Möglichkeit zum Aufschub hat (§ 48 Abs 3);
  für die Geeignetheitserklärung gelten nach § 60 Abs 3 dieselben drei Voraussetzungen (Fernkommunikation, Zustimmung, Option zum Verschieben). Fehlt eine, bleibt es beim Zeitpunkt vor dem Geschäft. Die zusätzliche Möglichkeit, telefonisch Informationen über Kosten zu bekommen (§ 48 Abs 3 Satz 3), ist eine eigene Pflicht und keine Voraussetzung; sie wird nicht modelliert.
* **Erklärung zur Geeignetheit nur bei Beratung von Privatkunden (`erklaerung_nur_privatkunden`):** § 60 Abs 2 trifft Rechtsträger, die Anlageberatung gegenüber Privatkunden erbringen. Für professionelle Kunden nach § 66 entfallen die Abs 1 bis 4, es sei denn, der Kunde erklärt, dass er die Ausnahme nicht wünscht (Abs 5; `berichtspflicht_professionell`).
* **Ausgewiesen:** `gesamtkosten_summe`, `drittzahlungen_aendern_gesamtkosten_nicht` und `erklaerung_nur_privatkunden` entfalten die Definitionen; `kosten_beispiele` sind Rechenbeispiele.

**Annahmen:** Alle Beträge in Cent. Dass die Beträge die richtigen Kosten sind, setzt der Aufrufer voraus. Ob jemand Privatkunde ist, sagt der Aufrufer (`privatkunde`); das Modell leitet es nicht aus `WAG.Kundeneinstufung.Einstufung` ab, weil ein Kunde mit höherem Schutzniveau oder eine geeignete Gegenpartei dort nicht eindeutig zugeordnet ist.

## Nicht modelliert

* Der Inhalt der Information (Anlagestrategien, Ausführungsorte, Risikohinweise, § 48 Abs 1 Z 1 und 2), die Kundeninformationsdokumente (Abs 2), die Information bei Verbraucherkreditverträgen (Abs 4) und die Berichte nach § 60 Abs 1 sowie die aktualisierte Erklärung bei Portfolioverwaltung (Abs 4).
* Zahlen und Form der Kosteninformation nach der Delegierten Verordnung (EU) 2017/565, die Vorteile nach §§ 51 bis 53.
* Die Rechtsfolgen der Verletzung (Verwaltungsstrafe, Haftung; siehe `WAG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WAG.Kosten

open Grundlagen
open Grundlagen.Datum
open AustrianLawLean.WAG.Beratung (Dienstleistung)
open AustrianLawLean.WAG.Kundeneinstufung (Einstufung istProfessionell)

/-- Die Kosten einer Wertpapierdienstleistung nach § 48 Abs 1 Z 3 (alle Angaben des Aufrufers, Cent). -/
structure Kostenposten where
  /-- Kosten der Wertpapierdienstleistung. -/
  dienstleistungCent : Nat
  /-- Kosten der Nebendienstleistungen. -/
  nebendienstleistungCent : Nat
  /-- Beratungskosten. -/
  beratungCent : Nat
  /-- Kosten des empfohlenen oder vermarkteten Finanzinstruments. -/
  produktCent : Nat
  /-- Zahlungen Dritter (nur auszuweisen, nicht eingerechnet; Lesart). -/
  drittzahlungenCent : Nat
  deriving DecidableEq, Repr

/-- Gesamtkosten: Summe der vier Kostengruppen; Zahlungen Dritter werden getrennt ausgewiesen (Lesart, siehe Befunde). -/
def gesamtkosten (k : Kostenposten) : Nat :=
  k.dienstleistungCent + k.nebendienstleistungCent + k.beratungCent + k.produktCent

/-- Spätestens ein Jahr nach der letzten Kosteninformation ist die nächste zu geben (Lesart von „mindestens aber jährlich“; die Jahresfrist rechnet `plusJahre` mit Klemmregel). -/
def spaetestensNaechsteKosteninfo (letzte : Datum) : Datum := plusJahre letzte 1

/-- Zeitpunkt der Information oder Erklärung. -/
inductive Zeitpunkt where
  /-- Vor dem Geschäft beziehungsweise vor der Durchführung. -/
  | vorDemGeschaeft
  /-- Unmittelbar nach dem Geschäftsabschluss zulässig (§ 48 Abs 3, § 60 Abs 3). -/
  | nachDemGeschaeftZulaessig
  deriving DecidableEq, Repr

/-- Wann ist die Kosteninformation oder die Geeignetheitserklärung zu geben? Nachholen nur, wenn das Fernkommunikationsmittel die vorherige Übermittlung verhindert, der Kunde der Übermittlung nach Abschluss zugestimmt hat und die Option zum Aufschub besteht. -/
def zeitpunkt (fernkommunikationVerhindertVorab kundeZugestimmt aufschubMoeglich : Bool) : Zeitpunkt :=
  if fernkommunikationVerhindertVorab && kundeZugestimmt && aufschubMoeglich then .nachDemGeschaeftZulaessig else .vorDemGeschaeft

/-- Ist eine Erklärung zur Geeignetheit nach § 60 Abs 2 abzugeben? Nur bei Anlageberatung gegenüber Privatkunden. -/
def erklaerungPflicht (d : Dienstleistung) (privatkunde : Bool) : Bool :=
  match d with
  | .anlageberatung => privatkunde
  | .portfolioverwaltung => false
  | .ausfuehrungOderUebermittlung => false
  | .sonstige => false

/-- Gelten die Berichts- und Erklärungspflichten des § 60 Abs 1 bis 4 für den Kunden? Für professionelle Kunden nach § 66 nicht, es sei denn, der Kunde erklärt, dass er die Ausnahme nicht wünscht (Abs 5). -/
def berichtspflichtGilt (e : Einstufung) (erklaerungKeineAusnahme : Bool) : Bool :=
  !istProfessionell e || erklaerungKeineAusnahme

/-! ## Sätze -/

/-- Die Gesamtkosten sind die Summe der vier Kostengruppen; ausgewiesen: entfaltet `gesamtkosten`. -/
theorem gesamtkosten_summe (k : Kostenposten) :
    gesamtkosten k = k.dienstleistungCent + k.nebendienstleistungCent + k.beratungCent + k.produktCent := rfl

/-- Zahlungen Dritter ändern die Gesamtkosten nach dieser Lesart nicht; ausgewiesen. -/
theorem drittzahlungen_aendern_gesamtkosten_nicht (k : Kostenposten) (n : Nat) :
    gesamtkosten { k with drittzahlungenCent := n } = gesamtkosten k := rfl

/-- Die Gesamtkosten wachsen mit jeder Kostengruppe (Monotonie in der Produktkostengruppe). -/
theorem gesamtkosten_mono_produkt (k : Kostenposten) (n : Nat) (h : k.produktCent ≤ n) :
    gesamtkosten k ≤ gesamtkosten { k with produktCent := n } := by
  unfold gesamtkosten
  simp only
  omega

/-- Nachholen nach Geschäftsabschluss nur, wenn alle drei Voraussetzungen gleichzeitig vorliegen. -/
theorem zeitpunkt_nachholen (a b c : Bool) :
    zeitpunkt a b c = .nachDemGeschaeftZulaessig ↔ (a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> simp [zeitpunkt]

/-- Die Erklärung zur Geeignetheit gibt es nur bei Anlageberatung gegenüber Privatkunden; bei allen anderen Dienstleistungen nicht; ausgewiesen. -/
theorem erklaerung_nur_privatkunden (d : Dienstleistung) (p : Bool) :
    erklaerungPflicht d p = true → d = .anlageberatung ∧ p = true := by
  cases d <;> simp [erklaerungPflicht]

/-- Bei einem professionellen Kunden ohne Erklärung gelten die Berichtspflichten nicht; mit Erklärung gelten sie. -/
theorem berichtspflicht_professionell :
    berichtspflichtGilt .professionellKraftGesetz false = false ∧
    berichtspflichtGilt .professionellKraftGesetz true = true ∧
    berichtspflichtGilt .keinProfessioneller false = true := by decide

/-- Die Jahresfrist am 29. Februar klemmt auf den 28. Februar des Folgejahres (Klemmregel von `plusMonate`). -/
theorem jahresfrist_klemmt : spaetestensNaechsteKosteninfo ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ := by decide

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang wird erreicht -/

theorem kosten_beispiele :
    gesamtkosten ⟨12000, 3500, 25000, 40000, 9000⟩ = 80500 ∧
    spaetestensNaechsteKosteninfo ⟨2026, 12, 9⟩ = ⟨2027, 12, 9⟩ ∧
    zeitpunkt true true true = .nachDemGeschaeftZulaessig ∧
    zeitpunkt true true false = .vorDemGeschaeft ∧
    erklaerungPflicht .anlageberatung true = true ∧
    erklaerungPflicht .anlageberatung false = false := by
  decide

end AustrianLawLean.WAG.Kosten
