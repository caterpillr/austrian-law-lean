import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Straßengesetz: Abstände baulicher Anlagen von Straßen im Freiland (§ 49 Abs 2 bis 4)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 20000250,
Stammfassung LGBl. Nr. 13/1989 (Gesetz vom 16. November 1988). Dokumentnummern der geltenden Fassung:
§ 2 `LTI40050623` (gültig ab 26. 3. 2024), § 49 `LTI40050630` (gültig ab 26. 3. 2024).

Zitate:
* **§ 49 Abs 1:** „Für die Abstände baulicher Anlagen von den Straßen im Bereich des Baulandes, von Sonderflächen und
  Vorbehaltsflächen sowie für Gebiete und Grundflächen im Freiland, für die ein Bebauungsplan besteht, gilt die Tiroler
  Bauordnung 2022.“
* **§ 49 Abs 2 (Auszug):** „Abweichend vom Abs. 1 müssen – unbeschadet des Abs. 4 – oberirdische bauliche Anlagen von Landesstraßen B
  auf den als Freilandstraßen im Sinne des § 2 Abs. 1 Z 16 in Verbindung mit Z. 15 der Straßenverkehrsordnung 1960 geltenden Strecken
  mindestens 10 m entfernt sein. Außerhalb des im Abs. 1 genannten Bereiches müssen – unbeschadet der Abs. 4 und 5 – a) oberirdische
  bauliche Anlagen mit Ausnahme der Einfriedungen von Landesstraßen L mindestens 10 m, von den übrigen Straßen mindestens 5 m, und
  b) unterirdische bauliche Anlagen von allen Landesstraßen mindestens 3 m entfernt sein.“
* **§ 49 Abs 3:** „Die Abstände nach Abs. 2 sind vom äußeren Rand des Straßengrabens, bei aufgedämmten Straßen vom Böschungsfuß, bei im
  Gelände eingeschnittenen Straßen von der oberen Kante der Einschnittsböschung, wenn weder ein Graben noch eine Böschung vorhanden ist,
  von der äußeren Begrenzungslinie des Straßenbanketts zu messen.“
* **§ 49 Abs 4:** „Der Straßenverwalter kann einem geringeren als dem im Abs. 2 festgelegten Abstand zustimmen, soweit dies mit den
  Schutzinteressen der Straße vereinbar ist. Bei Landesstraßen darf jedoch für Neu- und Zubauten von Gebäuden der Abstand von 5 m nicht
  unterschritten werden.“
* **§ 49 Abs 6:** „Wird eine bauliche Anlage in einem geringeren als dem im Abs. 2 lit. a oder b oder nach Abs. 4 festgelegten Abstand
  errichtet oder durch einen Zubau vergrößert, so hat die Behörde auf Antrag des Straßenverwalters dem Eigentümer der baulichen Anlage
  die sofortige Beseitigung der baulichen Anlage bzw. des Zubaues aufzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Tirol.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 16. 12. 2026 (Leser r1216-2, VwGH; Lvwg und Vfgh nicht abgefragt): Wortsuche `Tiroler Straßengesetz Abstand`,
19 Treffer. Gelesen wurde nur VwGH Ra 2021/06/0195, 19. 10. 2023: Er nennt § 49 nicht; der „Abstand“ dort betrifft die Belagsränder.
Die übrigen Treffer (u. a. Ra 2016/06/0113) wurden nicht gelesen. Keine Entscheidung zu § 49 Abs 2 bis 4 gefunden. Alles Folgende
stützt sich allein auf den Wortlaut.

## Befunde

* **Der Abstand hängt an der Straßenart und an der Anlage (`mindest_tabelle`):** Auf Landesstraßen B und L sind oberirdische
  Anlagen 10 m entfernt zu halten, auf anderen Straßen 5 m; unterirdische Anlagen auf allen Landesstraßen 3 m. Die Grenzen gehören
  zur Zone, die man einhalten muss (Lesart: „mindestens“ heißt Abstand ≥ Grenze).
* **Für Einfriedungen auf Landesstraßen L gibt es keine feste Grenze (`einfriedung_landes_l_offen`):** Abs 2 lit a nimmt sie aus,
  Abs 5 lässt die Behörde einen Abstand im Einzelfall festsetzen (höchstens 10 m). Das Modell sagt „nicht geregelt“.
