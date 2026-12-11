import AustrianLawLean.StVWien.Minderheitenrechte

/-!
# Volksgruppengesetz: zweisprachige topographische Bezeichnungen (§ 12, Anlage 1) und Art 7 Z 3 Satz 2 StV Wien

**Karte „Grundrechte“:** Grundrecht: zweisprachige Bezeichnungen und Aufschriften topographischer Natur (Ortstafeln) im Bereich der Gebietsteile der Anlage 1 (§ 12 Abs 1 bis 3 VoGrG, Verfassungsbestimmung) und in Bezirken mit gemischter Bevölkerung (Art 7 Z 3 Satz 2 StV Wien).
Schablone: **zwei Grundlagen nebeneinander**, jede mit Wertungen für die Voraussetzungen (wie `VoGrG.Amtssprache`); kein Gleichheitsprüfschema. Die Prüfung nach dem Staatsvertrag steht in `StVWien.Minderheitenrechte` (`pruefeTopographie`).

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Volksgruppengesetz, BGBl. Nr. 396/1976 (Gesetzesnummer 10000602): § 12 `NOR40129755`, Anlage 1 `NOR40130397` (Verfassungsbestimmung), § 22a `NOR40129760`, § 24 `NOR40279994`.

* **§ 12:** „(1) (Verfassungsbestimmung) Im Bereich der in der Anlage 1 bezeichneten Gebietsteile sind Bezeichnungen und Aufschriften topographischer Natur, die von Gebietskörperschaften oder von sonstigen Körperschaften und Anstalten des öffentlichen Rechts angebracht werden, unter Verwendung der in der Anlage 1 festgelegten Namen in deutscher Sprache und in der Sprache der in Betracht kommenden Volksgruppen zu verfassen. (2) (Verfassungsbestimmung) Die Verpflichtung gemäß Abs. 1 gilt für die Hinweiszeichen „Ortstafel“ und „Ortsende“, aber auch für sonstige Hinweisschilder im Bereich der in der Anlage 1 bezeichneten Gebietsteile, mit denen auf von der Anlage 1 erfasste Gebietsteile hingewiesen wird. […] Die Bezeichnungen in der Sprache der Volksgruppen sind in der gleichen Form und Größe anzubringen wie die Bezeichnungen in deutscher Sprache. (3) (Verfassungsbestimmung) Die zuständigen Organe sind verpflichtet, die Bezeichnungen und Aufschriften topographischer Natur gemäß Abs. 1 und 2 ohne unnötigen Aufschub anzubringen. (4) Topographische Bezeichnungen, die nur in der Sprache einer Volksgruppe bestehen, sind von Gebietskörperschaften unverändert zu verwenden.“
* **§ 24 Abs 8:** „Das Inkrafttreten des Bundesgesetzes BGBl. I Nr. 46/2011 darf nicht dazu verwendet werden, zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bestehende zweisprachige Bezeichnungen und Aufschriften topographischer Natur, die von Gebietskörperschaften oder von sonstigen Körperschaften und Anstalten des öffentlichen Rechts angebracht wurden, zu beseitigen.“
* **§ 22a:** „(Verfassungsbestimmung) Sofern es zu Gebietsänderungen der in den Anlagen 1 und 2 bezeichneten Gebietsteile, insbesondere durch die Trennung oder Zusammenlegung von Gemeinden, kommt, können diese Bezeichnungen in den Anlagen 1 und 2 nach Anhörung der Landesregierung durch Verordnung der Bundesregierung den Änderungen angepasst werden.“
* **Anlage 1:** „Anlage 1 (Verfassungsbestimmung) I. Burgenland A. Deutsche und kroatische Sprache 1. Politischer Bezirk Eisenstadt-Umgebung Gemeinden Hornstein … Vorištan Klingenbach … Klimpuh […]“ (Anfang des Wortlauts; die Anlage nennt Gemeinden mit ihren Namen in der Sprache der Volksgruppe und wird nicht nachgebildet).
* **Art 7 Z 3 Satz 2 StV Wien:** „In solchen Bezirken werden die Bezeichnungen und Aufschriften topographischer Natur sowohl in slowenischer oder kroatischer Sprache wie in Deutsch verfaßt.“ (`NOR12005177`)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)

