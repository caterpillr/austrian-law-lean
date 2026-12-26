import AustrianLawLean.IO.Insolvenzgruende
import AustrianLawLean.IO.Eigenverwaltung
import AustrianLawLean.IO.Sanierung
import AustrianLawLean.IO.InsolvenzGmbH
import AustrianLawLean.URG.Reorganisation
import AustrianLawLean.EKEG.Eigenkapitalersatz

/-!
# Fall 5.5: Wann muss die Geschäftsführerin zum Gericht?

## Sachverhalt

Der Fall schließt an Fall 5.2 an: die Nora & Selma Werkstatt FlexCo in Wien. Stammkapital 10 000 Euro;
Nora und Selma halten je 50 % des Stammkapitals und sind die Geschäftsführerinnen, Ida hat zusätzlich
einen Unternehmenswert-Anteil von 200 Euro (zusätzlich zum Stammkapital, rund 2 % aller Anteile). Die Geschäfte laufen schlecht. Der Jahresabschluss zum 31. Dezember 2027
(aufgestellt im März 2028) zeigt: Gesamtkapital 120 000 Euro, Eigenkapital minus 3 000 Euro,
Rückstellungen und Verbindlichkeiten 123 000 Euro, vermindert um 5 000 Euro Bankguthaben; Jahresfehlbetrag
6 000 Euro, Abschreibungen 10 000 Euro. Die FlexCo ist klein, hat keinen Aufsichtsrat und ist nicht
prüfpflichtig (Annahme).

Am 1. April 2028 leiht Nora der Gesellschaft 20 000 Euro auf zwei Jahre; Ida gibt 5 000 Euro auf zwei
Jahre; Selma streckt 4 000 Euro für 30 Tage vor. Am 15. September 2028 (Tag 0 im Folgenden) stellt die
Gesellschaft ihre Zahlungen ein. Am 25. September (Tag 10) zahlt die Geschäftsführerin eine
Lieferantenrechnung über 4 000 Euro, die für die Fortführung nicht nötig ist; die Lieferantin hätte im
Konkurs 20 % Quote bekommen. Im Oktober (Tag 40) zahlt die Gesellschaft Nora ihr Darlehen zurück.

Wann muss der Insolvenzantrag spätestens gestellt werden, ist der 10. November (Tag 56) oder der 16.
November (Tag 62) noch rechtzeitig? Hätte die Geschäftsführerin schon im Frühjahr 2028 die
Gesellschafter versammeln müssen? Welche der Darlehen sind Eigenkapital ersetzend und was ist mit der
Rückzahlung an Nora? Und was braucht die Gesellschaft für ein Sanierungsverfahren mit Eigenverwaltung:
wäre ein Plan mit 25 % genug? Die Gläubiger sind die Bank (40 000 Euro), zwei Lieferanten (30 000 und
20 000 Euro), das Finanzamt (10 000 Euro) und Ben, Noras Bruder (Lieferant, 10 000 Euro; als Bruder der Geschäftsführerin Nora ist er nahe
Angehöriger der FlexCo im Sinn des § 32 Abs 2 und 1 IO). Wie wirkt sich Bens Zustimmung aus?

## Was der Fall zeigt

Eine Krise berührt vier Gesetze in fünf Modulen: URG (Kennzahlen, Haftung), GmbHG (Versammlung,
Zahlungsverbot), IO (Insolvenzgründe und Frist, Sanierungsplan und Eigenverwaltung) und EKEG
(Gesellschafterdarlehen).

* **Kennzahlen und Versammlung (`kennzahlen_und_versammlung`):** Eigenmittelquote negativ (unter 8 %) und
  fiktive Schuldentilgungsdauer rund 29,5 Jahre (118 000 Euro Nettoschuld durch 4 000 Euro Mittelüberschuss):
  die Vermutung des Reorganisationsbedarfs. Zugleich ist mehr als die Hälfte des Stammkapitals verloren
  (Eigenkapital minus 3 000 Euro bei 10 000 Euro Stammkapital): Die Versammlung ist nach § 36 Abs 2 GmbHG ohne
  Verzug einzuberufen. Die Haftung der Organe nach § 22 URG fällt hier weg, weil die FlexCo nicht
  prüfpflichtig ist; wäre sie es (Variante: Prüferbericht im März, Antrag im November, keine Reorganisation),
  haftete jede Geschäftsführerin bis 100 000 Euro (`urg_haftung`).
