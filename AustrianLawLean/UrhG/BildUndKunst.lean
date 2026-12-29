import AustrianLawLean.UrhG.Vervielfaeltigung

/-!
# Kunst im öffentlichen Raum, Bild im Hintergrund, Kataloge, Bildnis-Abzüge (§§ 42e, 54, 55 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 29. Dezember 2026, CC BY 4.0. § 42e (`NOR40173344`), § 54 (`NOR40173320`), § 55 (`NOR40108951`).

* **Bild im Hintergrund (§ 42e):** frei, wenn das Werk nur zufällig oder beiläufig und ohne Bezug zum eigentlichen Gegenstand mitgenutzt wird.
* **Straßenbild (§ 54 Abs 1 Z 5):** Bauwerke und Kunstwerke, die dauerhaft an einem öffentlichen Ort stehen, dürfen abgebildet und im Internet gezeigt werden. Nicht: Nachbauen, ein Gemälde dauerhaft an einem solchen Ort anbringen, eine Plastik als Plastik nachmachen.
* **Kataloge (§ 54 Abs 1 Z 1 und 2) und Schulbuch (Z 3):** eng begrenzt, mit Vergütung beim Schulbuch.
* **Bildnis auf Bestellung (§ 55):** Besteller, Abgebildete und bestimmte Angehörige dürfen Lichtbilder davon machen, wenn nichts anderes vereinbart ist. Bei Fotos nur, wenn man sie vom Berechtigten nicht oder nur sehr schwer bekommt.

* **Geltung:** Gerechnet ist die Fassung vom 29. Dezember 2026. §§ 42e und 54 gelten in dieser Fassung seit 1. Oktober 2015, § 55 seit 1. Jänner 2010. Ältere Fälle sind nicht geprüft.

Ob ein Bild auch die abgebildete Person verletzt, ist eine eigene Frage (§ 78, `UrhG/Bildnis.lean`).

## Rechtsprechung

Gelesen als Rechtssätze (RIS Justiz, am 29. Dezember 2026), nicht im Volltext.

* RS0076861: Die Freiheit gilt nicht nur für die Außenansicht; dem Gesetz ist nicht zu entnehmen, »daß diese freie Werknutzung nur für die Außenansicht von Bauwerken gelten sollte«.
* RS0076850: Bei ausgeführten Bauwerken muss das Haus nicht an einem öffentlichen Ort stehen; bei anderen Werken schon.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 42e, 54, 55 UrhG: Bild im Hintergrund, Straßenbild, Kataloge, Schulbuch, Bildnis auf Bestellung | `strassenbild_beispiele`, `beiwerk_beispiele`

namespace AustrianLawLean.UrhG.BildUndKunst

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG (allesErfuellt nurUeberVerwertungsgesellschaft verguetungGeschuldet)

/-- § 42e: Unwesentliches Beiwerk: zufällig oder beiläufig und ohne Bezug zum eigentlichen Gegenstand.
    * @key 10001848/p42e/t1 -/
def beiwerkGreift (zufaelligOderBeilaeufig ohneBezugZumGegenstand : Wertung) : Wertung := und zufaelligOderBeilaeufig ohneBezugZumGegenstand

/-- **Poster im Hintergrund:** Hängt es zufällig im Video vom Geburtstag, stört das nicht. Wird es gezeigt, weil es um das Poster geht, hilft § 42e nicht. -/
theorem beiwerk_beispiele :
    beiwerkGreift ja ja = ja ∧ beiwerkGreift ja nein = nein ∧ beiwerkGreift nein ja = nein ∧ beiwerkGreift offen ja = offen := by decide

/-- Was mit dem Kunstwerk am öffentlichen Ort geschieht (§ 54 Abs 1 Z 5). -/
inductive Handlung where
  /-- Vervielfältigen, etwa fotografieren. -/
  | vervielfaeltigen
  /-- Verbreiten, durch optische Einrichtungen vorführen, senden oder zur Verfügung stellen. -/
  | zeigen
  /-- Ein Werk der Baukunst nachbauen. -/
  | nachbauen
  /-- Ein Gemälde oder eine Grafik vervielfältigen, um sie dauerhaft an einem solchen Ort anzubringen. -/
  | gemaeldeAnOeffentlichemOrtAnbringen
  /-- Eine Plastik durch eine Plastik vervielfältigen. -/
  | plastikNachformen
  deriving DecidableEq, Repr

/-- § 54 Abs 1 Z 5: Freiheit des Straßenbildes. `bauwerkAusgefuehrt`: ausgeführter Bau, sonst `bleibendOeffentlich`: Werk, das dazu angefertigt wurde, sich bleibend an einem öffentlichen Ort zu befinden. Die drei Ausnahmen des Schlussteils schließen aus.
    * @key 10001848/p54/abs1/z5 -/
