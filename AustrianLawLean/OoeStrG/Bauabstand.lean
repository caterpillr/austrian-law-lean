import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Oö. Straßengesetz 1991: Zustimmung zu Bauwerken neben öffentlichen Straßen (§ 18 Abs 1, § 40a Abs 3 Z 3) und Anrainer (§ 2 Z 12)

Fassung: RIS, Landesrecht Oberösterreich, geltende Fassung am 16. Dezember 2026 (CC BY 4.0). Gesetzesnummer 10000313,
Stammfassung LGBl. Nr. 84/1991, zuletzt geändert durch LGBl. Nr. 13/2024. Dokumentnummern der geltenden Fassung (jeweils die Bestimmung, gültig ab 1. 2. 2024 bzw. 1. 7. 2008):
§ 2 `LOO40024687`, § 8 `LOO40024689` (gültig ab 1. 2. 2024), § 18 `LOO40024696`, § 40a `LOO40008793` (Abs 3 Z 3).

Zitate:
* **§ 18 Abs 1:** „Soweit der Bebauungsplan nichts anderes festlegt, dürfen Bauwerke und sonstige Anlagen, wie lebende Zäune,
  Hecken, Park- und Lagerplätze, Teiche, Sand- und Schottergruben, an öffentlichen Straßen, ausgenommen Verkehrsflächen gemäß
  § 8 Abs. 2 Z 3, innerhalb eines Bereichs von acht Metern neben dem Straßenrand nur mit Zustimmung der Straßenverwaltung
  errichtet werden.“ „Eine solche Zustimmung ist auch bei Bauführungen über oder unter öffentlichen Straßen erforderlich.“ „Die Zustimmung ist zu erteilen, wenn dadurch die gefahrlose Benützbarkeit der Straße und Rücksichten
  auf künftige Straßenbaumaßnahmen nicht beeinträchtigt werden.“ „Wird die Zustimmung nicht oder nicht binnen einer Frist von
  sechs Wochen ab schriftlicher Antragstellung erteilt, entscheidet über die Zulässigkeit die Behörde mit Bescheid, erforderlichenfalls
  unter Vorschreibung von Auflagen, Bedingungen sowie Befristungen, wobei in diesem Verfahren der Straßenverwaltung Parteistellung
  zukommt.“
* **§ 18 Abs 2:** „Die Beseitigung von entgegen des Abs. 1 errichteten Bauwerken oder Anlagen ist dem Eigentümer über Antrag der
  Straßenverwaltung von der Behörde mit Bescheid aufzutragen.“
* **§ 2 Z 12:** „Anrainer: die Eigentümer jener Grundstücke, die innerhalb eines Bereichs von 25 m neben der öffentlichen Straße
  liegen; bei Verkehrsflächen des Landes außerhalb des Ortsgebiets darüber hinaus die Eigentümer jener Grundstücke, die innerhalb
  eines Bereichs von 50 m neben der öffentlichen Straße liegen;“
* **§ 8 Abs 1 (Verkehrsflächen des Landes):** „Verkehrsflächen des Landes sind: 1. Landesstraßen, das sind Straßen, die durch Verordnung der
  Landesregierung gewidmet und als solche eingereiht (§ 11 Abs. 1) sind; 2. Radhauptrouten, das sind Straßen, die vorwiegend dem
  Alltagsradverkehr dienen und durch Verordnung der Landesregierung gewidmet und als solche eingereiht (§ 11 Abs. 1) sind.“
* **§ 8 Abs 2 Z 3 (Radfahrwege, Fußgängerwege, Wanderwege):** „Radfahrwege, Fußgängerwege und Wanderwege, das sind Straßen, die durch
  Verordnung gewidmet und jeweils als solche eingereiht (§ 11 Abs. 1) sind oder Grundstücke, die im Grundbuch als öffentliches Gut der
  Gemeinde eingetragen sind und für den Fußgänger- oder Fahrradverkehr bestimmt sind.“
* **§ 2 Z 11 (Straßenrand):** „der äußere Rand des Straßengrabens, bei aufgedämmten Straßen der Böschungsfuß, bei im Gelände
  eingeschnittenen Straßen die obere Einschnittskante, in Ermangelung von Gräben und Böschungen der äußere Rand des
  Straßenbankettes; ist auch dieser nicht feststellbar, der äußere Rand der tatsächlich für den Verkehr benützten Fläche;“
* **§ 40a Abs 1** (Auszug): „Die gemäß § 4 des Bundesgesetzes über die Auflassung und Übertragung von Bundesstraßen (Artikel 5 des
  Bundesstraßen-Übertragungsgesetzes) dem Land übertragenen Straßenzüge in Oberösterreich, die bereits gebaut sind oder für die
  bereits rechtswirksame Verordnungen nach § 4 des Bundesstraßengesetzes 1971 bestehen, gelten als Landesstraßen im Sinn des § 8
  Abs. 1“