* **Die Untergrenze der Zustimmung ist 5 m für Gebäude an Landesstraßen (`zustimmung_untergrenze_gebaeude`):** Der Straßenverwalter
  kann weniger zustimmen, aber nicht unter 5 m bei Neu- und Zubauten von Gebäuden an Landesstraßen. Bei anderen Anlagen und Straßen
  nennt der Wortlaut keine Untergrenze; das Modell liest das als Zustimmung ohne Untergrenze (Lesart). Die Zustimmung ist dann
  Wertung (ja/nein/offen), wie bei den übrigen Fällen.
* **Im Bauland gilt die Bauordnung (`bauland_nicht_modelliert`):** Nach Abs 1 gilt dort die Tiroler Bauordnung 2022; das Modell
  rechnet dafür nichts, sondern sagt „nicht modelliert“.

## Nicht modelliert

* **Tiroler Bauordnung 2022 (Abs 1):** Abstände im Bauland und in Bebauungsplangebieten.
* **Einfriedungen auf anderen Straßen (Abs 2 lit a, „übrige Straßen“):** als oberirdische bauliche Anlagen mit 5 m gerechnet (Lesart).
* **Einfriedungen auf Landesstraßen B:** Die Zuordnung von Einfriedungen zu oberirdische bauliche Anlagen (Abs 2 erster Satz)
  ist Lesart; das Modell nimmt sie als bauliche Anlagen (10 m).
* **Abs 4 Zustimmung ohne Schranke** und **Abs 5 (Einfriedungen im Einzelfall)**: nur der Wortlaut.
* **Abs 6 (Beseitigung) und Abs 7 (Einfriedung):** nur der Wortlaut; das Modell beschreibt die Folge nicht.
-/

namespace AustrianLawLean.TirStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Straßenart nach § 49 Abs 2. -/
inductive Strasse where
  /-- Landesstraße B. -/
  | landesB
  /-- Landesstraße L. -/
  | landesL
  /-- Andere öffentliche Straße. -/
  | andere
  deriving DecidableEq, Repr

/-- Art der Anlage nach § 49 Abs 2 bis 4. -/
inductive Anlage where
  /-- Neu- oder Zubau eines Gebäudes, oberirdisch. -/
  | gebaeude
  /-- Sonstige oberirdische bauliche Anlage (ohne Einfriedung). -/
  | oberirdisch
  /-- Einfriedung (oberirdisch). -/
  | einfriedung
  /-- Unterirdische bauliche Anlage. -/
  | unterirdisch
  deriving DecidableEq, Repr

/-- Lage: im Bauland oder Bebauungsplangebiet (dann Tiroler Bauordnung, nicht modelliert) oder im Freiland. -/
inductive Lage where
  | freiland
  | bauland
  deriving DecidableEq, Repr

/-- § 49 Abs 2: Mindestabstand in Metern ohne Zustimmung. `none`: der Wortlaut nennt für diese Kombination keine feste Grenze. -/
def mindestAbstand : Strasse → Anlage → Option Nat
  | .landesB, .einfriedung => some 10
  | .landesB, .unterirdisch => some 3
  | .landesB, _ => some 10
  | .landesL, .einfriedung => none
  | .landesL, .unterirdisch => some 3
  | .landesL, _ => some 10
  | .andere, .unterirdisch => none
  | .andere, _ => some 5

/-- Abweichung nach § 49 Abs 4: Untergrenze der Zustimmung des Straßenverwalters in Metern (nur Neu- und Zubauten von Gebäuden an
    Landesstraßen). `none`: der Wortlaut nennt keine Untergrenze; dann gilt die Untergrenze 0 (Lesart). -/
def zustimmungUntergrenze : Strasse → Anlage → Option Nat
  | .landesB, .gebaeude => some 5
  | .landesL, .gebaeude => some 5
  | _, _ => none

/-- Ergebnis für eine Anlage nach § 49 Abs 2 bis 4. -/
inductive Ergebnis where
  /-- Mindestabstand eingehalten. -/
  | ausreichend
  /-- Unterschritten, der Straßenverwalter kann zustimmen (Wertung ja, über der Untergrenze, Ermessen). -/
  | zustimmungZulaessig
  /-- Unterschritten, ohne Zustimmung oder unter der Untergrenze: Beseitigung nach Abs 6. -/
  | zuNah
  /-- Keine feste Grenze im Wortlaut (Einfriedung auf Landesstraße L, Abs 5 Einzelfall). -/
  | nichtGeregelt
  /-- Im Bauland gilt die Tiroler Bauordnung; nicht modelliert. -/
  | imBaulandNichtModelliert
  /-- Unterschritten, Zustimmung offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 49 Abs 2 bis 4. `zustimmung` ist die Wertung, ob der Straßenverwalter einem geringeren Abstand zustimmt
    (Schutzinteressen der Straße nicht beeinträchtigt). -/
