import AustrianLawLean.ASchG.Gefahrenermittlung
import AustrianLawLean.ASchG.Sicherheitsvertrauenspersonen
import AustrianLawLean.ASchG.Praeventivdienste
import AustrianLawLean.ASchG.Bildschirmarbeit
import AustrianLawLean.ASchG.Strafbestimmungen
import AustrianLawLean.ArbVG.Kuendigungsanfechtung

/-!
# Fall 2.15: Das Planungsbüro wächst, und der Arbeitnehmerschutz mit ihm

## Sachverhalt

Das Planungsbüro Kern GmbH in Linz hat in seiner einzigen Arbeitsstätte regelmäßig 20 Arbeitnehmer:
14 sitzen im Büro (vier davon halbtags), sechs arbeiten in der Modellbauwerkstatt. Es gibt einen
Betriebsrat. Die Gefahren sind ermittelt, die Schutzbedürftigen berücksichtigt und die Maßnahmen
festgelegt, aber das Ergebnis steht nirgends schriftlich. Sicherheitsvertrauenspersonen hat die
Geschäftsführung bisher nicht bestellt. Die letzte Begehung durch Sicherheitsfachkraft und
Arbeitsmediziner war 2024; wir schreiben das Jahr 2026.

Ein Jahr später ist das Büro auf 52 Arbeitnehmer gewachsen, darunter drei Lehrlinge, und kurz darauf
auf 55 (davon zwei Lehrlinge). Von den 55 arbeiten 40 (in Vollzeit gerechnet) im Büro und elf (in
Vollzeit gerechnet) in der Werkstatt, zwei Arbeitnehmer leisten mindestens 50-mal im Jahr
Nachtarbeit. Lena arbeitet den ganzen Tag am Bildschirm; im Homeoffice stellt ihr das Büro nur den
Laptop. Später wird Max, der inzwischen als Sicherheitsvertrauensperson bestellt ist, gekündigt, und der
Betriebsrat stimmt der Kündigung zu.

Müssen Sicherheitsvertrauenspersonen bestellt werden, und ist die Nichtbestellung strafbar? Wie oft muss
begangen werden, wann gilt statt der Begehung die Präventionszeit, und wie viele Stunden sind es? Was
droht für das fehlende Dokument? Was hat Lena am Bildschirm zu beanspruchen, was im Homeoffice? Und
was bringt Max die Zustimmung des Betriebsrats?

## Was der Fall zeigt

Ein wachsender Betrieb berührt vier Module: Evaluierung (ASchG §§ 4, 5), Sicherheitsvertrauenspersonen
(§ 10, § 130 Abs 1 Z 12), Präventivdienste (§§ 77a, 78a, 82a) und Bildschirmarbeit (§§ 67, 68); dazu
die Strafen (§ 130) und die Kündigungsanfechtung nach ArbVG § 105.

* **Evaluierung ohne Dokument (`evaluierung_dokument_fehlt`):** Fehlt allein die schriftliche
  Festhaltung, ist der Mangel `keineDokumente`; das Modell ordnet ihn § 130 Abs 1 Z 7 zu: 166 bis
  8 324 Euro, im Wiederholungsfall 333 bis 16 659 Euro. Ein offener Anlass nach § 4 Abs 5 (etwa ein
  Unfall) würde zusätzlich eine Überprüfung verlangen.
* **Sicherheitsvertrauenspersonen (`svp_bei_20_und_55`):** Bei 20 Arbeitnehmern besteht die Pflicht
  (mehr als 10), die Nichtbestellung ist nach Z 12 aber noch nicht strafbar (nur ab mehr als 50).
  Bei 55 Arbeitnehmern ist die Nichtbestellung nach Z 12 strafbar; zudem ist eine Arbeitsstätte mit
  Belegschaftsorgan und mehr als 50 Arbeitnehmern gesondert zu besetzen.
* **Begehungen, dann Präventionszeit (`betreuung_waechst`):** Bei 20 Arbeitnehmern ist jährlich zu
  begehen; die letzte Begehung 2024 ist 2026 überfällig. Mit 52 Arbeitnehmern, davon drei Lehrlingen,
  gilt weiter die Regel für bis zu 50; mit 55 nicht mehr, nun gilt die Präventionszeit.
