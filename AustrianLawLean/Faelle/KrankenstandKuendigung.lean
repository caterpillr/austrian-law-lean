import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.AngG.Entgeltfortzahlung
import AustrianLawLean.AngG.AbfertigungAlt
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.BMSVG.Abfertigung
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.GlBG.Beendigung

/-!
# Fall 2.4: Krankenstand, dann Kündigung

## Sachverhalt

Anna ist seit 1. März 2020 Angestellte der DonauWerk Software GmbH, dem Betrieb aus Prüfung 4
(Arbeitsvertrag nach dem Muster dort; im Betrieb besteht ein Betriebsrat). Sie verdient 3 000 Euro
im Monat, 14 Mal im Jahr, also im Durchschnitt 3 500 Euro im Monat; das laufende Entgelt entspricht
692,30 Euro je Woche (69 230 Cent). Am Montag, dem
2. November 2026, geht sie wegen eines Bandscheibenvorfalls in den Krankenstand; er dauert 16 Wochen.
Am 12. November verständigt die Geschäftsführung den Betriebsrat von der Kündigungsabsicht (Tag 10
ab Krankenstandsbeginn), der Betriebsrat widerspricht ausdrücklich. Am Montag, dem 23. November
(Tag 21), erhält Anna die Kündigung zum 28. Februar 2027; als Grund nennt die Firma eine
Umstrukturierung. Am selben Tag verständigt die Firma den Betriebsrat vom Ausspruch der Kündigung.
Anna verlangt vom Betriebsrat, die Kündigung anzufechten; er tut es nicht.

Wie lange bekommt Anna im Krankenstand ihr Gehalt, und was geschieht damit nach der Kündigung? Kann
sie die Kündigung anfechten, und wie lange hat sie Zeit dafür? Bekommt sie Abfertigung, und was wäre,
wenn sie selbst gekündigt hätte? Und wie wäre es, wenn Anna ihren Vertrag schon am 1. Oktober 2001
abgeschlossen hätte, also nach der Abfertigung alt?

## Was der Fall zeigt

Ein Krankenstand berührt sechs Module: Dauer des Entgelts (§ 8 AngG, entspricht § 2 EFZG), Folgen
der Kündigung (§ 9 AngG, entspricht § 5 EFZG), Kündigungsfrist (§ 20 AngG, aus Prüfung 4),
Anfechtung (§ 105 ArbVG), Diskriminierungsschutz (§§ 3, 12, 15 GlBG) und Abfertigung (BMSVG oder
§ 23 AngG).

* **Acht Wochen voll, vier Wochen halb (`anna_entgelt`):** Mit sechs Dienstjahren hat Anna 8 Wochen
  Anspruch auf volles und 4 Wochen auf halbes Entgelt, danach keinen. Von den 16 Wochen Krankenstand
  bekommt sie 692 300 Cent (6 923 Euro) vom Arbeitgeber. Das Krankengeld der Kasse gibt es seit dem
  vierten Tag, es ruht aber in den acht vollen Wochen ganz und in den vier halben Wochen zur Hälfte;
  voll (60 Prozent der Bemessungsgrundlage) läuft es erst ab der 13. Woche, also für die Wochen 13
  bis 16 (`anna_krankengeld`, nach `ASVG/Krankengeld.lean`, mit der Bemessungsgrundlage als Annahme
  9 890 Cent je Kalendertag, das ist das laufende Wochenentgelt durch sieben; siehe Fall 2.16).
  Für Angestellte (§ 8 AngG) und Arbeiter (§ 2 EFZG) ist die Dauer gleich (`anna_angleichung`).
