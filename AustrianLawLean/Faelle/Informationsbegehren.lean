import AustrianLawLean.IFG.Pflicht
import AustrianLawLean.IFG.Geheimhaltung
import AustrianLawLean.IFG.Zugang
import AustrianLawLean.IFG.Verfahren

/-!
# Fall 7.8: Der Vertrag der Stadt und die Kalkulation der Firma

## Sachverhalt

Anna Berger will wissen, was die Stadt Großdorf (12 000 Einwohner) für den neuen Spielplatz bezahlt.
Die Stadt hat am 1. Oktober 2026 einen Bauvertrag über 120 000 Euro abgeschlossen. Die Nachbargemeinde
Kleinhausen (4 200 Einwohner) hat einen Vertrag über 150 000 Euro für ihren Bauhof, und die Stadt hat 2024
ein Verkehrsgutachten erstellen lassen. Annas Frage: Müssen die Stadt oder die Gemeinde so etwas von sich
aus ins Internet stellen?

Am Freitag, 4. Dezember 2026, beantragt Anna per E-Mail bei der Stadt Zugang zum Vertrag samt
Anlagen. Die Anlagen enthalten die Kalkulation der Baufirma (ein Geschäftsgeheimnis, das überwiegt) und
Gehaltsdaten einer Mitarbeiterin der Firma, die nicht öffentlich sind. Die Stadt gibt den Vertragstext
ohne diese Anlagen heraus, begründet das in ihrer Mitteilung vom 4. Jänner 2027 und lehnt den Rest ab. Anna
beantragt am Freitag, 8. Jänner 2027, schriftlich einen Bescheid, bekommt aber keinen. Sie fragt, ab wann sie
das Verwaltungsgericht anrufen kann. In einer Variante braucht die Stadt mehr Zeit, weil sie die Baufirma
anhören muss (Mitteilung am 29. Dezember 2026). Und: Kann Anna dasselbe von der Großdorf Bäder GmbH
(eine GmbH der Stadt, zu 100 vH, unter der Kontrolle des Landesrechnungshofes, Sitz in Graz) verlangen, wenn
sie nur anruft, und von der börsennotierten Energie AG, an der die Stadt beteiligt ist?

## Was der Fall zeigt

* **Proaktive Veröffentlichung:** Der Vertrag der Stadt ist zu veröffentlichen (120 000 Euro: jedenfalls
  von allgemeinem Interesse, § 2 Abs 2 IFG), der Vertrag der kleinen Gemeinde nur freiwillig (unter 5 000
  Einwohnern, § 4 Abs 1 Satz 2), das Gutachten von 2024 ebenfalls nur freiwillig (vor dem 1. September
  2025 entstanden, § 20 Abs 3) (`teil1_veroeffentlichung`).
* **Teilweise Geheimhaltung:** Die Kalkulation unterliegt § 6 Abs 1 Z 7 lit b IFG, die Gehaltsdaten
  nach lit a mit § 1 Abs 1 DSG; der Vertragstext selbst nicht. Anna bekommt den Teil, der nicht
  geheim ist (`teil2_teilzugang`). Wären die Gehaltsdaten allgemein verfügbar, trüge lit a nicht.
* **Fristen:** Die Frist von vier Wochen endet wegen Neujahr am Montag 4. Jänner 2027, die Mitteilung
  vom 4. Jänner ist rechtzeitig; bei der Variante verlängert sich die Frist bis Montag 1. Februar
  2027, und eine spätere Mitteilung am 5. Jänner würde die Frist nicht mehr verlängern
  (`teil3_fristen`).
* **Bescheid und Säumnis:** Auf den schriftlichen Antrag vom 8. Jänner 2027 ist binnen zwei Monaten (bis
  Montag 8. März 2027) ein Bescheid zu erlassen; ab dem 9. März kann Anna Säumnisbeschwerde erheben (nach
  § 8 VwGVG sonst erst nach sechs Monaten). Der Bescheid selbst, wenn er ergeht und am 10. März
  zugestellt wird, ist bis 7. April 2027 anfechtbar (`teil4_rechtsschutz`).
