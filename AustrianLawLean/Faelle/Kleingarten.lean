import AustrianLawLean.WKlG.Bebauung
import AustrianLawLean.WKlG.Verfahren

/-!
# Fall: Das Kleingartenwohnhaus auf 180 m² (fiktiv)

## Sachverhalt

Eine Frau ist Alleineigentümerin eines Kleingartens in Wien. Der Kleingarten ist bewilligt, liegt im
„Grünland - Erholungsgebiet - Kleingartengebiet für ganzjähriges Wohnen“, hat ohne das vorgelagerte Weggrundstück 180 m²
und ist 12 m breit. Der Bebauungsplan beschränkt die bebaute Fläche nicht. Sie will das alte Gartenhaus durch ein
Kleingartenwohnhaus ersetzen und dort ganzjährig wohnen: geplant sind 50 m² bebaute Fläche, eine Gesamtkubatur von 265 m³
über dem anschließenden Gelände und ein oberster Abschluss 5,40 m über dem verglichenen Gelände (Gelände unverändert), dazu ein
Balkon mit 1,40 m Ausladung und 5 m Länge und eine Terrasse von 30 m². Das Haus soll an keine Nachbargrenze angebaut werden und
zu beiden seitlichen Grenzen 2,50 m Abstand halten. Der übrige Garten bleibt bepflanzt; Einfriedungen, Nebengebäude und ein
Wasserbecken sind nicht geplant.

Ihre Architektin legt am 15. März 2027 die vollständigen Unterlagen vor. Die Eigentümerin zeigt den
Baubeginn an und beginnt am 1. April 2027. Ein Nachbar erhebt am 20. Juni 2027 Einwendungen. Variante: Er erhebt sie erst
am 5. Juli 2027.

## Was der Fall zeigt

* **Das Viertel bindet (§ 12 Abs 1, `wunsch_zu_gross`):** Im Gebiet für ganzjähriges Wohnen sind höchstens 50 m² erlaubt, aber
  auch höchstens 25 vH des Gartens: bei 180 m² sind das 45 m². Mit 50 m² Haus und dem Balkon sind es 51 m²; die Grenzen des
  § 13 (265 m³, 5,50 m) und die Abstände sind eingehalten. Dazu scheitert die Terrasse am Drittel (unten).