* **Drei Darlehen, ein Eigenkapitalersatz (`darlehen`):** Das Darlehen von Nora (50 %, Gesellschafterin im
  Sinn von § 5 Abs 1 EKEG) ist Eigenkapital ersetzend: Die Gesellschaft war nach den URG-Kennzahlen in der
  Krise, und die Krise war aus dem Jahresabschluss ersichtlich (§ 2 Abs 2 Z 1 EKEG). Idas Darlehen nicht (2 %
  Beteiligung, kein Einfluss), Selmas Vorschuss nicht (Geldkredit nur 30 Tage, § 3 Abs 1 Z 1 EKEG).
* **Die Rückzahlung an Nora (`rueckzahlung_an_nora`):** Weil die Gesellschaft zahlungsunfähig und
  damit nicht saniert ist, kann Nora nichts zurückfordern; die 20 000 Euro sind zurückzuerstatten (§ 14
  EKEG). Zugleich ist die Zahlung nach Eintritt der Zahlungsunfähigkeit für die Geschäftsführerin nach § 25
  Abs 3 Z 2 GmbHG heikel (Tag 40 nach Tag 0).
* **Frist und Zahlungsverbot (`antragsfrist`, `zahlung_an_lieferanten`):** Am Tag 0 ist die
  Zahlungsunfähigkeit eingetreten (Grund nach § 66 IO). Der Antrag ist spätestens am Tag 60 (14. November)
  zu stellen, wenn nicht schuldhaft verzögert; Tag 56 ist rechtzeitig, Tag 62 nicht. Die Zahlung am Tag 10 an
  die Lieferantin ist nach dem Zahlungsverbot ersatzpflichtig (OGH RS0131905); der Schaden der Gesellschaft
  beträgt 3 200 Euro (Zahlung abzüglich 20 % Quote). Hätte die Zahlungsunfähigkeit eine Naturkatastrophe
  (etwa ein Hochwasser) ausgelöst, wären es 120 Tage.
* **Sanierungsverfahren (`sanierung_eigenverwaltung`):** Ein Plan mit 25 % in 24 Monaten ist als Sanierungsplan
  zulässig (mindestens 20 %), für die Eigenverwaltung aber zu wenig (mindestens 30 %); das Gericht gibt dafür
  zuerst Zeit zur Verbesserung. Mit 30 % und
  vollständigen Urkunden gibt es die Eigenverwaltung; ohne Finanzplan wird zur Verbesserung zurückgestellt.
