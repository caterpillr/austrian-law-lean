import AustrianLawLean.VAbstG.Volksabstimmung

/-!
# Volksbefragung: Voraussetzungen und Ablauf im Grundzug (Art 49b B-VG, §§ 1, 2 VBefrG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz: Art 49b
(`NOR40087985`); Volksbefragungsgesetz 1989 (RIS-Abkürzung VBefrG, Gesetzesnummer 10001008): § 1
(`NOR40137027`), § 2 (`NOR40137028`).

Zitate:
* **Art 49b Abs 1 B-VG:** „Eine Volksbefragung über eine Angelegenheit von grundsätzlicher und
  gesamtösterreichischer Bedeutung, zu deren Regelung die Bundesgesetzgebung zuständig ist, hat
  stattzufinden, sofern der Nationalrat dies auf Grund eines Antrages seiner Mitglieder oder der
  Bundesregierung nach Vorberatung im Hauptausschuss beschließt. Wahlen sowie Angelegenheiten, über die ein
  Gericht oder eine Verwaltungsbehörde zu entscheiden hat, können nicht Gegenstand einer Volksbefragung
  sein.“
* **Art 49b Abs 2 B-VG:** „Ein Antrag gemäß Abs. 1 hat einen Vorschlag für die der Volksbefragung zugrunde zu
  legende Fragestellung zu enthalten. Diese hat entweder aus einer mit „ja“ oder „nein“ zu beantwortenden
  Frage oder aus zwei alternativen Lösungsvorschlägen zu bestehen.“
* **Art 49b Abs 3 B-VG:** „Volksbefragungen sind unter sinngemäßer Anwendung von Art. 45 und 46
  durchzuführen. Stimmberechtigt bei Volksbefragungen ist, wer am Befragungstag das Wahlrecht zum
  Nationalrat besitzt. Die Bundeswahlbehörde hat das Ergebnis einer Volksbefragung dem Nationalrat sowie
  der Bundesregierung vorzulegen.“
* **§ 2 Abs 1 und 2 VBefrG:** „Die Volksbefragung ist vom Bundespräsidenten anzuordnen. (2) Wird eine
  Volksbefragung gemäß Abs. 1 angeordnet, so hat die Bundesregierung den Tag der Volksbefragung, der auf
  einen Sonntag oder einen gesetzlichen Feiertag fallen muß, festzusetzen und den Stichtag zu bestimmen. Der
  Stichtag darf jedoch nicht vor dem Tag der Anordnung der Volksbefragung liegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art49b" --gericht Vfgh`): Im Leitsatz von **VfGH WIII2/2013**
(ECLI:AT:VFGH:2013:WIII2.2013, Anfechtung der Volksbefragung vom 20. 1. 2013) steht: „Zulässigkeit einer
Volksbefragung auch in einer Angelegenheit der Bundesverfassungsgesetzgebung; Zulässigkeit der
Fragestellung“. Der Gegenstand „Bundesverfassungsgesetzgebung“ gehört danach zu den Angelegenheiten, zu
deren Regelung die Bundesgesetzgebung zuständig ist (Leitsatz, nicht eigener Rechtssatz); das Modell
nimmt die Zuständigkeit als Parameter `bundeszustaendig`. V228/2025 und V50/2013 betreffen Volksbefragungen
von Land und Gemeinde (Art 117 Abs 8 B-VG) und sind hier nicht einschlägig.

## Befunde

* **Eine Volksbefragung braucht den Beschluss des Nationalrates (`findet_statt_braucht_beschluss`):**
  Ein Antrag allein genügt nicht. Antrag von Mitgliedern oder der Bundesregierung, Vorberatung im
  Hauptausschuss und Beschluss des Nationalrates, ein zulässiger Gegenstand und eine zulässige Fragestellung
  müssen zusammenkommen. Im Gegensatz zum Volksbegehren (Art 41 Abs 2) kann das Volk sie nicht erzwingen.
* **Wahlen sind ausgeschlossen (`wahl_nie_gegenstand`):** Gleichgültig, was sonst zutrifft.
* **Zwei Formen der Frage (`fragestellung_zulaessig_iff`):** Nur eine Ja-Nein-Frage oder zwei
  Alternativen; drei Vorschläge oder eine offene Frage sind unzulässig.