* **Präventionszeit (`praeventionszeit_55`):** 40 Büro-Vollzeitkräfte à 1,2 Stunden und 11 sonstige à 1,5
  Stunden sind 64,5 Stunden, gerundet 65; die zwei Nachtarbeiter bringen eine Stunde dazu: 66 Stunden.
  Davon sind mindestens 26,4 für Sicherheitsfachkräfte und 23,1 für Arbeitsmediziner, der Rest von
  16,5 Stunden kann an sonstige Fachleute gehen.
* **Bildschirm (`lena_bildschirm`):** Lena hat Anspruch auf Augenuntersuchung vor Aufnahme und
  regelmäßig, auf eine Brille nur, wenn die Untersuchung sie als notwendig erweist; bezahlen muss sie
  nichts. Im Homeoffice stellt das Büro zwar nicht verpflichtend den Tisch, was es aber zur Verfügung
  stellt, muss ergonomisch sein (`lena_homeoffice`).
* **Max und die Zustimmung (`max_kuendigung`):** Die Kündigung wegen der Tätigkeit als
  Sicherheitsvertrauensperson ist anfechtbar, auch wenn der Betriebsrat zugestimmt hat; im Modell
  bleibt sie wegen des verpönten Motivs unwirksam, sofern der Anfechtungsgrund glaubhaft gemacht ist
  (ArbVG § 105 Abs 3 Z 1 lit g, Abs 5).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
ASchG § 4 (`NOR40144391`), § 5 (`NOR12108902`), § 10 (`NOR40166425`), § 67 (`NOR40144429`), § 68
(`NOR40026465`), § 73 (`NOR40079667`), § 77a (`NOR40245746`), § 78a (`NOR40245747`), § 82a
(`NOR40144433`), § 130 (`NOR40196065`); ArbVG § 105 (`NOR40245727`).

## Nicht modelliert

* Die Mindestanzahl der Sicherheitsvertrauenspersonen nach der Verordnung, Der Weg der Bestellung der
  Sicherheitsfachkräfte (§ 73), der Inhalt der Dokumente und die Wahl des Präventionszentrums.
* Wer bestraft wird (Arbeitgeber, verantwortliche Beauftragte nach § 9 VStG), Verschulden und
  Strafbemessung im Rahmen. Eine andere Ziffer des § 130 Abs 1, die die Nichtbestellung unter 51
  Arbeitnehmern erfasste, gibt es nicht (alle 31 Ziffern gelesen, siehe
  `ASchG/Sicherheitsvertrauenspersonen`); denkbar ist eine Strafe erst nach einem Bescheid (Abs 2).
* Dass die Zustimmung des Betriebsrats nur Sozialwidrigkeit, nicht aber das verpönte Motiv ausschließt,
  wird nicht neu begründet, sondern aus `ArbVG/Kuendigungsanfechtung` übernommen; ob das Motiv
  tatsächlich glaubhaft gemacht ist, ist hier angenommen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.15: ASchG §§ 4, 5, 10, 67, 68, 77a, 82a, 130, ArbVG § 105 | `evaluierung_dokument_fehlt`, `svp_bei_20_und_55`, `betreuung_waechst`, `praeventionszeit_55`, `max_kuendigung`

namespace AustrianLawLean.Faelle.Planungsbuero

open ASchG

/-- Teil 1: Die Evaluierung der Kern GmbH: alles erledigt, bis auf das Schriftliche. -/
def evaluierung : Gefahrenermittlung.Stand :=
  { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := true,
    massnahmenFestgelegt := true, schriftlichFestgehalten := false }

/-- Teil 1: Es fehlt nur das Dokument (Mangel `keineDokumente`, § 130 Abs 1 Z 7), und die Strafe liegt im
    Rahmen 166 bis 8 324 Euro, im Wiederholungsfall 333 bis 16 659 Euro. Mit Dokument und ohne offenen
    Anlass genügt die Evaluierung; ein Unfall würde die Überprüfung nach § 4 Abs 5 Z 1 verlangen. -/
