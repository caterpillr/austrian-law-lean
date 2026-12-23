import AustrianLawLean.StVG.Unfallfuersorge
import AustrianLawLean.ASVG.Versehrtenrente

/-!
# Unfallrente, Bemessungsgrundlage und Anpassung (§§ 79 bis 82 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 79 (`NOR12037113`), § 80 (`NOR40281211`), § 81 (`NOR12028242`), § 82 (`NOR12028243`).
Die Änderung des § 80 zum 1. November 2026 (§ 181 Abs 34) betrifft im gelesenen Vergleich mit `NOR40203100` nur die Bezeichnung des Ministeriums.

Die Beträge nach § 181 Abs 2 ASVG (`NOR40188790`) stehen dort als Grundbetrag mit Anmerkung zum valorisierten Betrag: für die Bemessung der Versehrtenrenten an Schwerversehrte und der Witwen(Witwer)renten 2025 16 609,20 € und 2026 17 057,65 € (2026 nach BGBl. II Nr. 263/2025), sonst 2025 8 303,97 € und 2026 8 528,18 €. Andere Jahre sind nicht erfasst.

Zitate:
* **§ 79 StVG:**
  * § 79 Abs 1 Satz 1: „Wurde die Erwerbstätigkeit des Strafgefangenen durch die Folgen eines nicht von ihm selbst vorsätzlich herbeigeführten Unfalles (§ 76 Abs. 2 und 3) oder einer nicht von ihm selbst vorsätzlich herbeigeführten Krankheit (§ 76 Abs. 4) um mindestens 20 v. H. über drei Monate nach Eintritt des Anlaßfalles hinaus herabgesetzt und dauert dieser Zustand auch noch nach der Entlassung aus der Strafhaft an, so hat der Verletzte ab dem Zeitpunkt der Entlassung Anspruch auf eine Rente.“
  * § 79 Abs 1 Satz 2: „Die Rente gebührt für die Dauer der Minderung der Erwerbsfähigkeit um mindestens 20 v. H.“
  * § 79 Abs 2: „Die Vorschriften der §§ 182a, 183, 184, 205, 205a, 207, 215, 215a und 217 bis 220 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, über das Ausmaß der monatlichen Rente, die Neufeststellung der Rente, die Abfindung von Renten, die Bemessung der Versehrtenrente, die Zusatzrente für Schwerversehrte, den Kinderzuschuß, die Witwen(Witwer)rente, die Abfertigung und das Wiederaufleben der Witwen(Witwer)rente, die Eheschließung nach Eintritt des Versicherungsfalles, die Waisenrente, die Eltern- und Geschwisterrente und das Höchstausmaß der Hinterbliebenenrenten gelten dem Sinne nach.“
* **§ 80 StVG:**
  * § 80 Abs 1: „Für die aus Anlaß eines Unfalles (§ 76 Abs. 2 und 3) oder einer Krankheit (§ 76 Abs. 4) zu gewährenden Leistungen gelten die Vorschriften der §§ 85, 86, 89, 97, 98, 98a, 99, 100 Abs. 1 lit. b, 101, 102 Abs. 2 und 3, 103 Abs. 1 Z. 2 und 3 und Abs. 2, 104, 105, 106 bis 108, 110, 197, 208 bis 212 und 214 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, über das Entstehen der Leistungsansprüche, den Anfall der Leistungen, das Ruhen der Leistungsansprüche bei Haft und Auslandsaufenthalt, den Wirksamkeitsbeginn von Änderungen in den Rentenansprüchen aus der Unfall- und Pensionsversicherung, die Übertragung und Verpfändung von Leistungsansprüchen, die Pfändung von Leistungsansprüchen, die Entziehung von Leistungsansprüchen, das Erlöschen von Leistungsansprüchen, die rückwirkende Herstellung des gesetzlichen Zustandes bei Geldleistungen, den Verfall von Leistungsansprüchen infolge Zeitablaufes, die Aufrechnung, die Auszahlung der Leistungen, die Rentensonderzahlungen, den Zahlungsempfänger, die Rückforderung zu Unrecht erbrachter Leistungen, die Bezugsberechtigung im Falle des Todes des Rentenempfängers, die sachliche Abgabenfreiheit, die Versagung der Versehrtenrente bei Zuwiderhandlung, das Ruhen der Versehrtenrente bei Anstaltspflege, die vorläufige Versehrtenrente, die Gesamtvergütung, die Entschädigung aus mehreren Versicherungsfällen, die Übergangsrente und das Übergangsgeld, das Versehrtengeld aus der Unfallversicherung und den Teilersatz der Bestattungskosten dem Sinne nach.“
  * § 80 Abs 2: „Die Rentenempfänger sind verpflichtet, jede Änderung in den für den Fortbestand ihrer Bezugsberechtigung maßgebenden Verhältnissen sowie jede Änderung ihres Wohnsitzes binnen zwei Wochen auch dem Bundesministerium für Justiz anzuzeigen.“
