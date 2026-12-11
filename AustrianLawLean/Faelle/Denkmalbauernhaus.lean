import AustrianLawLean.DMSG.Unterschutzstellung
import AustrianLawLean.DMSG.Veraenderung
import AustrianLawLean.DMSG.Bodenfunde
import AustrianLawLean.DMSG.Strafen

/-!
# Fall 3.9: Das Bauernhaus unter Denkmalschutz, neue Fenster und römische Münzen

## Sachverhalt

Eva besitzt in Niederösterreich ein altes Bauernhaus samt Acker. Das Bundesdenkmalamt hat durch Bescheid
festgestellt, dass die Erhaltung des Hauses im öffentlichen Interesse liegt. Im Frühjahr 2027 will Eva die
alten Kastenfenster gegen neue Kunststofffenster tauschen. Beim Umbau des Stalls findet der Bauarbeiter
Bernd, der bei der Baufirma angestellt ist, im Aushub römische Münzen im Wert von 4 000 Euro; wer ihr
Eigentümer war, lässt sich nicht mehr feststellen. Die Baufirma hat von Eva den Auftrag.

Variante A: Das Haus hat keinen Bescheid und steht in keiner Verordnung. Variante B: Eva lässt das Haus ohne
Bewilligung abreißen (Zerstörung). Variante C: Der Hobby-Sondengänger Sepp geht ohne Erlaubnis mit dem
Metallsuchgerät über Evas Acker, um nach alten Münzen zu suchen, und findet Münzen im Wert von 4 000 Euro.
Variante D: Eva meldet die Münzen nicht, obwohl sie davon weiß (vorsätzlich); in einer weiteren Abwandlung
vergisst sie es nur. Variante E: Die Meldung langt am Montag, dem 5. Oktober 2026, beim Bundesdenkmalamt ein;
am 8. Oktober erklärt es, dass die Bedeutung der Funde wahrscheinlich ist. Variante F: Eva will daneben ein
10 m² großes Gartenhaus aufstellen, das die überlieferte Erscheinung des Hofes beeinflussen kann.

Darf Eva die Fenster tauschen, wer muss die Münzen melden, wem gehören sie, und was droht bei den
Varianten?

## Was der Fall zeigt

* **Schutz nur mit Bescheid oder Vermutung (§§ 1 bis 3; Variante A):** Das private Bauernhaus steht ohne
  Bescheid und ohne Verordnung nicht unter Schutz; mit dem Bescheid steht es durch Bescheid unter Schutz
  (`schutz_bauernhaus`, Modul `DMSG.Unterschutzstellung`).
* **Fenstertausch (§§ 4, 5):** Ohne Bewilligung des Bundesdenkmalamtes verboten, mit Bewilligung erlaubt;
  eine Notmaßnahme bei Gefahr in Verzug wäre mit Anzeige erlaubt (`fenstertausch`). Dass die Fenster den
  Bestand oder die überlieferte Erscheinung beeinflussen können, ist hier Annahme.
* **Abriss (Variante B):** Eine Zerstörung ohne Bewilligung ist verboten; sie hängt zudem von den Gründen des
  § 5 Abs 5 und der Anhörung des Denkmalbeirats ab; bei Vorsatz Landesgericht, bis 360 Tagessätze
  (`abriss`).
* **Die Baubewilligung ersetzt die Bewilligung nach § 5 nicht (Variante F):** Das 10-m²-Gartenhaus braucht
  in Niederösterreich nach der Bauordnung nichts (frei), auf dem geschützten Hof aber trotzdem die
  Bewilligung des Bundesdenkmalamtes (`gartenhaus_und_bauordnung`). Die Gegenrichtung (die Bauordnung
  verlangt ein Verfahren, etwa eine Anzeige, und das Bundesdenkmalamt hat bewilligt) zeigt die Abwandlung mit
  dem Carport in Oberösterreich (`carport_und_bauordnung`).
* **Bodenfund (§§ 8, 9):** Weil der Bauarbeiter Hilfskraft ist, meldet der Vorgesetzte bei der Baufirma oder
  die Auftraggeberin Eva (§ 8 Abs 3 nennt beide). Die Fundstelle
  bleibt bis fünf Werktage nach Einlangen der Meldung unverändert, bei rechtzeitiger Erklärung acht Wochen
  länger (Variante E, `muenzen_meldung_und_schutz`).
* **Schatz und Meldung nebeneinander (§§ 398, 399 ABGB):** Die Münzen sind (Annahme) ein Schatz; Eva als
  Grundeigentümerin und Bernd als Finder bekommen je 2 000 Euro. Das DMSG regelt in §§ 8 bis 11 kein
  Eigentum; Meldepflicht und Teilung sind voneinander unabhängig (`muenzen_meldung_und_schutz`).
* **Hobby-Sondengänger (Variante C):** Sepp braucht für die Suche nach archäologischen Denkmalen mit dem
  Metallsuchgerät eine Bewilligung (§ 10 Abs 1), riskiert bis 25 400 Euro und den Verfall der Fundgegenstände
  (§ 37 Abs 3). Wegen der Suche ohne Wissen und Willen der Grundeigentümerin verliert er nach § 400 ABGB
  seinen Schatzanteil an den Staat (ohne Angeber); Eva behält ihre Hälfte (`sepp`).