theorem evaluierung_dokument_fehlt :
    Gefahrenermittlung.maengel evaluierung = [.keineDokumente] ∧
    Gefahrenermittlung.strafziffer .keineDokumente = some 7 ∧
    Strafbestimmungen.rahmen .dokumente false = (166, 8324) ∧
    Strafbestimmungen.rahmen .dokumente true = (333, 16659) ∧
    Gefahrenermittlung.evaluierungGenuegt { evaluierung with schriftlichFestgehalten := true } = true ∧
    Gefahrenermittlung.maengel
      { evaluierung with schriftlichFestgehalten := true, offenerAnlass := some .unfall }
      = [.ueberpruefungOffen] := by
  decide

/-- Das Büro mit 20 Arbeitnehmern und Betriebsrat. -/
def stelle20 : Sicherheitsvertrauenspersonen.Stelle := { arbeitnehmer := 20, belegschaftsorgan := true }

/-- Das Büro mit 55 Arbeitnehmern und Betriebsrat. -/
def stelle55 : Sicherheitsvertrauenspersonen.Stelle := { arbeitnehmer := 55, belegschaftsorgan := true }

/-- Teil 2: Bei 20 Arbeitnehmern besteht die Pflicht, aber die Nichtbestellung ist nach Z 12 nicht
    strafbar; bei 55 besteht sie, ist strafbar, und die gesonderte Bestellung ist Pflicht. Ohne
    Zustimmung des Betriebsrats ist keine Bestellung wirksam. -/
theorem svp_bei_20_und_55 :
    Sicherheitsvertrauenspersonen.pflicht stelle20 = true ∧
    Sicherheitsvertrauenspersonen.strafbarNachZ12 stelle20 false = false ∧
    Sicherheitsvertrauenspersonen.gesondertPflicht stelle20 = false ∧
    Sicherheitsvertrauenspersonen.pflicht stelle55 = true ∧
    Sicherheitsvertrauenspersonen.strafbarNachZ12 stelle55 false = true ∧
    Sicherheitsvertrauenspersonen.gesondertPflicht stelle55 = true ∧
    Sicherheitsvertrauenspersonen.bestellungWirksam stelle20 false 0 = false ∧
    Sicherheitsvertrauenspersonen.bestellungWirksam stelle20 true 0 = true := by
  decide

/-- Teil 3: 20 Arbeitnehmer (Begehungen, jährlich, 2024 bis 2026 zu lang); 52 Arbeitnehmer mit drei
    Lehrlingen (immer noch Begehungen); 55 Arbeitnehmer mit zwei Lehrlingen (Präventionszeit). -/
theorem betreuung_waechst :
    Praeventivdienste.betreuung { regelmaessig := 20 } = .begehungen ∧
    Praeventivdienste.begehungsintervall { regelmaessig := 20 } = some 1 ∧
    Praeventivdienste.begehungRechtzeitig 1 2024 2026 = false ∧
    Praeventivdienste.begehungRechtzeitig 1 2025 2026 = true ∧
    Praeventivdienste.begehungRichtigBesetzt { regelmaessig := 20 } true .ja ⟨true, true, false⟩ = .ja ∧
    Praeventivdienste.begehungRichtigBesetzt { regelmaessig := 20 } true .ja ⟨false, true, false⟩ = .nein ∧
    Praeventivdienste.betreuung { regelmaessig := 52, lehrlingeUndBegBehinderte := 3 } = .begehungen ∧
    Praeventivdienste.betreuung { regelmaessig := 55, lehrlingeUndBegBehinderte := 2 }
      = .praeventionszeit := by
  decide

/-- Die Belegschaft für die Präventionszeit: 40 Büro-Vollzeitkräfte (4000 Hundertstel), elf sonstige
    (1100 Hundertstel), zwei Nachtarbeiter. -/
def belegschaft55 : Praeventivdienste.Belegschaft :=
  { bueroH := 4000, sonstigeH := 1100, nachtarbeiter := 2 }