def strassenbildGreift (h : Handlung) (bauwerkAusgefuehrtOderBleibendOeffentlich : Wertung) : Wertung :=
  match h with
  | .vervielfaeltigen | .zeigen => bauwerkAusgefuehrtOderBleibendOeffentlich
  | .nachbauen | .gemaeldeAnOeffentlichemOrtAnbringen | .plastikNachformen => nein

/-- **Straßenbild:** Die Statue am Platz darf fotografiert und auf die eigene Seite gestellt werden. Eine Kopie als Statue, das Gemälde als neue Wandmalerei und der Nachbau des Hauses sind nicht gedeckt. Eine Leihgabe in der Ausstellung steht nicht bleibend öffentlich. -/
theorem strassenbild_beispiele :
    strassenbildGreift .vervielfaeltigen ja = ja ∧ strassenbildGreift .zeigen ja = ja ∧ strassenbildGreift .vervielfaeltigen nein = nein ∧ strassenbildGreift .zeigen offen = offen ∧
    strassenbildGreift .nachbauen ja = nein ∧ strassenbildGreift .gemaeldeAnOeffentlichemOrtAnbringen ja = nein ∧ strassenbildGreift .plastikNachformen ja = nein := by decide

/-- § 54 Abs 1 Z 1: Verzeichnis einer öffentlichen Sammlung: Werke nach bleibend zur Sammlung gehörenden Stücken, vom Eigentümer für Besucher herausgegeben, soweit zur Förderung des Besuchs erforderlich. Jede andere kommerzielle Nutzung ist ausgeschlossen.
    * @key 10001848/p54/abs1/satz1
    * @key 10001848/p54/abs1/z1 -/
def sammlungsverzeichnisGreift (bleibendInSammlung vomEigentuemerFuerBesucher zurFoerderungErforderlich : Wertung) (andereKommerzielleNutzung : Bool) : Wertung :=
  allesErfuellt [bleibendInSammlung, vomEigentuemerFuerBesucher, zurFoerderungErforderlich, ofBool (!andereKommerzielleNutzung)]

/-- § 54 Abs 1 Z 2: Verzeichnis oder Werbeschrift für Versteigerung oder Verkauf: veröffentlichte Werke, Stücke, die zum Kauf angeboten werden, soweit zur Förderung der Veranstaltung erforderlich. Die Schrift wird gratis oder höchstens zu den Herstellungskosten abgegeben.
    * @key 10001848/p54/abs1/z2 -/
def verkaufskatalogGreift (veroeffentlicht zumKaufAngeboten zurFoerderungErforderlich : Wertung) (preisCent herstellungskostenCent : Nat) (andereKommerzielleNutzung : Bool) : Wertung :=
  allesErfuellt [veroeffentlicht, zumKaufAngeboten, zurFoerderungErforderlich, ofBool (decide (preisCent ≤ herstellungskostenCent) && !andereKommerzielleNutzung)]

/-- § 54 Abs 1 Z 3: Einzelne erschienene Werke der bildenden Künste in einem Schul- oder Unterrichtsbuch: zur Erläuterung des Inhalts oder zur Kunsterziehung der Jugend, ohne kommerziellen Zweck. Mit Rechten der Verwertungsgesellschaft auch kommerziell (§ 59c, `gedeckt`).
    * @key 10001848/p54/abs1/z3 -/
def bildImSchulbuchGreift (einzelnesErschienenesWerk schulbuch erlaeuterungOderKunsterziehung gedeckt : Wertung) : Wertung :=
  allesErfuellt [einzelnesErschienenesWerk, schulbuch, erlaeuterungOderKunsterziehung, gedeckt]

/-- **Katalog und Schulbuch:** Das Auktionshaus darf im Katalog abbilden, solange es den Katalog höchstens zum Selbstkostenpreis abgibt. -/
theorem urhg_katalog_beispiele :
    sammlungsverzeichnisGreift ja ja ja false = ja ∧ sammlungsverzeichnisGreift ja ja ja true = nein ∧ sammlungsverzeichnisGreift ja nein ja false = nein ∧ sammlungsverzeichnisGreift nein ja ja false = nein ∧
    verkaufskatalogGreift ja ja ja 500 500 false = ja ∧ verkaufskatalogGreift ja ja ja 501 500 false = nein ∧ verkaufskatalogGreift ja ja ja 0 500 false = ja ∧ verkaufskatalogGreift ja ja ja 0 0 true = nein ∧ verkaufskatalogGreift ja nein ja 0 0 false = nein ∧
    bildImSchulbuchGreift ja ja ja ja = ja ∧ bildImSchulbuchGreift ja nein ja ja = nein ∧ bildImSchulbuchGreift ja ja nein ja = nein ∧ bildImSchulbuchGreift ja ja ja nein = nein := by decide

/-- **Jede Voraussetzung zählt:** Ein unveröffentlichtes Werk darf nicht in den Verkaufskatalog, ein nicht erschienenes nicht ins Schulbuch. -/
theorem jede_voraussetzung_zaehlt_kataloge :
    verkaufskatalogGreift nein ja ja 0 0 false = nein ∧ verkaufskatalogGreift ja ja nein 0 0 false = nein ∧ bildImSchulbuchGreift nein ja ja ja = nein := by decide