* **Bens Zustimmung (`abstimmung_mit_ben`):** Zählte man Ben mit, wäre der Plan angenommen (drei von fünf
  Köpfen, 60 000 von 110 000 Euro). Nach § 148 IO zählt die Zustimmung des nahen Angehörigen nicht: Von vier
  mitgezählten Gläubigern stimmen zwei zu (nicht mehr als die Hälfte), und die Zustimmenden halten 50 000
  von 100 000 Euro, genau die Hälfte: abgelehnt. Wird das Verfahren am
  20. November 2028 eröffnet und der Plan nicht binnen 90 Tagen angenommen, ist die Eigenverwaltung zu
  entziehen: am 18. Februar 2029 noch nicht, am 19. ist es offen, ab dem 20. sicher (`entziehung_nach_90_tagen`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: IO §
66 (`NOR40236929`), § 67 (`NOR40236930`), § 69 (`NOR40236931`), §§ 141 (`NOR40117963`), 147
(`NOR40117970`), 148 (`NOR40117971`), 167 (`NOR40118001`), 169 (`NOR40118003`), 170 (`NOR40118004`); URG §
22 (`NOR40119981`), § 23 (`NOR40181499`), § 24 (`NOR40181500`); EKEG § 1 (`NOR40045357`), § 2
(`NOR40118815`), § 3 (`NOR40045359`), § 5 (`NOR40045361`), § 14 (`NOR40120153`); GmbHG § 25
(`NOR40173820`), § 36 (`NOR40152069`).

## Nicht modelliert

* Ob die FlexCo tatsächlich nicht prüfpflichtig ist (§ 268 UGB), die Bewertung der Aktiva, die Prognose zur
  Überschuldung (hier nur die Zahlungsunfähigkeit am Tag 0), der Nachweis des Verschuldens beim
  Zögern, Anfechtung der Zahlungen, die Verteilung der Haftung zwischen Nora und Selma.
* Dass die Frage der nahen Angehörigen bei einer juristischen Person (§ 32 IO) hier angenommen wird; die
  Bank- und Finanzamtsforderungen, Absonderungsrechte, Stimmrechtsausschlüsse (§ 143 IO), die Bestätigung des
  Sanierungsplans und seine Erfüllung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 5.5: Wann muss die Geschäftsführerin zum Gericht? (§§ 66, 69, 141, 147, 148, 169 IO; URG; EKEG; § 25, § 36 GmbHG) | `kennzahlen_und_versammlung`, `darlehen`, `rueckzahlung_an_nora`, `antragsfrist`, `zahlung_an_lieferanten`, `abstimmung_mit_ben`

namespace AustrianLawLean.Faelle.Insolvenzantrag

open AustrianLawLean.URG AustrianLawLean.EKEG AustrianLawLean.IO

/-- Der Jahresabschluss 2027 in Cent: Eigenkapital minus 3 000 Euro, Gesamtkapital 120 000 Euro,
    Rückstellungen und Verbindlichkeiten 123 000 Euro, Bankguthaben 5 000 Euro, Jahresfehlbetrag
    6 000 Euro, Abschreibungen 10 000 Euro. -/
def abschluss : Reorganisation.Kennzahlen := Reorganisation.krise

/-- Teil 1: Die Eigenmittelquote liegt unter 8 %, die fiktive Schuldentilgungsdauer über 15 Jahre
    (Nettoschuld 118 000 Euro, Mittelüberschuss 4 000 Euro): Vermutung des Reorganisationsbedarfs. Mehr als
    die Hälfte des Stammkapitals von 10 000 Euro ist verloren: Einberufung ohne Verzug. -/
theorem kennzahlen_und_versammlung :
    Reorganisation.eigenmittelquoteUnter8 abschluss = true ∧
    Reorganisation.nettoschulden abschluss = 11800000 ∧
    Reorganisation.mittelueberschuss abschluss = 400000 ∧
    Reorganisation.tilgungsdauerUeber15 abschluss = true ∧
    Reorganisation.vermutungReorganisationsbedarf abschluss = true ∧
    InsolvenzGmbH.haelfteVerloren abschluss.eigenkapital 1000000 = true ∧
    InsolvenzGmbH.einberufungOhneVerzug 1000000 abschluss = true := by
  decide

/-- Haftung nach § 22 URG: die FlexCo ist nicht prüfpflichtig (Annahme), also keine Haftung. Variante:
    prüfpflichtig, Prüferbericht mit den Kennzahlen im März 2028 (Monat 3), Antrag im November (Monat 11),
    kein Reorganisationsverfahren: jede Geschäftsführerin haftet für die ungedeckten Verbindlichkeiten
    (hier 150 000 Euro) bis 100 000 Euro; die Mitglieder eines Gesamtvertretungsorgans, die zugestimmt
    haben, nicht. -/
theorem urg_haftung :
    Reorganisation.haftung ⟨false, true, 11, none, false, false, false⟩ false false false 15000000 = some 0 ∧
    Reorganisation.haftung ⟨true, true, 11, some (3, abschluss), false, false, false⟩ false false false
      15000000 = some 10000000 ∧
    Reorganisation.haftung ⟨true, true, 11, some (3, abschluss), true, false, false⟩ false false false
      15000000 = some 0 ∧
    Reorganisation.haftung ⟨true, true, 11, some (3, abschluss), false, false, false⟩ true false false
      15000000 = some 0 := by
  decide

/-- Die Gesellschaft am 1. April 2028: nach den URG-Kennzahlen in der Krise, nicht zahlungsunfähig, nicht
    überschuldet (positive Prognose angenommen); kein Reorganisationsbedarf entfällt nicht. -/
def lageApril : Eigenkapitalersatz.Gesellschaftslage := ⟨false, false, true, false⟩

/-- Die Krise war aus dem zuletzt aufgestellten Jahresabschluss ersichtlich. -/
def ersichtlich : Eigenkapitalersatz.Erkennbarkeit := ⟨true, false, false⟩

/-- Teil 2: Noras Darlehen (50 %, zwei Jahre = 730 Tage) ist Eigenkapital ersetzend; Idas Darlehen (rund
    2 %) nicht; Selmas Vorschuss auf 30 Tage nicht. Wäre die Krise aus dem Jahresabschluss nicht
    erkennbar gewesen, wäre auch Noras Darlehen nicht Eigenkapital ersetzend. -/
theorem darlehen :
    Eigenkapitalersatz.ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 730) false lageApril
      ersichtlich none = true ∧
    Eigenkapitalersatz.ersetzend .kapitalgesellschaft ⟨false, 20, false⟩ (.geld 730) false lageApril
      ersichtlich none = false ∧
    Eigenkapitalersatz.ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 30) false lageApril
      ersichtlich none = false ∧
    Eigenkapitalersatz.ersetzend .kapitalgesellschaft ⟨false, 500, false⟩ (.geld 730) false lageApril
      ⟨false, false, false⟩ none = false := by
  decide