/-- Teil 4: Nach Abs 2 sind es 64,5 Stunden, gerundet 65; mit den Nachtarbeitern 66 Stunden (660
    Zehntelstunden). Dann stehen den Sicherheitsfachkräften mindestens 26,4, den Arbeitsmedizinern
    23,1 Stunden zu; 26,4 plus 23,1 plus 16,5 sind genau die 66 Stunden. Weniger Sicherheitsfachkräfte
    (26,3 Stunden) genügen nicht. -/
theorem praeventionszeit_55 :
    Praeventivdienste.stundenNachAbs2 belegschaft55 = 65 ∧
    Praeventivdienste.praeventionszeit belegschaft55 = 660 ∧
    Praeventivdienste.anteileErfuellt 660 264 231 165 = true ∧
    Praeventivdienste.anteileErfuellt 660 263 231 166 = false := by
  decide

/-- Teil 5: Lena arbeitet nicht unwesentlich am Bildschirm (angenommen: vier Stunden am Stück, sieben am
    Tag). Sie hat Anspruch auf Augenuntersuchung vor Aufnahme und alle drei Jahre, auf eine augenärztliche
    Untersuchung nur, wenn das Ergebnis es verlangt. Eine Bildschirmbrille bekommt sie, wenn eine normale
    Brille nicht genügt. Zahlt die Sozialversicherung nichts dazu, trägt das Büro die 150 Euro allein. -/
theorem lena_bildschirm :
    Bildschirmarbeit.nichtUnwesentlich 240 420 = true ∧
    Bildschirmarbeit.augenuntersuchung true .vorAufnahme = .ja ∧
    Bildschirmarbeit.augenuntersuchung true (.regelmaessig ⟨2023, 9, 1⟩ ⟨2026, 9, 1⟩) = .ja ∧
    Bildschirmarbeit.augenarzt true .nein = .nein ∧
    Bildschirmarbeit.bildschirmbrille true .ja .nein = .ja ∧
    Bildschirmarbeit.unterbrechungPflicht .arbeitsplatz true .nein = .ja ∧
    Bildschirmarbeit.brillenkosten 15000 15000 0 = ⟨15000, 0, 0⟩ := by
  decide +kernel

/-- Teil 5: Im Homeoffice muss das Büro den Tisch nicht stellen, aber was es zur Verfügung stellt (den
    Laptop), muss dem Stand der Technik und der Ergonomie entsprechen. Der Laptop ist ein tragbares
    Gerät; ob er „regelmäßig am Arbeitsplatz“ im Sinn des Abs 4 eingesetzt wird, ist hier angenommen
    (ja). -/
theorem lena_homeoffice :
    Bildschirmarbeit.pflicht true .tischUndSessel = false ∧
    Bildschirmarbeit.pflicht true .geraete = true ∧
    Bildschirmarbeit.ergonomiePflicht (.tragbar true) .nein = .ja := by
  decide

/-- Teil 6: Max wird nach 40 Monaten gekündigt, der Betriebsrat stimmt zu, Max macht glaubhaft, dass der
    Grund seine Tätigkeit als Sicherheitsvertrauensperson ist (§ 105 Abs 3 Z 1 lit g). Das Modell
    kommt zu einer unwirksamen Kündigung wegen des Motivs (Annahme: kein wahrscheinlicheres anderes Motiv,
    `anderesMotivWahrscheinlicher := nein`; ohne Angabe wäre es offen). Fehlte die Glaubhaftmachung, bliebe die
    Zustimmung des Betriebsrats für die Sozialwidrigkeit maßgeblich (§ 105 Abs 6). -/
theorem max_kuendigung :
    ArbVG.Kuendigungsanfechtung.ausgang
      { monateImBetrieb := 40, brStellung := .zustimmung,
        motiv := some .sicherheitsvertrauenspersonUndAehnliche, anderesMotivWahrscheinlicher := .nein }
      = .unwirksamWegenMotiv .sicherheitsvertrauenspersonUndAehnliche ∧
    ArbVG.Kuendigungsanfechtung.ausgang
      { monateImBetrieb := 40, brStellung := .zustimmung, wesentlicheInteressenBeeintraechtigt := .ja }
      = .ohneErfolgImModell .ausgeschlossenDurchZustimmung := by
  decide

end AustrianLawLean.Faelle.Planungsbuero