* **Gleichstand ergibt keine Mehrheit (`gleichstand_keine_mehrheit`):** Bei sinngemäßer Anwendung von
  Art 45 Abs 1 gibt es bei gleich vielen Stimmen keine unbedingte Mehrheit; der Ausgang ist `none`, nicht
  „abgelehnt“.
* **Stimmberechtigung wie bei der Volksabstimmung (`stimmberechtigt_wie_volksabstimmung`).**

**Annahmen:** (1) „Angelegenheit von grundsätzlicher und gesamtösterreichischer Bedeutung“ ist ein
unbestimmter Rechtsbegriff und daher ein Parameter, ebenso die Bundeszuständigkeit. (2) „Sinngemäße
Anwendung von Art 45“ wird als unbedingte Mehrheit der gültigen Stimmen für eine der beiden Antworten
gelesen.

## Nicht modelliert

* Folgen des Ergebnisses: Art 49b Abs 3 verlangt nur die Vorlage an Nationalrat und Bundesregierung, mehr
  regelt der Wortlaut nicht. Der Rest des Volksbefragungsgesetzes (Stimmlisten, Ermittlung, Anfechtung nach
  § 16 VBefrG), der Hauptausschuss im Einzelnen (Geschäftsordnung), Art 49b Abs 3 Satz 1 für Art 46 über
  die Anordnung hinaus, Volksbefragungen der Länder und Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VBefrG.Volksbefragung

open AVG.Fristen (Tag Kalender)
open VoBG.Eintragung (Einwohner)

/-- Art 49b Abs 2 B-VG: die zulässigen Formen der Frage und, was darüber hinausgeht, als eigene
    Konstruktoren. -/
inductive Fragestellung where
  /-- Eine mit „ja“ oder „nein“ zu beantwortende Frage. -/
  | jaNein
  /-- Zwei alternative Lösungsvorschläge. -/
  | zweiAlternativen
  /-- Eine andere Form (mehr als zwei Vorschläge, offene Frage). -/
  | andere
  deriving DecidableEq, Repr

/-- Antrag auf eine Volksbefragung und sein Weg (Art 49b Abs 1 und 2 B-VG). -/
structure Antrag where
  /-- Angelegenheit von grundsätzlicher und gesamtösterreichischer Bedeutung (unbestimmter Rechtsbegriff,
      Parameter). -/
  grundsaetzlichUndGesamtoesterreichisch : Bool
  /-- Die Bundesgesetzgebung ist zur Regelung zuständig (Parameter). -/
  bundeszustaendig : Bool
  /-- Gegenstand ist eine Wahl. -/
  istWahl : Bool := false
  /-- Über die Angelegenheit hat ein Gericht oder eine Verwaltungsbehörde zu entscheiden. -/
  gerichtOderBehoerdeEntscheidet : Bool := false
  /-- Antrag von Mitgliedern des Nationalrates oder der Bundesregierung. -/
  vonMitgliedernOderRegierung : Bool := true
  /-- Vorberatung im Hauptausschuss. -/
  hauptausschussVorberaten : Bool := true
  /-- Der Nationalrat beschließt die Volksbefragung. -/
  nationalratBeschliesst : Bool := false
  /-- Vorgeschlagene Fragestellung. -/
  frage : Fragestellung := .jaNein
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung eines Antrags. -/
inductive Pruefung where
  /-- Die Volksbefragung hat stattzufinden. -/
  | findetStatt
  /-- Gegenstand unzulässig (Art 49b Abs 1: Bedeutung, Zuständigkeit, Wahl, Gericht oder Behörde). -/
  | gegenstandUnzulaessig
  /-- Fragestellung unzulässig (Art 49b Abs 2). -/
  | fragestellungUnzulaessig
  /-- Antrag, Vorberatung oder Beschluss fehlen (Art 49b Abs 1). -/
  | beschlussFehlt
  deriving DecidableEq, Repr

/-- Art 49b Abs 1: zulässiger Gegenstand. -/
def gegenstandZulaessig (a : Antrag) : Bool :=
  a.grundsaetzlichUndGesamtoesterreichisch && a.bundeszustaendig && !a.istWahl &&
    !a.gerichtOderBehoerdeEntscheidet