* **Strafen (Variante D, § 37 Abs 4):** Wer die Meldung vorsätzlich unterlässt, riskiert bis 5 000 Euro; wer
  sie nur vergisst, ist nach § 37 nicht strafbar (`unterlassene_meldung`).
* **Anschluss an Vorhandenes:** Fund und Schatz sind die Regeln aus Fall 4.13 (`ABGB.Fund`), die Verfahren der
  Bauordnungen kommen aus `Bauordnung` (Fall 3.4).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: DMSG § 1
(`NOR40261011`), § 2 (`NOR40261012`), § 2a (`NOR40261013`), § 3 (`NOR40261014`), § 4 (`NOR40261015`), § 5
(`NOR40261016`), § 8 (`NOR40261018`), § 9 (`NOR40261019`), § 10 (`NOR40261020`), § 37 (`NOR40261044`); ABGB
§ 398 (`NOR12018126`), § 399 (`NOR40032804`), § 400 (`NOR12018128`).

## Nicht modelliert

* Ob die Fenster den Bestand beeinflussen (Sachverständigenfrage), ob die Münzen „Geld oder Kostbarkeiten“
  und ihr früherer Eigentümer nicht mehr erfahrbar ist (Annahme), das Antrags- und Bewilligungsverfahren
  und seine Dauer, die Abwägung nach § 5 Abs 2a.
* Die Verfahren der niederösterreichischen Bauordnung für Fenstertausch und Stallumbau (die Bauordnung
  modelliert nur fünf Vorhaben, hier das Gartenhaus), Wiederherstellung (§ 36), Haftung der Baufirma
  (VwGH: das Verbot der §§ 4 und 5 richtet sich gegen Eigentümer und Besitzer, Ra 2025/09/0024).