* **Der Balkon zählt zum Teil (§ 12 Abs 5, `variante_passt`):** Verkleinert die Eigentümerin das Haus auf 44 m², kommen vom Balkon nur die
  20 cm über 1,20 m dazu, mal 5 m Länge: 1 m². Die bebaute Fläche ist dann genau 45 m². Mit 1 cm² mehr Haus wäre sie zu groß.
  Zum Vergleich (nicht das Ergebnis des Modells): Zählte der ganze Balkon (7 m²), wären es 51 m²
  (`variante_haengt_an_lesart`, Issue #1058).
* **Die Terrasse scheitert an beiden Grenzen des § 16, am Drittel deutlicher (`variante_passt`, `terrasse`):** Nach § 16 Abs 2
  darf die Terrasse zwei Drittel der bebauten Fläche des Hauses haben, beim 44-m²-Haus 29,3333 m²; 30 m² sind zu viel
  (Lesart: Bezug ist die Fläche des Hauses selbst, ohne den zugerechneten Balkon; mit 45 m² wären 30 m² genau zulässig, am
  Ergebnis ändert das hier nichts, weil die Terrasse ohnehin an § 16 Abs 1 scheitert). Strenger ist § 16 Abs 1: Zwei Drittel
  des Gartens (120 m²) müssen gärtnerisch ausgestaltet sein. Neben 44 m² Haus bleiben dafür nur 16 m² Terrasse (Lesart: Haus
  und Terrasse sind nicht gärtnerisch ausgestaltet, der übrige Garten schon; der Balkon liegt über dem Garten und zählt hier
  nicht).
* **Mit 44 m² Haus und 16 m² Terrasse ist keine modellierte Grenze verletzt (`variante_passt`):** Zulässig ist das Haus damit
  noch
  nicht „jedenfalls“: Ob das Äußere den Charakter des Gebiets wahrt (§ 15 Abs 1) und was das Modell sonst nicht prüft, ist
  eine Wertung; offen bleibt das Ergebnis offen, nach dem VwGH (3. 5. 2011, 2009/05/0012) ist der Bau bei einem Widerspruch zu
  § 15 unzulässig.
* **Abstand (§ 14 Abs 3, `abstand`):** 2,50 m zu beiden Grenzen sind im 12 m breiten Garten zulässig; 1,90 m wären es nicht.
* **Verfahren (§ 8, `verfahren`):** Die Behörde kann bis 15. Juni 2027 untersagen, der Nachbar bis 1. Juli 2027 einwenden. Mit
  der Einwendung vom 20. Juni ist er Partei, und solange über sie nicht rechtskräftig entschieden ist, gilt nichts als
  bewilligt. Weist die Behörde die Einwendungen ab, gilt das Haus nach Ablauf der Fristen als bewilligt (§ 8 Abs 10). In der
  Variante ist die Einwendung vom 5. Juli verspätet; ohne Untersagung gilt das Haus ab 2. Juli 2027 als bewilligt.

## Verwendete Normen

RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: Wiener
Kleingartengesetz 1996 § 2 (`LWI40016492`), § 8 (`LWI40016493`), § 12 (`LWI40016494`), § 13 (`LWI40001410`), § 14
(`LWI40001411`), § 15 (`LWI40013152`), § 16 (`LWI40016495`).

## Nicht modelliert

* Die Berechnung der bebauten Fläche, der Kubatur und der Höhe (Eingaben), Abstände zu Verkehrsflächen und Wegen (§ 14
  Abs 1, 2), die übrigen Anforderungen an die Unterlagen (§ 8 Abs 2a, 3), Wärme- und Schallschutz, Kanal und Trinkwasser.
* Ob die Einwendungen des Nachbarn berechtigt sind (§ 134a BO für Wien) und ob das Äußere den Charakter des Gebiets wahrt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall (fiktiv, ohne Nummer): Das Kleingartenwohnhaus auf 180 m², Viertel der Gartenfläche, Balkon, Terrasse gegen das Drittel, Einwendung des Nachbarn (Wiener Kleingartengesetz 1996) | `wunsch_zu_gross`, `variante_passt`, `terrasse`, `verfahren`

namespace AustrianLawLean.Faelle.Kleingarten

open AustrianLawLean.WKlG.Bebauung
open AustrianLawLean.WKlG.Verfahren
open AustrianLawLean.Grundlagen.Bauen (kubikmeter)

/-- Der Kleingarten der Eigentümerin: ganzjähriges Wohnen, 180 m², 12 m breit, ohne Planbeschränkung. -/
def garten : Kleingarten := ⟨.ganzjaehrigesWohnen, quadratmeter 180, 1200, none⟩

/-- Das gewünschte Kleingartenwohnhaus mit `flaeche` cm² bebauter Fläche, 265 m³, 5,40 m hoch. -/
def wohnhaus (flaeche : Nat) : Gebaeude := ⟨true, true, flaeche, 540, kubikmeter 265⟩

/-- Das Vorhaben mit einem Haus von `flaeche` cm² und einer Terrasse von `terrasse` cm²: Balkon (1,40 m Ausladung, 5 m lang),
    Abstände 2,50 m zu beiden Grenzen, keine Nebengebäude, keine Gerätehütte, kein Wasserbecken, keine Einfriedung; der übrige
    Garten ist gärtnerisch ausgestaltet und unversiegelt (Lesart: Haus und Terrasse sind es nicht). -/
def vorhaben (flaeche terrasse : Nat) : Vorhaben :=
  ⟨some (wohnhaus flaeche), [], none, [⟨.balkon, 140, 500⟩], [250, 250], 0, false, terrasse, 0, 0,
   quadratmeter 180 - flaeche - terrasse, quadratmeter 180 - flaeche - terrasse, []⟩

/-- Der Wunsch (50 m² Haus, 30 m² Terrasse): bebaute Fläche 51 m² über dem Viertel von 45 m², und weniger als zwei Drittel
    gärtnerisch; Art, § 13 und die Abstände sind in Ordnung. -/
theorem wunsch_zu_gross :
    zulaessigeFlaeche garten = quadratmeter 45 ∧ art garten.gebiet (wohnhaus (quadratmeter 50)) = .kleingartenwohnhaus ∧
    groesseEingehalten garten.gebiet (wohnhaus (quadratmeter 50)) = true ∧
    bebauteFlaeche (vorhaben (quadratmeter 50) (quadratmeter 30)) = quadratmeter 51 ∧
    maengel garten (vorhaben (quadratmeter 50) (quadratmeter 30)) = [.bebauteFlaeche, .gaertnerischeFlaeche] := by
  decide

/-- Mit 44 m² und dem Balkon (1 m² zugerechnet) ist die bebaute Fläche genau 45 m²; mit der Terrasse von 30 m² bleiben § 16
    Abs 1 und 2 verletzt, mit 16 m² Terrasse ist keine modellierte Grenze verletzt, und das Ergebnis hängt an der Wertung der
    übrigen Anforderungen (§ 15 Abs 1). 1 cm² mehr Haus wäre zu viel (und nähme dem Garten das Drittel). -/
theorem variante_passt :
    bebauteFlaeche (vorhaben (quadratmeter 44) (quadratmeter 30)) = quadratmeter 45 ∧
    maengel garten (vorhaben (quadratmeter 44) (quadratmeter 30)) = [.gaertnerischeFlaeche, .nebenflaechen] ∧
    maengel garten (vorhaben (quadratmeter 44) (quadratmeter 16)) = [] ∧
    maengel garten (vorhaben (quadratmeter 44 + 1) (quadratmeter 16)) = [.bebauteFlaeche, .gaertnerischeFlaeche] ∧
    zulaessigkeit garten (vorhaben (quadratmeter 44) (quadratmeter 16)) .offen = .offen ∧
    zulaessigkeit garten (vorhaben (quadratmeter 44) (quadratmeter 16)) .ja = .ja := by
  decide

/-- **Vergleich zum Balkon** (§ 12 Abs 5, Issue #1058), für jede Hausfläche `h` und Terrasse `t`: Auch wenn der ganze
    Balkon zählte, passte die Fläche bis 38 m²; darüber bis einschließlich 44 m² gehen die Rechenwege verschieden aus (nach
    der Rechnung des Modells passt sie); über 44 m² passt sie nach keinem. -/
theorem variante_haengt_an_lesart (h t : Nat) :
    (flaecheBeideLesarten garten (vorhaben h t) = .ja ↔ h ≤ quadratmeter 38) ∧
    (flaecheBeideLesarten garten (vorhaben h t) = .offen ↔ quadratmeter 38 < h ∧ h ≤ quadratmeter 44) ∧
    (flaecheBeideLesarten garten (vorhaben h t) = .nein ↔ quadratmeter 44 < h) := by
  have hs : bebauteFlaecheNach .streifen (vorhaben h t) = h + 10000 := rfl
  have hg : bebauteFlaecheNach .ganzerBauteil (vorhaben h t) = h + 70000 := rfl
  have hz : zulaessigeFlaeche garten = 450000 := by decide
  have e : ∀ b, flaecheEingehalten garten b = decide (b ≤ 450000) := fun b => by
    rw [Bool.eq_iff_iff, flaeche_zulaessig_gdw, hz, decide_eq_true_eq]
  simp only [flaecheBeideLesarten, hs, hg, e, quadratmeter, decide_eq_true_eq]
  by_cases h1 : h + 70000 ≤ 450000
  · simp only [ite_eq_left h1, reduceCtorEq, true_iff, false_iff]; omega
  · by_cases h2 : h + 10000 ≤ 450000
    · simp only [ite_eq_right h1, ite_eq_left h2, reduceCtorEq, true_iff, false_iff]; omega
    · simp only [ite_eq_right h1, ite_eq_right h2, reduceCtorEq, true_iff, false_iff]; omega

/-- **Beispiel** zum Vergleich: Mit 44 m² Haus wären es mit dem ganzen Balkon 51 m²; 38 m² passen auf beiden Wegen, bei
    1 cm² mehr gehen sie auseinander, 44 m² und 1 cm² passt auf keinem. -/
example :
    bebauteFlaecheNach .ganzerBauteil (vorhaben (quadratmeter 44) (quadratmeter 16)) = quadratmeter 51 ∧
    flaecheBeideLesarten garten (vorhaben (quadratmeter 38) (quadratmeter 16)) = .ja ∧
    flaecheBeideLesarten garten (vorhaben (quadratmeter 38 + 1) (quadratmeter 16)) = .offen ∧
    flaecheBeideLesarten garten (vorhaben (quadratmeter 44 + 1) (quadratmeter 16)) = .nein := by
  decide

/-- Terrasse neben dem 44-m²-Haus: 30 m² verletzen § 16 Abs 2 (höchstens 29,3333 m²; mit 45 m² als Bezug wären sie genau
    zulässig); 16 m² halten § 16 Abs 1 und 2 ein, 1 cm² mehr nicht mehr § 16 Abs 1. -/
theorem terrasse :
    nebenflaechenEingehalten (quadratmeter 44) (quadratmeter 30) 0 0 = false ∧
    nebenflaechenEingehalten (quadratmeter 45) (quadratmeter 30) 0 0 = true ∧
    nebenflaechenEingehalten (quadratmeter 44) (quadratmeter 16) 0 0 = true ∧
    maengel garten (vorhaben (quadratmeter 44) (quadratmeter 16 + 1)) = [.gaertnerischeFlaeche] := by
  decide

/-- Abstände im 12 m breiten Garten: 2,50 m zu beiden Seiten zulässig, 1,90 m nicht. -/
theorem abstand :
    abstaendeZulaessig garten.breite [250, 250] = true ∧ abstaendeZulaessig garten.breite [190, 250] = false := by
  decide

/-- Die Einreichung mit dem Stand der Einwendungen `ew`. -/
def einreichung (ew : Einwendungen) : Einreichung :=
  ⟨⟨2027, 3, 15⟩, true, true, some ⟨2027, 4, 1⟩, none, false, ew, true⟩

/-- Das Verfahren: Fristenden 15. 6. und 1. 7. 2027; die Einwendung vom 20. 6. ist rechtzeitig, die vom 5. 7. nicht. Mit
    anhängiger Einwendung ist am 2. 7. 2027 nichts bewilligt; nach Abweisung, oder in der Variante ohne rechtzeitige
    Einwendung, gilt das Haus als bewilligt. -/
theorem verfahren :
    untersagungsfristEnde ⟨2027, 3, 15⟩ = ⟨2027, 6, 15⟩ ∧ einwendungsfristEnde ⟨2027, 4, 1⟩ = ⟨2027, 7, 1⟩ ∧
    einwendungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 6, 20⟩ = some .ja ∧
    einwendungRechtzeitigW ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ ⟨2027, 7, 5⟩ = some .nein ∧
    ausgang (einreichung .anhaengig) ⟨2027, 7, 2⟩ = .schwebend ∧
    ausgang (einreichung .abgewiesen) ⟨2027, 7, 2⟩ = .giltAlsBewilligt ∧
    ausgang (einreichung .keine) ⟨2027, 7, 1⟩ = .schwebend ∧
    ausgang (einreichung .keine) ⟨2027, 7, 2⟩ = .giltAlsBewilligt := by
  decide +kernel

end AustrianLawLean.Faelle.Kleingarten
