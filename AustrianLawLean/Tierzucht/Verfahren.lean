import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Tierzucht.Besamung

/-!
# Landes-Tierzuchtgesetze Wien, Tirol und Salzburg: gemeinsame Bausteine der Verfahren

Drei Regeln stehen in diesen Gesetzen mit demselben Inhalt: der Antrag auf Überprüfung der Verweigerung eines Zuchtprogramms binnen vier
Wochen (§ 3 Abs 4 Wr. TZG 2021, § 3 Abs 1 lit. e Tir. TZG 2019, § 6 Abs 2 Sbg. TZG 2021), die Genehmigung durch Schweigen der Behörde
nach einer Anzeige (§ 3 Abs 6 Wr. TZG 2021, § 3 Abs 3 Tir. TZG 2019, § 5 Abs 3 Sbg. TZG 2021) und die Löschung personenbezogener Daten
nach längstens sieben Jahren (§ 18 Abs 5 Wr. TZG 2021, § 20 Abs 5 Tir. TZG 2019, § 24 Abs 6 Sbg. TZG 2021).

## Lesarten

* Die vier Wochen für den Überprüfungsantrag sind eine Verfahrensfrist: Fällt ihr Ende auf einen freien Tag, rückt es nach § 33 Abs 2
  AVG; im Frühjahr 2020 galt die Unterbrechung nach dem COVID-19-VwBG (`Grundlagen.GrundverkehrFrist.antragsfrist`).
* Ob die Tage im Postlauf nach § 33 Abs 3 AVG mitzählen, entscheidet der Aufrufer: `eingebracht` ist der für die Frist maßgebliche
  Tag (bei Postaufgabe der Tag der Übergabe an den Zustelldienst).
* Fehlen dem Antrag die Gründe oder die Übersetzung, ist er nicht schon unwirksam: Die Behörde kann die Verbesserung auftragen
  (§ 13 Abs 3 AVG). Das Ergebnis ist `offen`.
* Die vier Wochen der Behörde nach einer Anzeige laufen ab deren Einlangen (§ 5 Abs 3 Sbg. nennt keinen Beginn). Ob ihr Ende an
  einem freien Tag rückt, ist offen (`Grundlagen.GrundverkehrFrist.behoerdenfrist`).

## Nicht modelliert

* Ein Einwand nach Ablauf der Frist, der die Behörde zu einem anderen Verfahren veranlasst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Tierzucht.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist)

/-- Ein Antrag auf Überprüfung der Verweigerung der Genehmigung eines Zuchtprogramms. -/
structure Ueberpruefungsantrag where
  /-- Tag der Unterrichtung von der Verweigerung. -/
  unterrichtet : Datum
  eingebracht : Datum
  /-- In deutscher Sprache oder mit deutscher Übersetzung. -/
  deutsch : Bool
  /-- Enthält die Gründe, aus denen die Verweigerung nicht für gerechtfertigt gehalten wird. -/
  begruendet : Bool
  deriving DecidableEq, Repr

/-- Die Frist von vier Wochen: ist der Antrag rechtzeitig? -/
def rechtzeitig (a : Ueberpruefungsantrag) : Wertung :=
  antragsfrist a.unterrichtet (Datum.plusTage a.unterrichtet 28) a.eingebracht

/-- Ob der Antrag die Wirkung hat, den Bescheid außer Kraft treten zu lassen: rechtzeitig, in deutscher Sprache und begründet. Ein
    verspäteter Antrag ist `nein`, ein rechtzeitiger mit Formmangel `offen`; liegt der Antrag vor der Unterrichtung, ist das Ergebnis
    `offen`. -/
def wirksam (a : Ueberpruefungsantrag) : Wertung :=
  if Datum.lt a.eingebracht a.unterrichtet then .offen
  else if a.deutsch && a.begruendet then rechtzeitig a
  else Wertung.und .offen (rechtzeitig a)

/-- Ein Antrag mit Formmangel ist nie sicher wirksam. -/
theorem formmangel_nie_wirksam (a : Ueberpruefungsantrag) (h : (a.deutsch && a.begruendet) = false) : wirksam a ≠ .ja := by
  unfold wirksam
  cases hl : Datum.lt a.eingebracht a.unterrichtet <;> cases hr : rechtzeitig a <;> simp [h, Wertung.und]