* **Die Kündigung im Krankenstand beendet den Anspruch nicht (`anna_kuendigung_im_krankenstand`):**
  Wer während des Krankenstands gekündigt wird, behält den Anspruch für die volle Dauer. Hier endet
  das Dienstverhältnis erst nach drei Monaten, die Fortzahlung läuft ohnehin im Dienstverhältnis. Der
  Unterschied zeigt sich bei einer sofortigen Entlassung ohne wichtigen Grund (Tag 21): Das
  Dienstverhältnis endet sofort, der Anspruch bleibt, und es werden noch 63 Tage Entgelt fortgezahlt
  (`anna_entlassung_ueber_das_ende_hinaus`). Wäre Anna schon *vor* dem Krankenstand gekündigt worden,
  erlöschen die Ansprüche mit dem Ende (§ 9 Abs 3 AngG; § 5 EFZG schweigt dazu).
* **Anfechtung (`anna_anfechtung`):** Der Betriebsrat hat widersprochen. Der Betriebsrat hat dann
  eine Woche ab der Verständigung vom Ausspruch (bis 30. November), Anna danach zwei Wochen (bis 14.
  Dezember), weil sie vom Betriebsrat die Anfechtung verlangt hat und er nicht anficht
  (`arbeitnehmerLetzterTag`, OGH RS0133000: ohne Verlangen hätte sie kein Anfechtungsrecht). Kann die Firma die Umstrukturierung nicht nachweisen, ist die Kündigung sozialwidrig
  (sechs Jahre im Betrieb, wesentliche Interessen beeinträchtigt). Hat sie sie nachgewiesen, kippt
  sie der Sozialvergleich, wenn er für Anna eine größere Härte ergibt (§ 105 Abs 3c). Hätte der
  Betriebsrat zugestimmt, wäre die Sozialwidrigkeit ausgeschlossen. Die Krankheit selbst steht nicht
  in der Liste der verpönten Motive (lit a bis j); verpönt wäre aber eine Kündigung wegen der
  Geltendmachung offener Ansprüche (lit i) (`anna_motiv`).
* **Abfertigung neu (`anna_abfertigung_neu`):** Das Dienstverhältnis begann nach 2002. Bei Kündigung
  durch die Firma kann Anna über die Abfertigung verfügen (mehr als 36 Beitragsmonate); bei
  Selbstkündigung nicht, dann bleibt sie veranlagt.
* **Variante Altvertrag (`anna_altvertrag`):** Seit 1. Oktober 2001 gilt die Abfertigung alt: 12
  Monatsentgelte nach 25 Jahren, bei Annahme eines letzten Monatsentgelts von 3 500 Euro also 42 000
  Euro, davon sofort 10 500 Euro. Außerdem 12 statt 8 Wochen volles Entgelt und eine Kündigungsfrist
  von 5 Monaten. Bei Selbstkündigung entfällt die Abfertigung (außer § 23a).
* **Gleichbehandlung (`anna_gleichbehandlung`):** Wäre die Kündigung wegen des Geschlechts oder wegen
  der Geltendmachung von Ansprüchen nach dem GlBG erfolgt, müsste Anna binnen 14 Tagen ab Zugang
  klagen; diese Frist ist kürzer als die des ArbVG, wenn der Betriebsrat widersprochen hat.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: EFZG § 2 (`NOR40198617`), § 5 (`NOR40198615`); AngG § 8 (`NOR40216910`), § 9
(`NOR40198598`), § 23 (`NOR40052739`), § 20 (`NOR40198599`, Prüfung 4); ArbVG § 105
(`NOR40245727`); BMSVG § 6 (`NOR40268888`), § 14 (`NOR40270655`), § 17 (`NOR40168637`), § 46
(`NOR40094128`); GlBG § 3 (`NOR40151372`), § 12 (`NOR40151376`), § 15 (`NOR40151377`).

## Nicht modelliert

* Das Krankengeld nach der Kündigung (Ende des Dienstverhältnisses, Anspruchsberechtigung nach § 122
  ASVG) und seine Bemessungsgrundlage im Einzelnen (§§ 125, 126 ASVG), Anrechnung von Leistungen
  (§ 8 Abs 7 AngG), Meldung und Nachweis des Krankenstands (§ 4 EFZG, § 8 Abs 8 AngG).
