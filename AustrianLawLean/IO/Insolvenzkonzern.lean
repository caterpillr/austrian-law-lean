import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.IO.Glaeubigerausschuss

/-!
# Mehrere insolvente Unternehmen einer Gruppe (§§ 180b, 180c IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 180b (`NOR40193998`), § 180c (`NOR40193999`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Genehmigung ohne Gläubigerausschuss (§ 90) in `IO.Glaeubigerausschuss`, Masseforderungen (§ 46), Europäische Insolvenzverordnung (Verordnung (EU) 2015/848, EuInsVO).

* **§ 180b:** Sind mehrere Mitglieder „einer Unternehmensgruppe“ insolvent, gelten die Regeln der EuInsVO über Zusammenarbeit (Art 56 bis 60) und Koordinierung (Art 61 bis 77).
* **§ 180c:** Vier Schritte des Verwalters brauchen die Genehmigung „des Gläubigerausschusses und des Insolvenzgerichts“. Der Anteil an der Vergütung des Koordinators „ist eine Masseforderung“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm: §§ 180b und 180c IO in Justiz, VwGH und VfGH je 0. In den Entscheidungstexten fand sich nur OLG Wien 6 R 428/25t (2025): Ein Verwalter berief sich auf § 180b, um ein Gutachten eines anderen Verwalters nicht herauszugeben; zur Auslegung sagt die Entscheidung nichts, der OGH (8 Ob 10/26t, 2026) auch nicht.

**Materialien** (Auslegungshilfe): ErläutRV 1588 BlgNR XXV. GP 9 f. Die EuInsVO selbst ‚setzt einen Auslandsbezug voraus‘; ihre Regeln werden mit § 180b ‚auf innerstaatliche Fälle‘ ausgedehnt.

## Befunde

* **Die europäischen Regeln gelten auch, wenn alle Unternehmen in Österreich sind** (`io_konzern_regeln`).
* **Auch das Nein braucht eine Genehmigung** (`io_konzern_genehmigung`): Will der Verwalter bei der Koordinierung nicht mitmachen, muss er ebenso fragen.

## Auslegung

* **Ohne Gläubigerausschuss** genügt das Gericht (§ 90). Ist einer bestellt, braucht es beide.
* **Stichtag** (§ 278 Abs 8): Das Verfahren über das Vermögen „eines Unternehmens der Gruppe“ muss nach dem 25. Juni 2017 eröffnet sein. Das Modell prüft das für das Verfahren, um das es geht. Ist nur ein anderes Verfahren der Gruppe später eröffnet, sagt es `offen`.

## Zeitlicher Bereich

* §§ 180b und 180c gelten seit 26. Juni 2017 (§ 278 Abs 1 und 8, `NOR40194075`); die Funktion `regelnGelten` rechnet das. Die übrigen Funktionen kennen den Stichtag nicht.

## Nicht modelliert

* Inhalt der EuInsVO, Verständigung des Koordinators von Gläubigerversammlungen, Berichte an das Gericht (§ 180c Abs 2 und 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 180b, 180c IO (Konzerninsolvenz, Koordinierung, Genehmigung) | `io_konzern_regeln`, `io_konzern_genehmigung`, `io_konzern_verguetung`

namespace AustrianLawLean.IO.Insolvenzkonzern

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- § 180b mit § 278 Abs 8: Gelten die Regeln der EuInsVO über Unternehmensgruppen? `gleicheGruppe`: Die Schuldner gehören zu einer Unternehmensgruppe. `hier`: Tag der Eröffnung dieses Verfahrens. `andere`: Tage der Eröffnung der anderen.
    * @key p180b/t1 -/
def regelnGelten (gleicheGruppe : Bool) (hier : Datum) (andere : List Datum) : Ausgang :=
  let neu := fun d => Datum.lt ⟨2017, 6, 25⟩ d
  if !gleicheGruppe || andere.isEmpty then .nichtGeregelt
  else if neu hier then .besteht
  else if andere.any neu then .offen else .nichtGeregelt

/-- Mutter und Tochter, beide in Österreich insolvent: ja. -/
theorem io_konzern_regeln : regelnGelten true ⟨2027, 3, 1⟩ [⟨2027, 4, 1⟩] = .besteht ∧ regelnGelten true ⟨2017, 6, 26⟩ [⟨2017, 6, 1⟩] = .besteht ∧ regelnGelten true ⟨2017, 6, 25⟩ [⟨2017, 6, 26⟩] = .offen ∧ regelnGelten true ⟨2017, 6, 25⟩ [⟨2017, 6, 25⟩] = .nichtGeregelt ∧ regelnGelten true ⟨2027, 3, 1⟩ [] = .nichtGeregelt ∧ regelnGelten false ⟨2027, 3, 1⟩ [⟨2027, 4, 1⟩] = .nichtGeregelt := by
  decide

/-- Was der Verwalter vorhat. -/
inductive Schritt where
  /-- Z 1: Vereinbarung mit anderen Verwaltern (Art 56 Abs 2 EuInsVO). -/
  | vereinbarung
  /-- Z 2: Antrag auf ein Gruppen-Koordinationsverfahren (Art 61). -/
  | koordinationsantrag
  /-- Z 3: daran teilnehmen, nicht teilnehmen oder später beitreten (Art 64, 69). -/
  | teilnahmeOderNicht
  /-- Z 4: Stimme bei der Wahl des Gerichts (Art 66). -/
  | gerichtswahl
  /-- Bloßer Austausch von Informationen; dafür nennt § 180c Abs 1 keine Genehmigung. -/
  | informieren
  deriving DecidableEq, Repr

/-- § 180c Abs 1 mit § 90: Darf der Verwalter das? `ausschuss`: ob der Gläubigerausschuss genehmigt hat, `none`, wenn keiner bestellt ist. `gericht`: ob das Insolvenzgericht genehmigt hat.
    * @key p180c/abs1/satz1
    * @key p180c/abs1/z1
    * @key p180c/abs1/z2
    * @key p180c/abs1/z3
    * @key p180c/abs1/z4
    * @nicht-modelliert p180c/abs2: Verständigung des Koordinators.
    * @nicht-modelliert p180c/abs3: Berichte an das Gericht. -/
def darfSchritt (s : Schritt) (ausschuss : Option Bool) (gericht : Bool) : Ausgang :=
  if s = .informieren then .nichtGeregelt else befugnis (Wertung.ofBool (gericht && ausschussOderGericht ausschuss gericht))

/-- Beide müssen zustimmen. -/
theorem io_konzern_genehmigung :
    ([Schritt.vereinbarung, .koordinationsantrag, .teilnahmeOderNicht, .gerichtswahl].all fun s => darfSchritt s (some true) true = .besteht && darfSchritt s (some true) false = .ausgeschlossen && darfSchritt s (some false) true = .ausgeschlossen && darfSchritt s none true = .besteht && darfSchritt s none false = .ausgeschlossen) = true ∧ darfSchritt .informieren none false = .nichtGeregelt := by
  decide

/-- § 180c Abs 4: Welchen Teil der Vergütung des Koordinators zahlt diese Masse vorweg, als Masseforderung, in Cent? `verguetung`: gesamte Vergütung. `promille`: Anteil dieses Verfahrens.
    * @key p180c/abs4 -/
def verguetungCent (verguetung promille : Nat) : Nat := verguetung * promille / 1000

/-- 20.000 Euro, Anteil 25 %: 5.000 Euro aus dieser Masse. -/
theorem io_konzern_verguetung : verguetungCent 2000000 250 = 500000 := by
  decide

end AustrianLawLean.IO.Insolvenzkonzern