Abgefragt: `ris.py judikatur "VolksgruppenG §12" --gericht Vfgh` (6 Treffer: V124/10, V9/10, V310/08, V81/06, V64/05, B629/78). Gelesen: V124/10 im Rechtssatz und im Volltext; die übrigen nur als Treffer (Normliste).

* **VfGH V124/10 ua** (25. 2. 2011, ECLI:AT:VFGH:2011:V124.2010, `JFR_09889775_10V00124_01`): Aufhebung der Topographieverordnung-Kärnten BGBl. II Nr. 245/2006 sowie von Bestimmungen in Verordnungen der Bezirkshauptmannschaften Villach und Völkermarkt hinsichtlich der Ortsbezeichnungen Eberndorf, Sittersdorf, Hart, Frög, Gösselsdorf, Lauchenholz, Gablern, St. Primus-Nageltschach, Bad Eisenkappel und Loibach sowie der Ortsgebiete Edling und Mökriach (Leitsatz);
  „Die genannten Ortschaften weisen - über einen längeren Zeitraum betrachtet - einen Minderheitenprozentsatz von jedenfalls mehr als 10% auf; sie sind daher als Verwaltungsbezirke mit gemischter Bevölkerung iSd Art7 Z3 zweiter Satz StV Wien zu qualifizieren.“ Die Aufhebungen traten mit 30. 9. 2011 in Kraft (Frist).
  Das Volksgruppengesetz selbst wurde mit BGBl. I Nr. 46/2011 (in Kraft ab 27. 7. 2011 nach der RIS-Abkürzung und § 24) geändert: § 12 Abs 4 neu, Verfassungsbestimmungen in § 12 Abs 1 bis 3 und Anlage 1, Außerkrafttreten der Topographieverordnungen Burgenland und Kärnten (§ 24 Abs 6 Z 1 bis 3).
  **Die Entscheidung V124/10 betrifft die Rechtslage vor der Novelle 2011**; zum Verhältnis von Art 7 Z 3 Satz 2 StV Wien zu § 12 und Anlage 1 nach der Novelle ist keine Entscheidung gelesen.

## Modell