/-- Unterrichtung am 2. März 2026: Der 30. März (Montag) ist der letzte Tag. -/
def beispielAntrag : Ueberpruefungsantrag := ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 30⟩, true, true⟩

example : wirksam beispielAntrag = .ja
    ∧ wirksam { beispielAntrag with eingebracht := ⟨2026, 3, 31⟩ } = .nein
    ∧ wirksam { beispielAntrag with deutsch := false } = .offen
    ∧ wirksam { beispielAntrag with deutsch := false, eingebracht := ⟨2026, 3, 31⟩ } = .nein
    ∧ wirksam { beispielAntrag with eingebracht := ⟨2026, 3, 1⟩ } = .offen := by
  decide +kernel

/-- Eine Anzeige, ein Zuchtprogramm im Land durchführen zu wollen. -/
structure Anzeige where
  einlangen : Datum
  /-- Die verlangten Unterlagen (genehmigtes Zuchtprogramm, gegebenenfalls Nachweis) liegen vollständig vor. -/
  unterlagenVollstaendig : Wertung
  /-- Der Zuchtverband führt das Programm dort, woher er kommt, rechtmäßig durch (Wien, Tirol) bzw. es ist dort genehmigt
      (Salzburg). -/
  berechtigtImHerkunftsland : Wertung
  /-- Tag, an dem die Behörde Einwände erhoben bzw. die Prüfung mitgeteilt hat. -/
  einwandAm : Option Datum
  /-- Ob dieser Einwand den Anforderungen des Gesetzes genügt (Wien, Tirol: begründet). -/
  einwandTraegt : Wertung
  /-- Ob ein gesetzlicher Grund zur Verweigerung oder Untersagung vorliegt (dieselbe Rasse, Gebiet). -/
  verweigerungsgrund : Wertung
  deriving DecidableEq, Repr

/-- Der Stand einer Anzeige am Stichtag. -/
inductive Anzeigestand where
  /-- Die Frist der Behörde läuft noch. -/
  | fristLaeuft
  /-- Die Durchführung gilt als genehmigt. -/
  | giltAlsGenehmigt
  /-- Ein rechtzeitiger Einwand steht der Genehmigung durch Schweigen entgegen; es ist zu entscheiden. -/
  | einwandErhoben
  | offen
  deriving DecidableEq, Repr

/-- Wirkt der Einwand: rechtzeitig und tragend. -/
def einwandWirkt (a : Anzeige) : Wertung :=
  match a.einwandAm with
  | none => .nein
  | some d =>
    if Datum.lt d a.einlangen then .offen
    else Wertung.und (behoerdenfrist a.einlangen (Datum.plusTage a.einlangen 28) d) a.einwandTraegt

/-- Der Stand am Tag `tag`; `none`, wenn die Anzeige noch nicht eingelangt ist. -/
def anzeigestand (a : Anzeige) (tag : Datum) : Option Anzeigestand :=
  if Datum.lt tag a.einlangen then none
  else some <|
    if (match a.einwandAm with | some d => Datum.le d tag | none => false) && einwandWirkt a == .ja then .einwandErhoben
    else match behoerdenfrist a.einlangen (Datum.plusTage a.einlangen 28) tag with
      | .ja => .fristLaeuft
      | .offen => .offen
      | .nein =>
        if einwandWirkt a == .nein && a.unterlagenVollstaendig == .ja && a.berechtigtImHerkunftsland == .ja
            && a.verweigerungsgrund == .nein then .giltAlsGenehmigt
        else .offen

/-- Die Genehmigung durch Schweigen tritt nie ein, wenn die Unterlagen nicht sicher vollständig sind, die Berechtigung im
    Herkunftsland nicht feststeht, ein Einwand möglicherweise wirkt
    oder ein Verweigerungsgrund nicht ausgeschlossen ist (entfaltet die Definition). -/
