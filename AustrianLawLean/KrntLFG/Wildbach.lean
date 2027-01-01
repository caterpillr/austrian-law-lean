import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landes-Forstgesetz 1979: Lagerung im Hochwasserbereich von Wildbächen (§ 4) und Strafe (§ 15)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Kärntner Landes-Forstgesetz 1979 – K-LFG, Gesetzesnummer `10000071`:
§ 4 (`LKT12000528`) und § 15 (`LKT12000539`), im RIS beide mit der Fassung vom 1. Oktober 1979 geführt und ohne spätere Fassung.
Der Geldstrafenbetrag in § 15 Abs 2 steht im RIS-Text in Euro; welche Änderung ihn eingeführt hat, ist im RIS nicht gefunden
(Fassungsgeschichte offen, siehe Annahmen).

## Geltungsbeginn

Für § 4 gilt der Wortlaut ab 1. Oktober 1979 (keine spätere Fassung gelistet). Der Höchstbetrag der Strafe gibt vor dem 1. Jänner 2002
`none`: ein Euro-Betrag kann nicht früher gegolten haben (Währungsumstellung); wann genau er eingeführt wurde, ist offen.

Zitate:
* **§ 4 Abs 1 K-LFG:** „Die Lagerung von Gegenständen – abgesehen von Holzlagerungen im Zuge von Bringungen (§ 58 Abs 3 Forstgesetz
  1975) –, durch die der Hochwasserabfluß eines Wildbaches beeinträchtigt wird, ist verboten.“
* **§ 4 Abs 2 K-LFG:** „Eine Beeinträchtigung im Sinne des Abs 1 liegt nicht vor, wenn durch die Lagerung unter Bedachtnahme auf die
  erfahrungsgemäßen Hochwasserstände und unter Berücksichtigung der Menge und des Zeitpunktes der Lagerung keine Verklausungen
  entstehen können und die Beschädigung von Ufern, Brücken, Schutz- und Regulierungsbauten ausgeschlossen erscheint.“
* **§ 15 Abs 1 K-LFG:** „Eine Verwaltungsübertretung begeht, wer a) gegen das Verbot des § 4 Abs 1 verstößt, b) die Bestimmungen des § 5 übertritt.“
* **§ 15 Abs 2 K-LFG:** „Verwaltungsübertretungen sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 7260 Euro zu bestrafen.“
* **§ 17 K-LFG (paraphrasiert; Wortlaut in der Gesamtfassung, nicht als Einzeldokument zitiert):** die Vollziehung der Abschnitte 1 und 2 und des § 15 ist Bundessache.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (RIS-Norm „ForstG Krnt 1979“, Vwgh 14 Treffer, Lvwg 2 Treffer). Zu § 4 und § 15 ist im gelesenen Text kein
Rechtssatz gefunden. Der Beschluss LVwG Kärnten 23. 6. 2023, KLVwG-110-111/4/2023 (`ECLI:AT:LVWGKA:2023:KLVwG.110.111.4.2023`), betrifft
den Auftrag nach § 6 Abs 2 (Übelstände im Wildbach); seine Normliste nennt auch § 4, der Text ist hier nicht verwertet. Zu § 4 und § 15 ist die Suche nach einzelnen Rechtssätzen nicht
vollständig abgeschlossen: das ist offen.

## Annahmen

* Die Verklausung und die Beschädigung sind Tatsachen oder Wertungen der Behörde (Eingaben, `Wertung`); das Modell setzt sie nicht.
* Der Betrag in § 15 Abs 2 gilt als Höchstbetrag („bis“) in Cent, so wie der RIS-Text ihn angibt (726 000 Cent). Die Umrechnung aus
  früheren Beträgen ist nicht geprüft.
* Die Lagerung ist ein Gegenstand im Sinne des § 4 Abs 1; ob es sich um eine Holzlagerung im Zuge einer Bringung handelt (nur diese ist ausgenommen), ist Eingabe.

## Lesarten

1. Die Holzlagerung im Zuge von Bringungen liegt außerhalb des Verbots (nicht nur außerhalb der Beeinträchtigung): das Ergebnis ist
   `nein`.
2. § 4 Abs 2 ist eine Ausnahme von der Beeinträchtigung: liegen beide Voraussetzungen vor (keine Verklausung und keine Beschädigung),
   „liegt nicht vor“ und das Verbot greift nicht. Sind sie offen, bleibt es offen.
3. § 15 Abs 1 lit a knüpft die Verwaltungsübertretung an das Verbot des § 4 Abs 1: das Modell übernimmt das Ergebnis des Verbots.
4. Nur das Verbot des § 4 Abs 1 ist hier mit § 15 Abs 1 lit a verbunden. Die Pflichten des § 5 (Holz im Wildbach, Abs 1 lit b
   von § 15) sind nicht modelliert.

## Nicht modelliert

* § 4 Abs 3 und 4 (Feststellung auf Antrag, Beseitigung durch Bescheid mit Frist): Verfahren und Ermessen der Behörde.
* § 5 (Pflichten zur Räumung, Abs 1 und 3), § 6 bis § 10 (Gemeinde, Erkundung, Kosten), § 15 Abs 1 lit b (Verstoß gegen § 5).
* § 17 (Bundessache): die Zuständigkeit der Bezirksverwaltungsbehörde ist nur erwähnt, nicht als Regel gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 15 K-LFG (Lagerung im Hochwasserbereich von Wildbächen, Verbot und Ausnahme, Geldstrafe bis 7 260 Euro) | `lagerung_holz_bringung`, `beide_bedingungen_noetig`, `verwaltungsuebertretung_folgt_verbot`

