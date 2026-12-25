import AustrianLawLean.AktG.Vermoegensuebertragung235

/-!
# Gewinngemeinschaft, Betriebspacht und Betriebsüberlassung (§ 238 AktG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 238 (`NOR40109399`), seit 1. August 2009; die Vorfassung `NOR12027483` (Stand 31. Juli 2009) wurde gelesen und stimmt im Wortlaut überein. Für die Zeit davor antwortet das Modul nicht (`none`).

Zitate:
* **§ 238 AktG:**
  * § 238 Abs 1: „Ein Vertrag, durch den sich eine Aktiengesellschaft verpflichtet, an eine andere Person ihren Gewinn ganz oder teilweise abzuführen, bedarf zu seiner Wirksamkeit der Zustimmung der Hauptversammlung, wenn die Gesellschaft nach diesem Vertrag allein oder in Zusammenhang mit anderen Verträgen mehr als drei Viertel ihres gesamten Gewinns abzuführen hat.“
  * § 238 Abs 2: „Der Zustimmung der Hauptversammlung bedarf auch ein Vertrag, durch den eine Aktiengesellschaft einem anderen den Betrieb ihres Unternehmens verpachtet oder sonst überläßt oder in dem sie ihr Unternehmen für Rechnung eines anderen zu führen übernimmt.“
  * § 238 Abs 3 Satz 1: „Die Beschlüsse bedürfen einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 238 Abs 3 Satz 2: „Die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz: Rechtssätze zu § 238 (3, alle gelesen), Suchworte ‚Gewinnabführungsvertrag‘ (Rechtssätze 0, Entscheidungstexte 10) und ‚Betriebspachtvertrag Hauptversammlung‘ (je 0). Die Treffer mit einem Beherrschungs- und Gewinnabführungsvertrag (8 Ob 81/25g, 8 Ob 114/26m) betreffen Verträge ausländischen Rechts und nicht § 238. VwGH und VfGH: nicht abgefragt.

* § 238, OGH **RS0113709** (`ECLI:AT:OGH0002:2000:RS0113709`, 8Ob327/99t): »Im AktG ist ausdrücklich normiert, dass nur die im Gesetz ausdrücklich genannten Rechtsgeschäfte, wie zum Beispiel Verschmelzungsverträge, Verpachtung eines Unternehmens, Gewinngemeinschaften etc, ohne Zustimmung der Hauptversammlung unwirksam sind.« Gerechnet (`wirksam238`, Sicht `rechtsprechung`).
* § 238, OGH **RS0112182** und **RS0112183** (`ECLI:AT:OGH0002:1999:RS0112182`, 6Ob86/99m): betreffen den Ergebnisabführungsvertrag einer GmbH (Notariatsform, Kündigung). Nicht auf § 238 gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zu seiner Wirksamkeit‘:** Nur Abs 1 sagt das ausdrücklich; Abs 2 sagt ‚bedarf auch‘. Ob auch dort der Vertrag ohne Zustimmung unwirksam ist, ist nach dem Wortlaut `offen`; nach RS0113709 (auch zur Verpachtung) ja (`wirksam238`).

## Befunde

* **Gewinnabführung (`gewinnabfuehrung238`):** Gibt die Gesellschaft allein oder zusammen mit anderen Verträgen **mehr als** drei Viertel ihres gesamten Gewinns ab, muss die Hauptversammlung zustimmen. Genau drei Viertel reichen nicht.
* **Pacht und Überlassung (`ueberlassung238`):** Wer den Betrieb verpachtet, überlässt oder für fremde Rechnung führt, braucht die Zustimmung ohne Schwelle.
* **Mehrheit (`beschluss238`):** Drei Viertel des vertretenen Kapitals, nur vergrößerbar, wie nach § 237.

**Annahmen:** (1) Der gesamte Gewinn und die abzuführenden Teile sind als Beträge in Cent derselben Rechnungsperiode angegeben; wie der Gewinn ermittelt wird, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 238 AktG, OGH RS0113709 | `gewinnabfuehrung238_grenze`, `wirksam238_sichten`, `beschluss238_wie_237`

namespace AustrianLawLean.AktG.Gewinngemeinschaft238

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.GruenderFirma (seit)
open AustrianLawLean.AktG.Kapitalerhoehung149 (Kapitalmehrheit)
open AustrianLawLean.AktG.Vermoegensuebertragung235 (ab236 beschluss237)

/-- **§ 238 Abs 1:** Muss die Hauptversammlung dem Gewinnabführungsvertrag zustimmen? Wenn die Gesellschaft nach diesem Vertrag (`diesesCent`) allein oder
    in Zusammenhang mit anderen Verträgen (`andereCent`) **mehr als** drei Viertel ihres gesamten Gewinns abzuführen hat; sonst sagt Abs 1 nichts.
    Gewinn null oder mehr Abzuführendes als Gewinn: `none`.
    * @key p238/abs1 -/
def gewinnabfuehrung238 (tag : Datum) (diesesCent andereCent gesamtgewinnCent : Nat) : Option (Option Ausgang) :=
  seit ab236 tag (if gesamtgewinnCent = 0 || gesamtgewinnCent < diesesCent + andereCent then none
    else some (if 3 * gesamtgewinnCent < 4 * (diesesCent + andereCent) then .besteht else .nichtGeregelt))

/-- Verträge des § 238 Abs 2 (und andere). -/
inductive Ueberlassung238 where
  | verpachtung
  | sonstigeUeberlassung
  | fuehrungFuerRechnungEinesAnderen
  | anderer
  deriving DecidableEq, Repr