/-- Art 49b Abs 2: Ja-Nein-Frage oder zwei Alternativen. -/
def fragestellungZulaessig (f : Fragestellung) : Bool := f != .andere

/-- Art 49b Abs 1 und 2 B-VG: Prüfung in der Reihenfolge Gegenstand, Fragestellung, Beschluss. -/
def pruefe (a : Antrag) : Pruefung :=
  if gegenstandZulaessig a = false then .gegenstandUnzulaessig
  else if fragestellungZulaessig a.frage = false then .fragestellungUnzulaessig
  else if (a.vonMitgliedernOderRegierung && a.hauptausschussVorberaten && a.nationalratBeschliesst) = false
    then .beschlussFehlt
  else .findetStatt

theorem fragestellung_zulaessig_iff (f : Fragestellung) :
    fragestellungZulaessig f = true ↔ f = .jaNein ∨ f = .zweiAlternativen := by
  cases f <;> simp [fragestellungZulaessig]

/-- Wahlen können nie Gegenstand einer Volksbefragung sein. -/
theorem wahl_nie_gegenstand (a : Antrag) (h : a.istWahl = true) : pruefe a ≠ .findetStatt := by
  simp [pruefe, gegenstandZulaessig, h]

/-- Ohne Beschluss des Nationalrates (und Antrag, Vorberatung) findet keine Volksbefragung statt. -/
theorem findet_statt_braucht_beschluss (a : Antrag) (h : pruefe a = .findetStatt) :
    a.nationalratBeschliesst = true ∧ a.vonMitgliedernOderRegierung = true ∧
    a.hauptausschussVorberaten = true := by
  unfold pruefe at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · rename_i h3
        simp only [Bool.not_eq_false, Bool.and_eq_true] at h3
        exact ⟨h3.2, h3.1.1, h3.1.2⟩

/-- Art 49b Abs 3 Satz 2 mit Art 46 Abs 2: Befragungstag statt Abstimmungstag, sonst dieselbe Regel. -/
def stimmberechtigt (befragungstag : AVG.Fristen.Datum) (e : Einwohner) : Bool :=
  VAbstG.Volksabstimmung.stimmberechtigt befragungstag e

theorem stimmberechtigt_wie_volksabstimmung (t : AVG.Fristen.Datum) (e : Einwohner) :
    stimmberechtigt t e = VAbstG.Volksabstimmung.stimmberechtigt t e := rfl

/-- Art 49b Abs 3 Satz 1 mit Art 45 Abs 1: Mehrheit der gültigen Stimmen für Antwort 1 (`some true`)
    oder Antwort 2 (`some false`); bei Gleichstand keine Mehrheit (`none`). -/
def mehrheit (stimmenA stimmenB : Nat) : Option Bool :=
  if stimmenB < stimmenA then some true else if stimmenA < stimmenB then some false else none

/-- Bei gleich vielen Stimmen gibt es keine Mehrheit. -/
theorem gleichstand_keine_mehrheit (n : Nat) : mehrheit n n = none := by
  simp [mehrheit]

/-- Nichtleerheit: Jeder Ausgang von `pruefe` und `mehrheit` kommt vor. Ein vollständiger Antrag
    (Beschluss, zulässiger Gegenstand, Ja-Nein-Frage); ein Antrag zu einer Wahl; mit drei Vorschlägen;
    ohne Beschluss des Nationalrates; Mehrheit für A, für B, Gleichstand. -/
example :
    let ok : Antrag := { grundsaetzlichUndGesamtoesterreichisch := true, bundeszustaendig := true,
                         nationalratBeschliesst := true }
    pruefe ok = .findetStatt ∧
    pruefe { ok with istWahl := true } = .gegenstandUnzulaessig ∧
    pruefe { ok with frage := .andere } = .fragestellungUnzulaessig ∧
    pruefe { ok with nationalratBeschliesst := false } = .beschlussFehlt ∧
    pruefe { ok with frage := .zweiAlternativen } = .findetStatt ∧
    mehrheit 60 40 = some true ∧ mehrheit 40 60 = some false ∧ mehrheit 50 50 = none := by
  decide

end AustrianLawLean.VBefrG.Volksbefragung