* Das genaue Ende der Kündigungsfrist (Termin nach § 20 AngG und Vertrag) und die Berechnung der
  Fristen nach Kalender; die Tage sind ab Zugang gezählt.
* Ob die Kündigung sozialwidrig ist, entscheidet das Gericht: „wesentliche Interessen“, der
  Nachweis der betrieblichen Erfordernisse und der Sozialvergleich sind Parameter. Ebenso, ob eine
  Kündigung während des Krankenstands für sich einen Verstoß gegen das Behinderteneinstellungsgesetz
  oder das GlBG (Behinderung) bedeutet.
* Das Zusammentreffen der Anfechtung nach ArbVG und GlBG, die Fortsetzung des Arbeitsverhältnisses
  nach erfolgreicher Anfechtung, und die Behaltefrist beim Lehrverhältnis (§ 15 BAG,
  `BAG.Aufloesung`).
* Beitragszeiten nach dem Ende wegen fortgezahlten Entgelts (§ 14 Abs 2 Z 4 Satz 4 BMSVG; siehe `BMSVG.Abfertigung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.4: Krankenstand, dann Kündigung (EFZG, AngG, ArbVG, BMSVG, GlBG) | `anna_entgelt`, `anna_kuendigung_im_krankenstand`, `anna_anfechtung`, `anna_abfertigung_neu`, `anna_altvertrag`

namespace AustrianLawLean.Faelle.KrankenstandKuendigung

/-- Anna im Krankenstand: Krankheit, sechs vollendete Dienstjahre, im Arbeitsjahr noch nichts
    verbraucht, kein Selbstverschulden. -/
def anna : EFZG.Krankenstand.Krankenstand := { dienstjahre := 6 }

/-- Dasselbe mit 25 Dienstjahren (Variante Altvertrag ab 1. Oktober 2001). -/
def annaAlt : EFZG.Krankenstand.Krankenstand := { dienstjahre := 25 }

/-- Wochenentgelt (laufend) in Cent. -/
def wochenentgelt : Nat := 69230

/-- Entgelt über `n` Wochen Krankenstand, Cent. -/
def entgeltUeber (k : EFZG.Krankenstand.Krankenstand) (n : Nat) : Nat :=
  ((List.range n).map fun i =>
    EFZG.Krankenstand.entgeltFuerWoche (EFZG.Krankenstand.anspruchInWoche k (i + 1)) wochenentgelt
  ).foldl (· + ·) 0

/-- Teil 1: Mit sechs Dienstjahren acht Wochen voll, vier Wochen halb, danach keines. Von 16 Wochen
    bezahlt der Arbeitgeber 12 Wochen Entgelt (692 300 Cent). -/
theorem anna_entgelt :
    EFZG.Krankenstand.volleWochen .krankheit 6 = 8 ∧ EFZG.Krankenstand.halbeWochen .krankheit = 4 ∧
    EFZG.Krankenstand.anspruchInWoche anna 8 = .voll ∧
    EFZG.Krankenstand.anspruchInWoche anna 9 = .halb ∧
    EFZG.Krankenstand.anspruchInWoche anna 12 = .halb ∧
    EFZG.Krankenstand.anspruchInWoche anna 13 = .keiner ∧
    entgeltUeber anna 16 = 692300 := by
  decide

/-- Teil 1: Das Krankengeld nach dem ASVG neben dem Entgelt: Tage 1 bis 3 Wartetage, bis Tag 56 ruht
    es ganz, Tag 57 bis 84 zur Hälfte (2 967 Cent), ab Tag 85 voll (5 934 Cent), auch noch am Tag
    112, dem Ende der 16. Woche. Bemessungsgrundlage 9 890 Cent je Kalendertag (Annahme). -/
theorem anna_krankengeld :
    let v : ASVG.Krankengeld.Versicherter := { bemessungsgrundlage := 9890 }
    let e := fun t => ASVG.Krankengeld.tagesErgebnis v
      (ASVG.Krankengeld.fortzahlungProzentEfzg anna t) t
    e 3 = .wartetag ∧ e 4 = .ruhtGanz ∧ e 56 = .ruhtGanz ∧
    e 57 = .gebuehrtZurHaelfte 2967 ∧ e 84 = .gebuehrtZurHaelfte 2967 ∧
    e 85 = .gebuehrt 5934 ∧ e 112 = .gebuehrt 5934 := by
  decide

/-- Teil 1: Die Dauer für Angestellte (§ 8 AngG) ist für sechs Dienstjahre und alle anderen gleich
    der Dauer für Arbeiter (§ 2 EFZG). -/
theorem anna_angleichung :
    AngG.Entgeltfortzahlung.volleWochenKrankheit 6 = EFZG.Krankenstand.volleWochenKrankheit 6 :=
  AngG.Entgeltfortzahlung.angleichung_krankheit 6

/-- Teil 2: Kündigung während des Krankenstands: Anspruch bleibt (§ 9 Abs 1 AngG), die
    Kündigungsfrist beträgt drei Monate (§ 20 Abs 2 AngG, Prüfung 4). Der Anspruch endet nicht mit
    der Kündigung, und bei Kündigung vor dem Krankenstand erlischt er mit dem Ende (§ 9 Abs 3). -/
theorem anna_kuendigung_im_krankenstand :
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .angestellter 6 = .monate 3 ∧
    AngG.Entgeltfortzahlung.fortzahlungNachAngG (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    EFZG.Krankenstand.fortzahlungNachEfzg (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    AngG.Entgeltfortzahlung.fortzahlungNachAngG (.kuendigungDurchArbeitgeber false) = .erlischtMitEnde ∧
    EFZG.Krankenstand.fortzahlungNachEfzg (.kuendigungDurchArbeitgeber false) = .nichtGeregelt ∧
    AngG.Entgeltfortzahlung.fortzahlungNachAngG .kuendigungDurchArbeitnehmer = .nichtGeregelt := by
  decide

/-- Teil 2: Entlassung ohne wichtigen Grund am Tag 21: Der Anspruch bleibt für die ganze Dauer (12
    Wochen = 84 Tage), das Dienstverhältnis endet sofort: 63 Tage Fortzahlung liegen nach dem Ende. -/
theorem anna_entlassung_ueber_das_ende_hinaus :
    AngG.Entgeltfortzahlung.fortzahlungNachAngG .entlassungOhneWichtigenGrund = .bleibtBestehen ∧
    EFZG.Krankenstand.fortzahlungNachEfzg .entlassungOhneWichtigenGrund = .bleibtBestehen ∧
    7 * (EFZG.Krankenstand.volleWochen .krankheit 6 + EFZG.Krankenstand.halbeWochen .krankheit)
      = 84 ∧
    7 * (EFZG.Krankenstand.volleWochen .krankheit 6 + EFZG.Krankenstand.halbeWochen .krankheit) - 21
      = 63 := by
  decide

open ArbVG.Kuendigungsanfechtung in
/-- Anna: sechs Jahre (72 Monate) im Betrieb, Betriebsrat widerspricht, wesentliche Interessen
    beeinträchtigt (Krankenstand, Alter, Arbeitsmarkt). Annahme: Die Firma hat keine Rechtfertigung durch Person
    oder Betrieb nachgewiesen (`personRechtfertigt` und `betriebRechtfertigt` `nein`; seit AP 209c Gruppe 7 sind
    sie Wertungen, ohne Angabe `offen`). -/
def annaKuendigung : Kuendigung :=
  { monateImBetrieb := 72, brStellung := .widerspruch, wesentlicheInteressenBeeintraechtigt := .ja,
    personRechtfertigt := .nein, betriebRechtfertigt := .nein }

open ArbVG.Kuendigungsanfechtung in
/-- Teil 3: Der Betriebsrat wurde am Tag 10 verständigt; die Kündigung am Tag 21 ist nach der
    Wochenfrist wirksam ausgesprochen (§ 105 Abs 2). Nach dem Widerspruch hat der Betriebsrat bis
    Tag 7 und Anna, die den Betriebsrat zur Anfechtung aufgefordert hat, bis Tag 21 ab Zugang (und
    ohne Aufforderung gar nicht); ohne Widerspruch wären es für Anna 14 Tage. Ohne Nachweis
    der Umstrukturierung ist die Kündigung sozialwidrig; weist die Firma sie nach, rettet sie das
    nur, wenn der Sozialvergleich nicht für Anna spricht; bei Zustimmung des Betriebsrats gäbe es
    keine Sozialwidrigkeit. -/
theorem anna_anfechtung :
    kuendigungAusgesprochenWirksam 21 10 false = true ∧
    letzterTag .widerspruch .betriebsrat 0 = some 7 ∧
    letzterTag .widerspruch .arbeitnehmer 0 = some 21 ∧
    arbeitnehmerLetzterTag .widerspruch true 0 = some 21 ∧
    arbeitnehmerLetzterTag .widerspruch false 0 = none ∧
    rechtzeitig .widerspruch .arbeitnehmer 0 21 = true ∧
    rechtzeitig .widerspruch .arbeitnehmer 0 22 = false ∧
    letzterTag .keineStellungnahme .arbeitnehmer 0 = some 14 ∧
    ausgang annaKuendigung = .unwirksamWegenSozialwidrigkeit ∧
    ausgang { annaKuendigung with betriebRechtfertigt := .ja, sozialvergleichHaerter := .ja }
      = .unwirksamWegenSozialwidrigkeit ∧
    ausgang { annaKuendigung with betriebRechtfertigt := .ja, sozialvergleichHaerter := .nein }
      = .ohneErfolgImModell .gerechtfertigtDurchBetrieb ∧
    ausgang { annaKuendigung with brStellung := .zustimmung }
      = .ohneErfolgImModell .ausgeschlossenDurchZustimmung := by
  decide

open ArbVG.Kuendigungsanfechtung in
/-- Teil 3: Wegen eines verpönten Motivs (hier lit i, offene Ansprüche geltend gemacht) wäre die
    Kündigung auch bei Zustimmung des Betriebsrats und unter sechs Monaten anfechtbar, außer ein
    anderes Motiv ist wahrscheinlicher (in der zweiten Rechnung entscheidet dann die Sozialwidrigkeit; Annahme: die wesentlichen
    Interessen sind beeinträchtigt, `wesentlicheInteressenBeeintraechtigt := ja`; Annahme in der ersten Rechnung: kein
    wahrscheinlicheres anderes Motiv, `anderesMotivWahrscheinlicher := nein`; bei den Wertungen der Sozialprüfung,
    die in der zweiten Rechnung nicht vorkommen, ohne Rechtfertigung). -/
theorem anna_motiv :
    ausgang { monateImBetrieb := 3, brStellung := .zustimmung,
              motiv := some .anspruchsgeltendmachung, anderesMotivWahrscheinlicher := .nein,
              wesentlicheInteressenBeeintraechtigt := .ja }
      = .unwirksamWegenMotiv .anspruchsgeltendmachung ∧
    ausgang { monateImBetrieb := 72, brStellung := .widerspruch,
              motiv := some .anspruchsgeltendmachung, anderesMotivWahrscheinlicher := .ja,
              wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .nein }
      = .unwirksamWegenSozialwidrigkeit := by
  decide

/-- Teil 4: Beginn 2020: Abfertigung neu. Bei Kündigung durch die Firma (83 Beitragsmonate, der
    erste Monat ist frei) kann Anna verfügen und alle vier Wege wählen; bei Selbstkündigung nicht,
    dann bleibt die Abfertigung veranlagt. Der Beitrag beträgt 1,53 vH von 3 500 Euro, also 53,55
    Euro im Monat. -/
theorem anna_abfertigung_neu :
    BMSVG.Abfertigung.systemFuer 2020 = .abfertigungNeu ∧
    BMSVG.Abfertigung.beitragspflichtig 1 true false = false ∧
    BMSVG.Abfertigung.laufenderBeitrag 350000 = 5355 ∧
    BMSVG.Abfertigung.ergebnis { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 83, pensionsfall := .keiner }
      = .verfuegungMoeglich ∧
    (BMSVG.Abfertigung.moeglicheVerfuegungen
      { beendigung := .kuendigungDurchArbeitgeber, beitragsmonate := 83, pensionsfall := .keiner }).length = 4 ∧
    BMSVG.Abfertigung.ergebnis { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 83, pensionsfall := .keiner }
      = .nurWeiterveranlagung ∧
    BMSVG.Abfertigung.moeglicheVerfuegungen
      { beendigung := .kuendigungDurchArbeitnehmer, beitragsmonate := 83, pensionsfall := .keiner } = [] := by
  decide

/-- Teil 5 (Variante): Seit 1. Oktober 2001: Abfertigung alt. Bei 25 Dienstjahren 12 Monatsentgelte
    (bei 3 500 Euro 42 000 Euro, davon 10 500 Euro sofort fällig, der Rest in Raten), 12 Wochen
    volles und 4 Wochen halbes Entgelt, Kündigungsfrist 5 Monate. Bei Selbstkündigung kein Anspruch
    (außer § 23a AngG). -/
theorem anna_altvertrag :
    BMSVG.Abfertigung.systemFuer 2001 = .abfertigungAlt ∧
    AngG.AbfertigungAlt.monatsentgelte 25 = 12 ∧
    AngG.AbfertigungAlt.abfertigungCent 25 350000 = 4200000 ∧
    AngG.AbfertigungAlt.sofortFaellig 4200000 350000 = 1050000 ∧
    AngG.AbfertigungAlt.ratenRest 4200000 350000 = 3150000 ∧
    AngG.AbfertigungAlt.anspruch .kuendigungDurchArbeitgeber = .gebuehrt ∧
    AngG.AbfertigungAlt.anspruch .kuendigungDurchArbeitnehmer = .ausgeschlossenVorbehalt23a ∧
    EFZG.Krankenstand.volleWochen .krankheit 25 = 12 ∧
    EFZG.Krankenstand.anspruchInWoche annaAlt 12 = .voll ∧
    EFZG.Krankenstand.anspruchInWoche annaAlt 13 = .halb ∧
    EFZG.Krankenstand.anspruchInWoche annaAlt 16 = .halb ∧
    EFZG.Krankenstand.anspruchInWoche annaAlt 17 = .keiner ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .angestellter 25 = .monate 5 := by
  decide

/-- Teil 6: Wäre Annas Kündigung wegen ihres Geschlechts (etwa wegen der Kinder) erfolgt: Anfechtung
    binnen 14 Tagen ab Zugang (§ 15 Abs 1a GlBG), also kürzer als die 21 Tage des ArbVG nach einem
    Widerspruch des Betriebsrats. Eine Kündigung ohne verpönten Grund gibt nach dem GlBG nichts. -/
theorem anna_gleichbehandlung :
    GlBG.Beendigung.rechtsbehelf .kuendigung true = .anfechtung ∧
    GlBG.Beendigung.anfechtungsfrist .geschlecht .kuendigung true = some (.tage 14) ∧
    GlBG.Beendigung.rechtsbehelf .kuendigung false = .keinAnspruchWeilNichtDiskriminierend ∧
    ArbVG.Kuendigungsanfechtung.letzterTag .widerspruch .arbeitnehmer 0 = some 21 := by
  decide

end AustrianLawLean.Faelle.KrankenstandKuendigung