/-- **§ 238 Abs 2:** Bedarf der Vertrag der Zustimmung? Verpachtung, sonstige Überlassung des Betriebs und die Führung für Rechnung eines anderen ja,
    ohne Schwelle; andere Verträge sagt Abs 2 nicht.
    * @key p238/abs2 -/
def ueberlassung238 (tag : Datum) (v : Ueberlassung238) : Option Ausgang :=
  seit ab236 tag (match v with | .anderer => .nichtGeregelt | _ => .besteht)

/-- Welcher Absatz die Zustimmung verlangt. -/
inductive Absatz238 where
  | eins
  | zwei
  deriving DecidableEq, Repr

/-- Wortlaut oder Rechtsprechung. -/
inductive Sicht238 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 238 Abs 1 und 2:** Ist der Vertrag ohne Zustimmung unwirksam? Nach Abs 1 ja (‚zu seiner Wirksamkeit‘); nach Abs 2 nennt der Wortlaut die Folge
    nicht (`offen`), nach RS0113709 ja. Mit Zustimmung sagt das nichts.
    * @key p238/abs1
    * @key p238/abs2 -/
def wirksam238 (tag : Datum) (s : Sicht238) (a : Absatz238) (zugestimmt : Bool) : Option Ausgang :=
  seit ab236 tag (if zugestimmt then .nichtGeregelt
    else match a, s with
      | .eins, _ => .ausgeschlossen
      | .zwei, .wortlaut => .offen
      | .zwei, .rechtsprechung => .ausgeschlossen)

/-- **§ 238 Abs 3:** Ist der Zustimmungsbeschluss gefasst? Dieselbe Regel wie nach § 237 Abs 1 (`Vermoegensuebertragung235.beschluss237`): drei Viertel
    des vertretenen Kapitals, nur vergrößerbar.
    * @key p238/abs3/satz1
    * @key p238/abs3/satz2 -/
def beschluss238 (tag : Datum) (satzung : Kapitalmehrheit) (ja nein jaKapital vertreten : Nat) (weitereErfordernisse : Wertung) : Option (Option Wertung) :=
  beschluss237 tag satzung ja nein jaKapital vertreten weitereErfordernisse

/-! ## Sätze -/

/-- Genau drei Viertel genügen nicht, ein Cent mehr schon; andere Verträge zählen mit. -/
theorem gewinnabfuehrung238_grenze :
    gewinnabfuehrung238 ⟨2026, 1, 1⟩ 7500 0 10000 = some (some .nichtGeregelt) ∧ gewinnabfuehrung238 ⟨2026, 1, 1⟩ 7501 0 10000 = some (some .besteht) ∧
      gewinnabfuehrung238 ⟨2026, 1, 1⟩ 4000 3501 10000 = some (some .besteht) ∧ gewinnabfuehrung238 ⟨2026, 1, 1⟩ 4000 3500 10000 = some (some .nichtGeregelt) ∧
      gewinnabfuehrung238 ⟨2026, 1, 1⟩ 1 0 0 = some none ∧ gewinnabfuehrung238 ⟨2026, 1, 1⟩ 9000 2000 10000 = some none ∧
      gewinnabfuehrung238 ⟨2009, 7, 31⟩ 7501 0 10000 = none ∧
      ueberlassung238 ⟨2026, 1, 1⟩ .verpachtung = some .besteht ∧ ueberlassung238 ⟨2026, 1, 1⟩ .sonstigeUeberlassung = some .besteht ∧
      ueberlassung238 ⟨2026, 1, 1⟩ .fuehrungFuerRechnungEinesAnderen = some .besteht ∧ ueberlassung238 ⟨2026, 1, 1⟩ .anderer = some .nichtGeregelt := by decide

/-- Die Wirkung fehlender Zustimmung: in Abs 1 immer, in Abs 2 nur nach der Rechtsprechung. -/
theorem wirksam238_sichten :
    wirksam238 ⟨2026, 1, 1⟩ .wortlaut .eins false = some .ausgeschlossen ∧ wirksam238 ⟨2026, 1, 1⟩ .wortlaut .zwei false = some .offen ∧
      wirksam238 ⟨2026, 1, 1⟩ .rechtsprechung .zwei false = some .ausgeschlossen ∧ wirksam238 ⟨2026, 1, 1⟩ .rechtsprechung .zwei true = some .nichtGeregelt := by decide

/-- Die Mehrheit ist die des § 237; drei Viertel des Kapitals genügen, weniger nicht. -/
theorem beschluss238_wie_237 (tag : Datum) (s : Kapitalmehrheit) (j n jk v : Nat) (w : Wertung) :
    beschluss238 tag s j n jk v w = beschluss237 tag s j n jk v w ∧
      beschluss238 ⟨2026, 1, 1⟩ .gesetzlich 2 1 75 100 .ja = some (some .ja) ∧ beschluss238 ⟨2026, 1, 1⟩ .gesetzlich 2 1 74 100 .ja = some (some .nein) :=
  ⟨rfl, by decide, by decide⟩

/-- Die Abführung des ganzen Gewinns liegt über der Schwelle; ohne Gewinn oder bei mehr als dem ganzen keine Antwort. -/
theorem gewinnabfuehrung238_raender :
    gewinnabfuehrung238 ⟨2026, 1, 1⟩ 100 0 100 = some (some .besteht) ∧ gewinnabfuehrung238 ⟨2026, 1, 1⟩ 0 0 0 = some none ∧
      gewinnabfuehrung238 ⟨2026, 1, 1⟩ 1 0 1 = some (some .besteht) ∧ gewinnabfuehrung238 ⟨2026, 1, 1⟩ 101 0 100 = some none := by decide

end AustrianLawLean.AktG.Gewinngemeinschaft238