/-- Teil 3a: Nora kann ihr Darlehen von 20 000 Euro nicht zurückfordern, solange die Gesellschaft nicht
    saniert ist (sie ist zahlungsunfähig); was sie erhalten hat, muss sie zurückerstatten. Wäre die
    Gesellschaft saniert, wäre die Rückzahlung zulässig (Gegenprobe). Die Rückzahlung allein, wenn sie die
    Gesellschaft zahlungsunfähig machen würde, verhindert die Sanierung. -/
theorem rueckzahlung_an_nora :
    Eigenkapitalersatz.saniert true false false false = false ∧
    Eigenkapitalersatz.rueckforderbar true false none 2000000 = 0 ∧
    Eigenkapitalersatz.rueckerstattung 2000000 (Eigenkapitalersatz.rueckforderbar true false none 2000000)
      = 2000000 ∧
    Eigenkapitalersatz.rueckforderbar true (Eigenkapitalersatz.saniert false false false false) none
      2000000 = 2000000 ∧
    Eigenkapitalersatz.saniert false false false true = false := by
  decide

/-- Die Zahlungslage am Tag 0: Die Zahlungen sind eingestellt. -/
def lageTag0 : Insolvenzgruende.Zahlungslage := ⟨true, true, true, false⟩

/-- Teil 3b: Am Tag 0 ist die Gesellschaft (juristische Person) zahlungsunfähig. Der Antrag am Tag 56 ist
    rechtzeitig, am Tag 62 nicht; bei einer Naturkatastrophe als Ursache wäre auch Tag 62 in der Frist. Eine
    Gesellschaft, die nur nach einem sorgfältig betriebenen Sanierungsverfahren zögert, gewinnt für Tag 62
    nichts. -/
theorem antragsfrist :
    Insolvenzgruende.zahlungsunfaehig lageTag0 = true ∧
    Insolvenzgruende.eroeffnungsgrund .mitUeberschuldungsgrund lageTag0 ⟨0, 0, 0, false⟩
      = .zahlungsunfaehigkeit ∧
    Insolvenzgruende.rechtzeitig ⟨0, 56, false, false, false⟩ = true ∧
    Insolvenzgruende.rechtzeitig ⟨0, 60, false, false, false⟩ = true ∧
    Insolvenzgruende.rechtzeitig ⟨0, 62, false, false, false⟩ = false ∧
    Insolvenzgruende.rechtzeitig ⟨0, 62, true, false, false⟩ = true ∧
    Insolvenzgruende.rechtzeitig ⟨0, 62, false, true, true⟩ = false := by
  decide

/-- Teil 3c: Die Zahlung an die Lieferantin am Tag 10 ist ersatzpflichtig (nicht zur Fortführung nötig);
    der Schaden der Gesellschaft beträgt 4 000 Euro abzüglich 20 % Quote, also 3 200 Euro. Wäre sie zur
    Fortführung notwendig gewesen (Ausnahme nach OGH RS0131906), gäbe es keine Ersatzpflicht. Auch die
    Rückzahlung an Nora am Tag 40 ist eine Zahlung nach Eintritt. -/
theorem zahlung_an_lieferanten :
    InsolvenzGmbH.zahlungErsatzpflichtig 0 10 false = true ∧
    InsolvenzGmbH.schaden 400000 200 = 320000 ∧
    InsolvenzGmbH.zahlungErsatzpflichtig 0 10 true = false ∧
    InsolvenzGmbH.zahlungErsatzpflichtig 0 40 false = true := by
  decide

/-- Der Antrag auf Eigenverwaltung nach § 169 Abs 1 IO: 30 % in 24 Monaten und alle Urkunden. -/
def antragEV : Sanierung.Eigenverwaltungsantrag := Sanierung.antragVollstaendig

