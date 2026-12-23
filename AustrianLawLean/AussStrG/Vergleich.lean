import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Vergleich204
import AustrianLawLean.ZPO.TagsatzungAnberaumung
import AustrianLawLean.AussStrG.Geltung

/-!
# Gerichtlicher Vergleich (§ 30 AußStrG)

Vergleichsfähigkeit, Protokoll, Ausfertigungen (wie `ZPO.Vergleich204`), Vergleich in der Video-Tagsatzung (§ 132a Abs 3 ZPO, wie `ZPO.TagsatzungAnberaumung.vergleichErfordernisse`) und Vergleichsversuch vor Antragstellung.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 30 (`NOR40254136`).

Zitate:
* **§ 30 AußStrG:**
  * § 30 Abs 1: „Soweit die Parteien berechtigt sind, über Rechte zu verfügen, die Gegenstand eines gerichtlichen Verfahrens sein können, können sie darüber einen gerichtlichen Vergleich schließen.“
  * § 30 Abs 2 Satz 1: „Kommt ein Vergleich zustande, so ist dessen Inhalt zu protokollieren.“
  * § 30 Abs 2 Satz 2: „Den Parteien sind auf ihr Verlangen Ausfertigungen des Vergleichs zu erteilen.“
  * § 30 Abs 2 Satz 3: „§ 132a Abs. 3 ZPO gilt sinngemäß.“
  * § 30 Abs 3: „In Verfahren, die nur auf Antrag eingeleitet werden können, kann vor Antragstellung bei dem zuständigen Gericht die Ladung des Gegners zum Zweck eines Vergleichsversuchs beantragt werden.“

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 30, OGH **RS0032581** (`ECLI:AT:OGH0002:1983:RS0032581`, 3Ob50/83; 6Ob151/02b; 5Ob42/09a; 2009-09-01): »Ein gerichtlicher Vergleich muss nicht unbedingt einen Vergleich im Sinne des § 1380 ABGB enthalten.« Einordnung: nicht modelliert: Verhältnis zum Vergleich nach § 1380 ABGB.

## Annahmen

* Verfügungsbefugnis ist Wertung.

## Nicht modelliert

* **§ 209 Abs 3 Satz 2 und 3 ZPO** (Unterschriften, nach § 132a Abs 3 nicht anzuwenden).
* **Genehmigungsvorbehalte** anderer Vorschriften (Pflegschaft).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30 AußStrG, OGH RS0032581 (Vergleich) | `vergleich_ausstrg_beispiele`

namespace AustrianLawLean.AussStrG.Vergleich

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Vergleich204 (ausfertigungVergleichsprotokoll)
open AustrianLawLean.ZPO.TagsatzungAnberaumung (Vergleichstext Erfordernis vergleichErfordernisse)

/-- **§ 30 Abs 1** (seit 2005 wortgleich): Können die Parteien einen gerichtlichen Vergleich schließen? Soweit sie über die Rechte verfügen können. Ein
    Genehmigungsvorbehalt steht in § 30 nicht; er kann aus anderen Vorschriften folgen (nicht modelliert).
    * @key 20003047/p30/abs1 -/
def vergleichMoeglich (tag : Datum) (verfuegungsbefugt : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 30 1 tag (match verfuegungsbefugt with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-- **§ 30 Abs 2 Satz 1:** Ist der Inhalt zu protokollieren? Wenn ein Vergleich zustande kommt.
    * @key 20003047/p30/abs2/satz1 -/
def protokollieren (vergleichZustande : Bool) : Ausgang :=
  if vergleichZustande then .besteht else .nichtGeregelt

/-- **§ 30 Abs 2 Satz 2:** Sind Ausfertigungen zu erteilen? Den Parteien auf ihr Verlangen (wie `ZPO.Vergleich204.ausfertigungVergleichsprotokoll`).
    * @key 20003047/p30/abs2/satz2 -/
def ausfertigung (istPartei verlangt : Bool) : Ausgang := ausfertigungVergleichsprotokoll istPartei verlangt

/-- **§ 30 Abs 2 Satz 3** (ab 14. Juli 2023, § 207q): Welchen Stand haben die Erfordernisse eines Vergleichs in der nach § 18 Abs 2 anberaumten Video-Tagsatzung?
    § 132a Abs 3 ZPO sinngemäß: Text sichtbar, vorgelesen oder abgespielt, und der Wille der nicht anwesenden Parteien klar und deutlich (`ZPO.TagsatzungAnberaumung.vergleichErfordernisse`).
    * @key 20003047/p30/abs2/satz3 -/
def vergleichInVideotagsatzung (tag : Datum) (text : Vergleichstext) (willeKlarUndDeutlich : Wertung) : Option Erfordernis :=
  Geltung.nurGeltend 30 2 tag (vergleichErfordernisse .gerichtlich text willeKlarUndDeutlich)

/-- **§ 30 Abs 3:** Kann vor Antragstellung die Ladung des Gegners zum Vergleichsversuch beantragt werden? Nur bei Verfahren, die nur auf Antrag eingeleitet werden können,
    beim zuständigen Gericht.
    * @key 20003047/p30/abs3 -/
def vergleichsversuchVorAntrag (tag : Datum) (nurAufAntrag beimZustaendigenGericht : Bool) : Option Ausgang :=
  Geltung.nurGeltend 30 3 tag
    (if !nurAufAntrag then .nichtGeregelt else if beimZustaendigenGericht then .besteht else .ausgeschlossen)

theorem vergleich_ausstrg_beispiele :
    vergleichMoeglich ⟨2026, 3, 1⟩ .ja = some .besteht ∧ vergleichMoeglich ⟨2026, 3, 1⟩ .nein = some .ausgeschlossen ∧
    vergleichMoeglich ⟨2004, 12, 31⟩ .ja = none ∧ vergleichMoeglich ⟨2005, 1, 1⟩ .ja = some .besteht ∧ protokollieren true = .besteht ∧ protokollieren false = .nichtGeregelt ∧
    ausfertigung true true = .besteht ∧ ausfertigung true false = ausfertigungVergleichsprotokoll true false ∧
    vergleichsversuchVorAntrag ⟨2026, 3, 1⟩ true true = some .besteht ∧ vergleichsversuchVorAntrag ⟨2026, 3, 1⟩ true false = some .ausgeschlossen ∧
    vergleichsversuchVorAntrag ⟨2026, 3, 1⟩ false true = some .nichtGeregelt := by decide

theorem videovergleich_beispiele :
    vergleichInVideotagsatzung ⟨2026, 3, 1⟩ .vorgelesen .ja = some .erfuellt ∧ vergleichInVideotagsatzung ⟨2026, 3, 1⟩ .nicht .ja = some .nichtErfuellt ∧
    vergleichInVideotagsatzung ⟨2026, 3, 1⟩ .bildschirm .offen = some .offen ∧ vergleichInVideotagsatzung ⟨2023, 7, 13⟩ .bildschirm .ja = none ∧
    vergleichInVideotagsatzung ⟨2023, 7, 14⟩ .bildschirm .nein = some .nichtErfuellt := by decide

theorem fassung30_grenzen :
    vergleichsversuchVorAntrag ⟨2004, 12, 31⟩ true true = none ∧ vergleichsversuchVorAntrag ⟨2005, 1, 1⟩ true true = some .besteht := by decide

end AustrianLawLean.AussStrG.Vergleich