namespace AustrianLawLean.KrntLFG.Wildbach

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Lagerung im Hochwasserbereich eines Wildbaches. Tatsachen und Wertungen, keine Voreinstellung. -/
structure Lagerung where
  /-- Holzlagerung im Zuge von Bringungen (§ 4 Abs 1 Klammer). -/
  holzBringung : Bool
  /-- Keine Verklausungen können entstehen (§ 4 Abs 2, erster Teil). -/
  verklausungAusgeschlossen : Wertung
  /-- Beschädigung von Ufern, Brücken, Schutz- und Regulierungsbauten ausgeschlossen (§ 4 Abs 2, zweiter Teil). -/
  beschaedigungAusgeschlossen : Wertung
  /-- Der Hochwasserabfluss wird beeinträchtigt (§ 4 Abs 1, Tatsache der Behörde). -/
  abflussBeeintraechtigt : Wertung

/-- § 4 Abs 2: beide Ausschlüsse zugleich (`und`): „liegt nicht vor, wenn … und …“. @key p4/abs2 -/
def ausschlussAbs2 (l : Lagerung) : Wertung :=
  Wertung.und l.verklausungAusgeschlossen l.beschaedigungAusgeschlossen

/-- § 4 Abs 1: die Lagerung ist verboten, wenn sie den Hochwasserabfluss beeinträchtigt. Holzlagerung aus Bringungen ist nie
    verboten (`nein`). Ist der Ausschluss nach Abs 2 erfüllt, ist die Beeinträchtigung nicht gegeben (`nein`). @key p4/abs1
    Gerechnet sind Abs 1 und 2.
    @nicht-modelliert p4/abs3: Feststellung auf Antrag, ob eine Lagerung den Abfluss beeinträchtigt; Verfahren der Behörde.
    @nicht-modelliert p4/abs4: Beseitigung gesetzwidriger Lagerungen durch Bescheid mit angemessener Frist; Ermessen der Behörde.
    @key p4/t1 -/
def verbot (l : Lagerung) : Wertung :=
  Wertung.und (Wertung.ofBool (!l.holzBringung))
    (Wertung.und (Wertung.nicht (ausschlussAbs2 l)) l.abflussBeeintraechtigt)

/-- § 15 Abs 1 lit a: eine Verwaltungsübertretung begeht, wer gegen das Verbot des § 4 Abs 1 verstößt. @key p15/abs1
    Gerechnet ist lit a; lit b (Verstoß gegen die Pflichten des § 5) ist nicht gerechnet. @key p15/t1 -/
def verwaltungsuebertretung (l : Lagerung) : Wertung :=
  verbot l

/-- § 15 Abs 2: Geldstrafe bis 7 260 Euro, in Cent (Höchstbetrag). `none` vor dem 1. Jänner 2002 (Euro-Betrag, siehe Kopf).
    @key p15/abs2 -/
def hoechststrafe (stichtag : Datum) : Option Nat :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none else some 726000

/-- Holzlagerung im Zuge von Bringungen ist nie verboten (§ 4 Abs 1 Klammer). -/
theorem lagerung_holz_bringung (l : Lagerung) (h : l.holzBringung = true) : verbot l = .nein := by
  unfold verbot
  rw [h]
  rfl

/-- Die beiden Ausschlüsse des § 4 Abs 2 müssen beide erfüllt sein: gilt nur einer, bleibt die Lagerung verboten. -/
theorem beide_bedingungen_noetig :
    verbot ⟨false, .ja, .nein, .ja⟩ = .ja ∧ verbot ⟨false, .ja, .ja, .ja⟩ = .nein := by
  decide

/-- Die Verwaltungsübertretung folgt dem Verbot: ein Verstoß mit beeinträchtigtem Abfluss ist strafbar, ein Ausschluss nicht. -/
theorem verwaltungsuebertretung_folgt_verbot :
    verwaltungsuebertretung ⟨false, .nein, .nein, .ja⟩ = .ja ∧
    verwaltungsuebertretung ⟨false, .ja, .ja, .ja⟩ = .nein := by
  decide

/-- Der Höchstbetrag ist vor 2002 nicht bestimmt; ab dem 1. Jänner 2002 sind es 7 260 Euro (726 000 Cent). -/
theorem hoechststrafe_euro :
    hoechststrafe ⟨2001, 12, 31⟩ = none ∧ hoechststrafe ⟨2002, 1, 1⟩ = some 726000 := by
  decide

/-- Beispiel: Ohne Beeinträchtigung ist nichts verboten (auch ohne Ausschluss). -/
example : verbot ⟨false, .offen, .offen, .nein⟩ = .nein := by decide

/-- Beispiel: Eine offene Beeinträchtigung bei ungeklärtem Ausschluss bleibt offen. -/
example : verbot ⟨false, .offen, .nein, .offen⟩ = .offen := by decide

end AustrianLawLean.KrntLFG.Wildbach