/-- Teil 4: Ein Plan mit 25 % in 24 Monaten ist als Sanierungsplan zulässig (mindestens 20 %), reicht für die
    Eigenverwaltung aber nicht (30 %): Das Gericht stellt den Antrag zur Verbesserung zurück, und wird er nicht
    rechtzeitig verbessert, gibt es keine Eigenverwaltung. Mit 30 % und allen Urkunden gibt es sie; fehlt der
    Finanzplan, wird ebenso zur Verbesserung zurückgestellt. Die Antragsteller (zwei Geschäftsführerinnen, keine
    flüchtig, Vermögensverzeichnis vorhanden) sind nicht unzulässig. -/
theorem sanierung_eigenverwaltung :
    Sanierung.angebotZulaessig ⟨250, 24, false⟩ = true ∧
    Sanierung.entscheidung { antragEV with quotePromille := 250 } false = .verbesserungAuftragen ∧
    Sanierung.entscheidung { antragEV with quotePromille := 250 } true = .keineEigenverwaltung ∧
    Sanierung.entscheidung antragEV false = .eigenverwaltung ∧
    Sanierung.entscheidung { antragEV with finanzplan := false } false = .verbesserungAuftragen ∧
    Sanierung.antragUnzulaessig true [Sanierung.sauber, Sanierung.sauber] Sanierung.nichts = false := by
  decide

/-- Die Gläubiger bei der Tagsatzung, Forderungen in Cent: Bank 40 000 Euro (dagegen), zwei Lieferanten
    30 000 und 20 000 Euro (dafür), das Finanzamt 10 000 Euro (dagegen) und Ben 10 000 Euro (dafür,
    naher Angehöriger). -/
def glaeubiger : List Sanierung.Glaeubiger :=
  [⟨4000000, true, false, false⟩, ⟨3000000, true, true, false⟩, ⟨2000000, true, true, false⟩,
   ⟨1000000, true, false, false⟩, ⟨1000000, true, true, true⟩]

/-- Wie `glaeubiger`, aber Ben stimmt dagegen. -/
def glaeubigerBenDagegen : List Sanierung.Glaeubiger :=
  [⟨4000000, true, false, false⟩, ⟨3000000, true, true, false⟩, ⟨2000000, true, true, false⟩,
   ⟨1000000, true, false, false⟩, ⟨1000000, true, false, true⟩]

/-- Teil 5: Mit Ben, als wäre er ein beliebiger Gläubiger, wäre der Plan angenommen (drei von fünf Köpfen,
    6 Millionen Cent von 11 Millionen). Nach § 148 IO zählt Ben nicht, wenn er zustimmt: Das Ergebnis ist
    „abgelehnt“. Würde Ben dagegen stimmen, zählte er mit. -/
theorem abstimmung_mit_ben :
    Sanierung.abstimmung (glaeubiger.map fun g => { g with naherAngehoeriger := false }) = .angenommen ∧
    Sanierung.abstimmung glaeubiger = .abgelehnt ∧
    Sanierung.abstimmung (glaeubiger.take 4) = .abgelehnt ∧
    Sanierung.summe (glaeubiger.filter Sanierung.zaehlt) = 10000000 ∧
    Sanierung.summe (glaeubiger.filter Sanierung.zustimmungZaehlt) = 5000000 ∧
    -- Stimmt Ben dagegen, zählt er mit (Köpfe und Summe), aber nicht als Zustimmung.
    Sanierung.zaehlt ⟨1000000, true, false, true⟩ = true ∧
    Sanierung.summe (glaeubigerBenDagegen.filter Sanierung.zaehlt) = 11000000 ∧
    Sanierung.summe (glaeubigerBenDagegen.filter Sanierung.zustimmungZaehlt) = 5000000 ∧
    Sanierung.abstimmung glaeubigerBenDagegen = .abgelehnt := by
  decide

/-- Teil 5b: Eröffnung mit Bekanntmachung am 20. November 2028, der Plan wird nicht angenommen. Bis 18. Februar
    2029 bleibt die Eigenverwaltung. Am 19. Februar kommt es darauf an, ob der Tag der Bekanntmachung mitzählt,
    ab dem 20. ist sie zu entziehen. -/
theorem entziehung_nach_90_tagen :
    let z := fun heute => Eigenverwaltung.zuSpaetAngenommen ⟨2028, 11, 20⟩ heute none
    z ⟨2029, 2, 18⟩ = .nein ∧ z ⟨2029, 2, 19⟩ = .offen ∧ z ⟨2029, 2, 20⟩ = .ja ∧
    Eigenverwaltung.entziehen .nein .nein (z ⟨2029, 2, 20⟩) false = .besteht := by
  decide +kernel

end AustrianLawLean.Faelle.Insolvenzantrag