* Wer von beiden, Eva oder der Vorgesetzte des Bernd bei der Baufirma, die Meldung erstattet, wenn mehrere
  Auftraggeber oder Vorgesetzte da sind; die „Unverzüglichkeit“, Verfall und Schatzteilung im
  Zusammenspiel (offen, siehe `Bodenfunde`), Anzeige des Schatzes bei der Landesstelle (§ 398 Satz 2 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Denkmalbauernhaus

open DMSG DMSG.Unterschutzstellung DMSG.Veraenderung DMSG.Bodenfunde DMSG.Strafen AVG.Fristen

/-- Evas Bauernhaus mit dem Bescheid des Bundesdenkmalamtes. -/
def hofMitBescheid : Gegenstand := { bauernhaus with bescheid := .erhaltungImInteresse }

/-- Teil 1 und Variante A: Mit dem Bescheid steht das Haus unter Schutz (durch Bescheid), ohne ihn nicht. Das
    Interesse an der Erhaltung hängt nicht vom Ertrag ab. -/
theorem schutz_bauernhaus :
    status hofMitBescheid = .durchBescheid ∧ status bauernhaus = .nichtGeschuetzt ∧
    untersSchutz hofMitBescheid = true ∧ untersSchutz bauernhaus = false ∧
    erhaltungImInteresse bauernhaus = true := by
  decide

/-- Der Fenstertausch: kann den Bestand beeinflussen (Annahme). -/
def fenster : Massnahme := { beeinflusstBestand := true }

/-- Teil 2: Der Fenstertausch ohne Bewilligung ist verboten, mit Bewilligung bewilligt; als Notmaßnahme bei
    Gefahr in Verzug (unbedingt notwendig) mit Anzeige erlaubt; bei Variante A (kein Schutz) ist keine
    Bewilligung nach dem DMSG nötig. -/
theorem fenstertausch :
    beurteile (status hofMitBescheid) fenster false = .verboten ∧
    beurteile (status hofMitBescheid) fenster true = .bewilligt ∧
    beurteile (status hofMitBescheid) { fenster with gefahrInVerzug := true, unbedingtNotwendig := true } false
      = .notmassnahmeMitAnzeige ∧
    beurteile (status bauernhaus) fenster false = .keineDenkmalBewilligung := by
  decide

/-- Variante B: Der Abriss nimmt dem Denkmal die Bedeutung (Zerstörung); ohne Bewilligung verboten. Bewilligbar
    wäre er nur, wenn die Gründe überwiegen, einer der vier Gründe des § 5 Abs 5 vorliegt (hier: nicht
    wirtschaftlich unzumutbar, sondern etwa substanzielle Gründe) und der Denkmalbeirat gehört wurde. Bei
    Vorsatz Landesgericht, bis 360 Tagessätze. **Annahme:** Die Erhaltung ist nicht wirtschaftlich unzumutbar
    (`wirtschaftlichUnzumutbar := .nein`); ohne diese Entscheidung bliebe das Ergebnis ohne anderen Grund `offen`
    (nicht entschieden), nie „nicht bewilligbar“. -/
theorem abriss :
    let abriss : Massnahme := { beeinflusstBestand := true, nimmtBedeutung := true }
    eingriff abriss = .zerstoerung ∧
    beurteile (status hofMitBescheid) abriss false = .verboten ∧
    bewilligbarW .zerstoerung true { technischAusgeschlossen := true } true = .ja ∧
    bewilligbarW .zerstoerung true { wirtschaftlichUnzumutbar := .nein } true = .nein ∧
    bewilligbarW .zerstoerung true {} true = .offen ∧
    bewilligbarW .zerstoerung true { technischAusgeschlossen := true } false = .nein ∧
    rahmen .zerstoerung true = some ⟨.landesgericht, .tagessaetze 360⟩ := by
  decide

/-- Das Gartenhaus: kann die überlieferte Erscheinung des Hofes beeinflussen (Annahme). -/
def gartenhausMassnahme : Massnahme := { beeinflusstBestand := true }

/-- Variante F: Das 10-m²-Gartenhaus ist in Niederösterreich nach der Bauordnung frei; auf dem geschützten Hof
    ist es ohne die Bewilligung des Bundesdenkmalamtes trotzdem nicht ausführbar, mit ihr schon. -/
theorem gartenhaus_und_bauordnung :
    Bauordnung.verfahren .niederoesterreich Bauordnung.gartenhaus10 Grundlagen.Bauen.Lage.hausgarten
      = some .frei ∧
    ausfuehrbar .frei true (beurteile (status hofMitBescheid) gartenhausMassnahme false) = false ∧
    ausfuehrbar .frei true (beurteile (status hofMitBescheid) gartenhausMassnahme true) = true := by
  decide

/-- Variante F, Gegenrichtung (Abwandlung: ein 20-m²-Carport, den es in der Bauordnung von Oberösterreich
    nur mit Anzeige gibt, auf einem ebenso geschützten Hof): Die Bewilligung des Bundesdenkmalamtes ersetzt
    die Anzeige nach der Bauordnung nicht, und die erledigte Anzeige ersetzt die Bewilligung nicht; nur
    beides zusammen macht das Vorhaben ausführbar. -/
theorem carport_und_bauordnung :
    Bauordnung.verfahren .oberoesterreich Bauordnung.carport20 Grundlagen.Bauen.Lage.hausgarten
      = some .anzeige ∧
    ausfuehrbar .anzeige false (beurteile (status hofMitBescheid) gartenhausMassnahme true) = false ∧
    ausfuehrbar .anzeige true (beurteile (status hofMitBescheid) gartenhausMassnahme false) = false ∧
    ausfuehrbar .anzeige true (beurteile (status hofMitBescheid) gartenhausMassnahme true) = true := by
  decide

/-- Die Kalender-Beispiele in diesem Fall: Meldung am Montag, 5. Oktober 2026. -/
def meldungTag : Tag := tagNr 2026 10 5

/-- Teil 3 und Variante E: Bernd ist Hilfskraft, daher meldet der Vorgesetzte oder Auftraggeber (§ 8 Abs 3);
    der Schatz wird je zur Hälfte geteilt (2 000 Euro je). Der Schutz der Fundstelle dauert bis Samstag,
    10. Oktober 2026 (fünf Werktage von Montag bis Samstag); mit der Erklärung vom 8. Oktober acht Wochen
    (56 Tage) länger. -/
theorem muenzen_meldung_und_schutz :
    folgen muenzen = ⟨some .vorgesetzterOderAuftraggeber, true, some ⟨200000, 200000, 0, 0⟩⟩ ∧
    schutzEnde kalender2026 meldungTag none = tagNr 2026 10 10 ∧
    schutzEnde kalender2026 meldungTag (some (tagNr 2026 10 8)) = tagNr 2026 10 10 + 56 := by
  decide

/-- Variante C: Sepp sucht ohne Bewilligung nach Münzen: verboten, Delikt Nachforschung ohne Bewilligung
    (bis 25 400 Euro, Verfall möglich). Als Finder (keine Hilfskraft) muss er melden; seinen Schatzanteil
    verliert er nach § 400 ABGB an den Staat, Eva behält die Hälfte. -/
theorem sepp :
    verboten sondengaenger = true ∧
    deliktFuerSuche sondengaenger = some .nachforschungOhneBewilligung ∧
    hoechstCent .nachforschungOhneBewilligung true = some 2540000 ∧
    verfallMoeglich .nachforschungOhneBewilligung = true ∧
    folgen { muenzen with umstand := { verborgen := true, bedeutung := true },
                          schatz := { wert := 400000, finderVerwirkt := true } }
      = ⟨some .finder, true, some ⟨0, 200000, 0, 200000⟩⟩ := by
  decide

/-- Variante D: Wer die Meldung vorsätzlich unterlässt, riskiert bis 5 000 Euro (Bezirksverwaltungsbehörde);
    wer sie nur vergisst, ist nach § 37 nicht strafbar (die Meldepflicht bleibt). -/
theorem unterlassene_meldung :
    hoechstCent .fundmeldungUnterlassen true = some 500000 ∧
    rahmen .fundmeldungUnterlassen false = none ∧
    (folgen muenzen).meldung.isSome = true := by
  decide

end AustrianLawLean.Faelle.Denkmalbauernhaus