* **§ 81 StVG:**
  * § 81: „Als Bemessungsgrundlage für Geldleistungen aus der Unfallfürsorge und für die Unfallrente gilt im Kalenderjahr das Eineinhalbfache des Betrages, der sich aus dem § 181 Abs. 2 des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, ergibt.“
* **§ 82 StVG:**
  * § 82 Satz 1: „Mit Wirksamkeit vom 1. Jänner eines jeden Jahres sind die Unfallrenten mit dem Anpassungsfaktor zu vervielfachen, der in Anwendung der Vorschriften des § 108f des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, für diesen Zeitraum festgesetzt worden ist.“
  * § 82 Satz 2: „Die Vorschriften des § 108g des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, gelten dem Sinne nach.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 je Bestimmung: 0), VwGH (§§ 79, 80, 82 0 Treffer; § 81 nicht abgefragt) und VfGH (§ 79 0). Zwei OGH-Volltexte zur Unfallrente (10ObS62/16i, 1Ob99/08b) wurden nicht gelesen.

## Spannungen

**Wortlautfragen:**
* § 81: ‚des Betrages, der sich aus dem § 181 Abs. 2 … ergibt‘ nennt nicht, welcher der beiden Beträge; das Modell wählt nach dem Zweck, so wie § 181 Abs 2 selbst wählt (`bemessungsgrundlage`).
* § 81: Das Eineinhalbfache kann auf einen halben Cent fallen; der Wortlaut regelt die Rundung nicht, das Modell gibt beide Werte.
* § 82 Satz 1: Die Rundung der vervielfachten Rente ist nicht geregelt; beide Werte.
* § 79 Abs 1 Satz 1: ‚über drei Monate nach Eintritt des Anlaßfalles hinaus‘: erst der Tag nach Ablauf der drei Monate zählt (gleich gerechnet wie bei § 203 ASVG).

## Befunde

* **Unfallrente erst ab der Entlassung (`stvgUnfallrenteGrenzen`):** Sie setzt mindestens 20 v. H. über drei Monate hinaus und Fortdauer nach der Entlassung voraus.

**Annahmen:** Der Grad der Minderung der Erwerbsfähigkeit und das Andauern nach der Entlassung sind Eingaben.

## Nicht modelliert

* Die sinngemäß geltenden §§ 85 bis 214 ASVG nach § 80 Abs 1 und die §§ 182a bis 220 ASVG nach § 79 Abs 2 außer der Jahresrente nach § 205 Abs 2 (keine Zusatzrente, kein Kinderzuschuss, keine Hinterbliebenenrenten).
* @nicht-modelliert p80/abs1: Verweis auf eine Liste von ASVG-Bestimmungen
* @nicht-modelliert p82/t1/satz2: Anpassung nach § 108g ASVG dem Sinne nach, außer dem Stichtag des Versicherungsfalls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79 bis 82 StVG (Unfallrente, Bemessungsgrundlage, Anzeigepflicht, Anpassung) | `stvgUnfallrenteGrenzen`, `stvgBemessungsgrundlageGrenzen`, `stvgRentenAnpassungGrenzen`