* **§ 40a Abs 3 Z 3** (für Landesstraßen nach Abs 1): „§ 18 gilt mit der Maßgabe, dass die Errichtung
  von Bauten und sonstigen Anlagen innerhalb eines Bereichs von 15 Metern neben dem Straßenrand nur mit Zustimmung der
  Straßenverwaltung zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Oberösterreich.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 17. 12. 2026 (VwGH; Lvwg und Vfgh nicht abgefragt) mit dem RIS-Kürzel `LStG OÖ 1991`: `python3 tools/ris.py judikatur
"LStG OÖ 1991 §18" --gericht Vwgh` ergibt 17 Rechtssätze (in `stand/` unter `judikatur` gesichtet). Die frühere Angabe dieses Kopfes, ein Rechtssatz
zu § 18 sei nicht gefunden worden, beruhte auf einer Suche mit einem falschen Kürzel und ist überholt (Review PR #1152).

**Fassung und Reichweite:** Die gelesenen Rechtssätze gehören zu Erkenntnissen von 1998 bis 2008. Die Fassung vom 15. 6. 2004 (RIS, LGBl. Nr. 82/1997) hatte
in Satz 3 nur die gefahrlose Benützbarkeit der Straße und noch keine Rücksichten auf künftige Straßenbaumaßnahmen; Satz 2 (Bauführungen über oder
unter öffentlichen Straßen) und die Auflagen in Satz 5 fehlten. Die Rechtssätze sagen deshalb nichts zum zweiten Merkmal des geltenden Satzes 3
(Rücksichten auf künftige Straßenbaumaßnahmen); was für dieses Merkmal daraus folgen soll, wäre Analogie. Für die Erkenntnisse von 2008
(2006/05/0060, 2007/05/0132) ist die damalige Fassung nicht geprüft. Alle Rechtssätze sind solche des VwGH (letzte Instanz).

* **VwGH 99/05/0137, Rechtssatz (ECLI:AT:VWGH:1999:1999050137.X01, Erkenntnis vom 28. 9. 1999, Fassung LGBl. Nr. 82/1997):** Die Aufzählung der Anlagen
  in Abs 1 ist (ECLI:AT:VWGH:1999:1999050137.X01) »nicht taxativ«; ein Maschendrahtzaun an Holzstehern ist »lebenden Zäunen und Hecken dann gleichzuhalten, wenn die gefahrlose Benützbarkeit nicht wegen der Sichtbeeinträchtigung sondern wegen der mangelnden Durchfahrtsbreite«
  beeinträchtigt wird. Reichweite: Zaun an einer Gemeindestraße mit Böschung gegenüber. Das Modell setzt eine Anlage im Sinn des Abs 1 voraus und prüft den Anlagenbegriff nicht.
* **VwGH 99/05/0137, Entscheidungstext (ECLI:AT:VWGH:1999:1999050137.X00, `JWT_1999050137_19990928X00`, kein Rechtssatz):** Weil der Gemeinderat zu Recht von einer Beeinträchtigung
  der gefahrlosen Benützbarkeit ausging, »wäre eine solche Zustimmung auch nicht zu erteilen«. Diese Aussage steht nur in der Begründung der Entscheidung, nicht im Rechtssatz
  (ECLI:AT:VWGH:1999:1999050137.X01 sagt dazu nichts), und erging zur Fassung von 1997 (nur gefahrlose Benützbarkeit). Das Modell führt sie als getrennte Lesart (`pruefeNachVwgh`,
  Satz `vwgh_lesart_unterschied`) und wendet sie nur auf das Merkmal an, das der Gerichtshof beurteilt hat (gefahrlose Benützbarkeit), nicht auf die Rücksichten auf künftige
  Straßenbaumaßnahmen.
* **VwGH 97/05/0340, Rechtssatz (ECLI:AT:VWGH:1998:1997050340.X01, Erkenntnis vom 16. 4. 1998; gleich VwGH 2003/05/0202, ECLI:AT:VWGH:2004:2003050202.X01):** Eine verweigerte Zustimmung
  ist (ECLI:AT:VWGH:1998:1997050340.X01) unter dem Gesichtspunkt zu prüfen, ob »die gefahrlose Benützbarkeit der Straße nicht beeinträchtigt wird«; dabei sind (ebenda) »die im § 13 Abs 1 OÖ LStG 1991 angeführten Schutzgüter als Beurteilungsmaßstab heranzuziehen«
  (ECLI:AT:VWGH:1998:1997050340.X01). Die Rechtssätze sagen nicht ausdrücklich, dass die Zustimmung bei Beeinträchtigung zu versagen ist; sie stützen aber die Beeinträchtigung als Prüfmaßstab
  der verweigerten Zustimmung, also den Inhalt der Wertung ‚gefahrlose Benützbarkeit‘ (Frage der offenen Zustimmungs-Wertung). Reichweite: Gartenmauer und Weidezaun unmittelbar an der Grundstücksgrenze zur Gemeindestraße.
* **VwGH 97/05/0340, Rechtssätze X02 und X03 (gleich 2003/05/0202 X02 und X03):** Als Kriterien gelten die Aspekte ‚Leichtigkeit, Flüssigkeit und Sicherheit des Verkehrs‘ und die Ableitung der Straßenwässer; sie beziehen sich auf Schutzgüter des § 13 Abs 1
  (ECLI:AT:VWGH:1998:1997050340.X02, ECLI:AT:VWGH:1998:1997050340.X03).
* **VwGH 97/05/0340, Rechtssatz X04 (ECLI:AT:VWGH:1998:1997050340.X04):** Für die Beurteilung der Zulässigkeit braucht es »nachvollziehbarer Feststellungen, aus welchen Gründen eine GEFAHRLOSE Benützbarkeit der Straße durch die Errichtung eines solchen Baues BEEINTRÄCHTIGT WIRD«.
  Das Modell nimmt die Beeinträchtigung als Eingabe (Wertung); ein `ja` setzt solche Feststellungen voraus, die das Modell nicht prüft.
* **VwGH 97/05/0340, Rechtssatz X05 (ECLI:AT:VWGH:1998:1997050340.X05) und VwGH 2003/05/0202, Rechtssatz X04 (ECLI:AT:VWGH:2004:2003050202.X04):** Einzelfälle: Eine Mauer, die eine straßenbegleitende Entwässerungsanlage Überflutung und Eisglätte bewirken lässt,
  ist (ECLI:AT:VWGH:1998:1997050340.X05) »jedenfalls von einer Beeinträchtigung der gefahrlosen Benützbarkeit der Straße iSd § 18 Abs 1 OÖ LStG 1991 auszugehen«; ein Weidezaun mit festem Betonfundament ist (ECLI:AT:VWGH:2004:2003050202.X04) »geeignet, die Benützbarkeit derselben im besonderen Maße zu beeinträchtigen«.
  Das Modell verallgemeinert das nicht; die Beeinträchtigung bleibt Eingabe.
* **VwGH 2006/05/0060, Rechtssätze X01 und X03 (ECLI:AT:VWGH:2008:2006050060.X01, ECLI:AT:VWGH:2008:2006050060.X03; Erkenntnis vom 23. 6. 2008):** X01 betrifft den Bestandsschutz des Abs 3: Wird ein Zaun unter Verwendung des alten Betonsockels neu hergestellt
  und ändert sich die Ausführung oberhalb des Sockels zur Gänze, ist das eine Neuerrichtung. X03 (ECLI:AT:VWGH:2008:2006050060.X03) sagt, dass »ortsübliche Einfriedungen vom Anwendungsbereich des § 18 Abs. 2 StrG nicht ausgenommen sind«. Beides betrifft Abs 2 und Abs 3 (nicht modelliert); für Abs 1 sagt X03 nichts, ein Schluss wäre Analogie.
* **Übrige gesichtete Rechtssätze, für das Modell ohne Aussage:** 2007/05/0132 X03 (kein Nachbarrecht auf Verkehrsverhältnisse, ECLI:AT:VWGH:2008:2007050132.X03: »nicht zu jenen Bestimmungen, die dem Interesse des Nachbarn dienen«), 2006/05/0060 X02 und X04, AW 2006/05/0020 (aufschiebende Wirkung), 2003/05/0161 X03 (Vollstreckung).
* **Bebauungsplan:** Der Gerichtshof prüft in 99/05/0137 eigens, dass kein Bebauungsplan den Abstand festlegt; das Modell führt den Bebauungsplan als Wertung (Frage, ob er für die Stelle etwas anderes festlegt).

## Befunde

* **Die Zone ist 8 m breit, an übernommenen Bundesstraßen 15 m, und die Grenze gehört dazu (`zone_grenze`, `zone_grenze_40a`, `zone_gdw`):**
  An einer übrigen öffentlichen Straße braucht eine Anlage in 8,00 m Abstand die Zustimmung, eine in 8,01 m nicht; an einer
  Landesstraße nach § 40a Abs 1 liegt die Grenze bei 15,00/15,01 m. Das ist eine Lesart: „innerhalb eines Bereichs von acht Metern“
  wird als Abstand ≤ 8 m gelesen. Abstände rechnet das Modell in ganzen Zentimetern. Radfahr-, Fußgänger- und Wanderwege (§ 8 Abs 2 Z 3)
  sind ausgenommen; die Ausnahme steht vor dem Bebauungsplan (`ausnahme_vor_bebauungsplan`), weil sie aus der Straßenart folgt.
* **Der Bebauungsplan ist eine Wertung (`bebauungsplan_vor_zone`):** „Soweit der Bebauungsplan nichts anderes festlegt“ ist eine Frage der
  Auslegung des Plans, keine bloße Tatsache. Legt er für die Stelle etwas anderes fest (`ja`), sagt das Modell nur, dass der Plan maßgeblich ist; ist das
  offen, ist auch das Ergebnis offen, selbst außerhalb der Zone (der Plan könnte einen größeren Abstand festlegen).
* **Die Zustimmung hängt an zwei Wertungen, eine je Merkmal (`zustimmung_je_merkmal`, `ein_merkmal_entscheidet`):** Ob die gefahrlose Benützbarkeit der
  Straße beeinträchtigt wird und ob Rücksichten auf künftige Straßenbaumaßnahmen beeinträchtigt werden, rechnet das Modell nicht aus. Sind beide Beeinträchtigungen
  ausgeschlossen, ist die Zustimmung zu erteilen (Wortlaut). Steht eine der beiden fest, greift die Pflicht zur Zustimmung nach Satz 3 nicht (`keineZustimmungspflicht`), auch wenn
  die andere offen ist; sonst bleibt das Ergebnis offen. Satz 5 gibt die Entscheidung über die Zulässigkeit dann der Behörde. Der Ausgang ist
  monoton und exakt in den drei Wertungen (`pruefe_monoton_exakt`).
* **Lesart des VwGH (`vwgh_lesart_unterschied`, `vwgh_nur_gefahrlose_benuetzbarkeit`):** Nach dem Entscheidungstext von VwGH 99/05/0137 (ältere Fassung, kein Rechtssatz) wäre die Zustimmung bei
  festgestellter Beeinträchtigung der gefahrlosen Benützbarkeit nicht zu erteilen (`pruefeNachVwgh`). Für die Rücksichten auf künftige Straßenbaumaßnahmen, die es in der damaligen Fassung nicht gab,
  gilt das nicht.
* **Innen nach außen (`zone_nach_innen`):** Liegt eine Anlage in der Zone, liegt jede nähere Anlage ebenfalls in der Zone.
* **Anrainer nach Straßenart (`anrainer_landesstrasse_ausserorts`):** Der Anrainerbereich ist bei Verkehrsflächen des Landes
  (Landesstraßen und Radhauptrouten, § 8 Abs 1) außerhalb des Ortsgebiets 50 m, sonst 25 m (§ 2 Z 12; Lesart: die Grenze gehört
  dazu; Satz prüft 25,00/25,01 m und 50,00/50,01 m). Annahmen: Der Bereich liegt ‚neben der öffentlichen Straße‘ (Wortlaut; der Bezugspunkt ist nicht
  definiert), das Modell misst ab dem Straßenrand (§ 2 Z 11); ein Grundstück liegt ‚innerhalb‘ des Bereichs, wenn sein nächster Punkt dort liegt (auch ein nur
  teilweise innerhalb liegendes Grundstück zählt). Das Modell nimmt nur diesen einen Abstand. Eigentümereigenschaft ist nicht modelliert. Die Anrainer-Definition gehört
  nicht zu den Abständen von Bauten und Einfriedungen und steht hier nur ergänzend.

## Nicht modelliert

* **§ 18 Abs 1 Satz 2 (Bauführungen über oder unter öffentlichen Straßen):** Die Zustimmungspflicht gilt auch dort; das Modell
  rechnet nur mit dem Abstand neben dem Straßenrand. Das Ergebnis `keineZustimmungNoetig` heißt deshalb nur ‚nach Satz 1 nicht‘.
* **Merkmale der Wertungen:** Das Modell prüft nicht, ob die Beeinträchtigungen vorliegen (Schutzgüter des § 13 Abs 1, nach VwGH 97/05/0340 mit nachvollziehbaren Feststellungen).
* **Welche Straße unter § 40a Abs 1 oder § 8 Abs 2 Z 3 fällt:** Tatsache, die das Modell als Eingabe nimmt (`Strasse`); was ein Bebauungsplan stattdessen festlegt, rechnet es nicht.
* **§ 18 Abs 1 Satz 4 und 5 (Vertrag, Frist von sechs Wochen, Bescheid):** Wird die Zustimmung nicht oder nicht binnen sechs Wochen
  erteilt, entscheidet die Behörde über die Zulässigkeit; das Modell sagt darüber nichts.
* **§ 18 Abs 3 (Bestand):** Bauwerke, die nach früherem Recht rechtmäßig errichtet wurden, bleiben unberührt; nicht prüfbar ohne Baugeschichte (VwGH 2006/05/0060 zur Neuerrichtung).
* **§ 19 (Bäume und Wald) und § 20 (Anschlüsse)** stehen in `OoeStrG.Anrainer`; **§ 21 (sonstige Anrainerverpflichtungen)** ist nicht modelliert.
* **Bauordnung und Baurecht des Landes:** nicht berührt; das Modell sagt nichts über die Baubewilligung.
-/

-- Modultabelle: §§ 2, 8, 18, 40a Oö. StrG 1991, VwGH 99/05/0137, 97/05/0340 | `zone_grenze`, `zone_grenze_40a`, `zustimmung_je_merkmal`, `ein_merkmal_entscheidet`, `vwgh_lesart_unterschied`, `pruefe_monoton_exakt`, `anrainer_landesstrasse_ausserorts`

namespace AustrianLawLean.OoeStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Art der öffentlichen Straße für § 18 Abs 1. -/
inductive Strasse where
  /-- Öffentliche Straße, die weder unter § 40a Abs 1 noch unter § 8 Abs 2 Z 3 fällt. -/
  | uebrige
  /-- Landesstraße nach § 40a Abs 1 (übertragener Straßenzug einer früheren Bundesstraße); § 40a Abs 3 Z 3: 15 m. -/
  | nach40a
  /-- Verkehrsfläche nach § 8 Abs 2 Z 3 (Radfahr-, Fußgänger- oder Wanderweg): von § 18 Abs 1 ausgenommen. -/
  | ausgenommen8Abs2Z3
  deriving DecidableEq, Repr

/-- Zonentiefe in Zentimetern: § 18 Abs 1 „innerhalb eines Bereichs von acht Metern neben dem Straßenrand“, § 40a Abs 3 Z 3
    „innerhalb eines Bereichs von 15 Metern“. `none`: § 18 Abs 1 erfasst die Straße nicht. Alle Abstände des Moduls sind ganze
    Zentimeter vom Straßenrand (§ 2 Z 11). -/
def zonenTiefe : Strasse → Option Nat
  | .uebrige => some 800
  | .nach40a => some 1500
  | .ausgenommen8Abs2Z3 => none

/-- Lesart: „innerhalb eines Bereichs von … Metern“ umfasst den Abstand der Grenze selbst (Abstand ≤ Zonentiefe). Ohne Bebauungsplan und
    nach Satz 1: braucht die Anlage die Zustimmung der Straßenverwaltung? -/
def inZone (s : Strasse) (abstand : Nat) : Bool :=
  match zonenTiefe s with
  | some z => decide (abstand ≤ z)
  | none => false

/-- Ergebnis für eine Anlage neben einer öffentlichen Straße nach § 18 Abs 1. -/
inductive Ergebnis where
  /-- Ein Bebauungsplan legt etwas anderes fest („Soweit der Bebauungsplan nichts anderes festlegt“); der Plan ist maßgeblich, das Modell rechnet ihn nicht. -/
  | bebauungsplanMassgeblich
  /-- Verkehrsfläche nach § 8 Abs 2 Z 3: § 18 Abs 1 ist nicht anzuwenden. -/
  | ausgenommen
  /-- Außerhalb der Zone: § 18 Abs 1 Satz 1 verlangt keine Zustimmung (Satz 2, Bauführungen über oder unter Straßen, ist nicht modelliert). -/
  | keineZustimmungNoetig
  /-- In der Zone; die Zustimmung ist nach Satz 3 zu erteilen. -/
  | zustimmungZuErteilen
  /-- In der Zone; eine Beeinträchtigung ist festgestellt, die Pflicht zur Zustimmung nach Satz 3 greift nicht. Ob die
      Straßenverwaltung trotzdem zustimmt und wie die Behörde nach Satz 5 entscheidet, sagt die Hauptantwort nicht. -/
  | keineZustimmungspflicht
  /-- Nur `pruefeNachVwgh`: In der Zone, Beeinträchtigung der gefahrlosen Benützbarkeit festgestellt, die Zustimmung ist nicht zu erteilen
      (Lesart nach dem Entscheidungstext VwGH 99/05/0137). -/
  | zustimmungNichtZuErteilen
  /-- Nicht entschieden: ob ein Bebauungsplan etwas anderes festlegt oder, in der Zone, ob die Zustimmung zu erteilen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Flacher Ergebnistyp: nur `offen` ist offen (`Grundlagen.WertungSchnittstelle`). -/
instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 18 Abs 1 Satz 3, ein Merkmal je Wertung verknüpft: Die Beeinträchtigung steht fest (`ja`), sobald eines der beiden Merkmale (gefahrlose Benützbarkeit
    der Straße, Rücksichten auf künftige Straßenbaumaßnahmen) beeinträchtigt wird, auch wenn das andere offen ist (Kleene-„oder“). `nein`: keines wird beeinträchtigt. -/
def beeintraechtigt (gefahrlos kuenftig : Wertung) : Wertung := Wertung.oder gefahrlos kuenftig

/-- Kern von `pruefe` für eine Straße mit Zone: `inZone` sagt, ob der Abstand in der Zone liegt (Satz 1, mit Lesart ≤), dann der Bebauungsplan (Vorrang vor der Zone, auch bei offener Frage),
    in der Zone die Beeinträchtigung je Merkmal (`beeintraechtigt`). -/
def kern (inZ : Bool) (bebauungsplanAbweichend gefahrlos kuenftig : Wertung) : Ergebnis :=
  match bebauungsplanAbweichend with
  | ja => .bebauungsplanMassgeblich
  | offen => .offen
  | nein =>
    if inZ then
      match beeintraechtigt gefahrlos kuenftig with
      | nein => .zustimmungZuErteilen
      | ja => .keineZustimmungspflicht
      | offen => .offen
    else .keineZustimmungNoetig

/-- § 18 Abs 1 Satz 1 und 3. ‚bebauungsplanAbweichend‘ ist die Wertung, ob ein Bebauungsplan für die Stelle etwas anderes festlegt (`ja`: legt etwas anderes fest;
    Auslegung des Plans). ‚gefahrlosBeeintraechtigt‘ ist die Wertung, ob die gefahrlose Benützbarkeit der Straße beeinträchtigt wird, ‚kuenftigBeeintraechtigt‘, ob
    Rücksichten auf künftige Straßenbaumaßnahmen beeinträchtigt werden (je `ja`: beeinträchtigt). Die Zustimmung ist zu erteilen, wenn keines von beiden der Fall ist.
    Reihenfolge: Die Ausnahme für Verkehrsflächen nach § 8 Abs 2 Z 3 folgt aus der Straßenart und geht dem Bebauungsplan voraus. -/
def pruefe (s : Strasse) (bebauungsplanAbweichend : Wertung) (abstand : Nat)
    (gefahrlosBeeintraechtigt kuenftigBeeintraechtigt : Wertung) : Ergebnis :=
  match zonenTiefe s with
  | none => .ausgenommen
  | some z => kern (decide (abstand ≤ z)) bebauungsplanAbweichend gefahrlosBeeintraechtigt kuenftigBeeintraechtigt

/-- Lesart nach dem Entscheidungstext VwGH 28. 9. 1999, 99/05/0137 (zur Fassung LGBl. Nr. 82/1997, kein Rechtssatz): Bei festgestellter Beeinträchtigung der gefahrlosen
    Benützbarkeit ist die Zustimmung nicht zu erteilen. Für die Rücksichten auf künftige Straßenbaumaßnahmen (in der damaligen Fassung nicht im Gesetz) gilt das nicht. Sonst wie `pruefe`. -/
def pruefeNachVwgh (s : Strasse) (bebauungsplanAbweichend : Wertung) (abstand : Nat)
    (gefahrlosBeeintraechtigt kuenftigBeeintraechtigt : Wertung) : Ergebnis :=
  match pruefe s bebauungsplanAbweichend abstand gefahrlosBeeintraechtigt kuenftigBeeintraechtigt with
  | .keineZustimmungspflicht =>
    match gefahrlosBeeintraechtigt with
    | ja => .zustimmungNichtZuErteilen
    | _ => .keineZustimmungspflicht
  | e => e

/-- Lage der Verkehrsfläche für den Anrainerbereich (§ 2 Z 12 „außerhalb des Ortsgebiets“ bezieht sich auf die Verkehrsfläche). -/
inductive Lage where
  | ortsgebiet
  | ausserhalb
  deriving DecidableEq, Repr

/-- § 2 Z 12: Breite des Anrainerbereichs in Zentimetern. Bei Verkehrsflächen des Landes (§ 8 Abs 1: Landesstraßen und
    Radhauptrouten) außerhalb des Ortsgebiets 50 m, sonst 25 m. -/
def anrainerBreite (lage : Lage) (verkehrsflaecheDesLandes : Bool) : Nat :=
  match lage, verkehrsflaecheDesLandes with
  | .ausserhalb, true => 5000
  | _, _ => 2500

/-- § 2 Z 12: ist ein Grundstück Anrainer? Annahmen des Modells (nicht im Wortlaut): Der Abstand wird ab dem Straßenrand (§ 2 Z 11) gemessen, der Wortlaut sagt „neben der
    öffentlichen Straße“; maßgeblich ist der Abstand des nächsten Punktes des Grundstücks (ein nur teilweise innerhalb liegendes Grundstück zählt als innerhalb). Lesart:
    innerhalb des Bereichs heißt ≤ Breite. -/
def istAnrainer (lage : Lage) (verkehrsflaecheDesLandes : Bool) (abstandNaechsterPunkt : Nat) : Bool :=
  decide (abstandNaechsterPunkt ≤ anrainerBreite lage verkehrsflaecheDesLandes)

/-! ## Sätze -/

/-- **Satz (Zonengrenze, § 18 Abs 1):** An einer übrigen öffentlichen Straße ist in 8,00 m Abstand die Zustimmung nötig, in 8,01 m
    nicht. -/
theorem zone_grenze : inZone .uebrige 800 = true ∧ inZone .uebrige 801 = false := by
  decide

/-- **Satz (Zonengrenze, § 40a Abs 3 Z 3):** An einer Landesstraße nach § 40a Abs 1 ist in 15,00 m Abstand die Zustimmung nötig, in
    15,01 m nicht; in 12 m also anders als an einer übrigen Straße. -/
theorem zone_grenze_40a : inZone .nach40a 1500 = true ∧ inZone .nach40a 1501 = false ∧
    inZone .nach40a 1200 = true ∧ inZone .uebrige 1200 = false := by
  decide

/-- **Satz (Zonenbreite für alle Abstände):** Die Zone der übrigen Straßen reicht genau bis 8 m, die der übernommenen Landesstraßen genau bis 15 m; eine Verkehrsfläche
    nach § 8 Abs 2 Z 3 hat keine Zone. -/
theorem zone_gdw (a : Nat) : (inZone .uebrige a = true ↔ a ≤ 800) ∧ (inZone .nach40a a = true ↔ a ≤ 1500) ∧
    inZone .ausgenommen8Abs2Z3 a = false := by
  simp [inZone, zonenTiefe]

/-- **Satz (Zone nach innen):** Wer an derselben Straße näher baut als eine Anlage in der Zone, liegt ebenfalls in der Zone. -/
theorem zone_nach_innen (s : Strasse) (a b : Nat) (h : a ≤ b) (hb : inZone s b = true) : inZone s a = true := by
  cases s <;> simp only [inZone, zonenTiefe, decide_eq_true_eq] at * <;> omega

/-- **Satz (Zustimmung nach den Wertungen, je Merkmal):** In der Zone (ohne abweichenden Bebauungsplan) ist die Zustimmung zu erteilen, wenn beide Beeinträchtigungen ausgeschlossen
    sind (Wortlaut). Bei festgestellter Beeinträchtigung greift nur die Pflicht zur Zustimmung nicht, bei offener Wertung bleibt das Ergebnis offen. -/
theorem zustimmung_je_merkmal (s : Strasse) (a : Nat) (ha : inZone s a = true) :
    pruefe s nein a nein nein = .zustimmungZuErteilen ∧ pruefe s nein a ja nein = .keineZustimmungspflicht ∧
      pruefe s nein a nein ja = .keineZustimmungspflicht ∧ pruefe s nein a offen nein = .offen ∧
        pruefe s nein a nein offen = .offen ∧ pruefe s nein a offen offen = .offen := by
  cases s <;> simp_all [pruefe, kern, beeintraechtigt, inZone, zonenTiefe, Wertung.oder]

/-- **Satz (ein festgestelltes Merkmal entscheidet):** Steht eine Beeinträchtigung fest, ist das Ergebnis `keineZustimmungspflicht`, auch wenn das andere Merkmal offen ist; Sammelwertung
    hätte hier `offen` gesagt. -/
theorem ein_merkmal_entscheidet :
    pruefe .uebrige nein 300 ja offen = .keineZustimmungspflicht ∧ pruefe .uebrige nein 300 offen ja = .keineZustimmungspflicht := by
  decide

/-- **Satz (Reihenfolge):** Die Ausnahme nach § 8 Abs 2 Z 3 geht dem Bebauungsplan vor (auch bei offener Wertung); in der Zone und außerhalb sagt ein abweichender
    Bebauungsplan nur ‚maßgeblich‘, und ist die Frage offen, ist das Ergebnis offen, außerhalb der Zone ebenso. -/
theorem ausnahme_vor_bebauungsplan (w g k : Wertung) (a : Nat) :
    pruefe .ausgenommen8Abs2Z3 w a g k = .ausgenommen := by
  rfl

/-- **Satz (Bebauungsplan als Wertung):** Ein abweichender Plan geht vor, ein offener Plan lässt auch außerhalb der Zone das Ergebnis offen. -/
theorem bebauungsplan_vor_zone :
    pruefe .uebrige ja 300 ja ja = .bebauungsplanMassgeblich ∧ pruefe .uebrige ja 1200 nein nein = .bebauungsplanMassgeblich ∧
      pruefe .uebrige offen 1200 nein nein = .offen ∧ pruefe .uebrige nein 1200 ja ja = .keineZustimmungNoetig := by
  decide

/-- **Satz (Lesart des VwGH, Unterschied):** Bei festgestellter Beeinträchtigung der gefahrlosen Benützbarkeit in der Zone sagt der Wortlaut nur, dass die Pflicht
    zur Zustimmung nicht greift; nach dem Entscheidungstext von VwGH 99/05/0137 ist die Zustimmung dann nicht zu erteilen. Sonst gehen beide gleich aus. -/
theorem vwgh_lesart_unterschied :
    pruefe .uebrige nein 300 ja nein = .keineZustimmungspflicht ∧
      pruefeNachVwgh .uebrige nein 300 ja nein = .zustimmungNichtZuErteilen ∧
      pruefeNachVwgh .uebrige nein 300 nein nein = pruefe .uebrige nein 300 nein nein ∧
      pruefeNachVwgh .uebrige nein 900 ja nein = pruefe .uebrige nein 900 ja nein := by
  decide

/-- **Satz (VwGH nur zur gefahrlosen Benützbarkeit):** Ist nur die Rücksicht auf künftige Straßenbaumaßnahmen beeinträchtigt, wendet das Modell die Lesart nicht an (die Entscheidung
    beurteilte dieses Merkmal nicht), auch nicht bei offenem erstem Merkmal. -/
theorem vwgh_nur_gefahrlose_benuetzbarkeit :
    pruefeNachVwgh .uebrige nein 300 nein ja = .keineZustimmungspflicht ∧
      pruefeNachVwgh .uebrige nein 300 offen ja = .keineZustimmungspflicht ∧
        pruefeNachVwgh .uebrige nein 300 ja ja = .zustimmungNichtZuErteilen := by
  decide

/-- Hilfssatz: `kern` ist in den drei Wertungen monoton. -/
theorem kern_monoton (inZ : Bool) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (fun t : Wertung × Wertung × Wertung => kern inZ t.1 t.2.1 t.2.2) := by
  letI := Verfeinerbar.flach Ergebnis.offen
  rintro ⟨b, g, k⟩ ⟨b', g', k'⟩ ⟨hb, hg, hk⟩
  have hb' : b = offen ∨ b = b' := hb
  have hg' : g = offen ∨ g = g' := hg
  have hk' : k = offen ∨ k = k' := hk
  show kern inZ b g k = Ergebnis.offen ∨ kern inZ b g k = kern inZ b' g' k'
  cases inZ <;> cases b <;> cases g <;> cases k <;> cases b' <;> cases g' <;> cases k' <;>
    simp_all [kern, beeintraechtigt, Wertung.oder]

/-- Hilfssatz: `kern` ist in den drei Wertungen exakt: Ist das Ergebnis offen, gibt es zwei Verfeinerungen mit verschiedenen entschiedenen Ergebnissen. -/
theorem kern_exakt (inZ : Bool) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Exakt (fun t : Wertung × Wertung × Wertung => kern inZ t.1 t.2.1 t.2.2) := by
  letI := Verfeinerbar.flach Ergebnis.offen
  rintro ⟨b, g, k⟩ ho
  have ho' : kern inZ b g k = Ergebnis.offen := Decidable.of_not_not ho
  cases b with
  | ja => simp [kern] at ho'
  | offen =>
    -- Bebauungsplan offen: `ja` gibt ‚maßgeblich‘, `nein` mit entschiedenen Merkmalen etwas anderes
    refine ⟨(ja, g, k), (nein, entscheideWertung g nein, entscheideWertung k nein),
      ⟨Or.inl rfl, Wertung.verfeinert_refl g, Wertung.verfeinert_refl k⟩,
      ⟨Or.inl rfl, entscheideWertung_verfeinert g nein, entscheideWertung_verfeinert k nein⟩, ?_, ?_, ?_⟩
    · show kern inZ ja g k ≠ Ergebnis.offen
      simp [kern]
    · show kern inZ nein (entscheideWertung g nein) (entscheideWertung k nein) ≠ Ergebnis.offen
      cases inZ <;> cases g <;> cases k <;> simp [kern, entscheideWertung, beeintraechtigt, Wertung.oder]
    · show ¬ (kern inZ ja g k = Ergebnis.offen ∨ kern inZ ja g k = kern inZ nein (entscheideWertung g nein) (entscheideWertung k nein))
      cases inZ <;> cases g <;> cases k <;> simp [kern, entscheideWertung, beeintraechtigt, Wertung.oder]
  | nein =>
    cases inZ with
    | false => simp [kern] at ho'
    | true =>
      have hoe : Wertung.oder g k = offen := by
        revert ho'; cases g <;> cases k <;> simp [kern, beeintraechtigt, Wertung.oder]
      obtain ⟨p1, p2, h1, h2, e1, e2, hn⟩ := oder_exakt (g, k) (fun h => h hoe)
      refine ⟨(nein, p1), (nein, p2), ⟨Or.inr rfl, h1⟩, ⟨Or.inr rfl, h2⟩, ?_, ?_, ?_⟩
      · show kern true nein p1.1 p1.2 ≠ Ergebnis.offen
        have e1' : Wertung.oder p1.1 p1.2 ≠ offen := e1
        obtain ⟨x, y⟩ := p1
        revert e1'; cases x <;> cases y <;> simp [kern, beeintraechtigt, Wertung.oder]
      · show kern true nein p2.1 p2.2 ≠ Ergebnis.offen
        have e2' : Wertung.oder p2.1 p2.2 ≠ offen := e2
        obtain ⟨x, y⟩ := p2
        revert e2'; cases x <;> cases y <;> simp [kern, beeintraechtigt, Wertung.oder]
      · show ¬ (kern true nein p1.1 p1.2 = Ergebnis.offen ∨ kern true nein p1.1 p1.2 = kern true nein p2.1 p2.2)
        have e1' : Wertung.oder p1.1 p1.2 ≠ offen := e1
        have e2' : Wertung.oder p2.1 p2.2 ≠ offen := e2
        have hn' : ¬ Wertung.Verfeinert (Wertung.oder p1.1 p1.2) (Wertung.oder p2.1 p2.2) := hn
        obtain ⟨x, y⟩ := p1
        obtain ⟨x', y'⟩ := p2
        revert e1' e2' hn'
        cases x <;> cases y <;> cases x' <;> cases y' <;> simp [kern, beeintraechtigt, Wertung.oder, Wertung.Verfeinert]

/-- **Satz (Offen-Ausgang monoton und exakt, `Grundlagen.WertungSchnittstelle`):** Bei festem Abstand und fester Straße ist `pruefe` in den drei Wertungen (Bebauungsplan,
    gefahrlose Benützbarkeit, künftige Straßenbaumaßnahmen) monoton (eine entschiedene Antwort bleibt, wenn man die Wertungen entscheidet) und exakt (offen nur, wo die Wertungen es entscheiden:
    beim Bebauungsplan oder in der Zone bei offener Beeinträchtigung). -/
theorem pruefe_monoton_exakt (s : Strasse) (a : Nat) :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (fun t : Wertung × Wertung × Wertung => pruefe s t.1 a t.2.1 t.2.2) ∧
      Exakt (fun t : Wertung × Wertung × Wertung => pruefe s t.1 a t.2.1 t.2.2) := by
  cases hz : zonenTiefe s with
  | none =>
    have hc : ∀ t : Wertung × Wertung × Wertung, pruefe s t.1 a t.2.1 t.2.2 = .ausgenommen := fun t => by simp [pruefe, hz]
    letI := Verfeinerbar.flach Ergebnis.offen
    refine ⟨fun t t' _ => Or.inr (by simp only [hc]), fun t ho => (ho ?_).elim⟩
    show pruefe s t.1 a t.2.1 t.2.2 ≠ Ergebnis.offen
    rw [hc t]; decide
  | some z =>
    have hc : ∀ t : Wertung × Wertung × Wertung, pruefe s t.1 a t.2.1 t.2.2 = kern (decide (a ≤ z)) t.1 t.2.1 t.2.2 :=
      fun t => by simp [pruefe, hz]
    have h : (fun t : Wertung × Wertung × Wertung => pruefe s t.1 a t.2.1 t.2.2) =
        fun t => kern (decide (a ≤ z)) t.1 t.2.1 t.2.2 := funext hc
    rw [h]
    exact ⟨kern_monoton _, kern_exakt _⟩

/-- **Satz (Anrainer, § 2 Z 12):** Bei einer Verkehrsfläche des Landes außerhalb des Ortsgebiets reicht der Anrainerbereich bis 50 m,
    bei einer Gemeindestraße im Ortsgebiet und bei einer anderen Straße außerhalb des Ortsgebiets nur bis 25 m (je die Grenze und
    ein Zentimeter darüber; Abstand des nächsten Punktes, ab dem Straßenrand gemessen: Annahme). -/
theorem anrainer_landesstrasse_ausserorts :
    istAnrainer .ausserhalb true 5000 = true ∧ istAnrainer .ausserhalb true 5001 = false ∧
      istAnrainer .ortsgebiet false 2500 = true ∧ istAnrainer .ortsgebiet false 2501 = false ∧
      istAnrainer .ausserhalb false 2500 = true ∧ istAnrainer .ausserhalb false 2501 = false ∧
      istAnrainer .ortsgebiet true 2501 = false := by
  decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: ein Carport in 5 m Abstand braucht die Zustimmung, und sie ist zu erteilen, wenn die Straße nicht beeinträchtigt wird. -/
example : pruefe .uebrige nein 500 nein nein = .zustimmungZuErteilen := by decide

/-- Beispiel: ein Zaun in 12 m Abstand von einer übrigen Straße liegt außerhalb der Zone. -/
example : pruefe .uebrige nein 1200 ja ja = .keineZustimmungNoetig := by decide

/-- Beispiel: eine Hecke in 8 m Abstand, deren Beeinträchtigung offen ist, bleibt offen. -/
example : pruefe .uebrige nein 800 offen offen = .offen := by decide

/-- Beispiel: Ein Zaun in 12 m Abstand von einer Landesstraße nach § 40a Abs 1 liegt in der 15-m-Zone. -/
example : pruefe .nach40a nein 1200 nein nein = .zustimmungZuErteilen := by decide

/-- Beispiel: Ein Bebauungsplan, der etwas anderes festlegt, geht vor. -/
example : pruefe .uebrige ja 300 ja ja = .bebauungsplanMassgeblich := by decide

/-- Beispiel: Ein Radfahrweg (§ 8 Abs 2 Z 3) ist von § 18 Abs 1 ausgenommen. -/
example : pruefe .ausgenommen8Abs2Z3 nein 100 ja ja = .ausgenommen := by decide

/-- Beispiel: Eine Anlage in 8,01 m Abstand braucht nach Satz 1 keine Zustimmung, auch wenn die Beeinträchtigung festgestellt wäre. -/
example : pruefe .uebrige nein 801 ja ja = .keineZustimmungNoetig := by decide

end AustrianLawLean.OoeStrG.Bauabstand