* **Private:** Die Bäder GmbH ist informationspflichtig, aber ein Anruf genügt dort nicht (§ 13 Abs 4);
  schriftlich und als Antrag nach dem IFG bezeichnet: Zugang. Das Verwaltungsgericht Steiermark
  entscheidet, ohne Bescheid: Antrag binnen vier Wochen nach Ablauf der Frist. Die börsennotierte
  Gesellschaft ist ausgenommen (`teil5_private`).
* **Kosten:** Alles ist gebührenfrei (`teil6_gebuehrenfrei`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
B-VG Art 22a (`NOR40260260`), Art 130 (`NOR40211956`); IFG § 1 (`NOR40260535`), § 2 (`NOR40260536`), § 4
(`NOR40260556`), § 6 (`NOR40260540`), § 7 (`NOR40260541`), § 8 (`NOR40260542`), § 9 (`NOR40260543`), § 10
(`NOR40260544`), § 11 (`NOR40260545`), § 12 (`NOR40260546`), § 13 (`NOR40260547`), § 14 (`NOR40260548`),
§ 20 (`NOR40260554`); DSG § 1 (`NOR40139563`); VwGVG § 7 (`NOR40235305`), § 8 (`NOR40147921`).

## Nicht modelliert

* Das Informationsregister (§ 5) und die Form der Veröffentlichung, die Abwägung selbst (Z 7: hier
  als Ergebnis angenommen), der Inhalt der Mitteilung und des Bescheids, die Beschwerdevorentscheidung
  (drei Wochen), die Zuständigkeit des Verwaltungsgerichts gegen den Bescheid der Stadt (Art 131 B-VG),
  Kosten des Gerichtsverfahrens.
* Die Frage, ob die Stadt ihre Frist für den Bescheid tatsächlich nach § 33 Abs 2 AVG verschieben
  darf (Anwendung, siehe `IFG/Verfahren.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Informationsbegehren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.DSG
open AustrianLawLean.IFG
open AustrianLawLean.IFG.Pflicht (Stelle Information Privat)
open AustrianLawLean.IFG.Geheimhaltung (Lage Z7)
open AustrianLawLean.IFG.Zugang (Begehren Ausgang)
open AustrianLawLean.IFG.Verfahren (Bescheidantrag)

/-- Der Bauvertrag der Stadt: 120 000 Euro, 1. Oktober 2026; kein Geheimhaltungsgrund für den
    Vertragstext. **Wertungsannahme:** `interesseAngenommen := Wertung.ja` (ein allgemeines Interesse kann angenommen werden). -/
def bauvertrag : Information :=
  { entstehung := tagNr 2026 10 1, vertragswertCent := some 12000000, interesseAngenommen := .ja }

/-- Teil 1: Der Vertrag der Stadt (12 000 Einwohner) ist zu veröffentlichen; ein Vertrag mit 150 000 Euro
    in der Gemeinde Kleinhausen (4 200) nur freiwillig; das Gutachten von 2024 in der Stadt ebenfalls
    nur freiwillig. Ein Vertrag über 99 999,99 Euro ist nicht „jedenfalls“ von allgemeinem Interesse. -/
theorem teil1_veroeffentlichung :
    Pflicht.pflicht (.verwaltung (some 12000)) bauvertrag = .pflicht ∧
    Pflicht.pflicht (.verwaltung (some 4200))
      { bauvertrag with vertragswertCent := some 15000000 } = .freiwillig ∧
    Pflicht.pflicht (.verwaltung (some 12000))
      { entstehung := tagNr 2024 6 1, allgemeinerPersonenkreis := true } = .freiwillig ∧
    Pflicht.pflicht (.verwaltung (some 12000)) { bauvertrag with vertragswertCent := some 9999999 }
      = .keinAllgemeinesInteresse := by
  decide

/-- Die Gehaltsdaten der Mitarbeiterin: nicht öffentlich, schutzwürdiges Interesse.
    **Wertungsannahmen:** `schutzwuerdigesInteresse := Wertung.ja`, `allgemeinVerfuegbar := Wertung.nein`,
    `nichtRueckfuehrbar := Wertung.nein`. -/
def gehaltsdaten : Grundrecht.Datum :=
  { schutzwuerdigesInteresse := .ja, allgemeinVerfuegbar := .nein, nichtRueckfuehrbar := .nein }

/-- Die Lage nach § 6: Geschäftsgeheimnis (Kalkulation) und Gehaltsdaten, beides überwiegt, nur ein Teil
    (die Anlagen) betroffen. -/
def anlagen : Lage :=
  { z7 := { personenbezogen := some gehaltsdaten, geschaeftsgeheimnis := true, ueberwiegt := .ja },
    erforderlichUndVerhaeltnismaessig := .ja, nurTeil := true }

/-- Teil 2: Annas Antrag bei der Stadt. Sie bekommt den Teil ohne die Anlagen. Wäre die Kalkulation
    nicht geheim und die Gehaltsdaten allgemein verfügbar, bekäme sie alles; bliebe bei den Gehaltsdaten
    ohne Kalkulation das schutzwürdige Interesse offen (`Wertung.offen`), liefert das Modell ehrlich
    `Ausgang.offenGeheimhaltung` (nie `Ausgang.voll`); ist die Teilauskunft nicht möglich, schreibt das
    Gesetz keine vor. -/
theorem teil2_teilzugang :
    Zugang.entscheide (.verwaltung (some 12000)) { geheim := anlagen } = .teilweise ∧
    Zugang.entscheide (.verwaltung (some 12000)) { geheim := anlagen, teilauskunftMoeglich := false }
      = .teilauskunftNichtGeschuldet ∧
    Zugang.entscheide (.verwaltung (some 12000))
      { geheim := { anlagen with z7 := { personenbezogen := some { gehaltsdaten with allgemeinVerfuegbar := .ja },
                                          ueberwiegt := .ja } } } = .voll ∧
    Zugang.entscheide (.verwaltung (some 12000))
      { geheim := { anlagen with z7 := { personenbezogen := some { gehaltsdaten with schutzwuerdigesInteresse := .offen },
                                          ueberwiegt := .ja } } } = .offenGeheimhaltung ∧
    Zugang.entscheide (.verwaltung (some 12000)) { geheim := { anlagen with nurTeil := false } }
      = .verweigertGeheimhaltung ∧
    Zugang.entscheide (.verwaltung (some 12000)) { zustaendig := false } = .weiterleiten := by
  decide

/-- Teil 3: Der Antrag langte am Freitag, 4. Dezember 2026 ein. Vier Wochen: Neujahr verschiebt das Ende
    auf Montag 4. Jänner 2027; die Mitteilung vom 4. Jänner ist rechtzeitig. Variante: Verlängerung
    mitgeteilt am 29. Dezember (rechtzeitig, Gründe: Anhörung der Firma nach § 10): bis Montag 1. Februar
    2027; mitgeteilt am 5. Jänner: zu spät. Die Firma ist nach § 10 Abs 1 nach Möglichkeit zu hören (Eingriff
    in ihre Rechte); die Anhörung unterbleibt nicht, weil Anna kein Recht nach Art 10 EMRK geltend macht. -/
theorem teil3_fristen :
    let e := tagNr 2026 12 4
    Verfahren.zugangsfristEnde kalender2026 e = tagNr 2027 1 4 ∧
    decide (tagNr 2027 1 4 ≤ Verfahren.zugangsfristEnde kalender2026 e) = true ∧
    Verfahren.geltendeFristEnde kalender2026 e (decide (Zugang.anhoerung true false false = .zuHoeren))
      (some (tagNr 2026 12 29)) = tagNr 2027 2 1 ∧
    Verfahren.geltendeFristEnde kalender2026 e true (some (tagNr 2027 1 5)) = tagNr 2027 1 4 := by
  decide

/-- Teil 4: Der schriftliche Antrag vom 8. Jänner 2027 (Nichtgewährung angenommen): Der Bescheid ist bis
    Montag 8. März 2027 zu erlassen. Ab dem 9. März ist die Säumnisbeschwerde erhebbar (am 8. März noch
    nicht); mit sechs Monaten (§ 8 VwGVG ohne IFG) wäre sie am 9. März noch nicht erhebbar. Ein am
    10. März zugestellter Bescheid ist bis 7. April 2027 anfechtbar. -/
theorem teil4_rechtsschutz :
    let a : Bescheidantrag := { eingelangt := ⟨2027, 1, 8⟩, schriftlich := true, nichtGewaehrt := true }
    Verfahren.bescheidfristEnde kalender2026 a = tagNr 2027 3 8 ∧
    Verfahren.saeumnisbeschwerdeErhebbar kalender2026 a false (tagNr 2027 3 8) = false ∧
    Verfahren.saeumnisbeschwerdeErhebbar kalender2026 a false (tagNr 2027 3 9) = true ∧
    VwGVG.Beschwerde.saeumnisErhebbar kalender2026 a.eingelangt 6 0 false (tagNr 2027 3 9) = false ∧
    VwGVG.Beschwerde.zulaessigkeit kalender2026 .bescheid false (some (tagNr 2027 3 10)) (tagNr 2027 4 7)
      = .zulaessig := by
  decide

/-- Die Großdorf Bäder GmbH: 100 vH Beteiligung, Kontrolle des Landesrechnungshofes. -/
def baeder : Stelle :=
  .privat { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 100 }

/-- Eine börsennotierte Energie AG, an der die Stadt mit 100 vH beteiligt ist (im Beispiel). -/
def energieAG : Stelle :=
  .privat { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 100,
            boersennotiertOderAbhaengig := true }

/-- Teil 5: Die Bäder GmbH ist informationspflichtig; ein Anruf genügt nicht (§ 13 Abs 4), schriftlich und
    als Antrag nach dem IFG bezeichnet schon (bei `wettbewerb := Wertung.nein`); beruft sich die GmbH auf ihre Wettbewerbsfähigkeit
    (`Wertung.ja`), ist die Information geheim (§ 13 Abs 2); ohne Entscheidung über den Wettbewerbsschutz bleibt das Modell
    offen (`Ausgang.offenGeheimhaltung`). Die börsennotierte AG ist ausgenommen. Gegen die Nichterteilung:
    Antrag an das Verwaltungsgericht Steiermark (Landes-GmbH, Sitz in Graz) binnen vier Wochen nach dem
    Ende der Frist (hier Montag 4. Jänner 2027 bis Montag 1. Februar 2027). -/
theorem teil5_private :
    Zugang.entscheide baeder { schriftlich := false } = .formmangelPrivat ∧
    Zugang.entscheide baeder { wettbewerb := .nein } = .voll ∧
    Zugang.entscheide baeder {} = .offenGeheimhaltung ∧
    Zugang.entscheide baeder { wettbewerb := .ja } = .verweigertGeheimhaltung ∧
    Zugang.entscheide energieAG {} = .keinRecht .keinRechtNichtInformationspflichtig ∧
    Verfahren.zustaendigesGericht false (some .steiermark) = .lvwg .steiermark ∧
    Verfahren.privatAntragZulaessig kalender2026 (tagNr 2027 1 4) false (tagNr 2027 2 1) = true ∧
    Verfahren.privatAntragZulaessig kalender2026 (tagNr 2027 1 4) false (tagNr 2027 2 2) = false := by
  decide

/-- Teil 6: Der Antrag, die Mitteilung und der Bescheid sind von allen vier Abgaben befreit (§ 12). -/
theorem teil6_gebuehrenfrei :
    ∀ s a, Verfahren.befreit s a = true := by
  intro s a
  rfl

end AustrianLawLean.Faelle.Informationsbegehren