namespace AustrianLawLean.StVG.Unfallrente

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.ASVG.Versehrtenrente (dreiMonateNach jahresrente)

/-! ## § 79: Anspruch -/

/-- § 79 Abs 1 Satz 1: Anspruch auf Rente ab der Entlassung, wenn die Erwerbsfähigkeit durch einen nicht vorsätzlich herbeigeführten Unfall oder eine solche Krankheit (§ 76) um mindestens 20 v. H. über drei Monate nach dem Anlassfall hinaus gemindert ist und das nach der Entlassung andauert.
@key p79/abs1/satz1 -/
def anspruchAufRente (anlassfallNachParagraph76 : Folge) (minderungProzent : Nat) (anlassfall minderungBis : Datum) (dauertNachEntlassungAn ausDerStrafhaftEntlassen : Bool) : Folge :=
  Folge.wenn (Wertung.und
    (match anlassfallNachParagraph76 with
      | .besteht => .ja
      | .ausgeschlossen => .nein
      | _ => .offen)
    (Wertung.ofBool (decide (20 ≤ minderungProzent) && Datum.lt (dreiMonateNach anlassfall) minderungBis
      && dauertNachEntlassungAn && ausDerStrafhaftEntlassen)))

/-- § 79 Abs 1 Satz 2: Die Rente gebührt für die Dauer der Minderung um mindestens 20 v. H.
@key p79/abs1/satz2 -/
def renteGebuehrtWeiter (minderungProzent : Nat) : Folge := Folge.wenn (Wertung.ofBool (decide (20 ≤ minderungProzent)))

/-- § 79 Abs 2 mit § 205 Abs 2 ASVG: Die Jahresrente in Cent, nur bei Anspruch.
@key p79/abs2 -/
def jahresrenteBeiAnspruch (anspruch : Folge) (bemessungsgrundlageCent minderungProzent : Nat) : Option Nat :=
  if anspruch = .besteht then some (jahresrente bemessungsgrundlageCent minderungProzent) else none

/-! ## § 80: Anzeigepflicht -/

/-- § 80 Abs 2: Änderungen der maßgebenden Verhältnisse und des Wohnsitzes sind binnen zwei Wochen dem Justizministerium anzuzeigen. Ob ein freier Tag am Ende zählt, wie bei § 33 Abs 2 AVG und Art 5 gerechnet. Bei Änderungen vor dem 1. Jänner 2000 keine Antwort: Die Tagesrechnung des Projekts beginnt dort.
@key p80/abs2 -/
def anzeigeRechtzeitig (aenderung angezeigt : Datum) : Option Wertung :=
  if Datum.lt aenderung ⟨2000, 1, 1⟩ then none
  else some (AustrianLawLean.Grundlagen.Fristende.rechtzeitigAvgOderArt5 (Datum.plusTage aenderung 14) angezeigt)

/-! ## § 81: Bemessungsgrundlage -/

/-- Wofür bemessen wird; § 181 Abs 2 ASVG unterscheidet danach. -/
inductive Bemessungsfall where
  /-- Versehrtenrente an Schwerversehrte (§ 205 Abs 4 ASVG) oder Witwen(Witwer)rente. -/
  | schwerversehrtOderWitwe
  | uebrige
  deriving DecidableEq, Repr

/-- Betrag mit beiden Rundungen in Cent. -/
structure Spanne where
  unten : Nat
  oben : Nat
  deriving DecidableEq, Repr

/-- § 181 Abs 2 ASVG: der valorisierte Jahresbetrag in Cent; andere Jahre als 2025 und 2026 nicht erfasst. -/
def betragNachParagraph181 (jahr : Nat) : Bemessungsfall → Option Nat
  | .schwerversehrtOderWitwe => if jahr = 2025 then some 1660920 else if jahr = 2026 then some 1705765 else none
  | .uebrige => if jahr = 2025 then some 830397 else if jahr = 2026 then some 852818 else none