/-- **Vergütung im Schulbuch:** Für die Nutzung nach § 54 Abs 1 Z 3 ist eine Vergütung geschuldet, die nur eine Verwertungsgesellschaft verlangt.
    * @key 10001848/p54/abs2/satz1
    * @key 10001848/p54/abs2/satz2 -/
theorem verguetung_kunst_im_schulbuch :
    verguetungGeschuldet (bildImSchulbuchGreift ja ja ja ja) = ja ∧ verguetungGeschuldet (bildImSchulbuchGreift ja nein ja ja) = offen ∧ nurUeberVerwertungsgesellschaft ja false = nein := by decide

/-- Wer die Abzüge eines Bildnisses machen will (§ 55 Abs 1). -/
inductive Berechtigter where
  /-- Besteller oder sein Erbe. -/
  | bestellerOderErbe
  /-- Die abgebildete Person. -/
  | abgebildeter
  /-- Nach dem Tod des Abgebildeten: Verwandter in gerader Linie, überlebender Ehegatte oder Lebensgefährte. -/
  | angehoeriger
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Art des Bildnisses (§ 55 Abs 2). -/
inductive Bildart where
  /-- Gemalt, gezeichnet oder plastisch, nicht in einem Druck- oder fotografischen Verfahren. -/
  | handgefertigt
  /-- In einem Druck-, fotografischen oder ähnlichen Verfahren, etwa ein Foto. -/
  | fotografischOderGedruckt
  deriving DecidableEq, Repr

/-- § 55 Abs 1 und 2: Darf jemand einzelne Lichtbilder des bestellten Bildnisses machen oder machen lassen? `einzelne`: „einzelne Lichtbilder“ (Abs 1). `beschaffungNichtOderNurSchwer`: Weitere Stücke sind vom Berechtigten nicht oder nur mit unverhältnismäßig großen Schwierigkeiten zu bekommen.
    * @key 10001848/p55/abs1
    * @key 10001848/p55/abs2 -/
def bildnisAbzugGreift (wer : Berechtigter) (verstorben : Bool) (art : Bildart) (einzelne aufBestellung abweichendesVereinbart beschaffungNichtOderNurSchwer : Wertung) : Wertung :=
  let berechtigt : Bool := match wer with
    | .bestellerOderErbe => true
    | .abgebildeter => !verstorben
    | .angehoeriger => verstorben
    | .andere => false
  allesErfuellt [ofBool berechtigt, einzelne, aufBestellung, abweichendesVereinbart.nicht, if art == .handgefertigt then ja else beschaffungNichtOderNurSchwer]

/-- § 55 Abs 3: Dürfen die erlaubten Kopien verbreitet werden? Unentgeltlich ja. `nein` heißt nur: Diese Erlaubnis hilft nicht (bei Entgelt oder unzulässiger Kopie).
    * @key 10001848/p55/abs3 -/
def unentgeltlicheWeitergabeGreift (zulaessigeKopie : Wertung) (entgeltlich : Bool) : Wertung := und zulaessigeKopie (ofBool (!entgeltlich))

/-- **Hochzeitsfoto:** Vom Fotografen nachbestellbar: keine eigenen Abzüge. Hat das Studio geschlossen: ja, für das Paar. Ein gemaltes Porträt darf auch so fotografiert werden. -/
theorem bildnisabzug_beispiele :
    bildnisAbzugGreift .bestellerOderErbe false .fotografischOderGedruckt ja ja nein ja = ja ∧ bildnisAbzugGreift .bestellerOderErbe false .fotografischOderGedruckt ja ja nein nein = nein ∧
    bildnisAbzugGreift .abgebildeter false .handgefertigt ja ja nein nein = ja ∧ bildnisAbzugGreift .abgebildeter true .handgefertigt ja ja nein nein = nein ∧ bildnisAbzugGreift .angehoeriger true .handgefertigt ja ja nein nein = ja ∧
    bildnisAbzugGreift .angehoeriger false .handgefertigt ja ja nein nein = nein ∧ bildnisAbzugGreift .andere false .handgefertigt ja ja nein nein = nein ∧ bildnisAbzugGreift .bestellerOderErbe false .handgefertigt ja nein nein nein = nein ∧
    bildnisAbzugGreift .bestellerOderErbe false .handgefertigt ja ja ja nein = nein ∧ bildnisAbzugGreift .bestellerOderErbe false .handgefertigt ja ja offen nein = offen ∧
    bildnisAbzugGreift .bestellerOderErbe false .handgefertigt nein ja nein nein = nein ∧
    unentgeltlicheWeitergabeGreift ja false = ja ∧ unentgeltlicheWeitergabeGreift ja true = nein ∧ unentgeltlicheWeitergabeGreift nein false = nein := by decide

end AustrianLawLean.UrhG.BildUndKunst