theorem nie_ohne_voraussetzungen (a : Anzeige) (tag : Datum)
    (h : a.unterlagenVollstaendig ≠ .ja ∨ a.berechtigtImHerkunftsland ≠ .ja ∨ einwandWirkt a ≠ .nein
      ∨ a.verweigerungsgrund ≠ .nein) :
    anzeigestand a tag ≠ some .giltAlsGenehmigt := by
  unfold anzeigestand
  generalize einwandWirkt a = w at h ⊢
  generalize behoerdenfrist a.einlangen (Datum.plusTage a.einlangen 28) tag = b
  generalize a.unterlagenVollstaendig = u at h ⊢
  generalize a.verweigerungsgrund = v at h ⊢
  generalize a.berechtigtImHerkunftsland = x at h ⊢
  generalize Datum.lt tag a.einlangen = l
  generalize (match a.einwandAm with | some d => Datum.le d tag | none => false) = e
  revert h
  cases w <;> cases b <;> cases u <;> cases v <;> cases x <;> cases l <;> cases e <;> decide

/-- Anzeige am 2. März 2026, vollständig, ohne Einwand: Frist bis 30. März. -/
def beispielAnzeige : Anzeige := ⟨⟨2026, 3, 2⟩, .ja, .ja, none, .nein, .nein⟩

example : anzeigestand beispielAnzeige ⟨2026, 3, 30⟩ = some .fristLaeuft
    ∧ anzeigestand beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt
    ∧ anzeigestand beispielAnzeige ⟨2026, 3, 1⟩ = none
    ∧ anzeigestand { beispielAnzeige with einwandAm := some ⟨2026, 3, 30⟩, einwandTraegt := .ja } ⟨2026, 4, 15⟩ = some .einwandErhoben
    ∧ anzeigestand { beispielAnzeige with einwandAm := some ⟨2026, 3, 31⟩, einwandTraegt := .ja } ⟨2026, 4, 15⟩ = some .giltAlsGenehmigt
    ∧ anzeigestand { beispielAnzeige with einwandAm := some ⟨2026, 3, 10⟩, einwandTraegt := .nein } ⟨2026, 4, 15⟩ = some .giltAlsGenehmigt
    ∧ anzeigestand { beispielAnzeige with einwandAm := some ⟨2026, 3, 10⟩, einwandTraegt := .offen } ⟨2026, 4, 15⟩ = some .offen
    ∧ anzeigestand { beispielAnzeige with unterlagenVollstaendig := .nein } ⟨2026, 4, 15⟩ = some .offen
    ∧ anzeigestand { beispielAnzeige with berechtigtImHerkunftsland := .offen } ⟨2026, 4, 15⟩ = some .offen
    ∧ anzeigestand { beispielAnzeige with verweigerungsgrund := .ja } ⟨2026, 4, 15⟩ = some .offen := by
  decide +kernel

/-- Löschung personenbezogener Daten: Muss die Stelle löschen? `verpflichtet`: Sie gehört zu denen, die das jeweilige Gesetz bindet
    (Wien: die nach § 18 Abs 1 und 2 Ermächtigten; Tirol: die nach § 20 Abs 1 und 2 Verantwortlichen; Salzburg: die nach § 24 Abs 1
    Ermächtigten, nicht die Zuchtverbände). „längstens sieben Jahre nach der letzten inhaltlichen Verarbeitung“, soweit nicht ein
    anhängiges Verfahren oder eine längere gesetzliche Aufbewahrungspflicht entgegensteht. Für Strafregisterauskünfte gilt in Salzburg eine
    frühere Löschung (§ 24 Abs 7), die hier nicht gerechnet wird; `false` heißt nicht „darf behalten“. -/
def loeschpflicht (verpflichtet : Bool) (letzteVerarbeitung tag : Datum) (verfahrenAnhaengig laengerePflicht : Bool) : Bool :=
  verpflichtet && Datum.lt (Datum.plusJahre letzteVerarbeitung 7) tag && !verfahrenAnhaengig && !laengerePflicht

/-- Solange ein Verfahren anhängig ist, besteht die Löschpflicht nie (entfaltet die Definition). -/
theorem keine_loeschpflicht_im_verfahren (v : Bool) (l tag : Datum) (p : Bool) : loeschpflicht v l tag true p = false := by
  simp [loeschpflicht]

example : loeschpflicht true ⟨2026, 3, 10⟩ ⟨2033, 3, 10⟩ false false = false
    ∧ loeschpflicht true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = true
    ∧ loeschpflicht false ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = false
    ∧ loeschpflicht true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ true false = false
    ∧ loeschpflicht true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false true = false := by
  decide +kernel

end AustrianLawLean.Tierzucht.Verfahren
