import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KtnHG.Aenderungen

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Anzeigen, Untersagungsfrist, Betriebserlaubnis und Strafen (§ 22, § 23, § 31 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz, Fassung vom 21. Dezember 2026
(CC BY 4.0). Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: § 22 `LWI40005175`, § 23 `LWI40005176`,
§ 31 `LWI40005184`. Die Übergangsbestimmung § 32 steht nur im Text, nicht modelliert.

Zitate (wörtlich nach dem RIS-Text):
* **§ 22 Abs 1 WWPG:** „Der Heimträger hat die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes, sonstige wesentliche Änderungen wie insbesondere Änderung des Leistungsangebotes und die Einstellung des Betriebes spätestens drei Monate vor der beabsichtigten Maßnahme dem Magistrat unter Anschluss der erforderlichen Unterlagen schriftlich anzuzeigen.“
* **§ 22 Abs 6 WWPG:** „Im Fall der Anzeige der Aufnahme, der Erweiterung, der wesentlichen Einschränkung des Betriebes oder der sonstigen wesentlichen Änderung hat der Magistrat binnen drei Monaten ab Einlangen der Anzeige und der vollständigen Unterlagen die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung zu untersagen, wenn durch den Betrieb oder Weiterbetrieb des Heimes die Bestimmungen dieses Gesetzes oder die Bestimmungen der Verordnung gemäß § 30 nicht eingehalten werden.“
* **§ 22 Abs 7 WWPG:** „Untersagt der Magistrat nicht binnen drei Monaten ab Einlangen der Anzeige und der vollständigen Unterlagen die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung oder erklärt der Magistrat schriftlich schon vor Ablauf der Frist, dass die Aufnahme, die Erweiterung, die wesentliche Einschränkung des Betriebes oder die sonstige wesentliche Änderung nicht untersagt wird, darf der Betrieb aufgenommen oder weitergeführt werden.“
* **§ 22 Abs 4 WWPG:** „Im Fall der Einstellung oder der wesentlichen Einschränkung des Betriebes hat der Heimträger dem Magistrat spätestens drei Monate vor der beabsichtigten Einstellung oder Einschränkung des Betriebes schriftlich anzuzeigen, wie die weitere Betreuung und Pflege der Bewohner erfolgt.“
* **§ 23 Abs 1 WWPG:** „Jede beabsichtigte Änderung des Heimträgers ist dem Magistrat spätestens drei Monate vor der Änderung schriftlich durch den bisherigen und den neuen Heimträger anzuzeigen.“
* **§ 23 Abs 2 WWPG (Satz 1 und die beiden Gründe):** „Im Fall der Anzeige der Änderung des Heimträgers hat der Magistrat binnen drei Monaten ab Einlangen der Anzeige und der vollständigen Unterlagen die Änderung des Heimträgers zu untersagen, wenn:“ und als Gründe in der Aufzählung: „der neue Heimträger oder die für ihn handelnde Person nicht verlässlich ist“ sowie „der neue Heimträger kein Eigentumsrecht oder sonstiges Recht zur Benützung des Heimes hat“.
* **§ 31 Abs 1 und 2 WWPG:** „Eine Verwaltungsübertretung begeht und ist vom Magistrat mit einer Geldstrafe bis zu 20 000 Euro … zu bestrafen, wer: …“ und „… mit einer Geldstrafe bis zu 10 000 Euro … zu bestrafen, wer: …“ (die Tatbestände: Anzeigepflichten nach § 22 Abs. 1 bis 3, § 23 Abs. 1 oder § 32 Abs. 2 oder 5 verletzt, Abs 2).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Monatsfristen rechnet das Modell mit `Datum.plusMonate` (Monatsende: Klemmregel). Die Dreimonatsfrist der Untersagung
    beginnt mit dem späteren der beiden Tage „Einlangen der Anzeige“ und „vollständige Unterlagen“ (`fristbeginn`).
(2) Der Rahmen der Verschiebung eines Fristendes auf einen freien Tag ist im Text nicht geregelt (Parameter `Regel`, wie im
    Kärntner Modul); wo er offen ist, bleibt das Ende offen.
(3) § 23 Abs 2 nennt zwei Gründe. Der RIS-Text zeigt die Verbindung der beiden Gründe nicht; das Modell rechnet beide Lesarten
    („oder“ und „und“) und stellt den Unterschied fest. Das ist eine Wortlautfrage ohne eigenen Rechtssatz, keine Entscheidung.
(4) Das Ergebnis einer Anzeige ist nach § 22 Abs 7 ausdrücklich eine Erlaubnis („darf der Betrieb … weitergeführt werden“). Vor
    Ablauf der Frist ohne Erklärung sagt der Text nichts; das ist `nichtGeregelt`, nie „verboten“ und nie „erlaubt“.

## Rechtsprechung

Im RIS zu § 22, § 23 und § 31 WWPG nicht abgefragt (Lesestand: Gesetzestext). Offen für die Nacharbeit: Entscheidungen des Verwaltungsgerichts Wien zur Untersagung nach § 22 Abs 6 und zur Erlaubnis nach § 22 Abs 7.

## Befunde

* **Die Erlaubnis nach Ablauf der Frist ist ausdrücklich (`betrieb_nach_ablauf_erlaubt`):** Anders als im Kärntner Heimgesetz (`KtnHG/Aenderungen`) spricht § 22 Abs 7 WWPG die Erlaubnis aus. Vor Ablauf ohne Erklärung sagt der Text nichts (`betrieb_vor_ablauf_nicht_geregelt`); eine Erklärung vor Ablauf erlaubt schon (`erklaerung_frueh`).
* **Die Frist beginnt mit dem späteren Tag (Annahme 1, `fristbeginn_spaeter`).**
* **§ 23 Abs 2: zwei Lesarten, die zu verschiedenen Ergebnissen führen (`traegerwechsel_lesarten`).** Der RIS-Text verbindet die beiden Gründe nicht sichtbar. Das ist eine Wortlautfrage ohne eigenen Rechtssatz und steht als offen in den Fragen.
* **Höchstbeträge: 10 000 Euro für Anzeigepflichten, 20 000 Euro für die Missachtung einer Untersagung oder eines Mangels (`strafrahmen_grenzen`).**

## Nicht modelliert

Die Unterlagen nach § 22 Abs 2 und 3 (Aufzählung; sie gehen in „vollständige Unterlagen“ ein), die Untersagung nach fruchtlosem Ablauf der Frist für Unterlagen (§ 22 Abs 5), die Aufträge nach § 22 Abs 8, die Modelle nach § 24, die Aufsicht nach § 28 (nur der Mangel nach Abs 4 als Tatbestand des § 31), und die Übergangsfristen des § 32 (Anzeige binnen einem Jahr, sechs Monate, fünf Jahre) als Text ohne Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 Abs 1, 4, 6, 7, § 23 Abs 1 und 2, § 31 Abs 1 und 2 WWPG (Landesrecht Wien) | `wwpg_anzeige_monatsende`, `betrieb_nach_ablauf_erlaubt`, `erklaerung_frueh`, `betrieb_vor_ablauf_nicht_geregelt`, `fristbeginn_spaeter`, `traegerwechsel_lesarten`, `wwpg_strafrahmen_grenzen`

namespace AustrianLawLean.WrWWPG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-! ## Anzeigefrist (§ 22 Abs 1 und 4, § 23 Abs 1) -/

/-- § 22 Abs 1, Abs 4 und § 23 Abs 1: Die Anzeige ist rechtzeitig, wenn der Tag der Anzeige, um drei Monate verlängert (Annahme 1),
    nicht nach dem Tag der Maßnahme liegt. -/
def anzeigeRechtzeitig (anzeige massnahme : Datum) : Bool :=
  (anzeige.plusMonate 3).toTag ≤ massnahme.toTag

/-- **Monatsende:** Eine Anzeige am 30. November 2026 reicht drei Monate weit bis zum 28. Februar 2027 (Klemmregel). -/
theorem wwpg_anzeige_monatsende :
    anzeigeRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = true ∧
      anzeigeRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 27⟩ = false := by
  decide

/-! ## Untersagungsfrist (§ 22 Abs 6 und 7, § 23 Abs 2) -/

/-- Der Beginn der Dreimonatsfrist: der spätere Tag von „Einlangen der Anzeige“ und „vollständige Unterlagen“ (Annahme 1). -/
def fristbeginn (einlangen vollstaendig : Datum) : Datum :=
  if einlangen.toTag ≤ vollstaendig.toTag then vollstaendig else einlangen

/-- **Der spätere Tag zählt:** Liegen Einlangen und vollständige Unterlagen auseinander, beginnt die Frist am späteren der beiden Tage,
    gleich in welcher Reihenfolge sie eingehen. -/
theorem fristbeginn_spaeter :
    fristbeginn ⟨2026, 3, 4⟩ ⟨2026, 3, 9⟩ = ⟨2026, 3, 9⟩ ∧ fristbeginn ⟨2026, 3, 9⟩ ⟨2026, 3, 4⟩ = ⟨2026, 3, 9⟩ := by
  decide

/-- Das Ende der Untersagungsfrist: drei Monate nach dem Fristbeginn, rechnerisch, mit der Regel `r` für freie Tage (Annahme 2). -/
def untersagungsEnde (r : Regel) (einlangen vollstaendig : Datum) : Ende :=
  r.ende (argKalender .offen) ((fristbeginn einlangen vollstaendig).plusMonate 3).toTag

/-- Der Ausgang der Anzeige für eine Maßnahme am Tag `tag`, nach § 22 Abs 7. -/
inductive Betrieb where
  /-- Der Betrieb darf aufgenommen oder weitergeführt werden (§ 22 Abs 7). -/
  | erlaubt
  /-- Die Maßnahme ist untersagt (§ 22 Abs 6, § 23 Abs 2). -/
  | untersagt
  /-- Vor Ablauf der Frist ohne Erklärung: der Text sagt nichts (Annahme 4). -/
  | nichtGeregelt
  /-- Das Ende der Frist ist offen (Annahme 2) und der Tag liegt dazwischen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 7: Ist die Maßnahme untersagt (Tatsache innerhalb der Frist), gilt `untersagt`. Ist eine schriftliche Erklärung
    „schon vor Ablauf der Frist“ ergangen, darf der Betrieb; nach Ablauf der Frist ohne Untersagung darf er ebenso. Vor dem
    Ablauf ohne Erklärung sagt der Text nichts. -/
def betriebDarf (e : Ende) (untersagt erklaert : Bool) (tag : Nat) : Betrieb :=
  if untersagt then .untersagt
  else if erklaert then .erlaubt
  else if tag ≤ e.frueh then .nichtGeregelt
  else if e.spaet < tag then .erlaubt
  else .offen

/-- **Nach Ablauf erlaubt:** Ist die Frist abgelaufen, ohne dass untersagt wurde, darf der Betrieb (Beispiel: Anzeige und
    vollständige Unterlagen am 4. März 2026, Ende am 4. Juni 2026 ohne Verschiebung; am 5. Juni 2026 darf er). -/
theorem betrieb_nach_ablauf_erlaubt :
    betriebDarf (untersagungsEnde .keine ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false false (⟨2026, 6, 5⟩ : Datum).toTag = .erlaubt ∧
      untersagungsEnde .keine ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ = .am (⟨2026, 6, 4⟩ : Datum).toTag := by
  decide

/-- **Erklärung vor Ablauf:** Eine schriftliche Erklärung vor dem Ablauf der Frist erlaubt den Betrieb schon vorher. -/
theorem erklaerung_frueh :
    betriebDarf (untersagungsEnde .keine ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false true (⟨2026, 3, 20⟩ : Datum).toTag = .erlaubt := by
  decide

/-- **Vor Ablauf ohne Erklärung:** Der Text sagt nichts, ausdrücklich erlaubt ist der Betrieb dann nicht (anders als nach Ablauf). -/
theorem betrieb_vor_ablauf_nicht_geregelt :
    betriebDarf (untersagungsEnde .keine ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false false (⟨2026, 4, 1⟩ : Datum).toTag = .nichtGeregelt := by
  decide

/-- Eine Untersagung innerhalb der Frist bleibt bestehen, auch nach dem Ablauf und nach einer Erklärung. -/
theorem untersagt_bleibt (e : Ende) (tag : Nat) (erklaert : Bool) :
    betriebDarf e true erklaert tag = .untersagt := by
  simp [betriebDarf]

/-- Ein Vergleich mit dem Kärntner Heimgesetz: Dort gibt es nach Ablauf der Frist keine ausdrückliche Erlaubnis
    (`KtnHG.Aenderungen.inbetriebnahmeAbs2a`, `nichtGeregelt`); hier schon. Beide Beispiele liegen einen Tag nach dem jeweiligen
    Fristende; die Fristlängen unterscheiden sich (drei Monate hier, zwei dort), die Aussage nach Ablauf auch. -/
theorem nach_ablauf_wien_nicht_kaernten :
    betriebDarf (untersagungsEnde .keine ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩) false false (⟨2026, 6, 5⟩ : Datum).toTag = .erlaubt ∧
      AustrianLawLean.KtnHG.Aenderungen.inbetriebnahmeAbs2a
        (AustrianLawLean.KtnHG.Aenderungen.untersagungsEndeAbs2a .keine ⟨2026, 3, 4⟩) false
        (⟨2026, 5, 5⟩ : Datum).toTag = .nichtGeregelt := by
  decide

/-! ## Die beiden Lesarten des § 23 Abs 2 (Annahme 3) -/

/-- Lesart „oder“: Der Wechsel wird untersagt, wenn der neue Träger nicht verlässlich ist oder kein Recht am Heim hat. -/
def traegerwechselUntersagenOder (verlaesslich eigentumsrecht : Wertung) : Wertung :=
  oder (nicht verlaesslich) (nicht eigentumsrecht)

/-- Lesart „und“: Der Wechsel wird nur untersagt, wenn beides zutrifft. -/
def traegerwechselUntersagenUnd (verlaesslich eigentumsrecht : Wertung) : Wertung :=
  und (nicht verlaesslich) (nicht eigentumsrecht)

/-- **Die Lesarten unterscheiden sich:** Ist der neue Träger nicht verlässlich, hat aber ein Recht am Heim, untersagt die „oder“-Lesart
    und die „und“-Lesart nicht. Der Text entscheidet das nicht; das Modell zeigt nur den Unterschied. -/
theorem traegerwechsel_lesarten :
    traegerwechselUntersagenOder .nein .ja = .ja ∧ traegerwechselUntersagenUnd .nein .ja = .nein ∧
      traegerwechselUntersagenOder .ja .ja = .nein ∧ traegerwechselUntersagenOder .nein .nein = .ja := by
  decide

/-! ## Strafen (§ 31) -/

/-- Die Verwaltungsübertretungen, die diese Teilmenge des § 31 erfasst. -/
inductive Uebertretung where
  /-- § 31 Abs 2: Anzeigepflichten nach § 22 Abs 1 bis 3, § 23 Abs 1 oder § 32 Abs 2 oder 5 verletzt. -/
  | anzeigepflicht
  /-- § 31 Abs 1: eine anzeigepflichtige Maßnahme trotz rechtskräftiger Untersagung vorgenommen. -/
  | trotzUntersagung
  /-- § 31 Abs 1: einen Mangel nicht innerhalb der nach § 28 Abs 4 gesetzten Frist behoben. -/
  | mangelNichtBehoben

/-- Der Höchstbetrag der Geldstrafe in Euro („bis zu“, keine Mindeststrafe). -/
def hoechstbetragEuro : Uebertretung → Nat
  | .anzeigepflicht => 10000
  | .trotzUntersagung => 20000
  | .mangelNichtBehoben => 20000

/-- **Strafrahmen:** Die Verletzung einer Anzeigepflicht ist mit höchstens 10 000 Euro bedroht, die anderen beiden mit höchstens
    20 000 Euro. Die schwerere Übertretung ist die, die sich einer rechtskräftigen Untersagung widersetzt. -/
theorem wwpg_strafrahmen_grenzen :
    hoechstbetragEuro .anzeigepflicht = 10000 ∧ hoechstbetragEuro .trotzUntersagung = 20000 ∧
      hoechstbetragEuro .mangelNichtBehoben = 20000 := by
  decide

end AustrianLawLean.WrWWPG.Anzeige