def pruefe (lage : Lage) (strasse : Strasse) (anlage : Anlage) (abstand : Nat) (zustimmung : Wertung) : Ergebnis :=
  match lage with
  | .bauland => .imBaulandNichtModelliert
  | .freiland =>
    match mindestAbstand strasse anlage with
    | none => .nichtGeregelt
    | some m =>
      if decide (m ≤ abstand) then .ausreichend
      else if decide ((zustimmungUntergrenze strasse anlage).getD 0 ≤ abstand) then
        match zustimmung with
        | ja => .zustimmungZulaessig
        | nein => .zuNah
        | offen => .offen
      else .zuNah

/-! ## Sätze -/

/-- **Satz (Mindestabstand, § 49 Abs 2 lit a und b):** Auf Landesstraßen L oberirdisch 10 m, unterirdisch 3 m, auf anderen Straßen
    oberirdisch 5 m. Unterschritten ist die Anlage „zu nah“, wenn der Straßenverwalter nicht zustimmt (Abs 4). -/
theorem mindest_tabelle :
    pruefe .freiland .landesL .oberirdisch 10 nein = .ausreichend ∧
      pruefe .freiland .landesL .oberirdisch 9 nein = .zuNah ∧
      pruefe .freiland .landesL .unterirdisch 3 nein = .ausreichend ∧
      pruefe .freiland .landesL .unterirdisch 2 nein = .zuNah ∧
      pruefe .freiland .andere .oberirdisch 5 nein = .ausreichend ∧
      pruefe .freiland .andere .oberirdisch 4 nein = .zuNah ∧
      pruefe .freiland .andere .einfriedung 4 nein = .zuNah := by
  decide

/-- **Satz (Untergrenze der Zustimmung, § 49 Abs 4):** Bei Gebäuden an Landesstraßen ist die Zustimmung bis 5 m zulässig, darunter
    nicht; bei Gebäuden an anderen Straßen nennt der Wortlaut keine Untergrenze, dort gilt die Zustimmung ohne Untergrenze (Lesart). -/
theorem zustimmung_untergrenze_gebaeude :
    pruefe .freiland .landesB .gebaeude 5 ja = .zustimmungZulaessig ∧
      pruefe .freiland .landesB .gebaeude 4 ja = .zuNah ∧
      pruefe .freiland .andere .gebaeude 2 ja = .zustimmungZulaessig ∧
      pruefe .freiland .andere .gebaeude 2 nein = .zuNah := by
  decide

/-- **Satz (Einfriedung auf Landesstraße L):** Der Wortlaut nennt dafür keine feste Grenze (Abs 2 lit a nimmt sie aus), das Modell
    sagt „nicht geregelt“ und nie „zulässig“. -/
theorem einfriedung_landes_l_offen :
    pruefe .freiland .landesL .einfriedung 0 nein = .nichtGeregelt ∧
      pruefe .freiland .landesL .einfriedung 10 ja = .nichtGeregelt := by
  decide

/-- **Satz (Bauland nicht modelliert):** Im Bauland entscheidet die Tiroler Bauordnung 2022; das Modell gibt dort kein Ergebnis über
    die Abstände, auch nicht „zulässig“. -/
theorem bauland_nicht_modelliert (s : Strasse) (a : Anlage) (d : Nat) (w : Wertung) :
    pruefe .bauland s a d w = .imBaulandNichtModelliert := by
  rfl

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Ein Carport an einer Landesstraße L in 12 m Abstand im Freiland ist eingehalten. -/
example : pruefe .freiland .landesL .oberirdisch 12 nein = .ausreichend := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße B in 6 m Abstand unterschreitet 10 m; die Zustimmung des Straßenverwalters ist bis 5 m
    möglich. -/
example : pruefe .freiland .landesB .gebaeude 6 ja = .zustimmungZulaessig := by decide

/-- Beispiel: Ein Gebäude an einer Landesstraße B in 7 m Abstand, ohne Zustimmung, ist unter 10 m: zu nah. -/
example : pruefe .freiland .landesB .gebaeude 7 nein = .zuNah := by decide

/-- Beispiel: Im Bauland entscheidet die Bauordnung, nicht dieses Gesetz. -/
example : pruefe .bauland .landesL .gebaeude 2 offen = .imBaulandNichtModelliert := by decide

end AustrianLawLean.TirStrG.Bauabstand