/-- § 81: Das Eineinhalbfache.
@key p81/t1 -/
def bemessungsgrundlage (jahr : Nat) (fall : Bemessungsfall) : Option Spanne :=
  (betragNachParagraph181 jahr fall).map (fun b => ⟨b * 3 / 2, (b * 3 + 1) / 2⟩)

/-! ## § 82: Anpassung -/

/-- § 82 Satz 1: Ab 1. Jänner des Jahres wird die Rente mit dem Anpassungsfaktor (in Tausendsteln) vervielfacht; nach § 108g ASVG dem Sinne nach nur, wenn der Versicherungsfall vor diesem Jahr lag.
@key p82/t1/satz1 -/
def anpassung (renteCent faktorTausendstel anlassfallJahr anpassungsJahr : Nat) : Spanne :=
  if anlassfallJahr < anpassungsJahr then ⟨renteCent * faktorTausendstel / 1000, (renteCent * faktorTausendstel + 999) / 1000⟩
  else ⟨renteCent, renteCent⟩

/-! ## Grenzfälle -/

/-- § 79: 20 v. H., drei Monate, Entlassung. -/
theorem stvgUnfallrenteGrenzen :
    anspruchAufRente .besteht 20 ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ true true = .besteht
      ∧ anspruchAufRente .besteht 19 ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ true true = .ausgeschlossen
      ∧ anspruchAufRente .besteht 20 ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ true true = .ausgeschlossen
      ∧ anspruchAufRente .besteht 20 ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ false true = .ausgeschlossen
      ∧ anspruchAufRente .besteht 20 ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ true false = .ausgeschlossen
      ∧ anspruchAufRente .ausgeschlossen 20 ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ true true = .ausgeschlossen
      ∧ anspruchAufRente .offen 20 ⟨2027, 1, 10⟩ ⟨2027, 4, 11⟩ true true = .offen
      ∧ renteGebuehrtWeiter 20 = .besteht ∧ renteGebuehrtWeiter 19 = .ausgeschlossen
      ∧ jahresrenteBeiAnspruch .besteht 1500000 100 = some 1000000 ∧ jahresrenteBeiAnspruch .ausgeschlossen 1500000 100 = none := by decide +kernel

/-- § 80 Abs 2 und § 81: die zwei Wochen auf den Tag, beide Beträge, beide Rundungen. -/
theorem stvgBemessungsgrundlageGrenzen :
    anzeigeRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 19⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 20⟩ = some .nein
      ∧ anzeigeRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = none ∧ anzeigeRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 1, 14⟩ = some .ja
      ∧ bemessungsgrundlage 2026 .uebrige = some ⟨1279227, 1279227⟩ ∧ bemessungsgrundlage 2026 .schwerversehrtOderWitwe = some ⟨2558647, 2558648⟩
      ∧ bemessungsgrundlage 2025 .uebrige = some ⟨1245595, 1245596⟩ ∧ bemessungsgrundlage 2025 .schwerversehrtOderWitwe = some ⟨2491380, 2491380⟩
      ∧ bemessungsgrundlage 2027 .uebrige = none ∧ bemessungsgrundlage 2024 .schwerversehrtOderWitwe = none := by decide +kernel

/-- § 82: Anpassung nur für ältere Versicherungsfälle, beide Rundungen. -/
theorem stvgRentenAnpassungGrenzen :
    anpassung 100000 1027 2026 2027 = ⟨102700, 102700⟩ ∧ anpassung 100001 1027 2026 2027 = ⟨102701, 102702⟩
      ∧ anpassung 963 1027 2026 2027 = ⟨989, 990⟩
      ∧ anpassung 100000 1027 2027 2027 = ⟨100000, 100000⟩ := by decide

end AustrianLawLean.StVG.Unfallrente