* **`pruefeParagraph12`:** Anbringer (Tatsache: Gebietskörperschaft, sonstige Körperschaft oder Anstalt des öffentlichen Rechts, privat) und Lage im Bereich der Anlage 1 (Wertung). Anbringer außerhalb der Aufzählung: `nichtErfasst` (kein Verbot). Im Bereich der Anlage 1: `zweisprachigZuVerfassen`.
* **`gemeindeMussZweisprachig`:** Verbindet die beiden Grundlagen: § 12 Abs 1 (Anlage 1) und Art 7 Z 3 Satz 2 StV Wien (Ortschaft mit mehr als 10 Prozent über einen längeren Zeitraum, V124/10). `ja`, wenn eine der beiden `ja`; sonst `offen`; **nie `nein`**: Die Marke von 10 Prozent ist als hinreichend gelesen (G213/01, V124/10); dass sie nicht notwendig ist, ist ein Schluss des Modells (kein Rechtssatz), und ob Art 7 Z 3 Satz 2 nach der Novelle 2011 über die Anlage 1 hinausreicht, ist nicht gelesen. **Annahme am Aufrufort:** V124/10 (25. 2. 2011) liegt **vor** der Novelle BGBl. I Nr. 46/2011 und vor der Fassung von 2026; `ja` über die 10-%-Marke heißt nur „nach V124/10“, nicht „heute entschieden“.
* **Rang:** § 12 Abs 1 bis 3 und Anlage 1 sind ausdrücklich Verfassungsbestimmungen; § 12 Abs 4 nicht (`paragraph12Rang`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Ob ein Ort im Bereich der Anlage 1 liegt und ob der Minderheitenanteil über einen längeren Zeitraum mehr als 10 Prozent beträgt, sind Wertungen ohne Voreinstellung außer `offen`. `offen` heißt nie „zweisprachige Tafel nötig“ und nie „nicht nötig“.
Es gibt keinen Ausgang „keine zweisprachige Aufschrift nötig“: Ein Ort außerhalb der Anlage 1 mit weniger als 10 Prozent bleibt `offen`.

## Befunde

* **Anlage 1 genügt (`anlage1_genuegt`):** Liegt der Ort im Bereich der Anlage 1 (`ja`), ist `gemeindeMussZweisprachig` `ja`, gleichgültig wie der 10-Prozent-Teil steht; das ist die Wirkung der Verfassungsbestimmung des § 12 Abs 1.
* **10 Prozent genügen ebenfalls (`zehn_prozent_genuegt`):** Auch außerhalb der Anlage 1 ergibt eine Ortschaft mit mehr als 10 Prozent über einen längeren Zeitraum `ja` (V124/10 vor der Novelle; ob das nach 2011 fortgilt, ist nicht gelesen).
* **Keine Verneinung (`nie_nein`):** Das Modell hat für `gemeindeMussZweisprachig` keinen `nein`-Ausgang.
* **Privat ist nicht erfasst (`privat_nicht_erfasst`):** Aufschriften, die kein Träger öffentlicher Gewalt anbringt, fallen nicht unter § 12 Abs 1.

## Spannungen

Keine zusätzlichen: Das Verhältnis von Wortlaut „Bezirke“ und Rechtsprechung „Ortschaften“ und die Stufung nach der Novelle stehen als Spannungen in `StVWien.Minderheitenrechte`.

## Nicht modelliert

* Der Inhalt der Anlage 1 (die Gebietsteile und ihre Namen; gelesen ist nur der Anfang) und ihre Anpassung nach § 22a.
* § 24 Abs 8 (Beseitigungsverbot für bestehende zweisprachige Aufschriften), die Form und Größe der Aufschriften (§ 12 Abs 2) und die Frist „ohne unnötigen Aufschub“ (§ 12 Abs 3).
* Die Topographieverordnungen (außer Kraft nach § 24 Abs 6) und die Verfahren der Bezirkshauptmannschaften.
* Die Rechtsprechung nach 2011, die Verwaltungsgerichte und der EGMR (nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VoGrG.Topographie

open Grundlagen.Wertung
open StVWien.Minderheitenrechte (Minderheit Land TopographieErgebnis pruefeTopographie)

/-- Wer eine topographische Bezeichnung anbringt. -/
inductive Anbringer where
  | gebietskoerperschaft
  | sonstigeKoerperschaftOeffentlichenRechts
  | anstaltOeffentlichenRechts
  | privat
  deriving DecidableEq, Repr

/-- § 12 Abs 1 bindet Gebietskörperschaften, sonstige Körperschaften und Anstalten des öffentlichen Rechts. -/
def Anbringer.erfasst : Anbringer → Bool
  | .privat => false
  | _ => true

/-- Ergebnis der Prüfung von § 12. -/
inductive Ergebnis12 where
  /-- Der Anbringer ist nicht erfasst (privat): § 12 Abs 1 greift nicht. Kein Verbot. -/
  | nichtErfasst
  /-- Der Ort liegt nicht im Bereich der Anlage 1: § 12 Abs 1 greift nicht (sagt nichts über Art 7 Z 3 Satz 2 StV Wien). -/
  | nichtInAnlage1
  /-- Bezeichnungen und Aufschriften sind in deutscher und in der Sprache der Volksgruppe zu verfassen (Verfassungsbestimmung). -/
  | zweisprachigZuVerfassen
  | offen
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1:** Anbringer (Tatsache), Lage im Bereich der Anlage 1 (Wertung; die Anlage wird nicht nachgebildet). -/
def pruefeParagraph12 (a : Anbringer) (inAnlage1 : Wertung) : Ergebnis12 :=
  if a.erfasst = false then .nichtErfasst
  else match inAnlage1 with
    | .ja => .zweisprachigZuVerfassen
    | .nein => .nichtInAnlage1
    | .offen => .offen

theorem paragraph12_alle_ausgaenge :
    pruefeParagraph12 .privat .ja = .nichtErfasst ∧ pruefeParagraph12 .gebietskoerperschaft .ja = .zweisprachigZuVerfassen ∧
    pruefeParagraph12 .anstaltOeffentlichenRechts .nein = .nichtInAnlage1 ∧ pruefeParagraph12 .sonstigeKoerperschaftOeffentlichenRechts .offen = .offen := by
  decide

theorem privat_nicht_erfasst (w : Wertung) : pruefeParagraph12 .privat w = .nichtErfasst := by
  cases w <;> rfl

/-- Der Rang der Absätze von § 12: Abs 1 bis 3 sind ausdrücklich Verfassungsbestimmungen (`ja`); Abs 4 nicht ausgewiesen (`offen`, nie `nein`). -/
def paragraph12Rang (absatz : Nat) : Wertung := if absatz ≤ 3 ∧ 1 ≤ absatz then .ja else .offen

theorem paragraph12_rang_beispiele :
    paragraph12Rang 1 = .ja ∧ paragraph12Rang 3 = .ja ∧ paragraph12Rang 4 = .offen ∧ paragraph12Rang 0 = .offen := by decide

/-- **Muss die Gemeinde (oder ein anderer Träger öffentlicher Gewalt) zweisprachig bezeichnen?** `ja`, wenn § 12 Abs 1 (Anlage 1) oder Art 7 Z 3 Satz 2 StV Wien (mehr als 10 Prozent über einen längeren Zeitraum) greift; sonst `offen`, nie `nein`. -/
def gemeindeMussZweisprachig (a : Anbringer) (inAnlage1 : Wertung) (sprache : Minderheit) (land : Land) (laengerUeberZehnProzent : Wertung) : Wertung :=
  match pruefeParagraph12 a inAnlage1, pruefeTopographie sprache land laengerUeberZehnProzent with
  | .zweisprachigZuVerfassen, _ => .ja
  | _, .zweisprachigZuVerfassen => if a.erfasst = true then .ja else .offen
  | _, _ => .offen

/-- **Anlage 1 genügt:** Ein erfasster Anbringer im Bereich der Anlage 1 ist zweisprachig bindend, gleich wie die übrigen Wertungen stehen. -/
theorem anlage1_genuegt (a : Anbringer) (h : a.erfasst = true) (s : Minderheit) (l : Land) (w : Wertung) :
    gemeindeMussZweisprachig a .ja s l w = .ja := by
  cases a <;> simp_all [Anbringer.erfasst, gemeindeMussZweisprachig, pruefeParagraph12]

/-- **Zehn Prozent genügen:** Auch außerhalb der Anlage 1 ergibt eine Ortschaft mit mehr als 10 Prozent über einen längeren Zeitraum (V124/10) `ja`, wenn die Minderheit und das Land genannt sind. -/
theorem zehn_prozent_genuegt :
    gemeindeMussZweisprachig .gebietskoerperschaft .nein .slowenisch .kaernten .ja = .ja := by decide

/-- **Keine Verneinung:** Das Ergebnis ist nie `nein`; ein Ort außerhalb der Anlage 1 mit weniger als 10 Prozent bleibt `offen`. -/
theorem nie_nein (a : Anbringer) (i : Wertung) (s : Minderheit) (l : Land) (w : Wertung) :
    gemeindeMussZweisprachig a i s l w ≠ .nein := by
  cases a <;> cases i <;> cases s <;> cases l <;> cases w <;> decide

theorem ausserhalb_anlage1_unter_zehn_offen :
    gemeindeMussZweisprachig .gebietskoerperschaft .nein .slowenisch .kaernten .nein = .offen := by decide

/-- Ein privater Anbringer ist durch Anlage 1 nicht gebunden; auch bei mehr als 10 Prozent nur `offen`. -/
theorem privat_nur_offen : gemeindeMussZweisprachig .privat .ja .slowenisch .kaernten .ja = .offen := by decide

end AustrianLawLean.VoGrG.Topographie
