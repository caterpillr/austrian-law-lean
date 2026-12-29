import AustrianLawLean.ASVG.VersicherungsfallPension223
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bemessungs- und Beitragsgrundlagen der Pensionsversicherung, Wanderversicherung (§§ 241 bis 247a, 251, 251a ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 241 (`NOR12093743`), § 242
(`NOR40060054`), § 243 (`NOR40211081`), § 244 (`NOR40021978`), § 245 (`NOR40034257`), § 246 (`NOR12115905`), § 247 (`NOR40196110`), § 247a (`NOR40080728`),
§ 251 (`NOR40021981`), § 251a (`NOR40147017`).

Diese Regeln gehören zur Bemessung nach dem alten System; wer ab 1. Jänner 1955 geboren ist, hat ein Pensionskonto nach dem APG
(`APG.Pensionskonto`), und für diese Jahrgänge bestimmt das Konto die Höhe. § 251a (Versicherungsmonate auch nach GSVG und BSVG) ordnet
nur die Träger zu und steht als Rahmen.

Zitate:
* **§ 241 ASVG:** „Läßt sich eine Bemessungsgrundlage nach § 238 Abs. 1 nicht ermitteln, so ist die Bemessungsgrundlage gleich einem
  Vierzehntel der Bemessungsgrundlage, die für die Leistungen der Unfallversicherung gilt“
* **§ 242 Abs 2 ASVG:** „Im Falle einer durchlaufenden Versicherung ist ein voller Kalendermonat jedenfalls mit 30 Tagen zu zählen“
* **§ 242 Abs 5 ASVG:** „ist bei der Ermittlung der Jahresbeitragsgrundlage gemäß Abs. 3 die Tagesbeitragsgrundlage mit 30 zu vervielfachen.“
* **§ 242 Abs 7 ASVG:** „Die monatliche Gesamtbeitragsgrundlage darf den 35fachen Betrag der im jeweiligen Beitragsjahr geltenden bzw. in
  Geltung gestandenen Höchstbeitragsgrundlage in der Pensionsversicherung nicht übersteigen.“
* **§ 242 Abs 11 ASVG:** „gilt die jeweils höhere Höchstbeitragsgrundlage für das ganze Jahr.“
* **§ 243 Abs 2 ASVG:** „ist eine Beitragsgrundlage nicht festzustellen.“
* **§ 247 ASVG:** „Versicherungszeiten festzustellen, wenn dies der (die) Versicherte beantragt.“ „wenn die versicherte Person dies frühestens
  zehn Jahre vor Vollendung des Anfallsalters“ „beantragt und auf Grund der bisher erworbenen Versicherungsmonate anzunehmen ist“
* **§ 247a ASVG:** „infolge eines wesentlichen Irrtums über den Sachverhalt oder eines offenkundigen Versehens zum Nachteil des Versicherten
  unrichtig war, so ist mit Wirkung vom Tage der Auswirkung des Irrtums oder Versehens der gesetzliche Zustand herzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 241 bis 251a nicht abgefragt.

## Annahmen

* Beträge in Cent; Divisionen werden nicht gerundet (das regelt der Text nicht), sondern als Bruch aus Zähler und Nenner geführt.
* Die Höchstbeitragsgrundlage (je Tag) ist Eingabe.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p242/abs2/satz1: Zwischenüberschrift der Aufzählung.
* @nicht-modelliert 10008147/p242/abs2/z4/satz1: Aufwertungsfaktoren für Beitragsgrundlagen vor 1956, Rechenvorschrift für alte Zeiten.
* @nicht-modelliert 10008147/p242/abs2/z4/lita: Aufwertungsfaktoren für Beitragsgrundlagen vor 1956, Rechenvorschrift für alte Zeiten.
* @nicht-modelliert 10008147/p242/abs2/z4/litb: Aufwertungsfaktoren für Beitragsgrundlagen vor 1956, Rechenvorschrift für alte Zeiten.
* @nicht-modelliert 10008147/p242/abs2/z4/s1: Aufwertungsfaktoren für Beitragsgrundlagen vor 1956, Rechenvorschrift für alte Zeiten.
* @nicht-modelliert 10008147/p242/abs6/satz3: Faktoren für Beitragsgrundlagen vor 1971 nach dem BSVG, alte Zeiten.
* @nicht-modelliert 10008147/p242/abs6/satz4: Faktoren für Beitragsgrundlagen vor 1971 nach dem BSVG, alte Zeiten.
* @nicht-modelliert 10008147/p242/abs8: Entsprechende Anwendung auf freiwillige Versicherung; Rechenweg wie oben.
* @nicht-modelliert 10008147/p242/abs10: Definition des Beitragsjahres.
* @nicht-modelliert 10008147/p243/abs1/satz1: Zuordnungskatalog, welche Beitragsgrundlage nach welcher Versicherungszeit gilt.
* @nicht-modelliert 10008147/p243/abs1/z1: Zuordnungskatalog, welche Beitragsgrundlage nach welcher Versicherungszeit gilt.
* @nicht-modelliert 10008147/p243/abs1/z2/satz1: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/lita: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/litb: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/litc: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/litd: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/lite/satz1: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/lite/satz2: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/litf: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/litg: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p243/abs1/z2/lith: Beitragsgrundlagen für Zeiten vor 1956 und Sonderfälle, Katalog alter Zeiten.
* @nicht-modelliert 10008147/p244/abs1/satz1: Festsetzung der Beitragsgrundlagen für Zeiten vor 1956 und Sonderzahlungen alter Zeiten.
* @nicht-modelliert 10008147/p244/abs1/satz2: Festsetzung der Beitragsgrundlagen für Zeiten vor 1956 und Sonderzahlungen alter Zeiten.
* @nicht-modelliert 10008147/p244/abs2: Festsetzung der Beitragsgrundlagen für Zeiten vor 1956 und Sonderzahlungen alter Zeiten.
* @nicht-modelliert 10008147/p244/abs3/satz1: Festsetzung der Beitragsgrundlagen für Zeiten vor 1956 und Sonderzahlungen alter Zeiten.
* @nicht-modelliert 10008147/p244/abs3/satz2: Festsetzung der Beitragsgrundlagen für Zeiten vor 1956 und Sonderzahlungen alter Zeiten.
* @nicht-modelliert 10008147/p245/abs1/satz1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs1/satz2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs3/satz1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs3/satz2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs4/satz1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs4/satz2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs5: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs6/satz1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs6/satz2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs6/satz3: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs7/satz1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs7/z1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs7/z2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs7/s1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs8/satz1: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p245/abs8/satz2: Leistungszugehörigkeit zwischen den Zweigen der Pensionsversicherung, Zuordnung zwischen den Trägern.
* @nicht-modelliert 10008147/p246/t1/satz1: Zuständigkeit der Versicherungsträger.
* @nicht-modelliert 10008147/p246/t1/satz2: Zuständigkeit der Versicherungsträger.
* @nicht-modelliert 10008147/p251/t1/satz1: Nachentrichtete Beiträge aus Auswanderungsfällen (§ 500 ff), Sonderrecht alter Zeiten.
* @nicht-modelliert 10008147/p251/abs4/satz1: Nachentrichtete Beiträge aus Auswanderungsfällen (§ 500 ff), Sonderrecht alter Zeiten.
* @nicht-modelliert 10008147/p251/abs4/satz2: Nachentrichtete Beiträge aus Auswanderungsfällen (§ 500 ff), Sonderrecht alter Zeiten.
* @nicht-modelliert 10008147/p251/abs5: Nachentrichtete Beiträge aus Auswanderungsfällen (§ 500 ff), Sonderrecht alter Zeiten.
* @nicht-modelliert 10008147/p251a/abs1/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs1/satz2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs3/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs3/satz2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs3/satz3: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/lita: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich3: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich4: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich5: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich6: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich7: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich8/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/strich8/satz2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs4/litb/s1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs5: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs6/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs6/lita: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs6/litb: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs6/s1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs7/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs7/satz2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs8/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs8/z1/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs8/z1/satz2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs8/z1/satz3: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs8/z2/satz1: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.
* @nicht-modelliert 10008147/p251a/abs8/z2/satz2: Wanderversicherung zwischen ASVG, GSVG und BSVG: Zuordnung zwischen den Trägern und Zusammenrechnung, nur als Rahmen.-/

-- Modultabelle: §§ 241 bis 247a, 251, 251a ASVG (Beitragsgrundlagen, Höchstbeträge, Berichtigung) | `asvg_hoechstbetrag_35fach`, `asvg_berichtigung_voraussetzungen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Bemessungsgrundlage242

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein nicht gerundeter Bruch aus Zähler (Cent) und Nenner. -/
structure Bruch where
  zaehler : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- § 241: Lässt sich die Bemessungsgrundlage nach § 238 Abs 1 nicht ermitteln, ein Vierzehntel der Unfallversicherungsgrundlage
    (`unfall` samt den Erhöhungen nach § 180).
    @key 10008147/p241/t1 -/
def bemessungsgrundlage : Option Nat → Nat → Bruch
  | some b, _ => ⟨b, 1⟩
  | none, unfall => ⟨unfall, 14⟩

theorem asvg_ersatz_vierzehntel :
    bemessungsgrundlage none 1400 = ⟨1400, 14⟩ ∧ bemessungsgrundlage (some 500) 1400 = ⟨500, 1⟩ := by decide

/-- § 242 Abs 2 Z 3: Bei durchlaufender Versicherung zählt ein voller Kalendermonat mit 30 Tagen.
    @key 10008147/p242/abs2/z3 -/
def beitragstageMonat (durchlaufendUndVoll : Bool) (kalendertage : Nat) : Nat :=
  if durchlaufendUndVoll then 30 else kalendertage

theorem asvg_monat_30_tage :
    beitragstageMonat true 31 = 30 ∧ beitragstageMonat true 28 = 30 ∧ beitragstageMonat false 31 = 31 := by decide

/-- § 242 Abs 2 Z 1 und 2: Tagesbeitragsgrundlage des Beitragsjahres ohne Tage und Grundlagen mit Teilentgelt oder Beihilfe
    (Krankheit, Mutterschaft, Arbeitsmarktförderung).
    @key 10008147/p242/abs2/z1
    @key 10008147/p242/abs2/z2 -/
def tagesbeitragsgrundlage (summe teilentgeltSumme tage teilentgeltTage : Nat) : Bruch :=
  ⟨summe - teilentgeltSumme, tage - teilentgeltTage⟩

theorem asvg_teilentgelt_bleibt_ausser_betracht :
    tagesbeitragsgrundlage 3600 600 360 60 = ⟨3000, 300⟩ ∧ tagesbeitragsgrundlage 3600 0 360 0 = ⟨3600, 360⟩ := by decide

/-- § 242 Abs 4 Satz 2: Die Tagesbeitragsgrundlage wird mit der Höchstbeitragsgrundlage (je Tag) begrenzt.
    @key 10008147/p242/abs4/satz2 -/
def begrenzt (tages hoechstJeTag : Nat) : Nat := min tages hoechstJeTag

theorem asvg_tagesgrundlage_deckel : begrenzt 200 150 = 150 ∧ begrenzt 100 150 = 100 := by decide

/-- § 242 Abs 11: Ändert sich die Höchstbeitragsgrundlage unterjährig, gilt für das ganze Jahr die höhere.
    @key 10008147/p242/abs11 -/
def hoechstImJahr (vorher nachher : Nat) : Nat := max vorher nachher

theorem asvg_hoehere_hoechstgrundlage : hoechstImJahr 100 120 = 120 ∧ hoechstImJahr 120 100 = 120 := by decide

/-- § 242 Abs 3 und 4 Satz 1 und 3: Jahresbeitragsgrundlage: Tagesbeitragsgrundlage mal Beitragstage (bei Versicherungszeiten ohne
    Beitragszeiten die Versicherungstage, in Monaten mit neutralen Zeiten auch deren Tage).
    @key 10008147/p242/abs3
    @key 10008147/p242/abs4/satz1
    @key 10008147/p242/abs4/satz3 -/
def jahresgrundlage (tages : Bruch) (beitragsUndVersicherungstage : Nat) : Bruch :=
  ⟨tages.zaehler * beitragsUndVersicherungstage, tages.nenner⟩

theorem asvg_jahresgrundlage : jahresgrundlage ⟨3000, 300⟩ 360 = ⟨1080000, 300⟩ ∧ jahresgrundlage ⟨100, 1⟩ 0 = ⟨0, 1⟩ := by decide

/-- § 242 Abs 5: Der Monat unmittelbar vor dem Stichtag bleibt außer Betracht; die Grundlage wird dann im Verhältnis aller Monate zu
    den berücksichtigten erhöht. Gibt es im Jahr nur diesen Monat, gilt die Tagesbeitragsgrundlage mal 30.
    @key 10008147/p242/abs5/satz1
    @key 10008147/p242/abs5/satz2
    @key 10008147/p242/abs5/satz3 -/
def jahresgrundlageStichtagsjahr (tages : Bruch) (tageOhneVormonat monate : Nat) : Option Bruch :=
  if monate = 0 then none
  else if monate = 1 then some ⟨tages.zaehler * 30, tages.nenner⟩
  else some ⟨tages.zaehler * tageOhneVormonat * monate, tages.nenner * (monate - 1)⟩

theorem asvg_vormonat_ausser_betracht :
    jahresgrundlageStichtagsjahr ⟨100, 1⟩ 60 3 = some ⟨18000, 2⟩ ∧ jahresgrundlageStichtagsjahr ⟨100, 1⟩ 0 1 = some ⟨3000, 1⟩ ∧
    jahresgrundlageStichtagsjahr ⟨100, 1⟩ 0 0 = none := by decide

/-- § 242 Abs 6 Satz 1 und 2: Sonderzahlungen bis zum Höchstbetrag nach § 54 Abs 1 und die Grundlagen nach § 127c GSVG, § 118c BSVG
    kommen dazu.
    @key 10008147/p242/abs6/satz1
    @key 10008147/p242/abs6/satz2 -/
def mitSonderzahlungen (jahresgrundlageCent sonderzahlungen hoechstbetragSonderzahlung weitereGrundlagen : Nat) : Nat :=
  jahresgrundlageCent + min sonderzahlungen hoechstbetragSonderzahlung + weitereGrundlagen

theorem asvg_sonderzahlung_deckel :
    mitSonderzahlungen 1000 500 300 0 = 1300 ∧ mitSonderzahlungen 1000 200 300 50 = 1250 := by decide

/-- § 242 Abs 7: Monatliche Gesamtbeitragsgrundlage: Jahressumme durch die Zahl der Beitragsmonate, höchstens das 35fache der
    Höchstbeitragsgrundlage je Tag.
    @key 10008147/p242/abs7/satz1
    @key 10008147/p242/abs7/satz2 -/
def gesamtgrundlage (jahressumme beitragsmonate hoechstJeTag : Nat) : Option Bruch :=
  if beitragsmonate = 0 then none
  else if jahressumme ≤ 35 * hoechstJeTag * beitragsmonate then some ⟨jahressumme, beitragsmonate⟩ else some ⟨35 * hoechstJeTag, 1⟩

theorem asvg_hoechstbetrag_35fach :
    gesamtgrundlage 42000 12 100 = some ⟨42000, 12⟩ ∧ gesamtgrundlage 42001 12 100 = some ⟨3500, 1⟩ ∧
    gesamtgrundlage 42000 0 100 = none := by decide

/-- § 242 Abs 1 und 9: Aufwertung der monatlichen Gesamtbeitragsgrundlage mit dem am Stichtag geltenden Faktor (in Tausendsteln,
    Eingabe).
    @key 10008147/p242/abs1
    @key 10008147/p242/abs9 -/
def aufgewertet (monatlich : Bruch) (faktorTausendstel : Nat) : Bruch :=
  ⟨monatlich.zaehler * faktorTausendstel, monatlich.nenner * 1000⟩

theorem asvg_aufwertung : aufgewertet ⟨42000, 12⟩ 1100 = ⟨46200000, 12000⟩ := by decide

/-- Die Versicherungszeit, für die eine Beitragsgrundlage gefragt ist (§ 243 Abs 2). -/
inductive Zeitart where
  /-- Zeit nach § 226 Abs 2 lit c. -/
  | p226Abs2litc
  /-- Zeit der freiwilligen Versicherung nach § 229b. -/
  | freiwillig229b
  | andere
  deriving DecidableEq, Repr

/-- § 243 Abs 2: Für die beiden genannten Zeiten ist keine Beitragsgrundlage festzustellen; die übrigen regelt Abs 1 (nicht
    modelliert).
    @key 10008147/p243/abs2 -/
def beitragsgrundlageFestzustellen : Zeitart → Wertung
  | .andere => offen
  | _ => nein

theorem asvg_keine_grundlage_229b :
    beitragsgrundlageFestzustellen .freiwillig229b = nein ∧ beitragsgrundlageFestzustellen .p226Abs2litc = nein ∧
    beitragsgrundlageFestzustellen .andere = offen := by decide

/-- § 247 Abs 1: Stichtag, zu dem die Versicherungszeiten auf Antrag festzustellen sind (§ 223 Abs 2 entsprechend); `none`, solange
    kein Antrag gestellt ist oder der Stichtag nicht bestimmt werden kann.
    @key 10008147/p247/abs1/satz1
    @key 10008147/p247/abs1/satz2 -/
def feststellungStichtag (antrag : Option Grundlagen.Datum) : Option Grundlagen.Datum :=
  antrag.bind (fun t => VersicherungsfallPension223.stichtag (.antragAlterOderMinderung t))

theorem asvg_feststellung_stichtag :
    feststellungStichtag none = none ∧ feststellungStichtag (some ⟨2027, 3, 2⟩) = some ⟨2027, 4, 1⟩ := by decide

/-- § 247 Abs 2: Schwerarbeitszeiten sind auf Antrag festzustellen, der frühestens zehn Jahre vor der Vollendung des Anfallsalters
    (§ 607 Abs 12 ASVG oder frühestmöglich nach § 4 Abs 3 APG, `anfallsalterVollendet`) gestellt wird, wenn anzunehmen ist, dass die
    Voraussetzungen vor dem Regelpensionsalter erfüllt werden (`prognose`).
    @key 10008147/p247/abs2 -/
def schwerarbeitFeststellen (antrag anfallsalterVollendet : Grundlagen.Datum) (prognose : Wertung) : Wertung :=
  und (ofBool (anfallsalterVollendet.le (antrag.plusJahre 10))) prognose

theorem asvg_schwerarbeit_zehn_jahre :
    schwerarbeitFeststellen ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ ja = ja ∧ schwerarbeitFeststellen ⟨2027, 2, 28⟩ ⟨2037, 3, 1⟩ ja = nein ∧
    schwerarbeitFeststellen ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ nein = nein ∧ schwerarbeitFeststellen ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ offen = offen := by
  decide

/-- § 247a: Berichtigung einer bescheidmäßig festgestellten Versicherungs- und Schwerarbeitszeit: nur bei wesentlichem Irrtum über den
    Sachverhalt oder offenkundigem Versehen (Bewertungen) und zum Nachteil; Wirkung ab der Auswirkung des Fehlers.
    @key 10008147/p247a/t1 -/
def berichtigen (bescheidFestgestellt : Bool) (irrtumWesentlich versehenOffenkundig : Wertung) (zumNachteil : Bool) : Wertung :=
  und (ofBool (bescheidFestgestellt && zumNachteil)) (oder irrtumWesentlich versehenOffenkundig)

theorem asvg_berichtigung_voraussetzungen :
    berichtigen true ja nein true = ja ∧ berichtigen true nein ja true = ja ∧ berichtigen true nein nein true = nein ∧
    berichtigen true ja ja false = nein ∧ berichtigen false ja ja true = nein ∧ berichtigen true offen nein true = offen := by decide

end AustrianLawLean.ASVG.Bemessungsgrundlage242
