import AustrianLawLean.EABG.Verfahren
import AustrianLawLean.TirOBG.Verfahren
import AustrianLawLean.Bauordnung
import AustrianLawLean.ADBG.Ausnahmegenehmigung
import AustrianLawLean.ADBG.Grenzmengen
import AustrianLawLean.ADBG.Pflichten
import AustrianLawLean.ADBG.Verfahren
import AustrianLawLean.EStG.Aktivitaetsfreibetrag
import AustrianLawLean.EStG.SonstigeEinkuenfte
import AustrianLawLean.EStG.Arbeitgeberleistungen
import AustrianLawLean.EStG.WegzugFolgen
import AustrianLawLean.EStG.LohnkontoEinbehaltung
import AustrianLawLean.EStG.Freibetragsbescheid
import AustrianLawLean.EStG.Progressionsermaessigung
import AustrianLawLean.EStG.Pauschalierung
import AustrianLawLean.LandesAbg.NaturabgabenIndex
import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.EheG.Ehefaehigkeit
import AustrianLawLean.EStG.Tarif
import AustrianLawLean.EStG.Absetzbetraege
import AustrianLawLean.FAGG.Verbraucherkauf
import AustrianLawLean.FAGG.OnlineRuecktritt
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.Pruefungen.Mietvertrag
import AustrianLawLean.KFG.Begutachtung
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.BEinstG.Beschaeftigungspflicht
import AustrianLawLean.AlVG.Weiterbildungsgeld
import AustrianLawLean.FLAG.Dienstgeberbeitrag
import AustrianLawLean.EStG.Werbungskosten
import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.NoVAG.Abgabe
import AustrianLawLean.Pruefungen.Arbeitsvertragscheck
import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.WiEReG.Eigentuemer
import AustrianLawLean.LandesAbg.Sonderabgaben
import AustrianLawLean.SchUG.Fernbleiben
import AustrianLawLean.BStMG.Vignette
import AustrianLawLean.StPO.BeitragKostenAngeklagter
import AustrianLawLean.StGB.Hehlerei
import AustrianLawLean.OoeGO.Novelle2027
import AustrianLawLean.OoeGO.Novelle2027Verfahren
import AustrianLawLean.VbVG.Geldbusse
import AustrianLawLean.GrEStG.Tarif
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.UStG.Ausfuhr
import AustrianLawLean.UStG.Lieferung
import AustrianLawLean.BAO.Pflichten120
import AustrianLawLean.UGB.BilanzAnsatzInhalt
import AustrianLawLean.UGB.PassivpostenWertansaetze
import AustrianLawLean.UGB.UebergangNachhaltigkeitsbericht
import AustrianLawLean.ZDG.Dauer
import AustrianLawLean.ZDG.Bezuege
import AustrianLawLean.FreiwG.Sozialjahr
import AustrianLawLean.WG.Grundwehrdienst
import AustrianLawLean.HGG.Bezuege
import AustrianLawLean.BAO.AufzeichnungenUndKasse
import AustrianLawLean.BAO.Zustaendigkeit49
import AustrianLawLean.BAO.Geheimhaltung48a
import AustrianLawLean.BAO.Rueckzahlung239
import AustrianLawLean.BAO.Aufhebung299
import AustrianLawLean.BAO.Zahlungsfolgen
import AustrianLawLean.BAO.Schenkungsmeldung
import AustrianLawLean.BAO.Gebarung213
import AustrianLawLean.BAO.BegleitendeKontrolle153a
import AustrianLawLean.BAO.Zustellung97
import AustrianLawLean.AbgEO.Vollstreckbarkeit
import AustrianLawLean.BAO.Uebergang323
import AustrianLawLean.GSpG.Begriffe
import AustrianLawLean.GSpG.Strafen
import AustrianLawLean.GSpG.Abgabenschuld
import AustrianLawLean.GSpG.Gluecksspielabgabe
import AustrianLawLean.EAG.Foerdermittel
import AustrianLawLean.EAG.Marktpraemie
import AustrianLawLean.EAG.Investitionszuschuss
import AustrianLawLean.AlVG.Pensionsleistungen
import AustrianLawLean.AlVG.UebergangsgeldUmschulungsgeld
import AustrianLawLean.AlVG.Sonderregeln67bis70
import AustrianLawLean.AlVG.Arbeitslosengeld
import AustrianLawLean.AlVG.Versicherungspflicht
import AustrianLawLean.AMPFG.Arbeitslosenversicherung
import AustrianLawLean.ASVG.Hoeherversicherung248
import AustrianLawLean.IGL.Grenzwerte
import AustrianLawLean.IGL.Strafen
import AustrianLawLean.IGL.Fahrverbot
import AustrianLawLean.IGL2027.Massnahmen
import AustrianLawLean.IGL2027.Grenzwerte
import AustrianLawLean.IGL2027.Strafen
import AustrianLawLean.KBO.Querschnitt
import AustrianLawLean.KtnAG.Verfahren
import AustrianLawLean.KtnFischG.Eignung
import AustrianLawLean.StmkGVBG.Entgeltfortzahlung
import AustrianLawLean.StmkGVBG.Freistellung
import AustrianLawLean.TirPatEG.Entschaedigung
import AustrianLawLean.TourismusAbg.Tourismusbeitrag

/-!
# Änderungs- und Regressionstests für Gesetzesnovellen

Diese Datei hält konkrete Vorher/Nachher-Vergleiche (wo die frühere Regel explizit gegenübergestellt
wird) und Regressionstests für Gesetzesänderungen fest, die über `tools/ris.py stand` oder
`tools/ris.py aenderungen` aufgearbeitet wurden. Sie wird bei jedem Build
(`lake build AustrianLawLean --wfail`) und in der CI mitgeprüft.

Regel für neue Wartungs-Arbeitspakete (siehe `AGENTS.md`): Jede eingepflegte Gesetzesänderung
erhält hier mindestens einen beweisbaren Satz, der die neue Rechtslage gegen die alte oder am
kritischen Grenzfall festnagelt. Jede herangezogene Altfassung wird mit `--datum` aus dem RIS
abgerufen und mit Dokumentnummer und Wortlaut zitiert.

Zitierte Fassungen (alle in `stand.json` erfasst):
* EheG § 1: Altfassung bis 31. Juli 2025 (`NOR40192558`) vs. Neufassung ab 1. August 2025 (`NOR40270601`)
* MRG § 29: Altfassung bis 31. Dezember 2025 (`NOR40105102`) vs. Neufassung ab 1. Jänner 2026 (`NOR40273695`)
* KSchG § 6 (`NOR40274264`, ab 1. Jänner 2026)
* EStG 1988 § 33 (`NOR40279893`, 2026; `NOR40282789`, ab 1. Jänner 2027)
* Inflationsanpassungsverordnung 2027 § 3 (`NOR40280617`, BGBl. II Nr. 260/2026)
* VGG § 10: Altfassung bis 30. September 2026 (`NOR40237871`) vs. Neufassung ab 1. Oktober 2026
  (`NOR40279639`, Warenreparaturrichtlinie-Umsetzungsgesetz, BGBl. I Nr. 60/2026) samt § 12
  (`NOR40279640`) und Übergangsbestimmung § 29 Abs 4 (`NOR40279642`) sowie ABGB § 933 (`NOR40237220`)
* ABGB § 1159: Altfassung bis 30. Juni 2025 (`NOR40198684`, mit Saisonbranchen-KV-Ausnahme in Abs 2
  und 4, ohne Abs 6), Zwischenfassung 1. Juli bis 31. Dezember 2025 (`NOR40273790`, ohne
  Saisonbranchen-Ausnahme, ohne Abs 6) vs. Neufassung ab 1. Jänner 2026 (`NOR40273789`, mit neuem
  Abs 6 für freie Dienstnehmer nach § 4 Abs 4 ASVG) samt Übergangsbestimmungen **ABGB § 1503 Abs 29
  und 30** (`NOR40279769`)
* KFG § 57a Abs 3: geltende Fassung bis 18. Mai 2027 (`NOR40279590`) vs. bereits kundgemachte
  Fassung ab 19. Mai 2027 (`NOR40279608`, BGBl. I Nr. 79/2026) samt Übergangsbestimmung § 132
  Abs 37 (`NOR40279611`)
* ASVG § 108 Abs 3: Fassung bis 31. Dezember 2026 (`NOR40248131`) vs. Fassung ab 1. Jänner 2027
  (`NOR40279633`, BGBl. I Nr. 62/2026) samt § 824 Abs 2 (`NOR40279637`)
* ASVG § 51 Abs 7: Fassung bis 31. Dezember 2026 (`NOR40264337`) vs. Fassung ab 1. Jänner 2027
  (`NOR40280816`, BGBl. I Nr. 88/2026) samt § 828 Abs 1 (`NOR40280818`)
* Ausgleichstaxe nach BEinstG § 9 Abs 2: Verordnung für 2026 (`NOR40273186`, BGBl. II Nr. 280/2025) vs.
  Verordnung für 2027 (BGBl. II Nr. 360/2026, im konsolidierten RIS noch ohne `NOR`-Nummer)
* AlVG §§ 26, 26a: Fassung bis 31. März 2025 (`NOR40182408`, `NOR40190607`) vs. keine Fassung ab
  1. April 2025 (§ 80 Abs 19, `NOR40280227`; erstmals in `NOR40268880` ab 19. März 2025,
  BGBl. I Nr. 7/2025)
* FLAG § 41 Abs 4 lit f: Fassung bis 31. Dezember 2027 (`NOR40279689`) vs. Fassung ab 1. Jänner 2028
  (`NOR40279691`) samt § 55 Abs 72 Z 2 (`NOR40280955`)
* EStG 1988 § 16 Abs 1 Z 7 und 7a: Fassung bis 31. Dezember 2026 (`NOR40274823`) vs. Fassung ab 1. Jänner 2027
  (`NOR40282687`, BGBl. I Nr. 62/2026) samt § 124b Z 497 (`NOR40280839`)
* KStG 1988 § 22 Abs 1: Fassung bis 31. Dezember 2027 (`NOR40269396`) vs. Fassung ab 1. Jänner 2028
  (`NOR40279875`, BGBl. I Nr. 62/2026) samt § 26c Z 102 lit a (`NOR40282426`)
* NoVAG § 3 Abs 2 und 3: Fassung bis 31. Dezember 2026 (`NOR40273766`) vs. Fassung ab 1. Jänner 2027
  (`NOR40281985`, BGBl. I Nr. 104/2026) samt § 15 Abs 30 (`NOR40281986`)
* SchUG § 45 Abs 5: Fassung bis 31. August 2027 (`NOR40245011`) vs. Fassung ab 1. September 2027 (`NOR40282000`,
  BGBl. I Nr. 105/2026) samt § 82 Abs 31 Z 3 (`NOR40282004`)
* ZPO § 501 Abs 1: Fassung bis 31. Dezember 2026 (`NOR40106070`, 2 700 Euro) vs. Fassung ab 1. Jänner 2027
  (`NOR40279836`, 3 500 Euro, BGBl. I Nr. 62/2026) samt Übergangsbestimmung § 636 Abs 7 (`NOR40283030`:
  anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2026 liegt)
* WiEReG § 2 Z 1 lit a: „mehr als 25 vH“ (`NOR40254708`, bis 9. Juli 2027) vs. WiEReG 2027
  (`NOR40281605`, ab 10. Juli 2027, mit Verordnung (EU) 2024/1624), samt § 27 Abs 1 WiEReG 2027
  (`NOR40281630`, das alte WiEReG tritt außer Kraft)
* Ohne Änderung im Modell, AP 108 (nur Dokumentnummern und Begründung im Kopf der Module und in `stand.json`):
  ZPO § 502 (`NOR40243637` vs. `NOR40243677`, ab 1. Jänner 2031: nur Abs 5 Z 5 entfällt), GGG Art 1 § 32
  (`NOR40280379` vs. `NOR40280380`, ab 1. Jänner 2034: Anmerkung 5 zur Tarifpost 1 entfällt), ABGB § 274
  (`NOR40269689` vs. `NOR40272240`, ab 1. Jänner 2029: Abs 5 kehrt zurück), ORF-Beitrags-Gesetz 2024 § 9
  (`NOR40271878` vs. `NOR40271880`, ab 1. Jänner 2028: Abs 5 „in einer Gemeinde“), StPO § 199 (außer Kraft mit
  Ablauf des 31. Dezember 2028) und die Vereinbarung Elementarpädagogik Art 5, 6, 13 (außer Kraft mit Ablauf
  des 31. August 2027)
* Ohne Änderung im Modell (nur Dokumentnummern, Begründung im Kopf der Module und in `stand.json`): EStG § 2
  (`NOR40246516` vs. `NOR40280832`, ab 1. Jänner 2027), § 10 (`NOR40279887` vs. `NOR40279899`, ab 1. Jänner 2027),
  § 41 (`NOR40274881` vs. `NOR40282688`, ab 1. Jänner 2027), § 67 (`NOR40280879` vs. `NOR40283076`, ab 1. Jänner 2028),
  KStG § 24 (`NOR40269397` vs. `NOR40279876`, ab 1. Jänner 2028), BAO § 211 (`NOR40274683` vs. `NOR40274685`, ab
  1. Jänner 2027) und die Verordnung über Mitteilungen nach § 109a EStG (BGBl. II Nr. 336/2026, in keinem Modul)
* UGB § 189 (`NOR40275554` vs. `NOR40283046`, ab Geschäftsjahren ab 1. Jänner 2027, BGBl. I Nr. 130/2026, § 906 Abs 58)
* UGB § 198 (`NOR40258759` vs. `NOR40275557`, Abs 7 entfällt) und § 211 (`NOR40214163` vs. `NOR40275558`), Geschäftsjahre nach dem 31. Dezember 2026, BGBl. I Nr. 6/2026
* BAO § 125 Abs 1 (`NOR40225602` vs. BGBl. I Nr. 129/2026 Art 13 Z 7a, ab Kalenderjahr 2027, § 323 Abs 93; die
  RIS-Gesamtfassung zeigte die neue Zahl am 30. Dezember 2026 noch nicht)
* ZDG § 7 Abs 2: Fassung bis 28. Dezember 2026 (`NOR40263249`) vs. Fassung ab 29. Dezember 2026 (`NOR40282451`,
  BGBl. I Nr. 126/2026; Inkrafttreten nach Art 49 Abs 1 B-VG, § 76c Abs 41 und 42 nennen noch „XX. XXXX. 202X“)
* FreiwG § 7 Abs 1 Z 7: Fassung bis 31. Dezember 2026 vs. Fassung ab 1. Jänner 2027 (`NOR40282475`)
* WG 2001 §§ 20 und 23: Fassung bis 31. Dezember 2026 (`NOR40218184`, `NOR40218186`) vs. Fassung ab 1. Jänner 2027
  (`NOR40282378`, `NOR40282380`, BGBl. I Nr. 127/2026) samt § 61 Abs 38 (`NOR40282388`)
* HGG 2001 § 5: Fassung bis 31. Dezember 2026 vs. Fassung ab 1. Jänner 2027 (`NOR40282414`) samt § 61 Abs 21
  (`NOR40282421`)

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Regressions- und Änderungstests zu Gesetzesnovellen (EheG 2025, MRG/KSchG/VGG/ABGB § 1159 2026, EStG/VO 2027) | `test_eheg_2025_keine_ausnahme_unter_18`, `test_mrg_2026_befristung_unternehmer_vs_privat`, `test_vgg_2026_recht_auf_reparatur`, `test_abgb_1159_2026_freie_dienstnehmer`, `test_estg_2027_familienbonus_75_25`

namespace AustrianLawLean.Aenderungen

/-! ## EheG § 1 (ab 1. August 2025, BGBl. I Nr. 35/2025)

Altfassung vom 31. Juli 2025 (`NOR40192558`):
„(1) Ehefähig ist, wer volljährig und entscheidungsfähig ist.
(2) Das Gericht hat eine Person, die das 16. Lebensjahr vollendet hat, auf ihren Antrag für
ehefähig zu erklären, wenn der künftige Ehegatte volljährig ist und sie für diese Ehe reif
erscheint; die minderjährige Person bedarf zur Eingehung der Ehe der Zustimmung des gesetzlichen
Vertreters. Verweigert dieser die Zustimmung, so hat das Gericht sie auf Antrag der minderjährigen
Person, die ihrer bedarf, zu ersetzen, wenn keine gerechtfertigten Gründe für die Weigerung
vorliegen.“
-/

/-- EheG § 1 Abs 1 und 2 in der Fassung vom 31. Juli 2025 (`NOR40192558`):
    Volljährig und entscheidungsfähig (Abs 1), oder ab dem vollendeten 16. Lebensjahr mit
    volljährigem künftigem Ehegatten, Ehereife, gerichtlicher Ehemündigerklärung und Zustimmung des
    gesetzlichen Vertreters bzw. deren gerichtlicher Ersetzung (Abs 2). -/
def ehefaehigVor2025 (alter : Nat)
    (entscheidungsfaehig partnerVolljaehrig reifFuerEhe gerichtlicheErklaerung
     zustimmungVertreterOderGericht : Bool) : Bool :=
  if 18 ≤ alter then
    entscheidungsfaehig
  else
    16 ≤ alter && entscheidungsfaehig && partnerVolljaehrig && reifFuerEhe &&
    gerichtlicheErklaerung && zustimmungVertreterOderGericht

/-- Änderungstest 1 (Vorher/Nachher Ehefähigkeit ab 1.8.2025, `NOR40192558` vs. `NOR40270601`):
    * Vor 1.8.2025 war die Ehe ab 16 möglich, aber nur kumulativ mit volljährigem Partner, Reife,
      gerichtlicher Erklärung und Zustimmung des gesetzlichen Vertreters (bzw. gerichtlicher
      Ersetzung); fehlte etwa die Volljährigkeit des Partners oder die Zustimmung, war sie auch
      schon damals ausgeschlossen.
    * Seit 1.8.2025 ist die Ehe unter 18 ausnahmslos unmöglich (`false`), erst ab 18. -/
theorem test_eheg_2025_keine_ausnahme_unter_18 :
    ehefaehigVor2025 16 true true true true true = true ∧
    ehefaehigVor2025 16 true false true true true = false ∧
    ehefaehigVor2025 16 true true true true false = false ∧
    EheG.Ehefaehigkeit.ehefaehig 16 true = false ∧
    EheG.Ehefaehigkeit.ehefaehig 17 true = false ∧
    EheG.Ehefaehigkeit.ehefaehig 18 true = true := by
  decide

/-! ## MRG § 29 & KSchG § 6 (ab 1. Jänner 2026, 5. MILG / Wertsicherungsnovelle)

Altfassung MRG § 29 Abs 1 Z 3 lit b vom 31. Dezember 2025 (`NOR40105102`):
„b) bei Wohnungen die ursprünglich vereinbarte Vertragsdauer oder die Verlängerung der
Vertragsdauer (Abs. 4) jeweils mindestens drei Jahre beträgt“ — noch ohne Unterscheidung zwischen
Unternehmer- und Privatvermieter.
-/

/-- MRG § 29 Abs 1 Z 3 lit b in der Fassung vom 31. Dezember 2025 (`NOR40105102`): einheitlich
    36 Monate (drei Jahre) Mindestbefristung bei Wohnungen, unabhängig von der Unternehmereigenschaft
    des Vermieters. -/
def mindestbefristungVor2026 (_vermieterUnternehmer : Bool) : Nat := 36

/-- Änderungstest 2 (Vorher/Nachher MRG § 29 Abs 1 Z 3 lit b ab 1.1.2026, `NOR40105102` vs.
    `NOR40273695`): Vor 2026 genügten 36 Monate auch für Unternehmer-Vermieter; seit 1.1.2026
    verlangt das Gesetz beim Unternehmer 60 Monate (eine 4-Jahres-Befristung von 48 Monaten ist dort
    unwirksam), beim Privatvermieter weiterhin 36 Monate. -/
theorem test_mrg_2026_befristung_unternehmer_vs_privat :
    mindestbefristungVor2026 true = 36 ∧
    MRG.Mietvertrag.mindestbefristungMonate true = 60 ∧
    MRG.Mietvertrag.mindestbefristungMonate false = 36 ∧
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with
        vermieterUnternehmer := true,
        dauer := some (.befristet 48 true 12 3) } = false ∧
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with
        vermieterUnternehmer := false,
        dauer := some (.befristet 48 true 12 3) } = true := by
  decide

/-- Änderungstest 3 (KSchG § 6 Abs 2 Z 4 Novelle 2026 / OGH RS0135478): Die Zweimonatssperre gilt
    für Wohnungsmietverträge als Dauerschuldverhältnisse nicht mehr — eine zweiseitige
    Wertsicherung ist im Mustervertrag wirksam, eine rein einseitige nach oben bleibt nach
    § 6 Abs 1 Z 5 KSchG unwirksam. -/
theorem test_kschg_2026_wertsicherung_dauerschuldverhaeltnis :
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with wertsicherung := .zweiseitig } = true ∧
    MRG.Mietvertrag.zulaessig
      { Pruefungen.Mietvertrag.musterMietvertrag with wertsicherung := .nurNachOben } = false := by
  decide

/-! ## EStG 1988 § 33 & Inflationsanpassungsverordnung 2027 (ab 1. Jänner 2027) -/

/-- Änderungstest 4 (VO 2027, BGBl. II Nr. 260/2026): Alle 5 Tarifgrenzen und alle 22 valorisierten
    Absetzbeträge für 2027 folgen exakt aus `anheben2027`; bei 30 000 € Einkommen sinkt die
    Tarifsteuer von 4 093 € (2026) auf 3 982 € (2027). -/
theorem test_estg_2027_inflationsanpassung :
    EStG.Tarif.festgesetzt EStG.Tarif.tarif2026 3000000 = 4093 ∧
    EStG.Tarif.festgesetzt EStG.Tarif.tarif2027 3000000 = 3982 ∧
    EStG.Absetzbetraege.betraege2027.avab1 = 626 ∧
    EStG.Absetzbetraege.betraege2027.vab = 508 ∧
    EStG.Absetzbetraege.betraege2027.pab = 1044 := by
  decide

/-- Änderungstest 5 (Familienbonus Plus ab 1.1.2027, NOR40282789): Bei zwei Anspruchsberechtigten
    und einem Kind ab 4 Jahren (ohne erhöhte Familienbeihilfe) ist 100 % / 0 % ab 2027 nicht mehr
    zulässig; maximal 75 % / 25 % bleibt erlaubt, was beim Einverdiener-Paar 500,04 € pro Jahr
    kostet. Bei Kindern unter 4 bleibt 100 % / 0 % zulässig. -/
theorem test_estg_2027_familienbonus_75_25 :
    EStG.Absetzbetraege.aufteilungZulaessig2026 false .ganz .null = true ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false true .ganz .null = true ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false false .ganz .null = false ∧
    EStG.Absetzbetraege.aufteilungZulaessig2027 false false .dreiViertel .einViertel = true ∧
    EStG.Absetzbetraege.fbpJahrAnteilCent false .ganz -
      EStG.Absetzbetraege.fbpJahrAnteilCent false .dreiViertel = 50004 := by
  decide

/-! ## VGG § 10 Abs 2a & § 12 Abs 2a (ab 1. Oktober 2026, BGBl. I Nr. 60/2026)

Altfassung VGG § 10 Abs 1, in Kraft bis 30. September 2026 (`NOR40237871`, Wortlaut am 31. Dezember
2025 und am 30. September 2026 identisch):
„(1) Der Unternehmer leistet Gewähr für jeden Mangel, der bei Übergabe der Ware vorliegt und
innerhalb von zwei Jahren nach diesem Zeitpunkt hervorkommt.“ — Abs 2a (einjährige Verlängerung
bei Verbesserung) existierte vor dem 1. Oktober 2026 nicht.

Übergangsbestimmung VGG § 29 Abs 4 (`NOR40279642`):
„§ 6 Abs. 2 Z 5, § 10 Abs. 2a, § 12 Abs. 2a, § 13 Abs. 1a und 2 sowie § 31 in der Fassung des
Warenreparaturrichtlinie-Umsetzungsgesetzes, BGBl. I Nr. 60/2026, treten mit 1. Oktober 2026 in
Kraft und sind auf Verträge anzuwenden, die nach dem 30. September 2026 geschlossen werden.“

Für unbewegliche Sachen galt wie weiterhin ABGB § 933 Abs 1 (`NOR40237220`) mit drei Jahren.
-/

/-- Gewährleistungsfrist nach VGG § 10 Abs 1 in der Fassung bis 30. September 2026 (`NOR40237871`,
    24 Monate für bewegliche Waren ohne Verlängerung bei Verbesserung; weiter anwendbar auf bis
    30. September 2026 geschlossene Verträge nach § 29 Abs 4 VGG, `NOR40279642`) bzw. ABGB § 933
    Abs 1 (`NOR40237220`, 36 Monate für unbewegliche Sachen). -/
def gewaehrleistungsfristVor2026 (g : FAGG.Verbraucherkauf.Kaufgegenstand)
    (_verbessert : Bool) : Nat :=
  match g with
  | .unbeweglicheSache => 36
  | _ => 24

/-- Änderungstest 6 (Vorher/Nachher VGG § 10 Abs 2a ab 1.10.2026, `NOR40237871` vs. `NOR40279639`,
    Übergangsregel § 29 Abs 4 `NOR40279642`): Für Verträge bis 30. September 2026 blieb die
    Gewährleistungsfrist beweglicher Waren auch nach Verbesserung bei 24 Monaten; für ab 1. Oktober
    2026 geschlossene Verbraucherkäufe verlängert eine Verbesserung sie einmalig auf 36 Monate
    (im Privat- oder B2B-Kauf bleibt es bei 24 Monaten). -/
theorem test_vgg_2026_recht_auf_reparatur :
    gewaehrleistungsfristVor2026 .beweglicheNeuware true = 24 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware false = 24 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate true .beweglicheNeuware true = 36 ∧
    FAGG.Verbraucherkauf.gewaehrleistungsfristMonate false .beweglicheNeuware true = 24 := by
  decide

/-! ## ABGB § 1159 (Saisonbranchen-Wegfall 1. Juli 2025 & freie Dienstnehmer ab 1. Jänner 2026)

Altfassung ABGB § 1159, in Kraft bis 30. Juni 2025 (`NOR40198684`, überprüft zum 1. Jänner 2024):
Abs 2 Satz 3 und Abs 4 Satz 3 enthielten die Ausnahme:
„Durch Kollektivvertrag können für Branchen, in denen Saisonbetriebe im Sinne des § 53 Abs. 6 des
Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974 überwiegen, abweichende Regelungen festgelegt
werden.“ Einen Abs 6 für freie Dienstnehmer gab es weder in `NOR40198684` noch in der
Zwischenfassung vom 1. Juli bis 31. Dezember 2025 (`NOR40273790`, in der die Saisonbranchen-Ausnahme
bereits entfallen war).

Neufassung ABGB § 1159 ab 1. Jänner 2026 (`NOR40273789`):
Neu eingefügt wurde Abs 6 für freie Dienstverhältnisse (§ 4 Abs 4 ASVG): zwingende Kündigungsfrist
von vier Wochen, nach dem vollendeten zweiten Dienstjahr sechs Wochen, jeweils zum 15. oder Letzten
eines Kalendermonats („Die Rechte, die dem freien Dienstnehmer auf Grund dieses Absatzes zustehen,
können durch den freien Dienstvertrag weder aufgehoben noch beschränkt werden.“).

Übergangsbestimmungen in ABGB § 1503 (`NOR40279769`):
* **Abs 29 (`BGBl. I Nr. 75/2025`):** „§ 1159 Abs. 6 in der Fassung des Bundesgesetzes BGBl. I Nr.
  75/2025 gilt für zu diesem Zeitpunkt aufrechte freie Dienstverhältnisse mit der Maßgabe, dass eine
  mit Ablauf des 31. Dezember 2025 bestehende, von § 1159 Abs. 6 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 75/2025 abweichende Vereinbarung aufrecht bleibt.“
* **Abs 30 (`BGBl. I Nr. 111/2025`):** „§ 1159 Abs. 2 und 4 in der Fassung des Bundesgesetzes
  BGBl. I Nr. 111/2025 tritt rückwirkend mit 1. Juli 2025 in Kraft.“ Zwischen 1. Jänner 2018 und
  30. Juni 2025 neu in Kollektivverträge aufgenommene und kundgemachte abweichende Regelungen
  bleiben unter den Schranken der Z 1–3 (mit mindestens einer Woche Frist) weiter aufrecht.
-/

/-- Kündigungsregelung für freie Dienstnehmer in § 1159 ABGB bis 31. Dezember 2025
    (`NOR40198684` bzw. `NOR40273790`): § 1159 ABGB enthielt keinen Abs 6 mit zwingenden
    Mindestkündigungsfristen für freie Dienstnehmer (`none`). -/
def gesetzlicheFristFreierDienstnehmerVor2026 (_dienstjahre : Nat) :
    Option AngG.Arbeitsvertrag.FristDauer :=
  none

/-- Änderungstest 7 (Vorher/Nachher ABGB § 1159 Abs 6 ab 1.1.2026, `NOR40273790` vs. `NOR40273789`):
    Bis 31. Dezember 2025 sah § 1159 ABGB keine zwingende gesetzliche Kündigungsfrist für freie
    Dienstnehmer vor; ab 1. Jänner 2026 gelten zwingend 4 Wochen (ab vollendetem 2. Dienstjahr
    6 Wochen) zum 15. oder Letzten des Monats, sodass eine 1-Wochen-Frist unzulässig ist. -/
theorem test_abgb_1159_2026_freie_dienstnehmer :
    gesetzlicheFristFreierDienstnehmerVor2026 0 = none ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .freierDienstnehmer 0 = .wochen 4 ∧
    AngG.Arbeitsvertrag.gesetzlicheAgFrist .freierDienstnehmer 2 = .wochen 6 ∧
    AngG.Arbeitsvertrag.kuendigungsvereinbarungZulaessig .freierDienstnehmer 0
      (.wochen 1) (.wochen 1) .fuenfzehnterOderLetzter false = false ∧
    AngG.Arbeitsvertrag.kuendigungsvereinbarungZulaessig .freierDienstnehmer 0
      (.wochen 4) (.wochen 4) .fuenfzehnterOderLetzter false = true := by
  decide

/-! ## KFG § 57a Abs 3 („Pickerl“, ab 19. Mai 2027, BGBl. I Nr. 79/2026)

Fassung bis 18. Mai 2027 (`NOR40279590`), Z 3 (u. a. Pkw und Motorräder): „drei Jahre nach der
ersten Zulassung, zwei Jahre nach der ersten Begutachtung und ein Jahr nach der zweiten und nach jeder
weiteren Begutachtung“; Fenster für Z 3 bis 5: „vom Beginn des dem vorgesehenen Zeitpunkt
vorausgehenden Kalendermonates bis zum Ablauf des vierten darauffolgenden Kalendermonates“.

Fassung ab 19. Mai 2027 (`NOR40279608`), Z 3: „vier Jahre nach der ersten Zulassung, jeweils zwei
Jahre nach der ersten, zweiten und dritten Begutachtung und ein Jahr nach der vierten und nach jeder
weiteren Begutachtung“; Fenster für alle: „in einem Zeitraum von vier Monaten vor dem vorgesehenen
Begutachtungsmonat“. Nach § 132 Abs 37 Z 1 (`NOR40279611`) gelten die neuen Fristen auch für
bereits zugelassene Fahrzeuge (Austauschplakette). Das Modell steht in `KFG/Begutachtung.lean`.
-/

/-- Änderungstest 8 (KFG § 57a Abs 3, `NOR40279590` vs. `NOR40279608`): Für Pkw ändert sich der
    Takt von 3-2-1-1-… zu 4-2-2-2-1-…; die Nachfrist von vier Monaten nach dem Begutachtungsmonat
    entfällt, dafür darf man bis zu vier Monate früher. Für Lkw (Z 1) bleibt es jährlich. -/
theorem test_kfg_57a_2027 :
    KFG.Begutachtung.begutachtungsjahre .bis18Mai2027 .z3PkwMotorrad 10 = [3, 5, 6, 7, 8, 9, 10] ∧
    KFG.Begutachtung.begutachtungsjahre .ab19Mai2027 .z3PkwMotorrad 10 = [4, 6, 8, 10] ∧
    KFG.Begutachtung.fristgerecht .bis18Mai2027 .z3PkwMotorrad 4 = true ∧
    KFG.Begutachtung.fristgerecht .ab19Mai2027 .z3PkwMotorrad 4 = false ∧
    KFG.Begutachtung.fristgerecht .ab19Mai2027 .z3PkwMotorrad (-4) = true ∧
    KFG.Begutachtung.begutachtungsjahre .bis18Mai2027 .z1Kraftfahrzeug 3 = [1, 2, 3] ∧
    KFG.Begutachtung.begutachtungsjahre .ab19Mai2027 .z1Kraftfahrzeug 3 = [1, 2, 3] := by
  decide

/-! ## ASVG § 108 Abs 3 (Höchstbeitragsgrundlage ab 1. Jänner 2027, BGBl. I Nr. 62/2026)

Fassung bis 31. Dezember 2026 (`NOR40248131`), Satz 2: „Für jedes Folgekalenderjahr ergibt sich die
Höchstbeitragsgrundlage aus der Vervielfachung der letztgültigen Höchstbeitragsgrundlage mit der
Aufwertungszahl des jeweiligen Folgekalenderjahres.“

Fassung ab 1. Jänner 2027 (`NOR40279633`), Satz 1: „Im Jahr 2027 beläuft sich die Höchstbeitragsgrundlage
für den Kalendertag auf 231 Euro, vervielfacht mit der Aufwertungszahl für das Jahr 2027 und zuzüglich von
5 Euro.“ Inkrafttreten: § 824 Abs 2 (`NOR40279637`): „§ 32a Abs. 4, § 44 Abs. 1 Z 13 lit. b, § 49 Abs. 3 Z 31,
§ 108 Abs. 3 und § 459f in der Fassung des Budgetbegleitgesetzes 2027-2028, BGBl. I Nr. 62/2026, treten
mit 1. Jänner 2027 in Kraft.“ Die Verordnung über Aufwertung und Anpassung für 2026 (BGBl. II Nr. 263/2025) gilt
nur bis 31. Dezember 2026; die Aufwertungszahl 2027 (1,046) und 247 Euro je Kalendertag sind seit dem 23. Dezember 2026
kundgemacht (BGBl. II Nr. 386/2026).
-/

/-- Änderungstest 9 (ASVG § 108 Abs 3 ab 1.1.2027, `NOR40248131` vs. `NOR40279633`): Die
    Höchstbeitragsgrundlage 2027 ist bei jeder Aufwertungszahl genau 5 Euro höher als nach der bisherigen
    Regel (231 Euro mal Aufwertungszahl); bei Aufwertungszahl 1,050 sind es 248 statt 243 Euro. Der Betrag
    2026 (231 Euro) bleibt für Stichtage bis 31.12.2026 (`hbgTag2026`); für 2027 nimmt der Arbeitsvertrags-Check die
    kundgemachten 247 Euro (`hbgTagFuer 2027 = some 24700`, BGBl. II Nr. 386/2026). -/
theorem test_asvg_108_hbg_2027 :
    ASVG.Beitragsgrundlage.hbgFolgejahrEuro 231 1050 = 243 ∧
    ASVG.Beitragsgrundlage.hbg2027Euro 1050 = 248 ∧
    (∀ az, ASVG.Beitragsgrundlage.hbg2027Euro az =
      ASVG.Beitragsgrundlage.hbgFolgejahrEuro 231 az + 5) ∧
    ASVG.Beitragsgrundlage.hbgTag2026 = 23100 ∧
    Pruefungen.Arbeitsvertragscheck.hbgTagFuer 2026 = some 23100 ∧
    Pruefungen.Arbeitsvertragscheck.hbgTagFuer 2027 = some 24700 := by
  refine ⟨by decide, by decide, ASVG.Beitragsgrundlage.hbg2027_ist_alt_plus_5, rfl, rfl, rfl⟩

/-! ## ASVG § 51 Abs 7 (Pensionsversicherungsbeitrag neben der Pension, ab 1. Jänner 2027, BGBl. I Nr. 88/2026)

Fassung bis 31. Dezember 2026 (`NOR40264337`): „Abweichend von Abs. 3 Z 2 ist für Personen, deren
Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 261c, § 5 Abs. 4 APG), für
jeden für diese Erhöhung zu berücksichtigenden Monat die Hälfte des auf den Dienstgeber und die
versicherte Person entfallenden Beitragsteiles aus Mitteln der Pensionsversicherung zu zahlen.“

Fassung ab 1. Jänner 2027 (`NOR40280816`): „Abweichend von Abs. 3 Z 2 ist für Personen, 1. deren
Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 261c, § 5 Abs. 4 APG),
für jeden für diese Erhöhung zu berücksichtigenden Monat oder 2. die neben dem Bezug einer
Pensionsleistung aus eigener Pensionsversicherung ab dem Monatsersten nach Erreichung des
Regelpensionsalters eine die Pflichtversicherung nach diesem Bundesgesetz begründende Erwerbstätigkeit
ausüben, der auf die versicherte Person entfallende Beitragsteil aus Mitteln der Pensionsversicherung
zu zahlen.“ Inkrafttreten: § 828 Abs 1 (`NOR40280818`): „§ 51 Abs. 7 und § 79c samt Überschrift in der
Fassung des Bundesgesetzes BGBl. I Nr. 88/2026 treten mit 1. Jänner 2027 in Kraft.“
-/

/-- ASVG § 51 Abs 3 Z 2 und Abs 7 in der Fassung bis 31. Dezember 2026 (`NOR40264337`): Beitragsteile in
    Cent, die die versicherte Person und der Dienstgeber selbst zahlen. Bei einer aufgeschobenen
    Alterspension (`aufschub`) trägt die Pensionsversicherung die Hälfte beider Teile (hier abgerundet,
    das Gesetz regelt die Rundung nicht, Annahme); sonst zahlen beide ihren ganzen Teil. -/
def pvSelbstBis2026 (aufschub : Bool) (bgl : Nat) : Nat × Nat :=
  if aufschub then
    (ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.pvDn -
       ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.pvDn / 2,
     ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.pvDg -
       ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.pvDg / 2)
  else
    (ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.pvDn,
     ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.pvDg)

/-- Änderungstest 10 (ASVG § 51 Abs 7 ab 1.1.2027, `NOR40264337` vs. `NOR40280816`): Bei einer
    Beitragsgrundlage von 4 000 Euro im Monat zahlte eine Person, die neben einer Pension ab dem
    Regelpensionsalter arbeitet (Z 2, keine Aufschubpension), bis 2026 410 Euro Pensionsversicherungsbeitrag
    selbst; ab 2027 nichts, die Pensionsversicherung zahlt die 410 Euro. Bei aufgeschobener Pension (Z 1)
    zahlte die Person bis 2026 205 Euro und ihr Dienstgeber 251 Euro; ab 2027 zahlt die Person nichts
    und der Dienstgeber nach dem Wortlaut seinen vollen Teil von 502 Euro (Lesart: Abs 7 nennt nur den
    Teil der versicherten Person). Ohne Abs 7 ändert sich nichts. -/
theorem test_asvg_51_abs7_2027 :
    pvSelbstBis2026 false 400000 = (41000, 50200) ∧
    pvSelbstBis2026 true 400000 = (20500, 25100) ∧
    ASVG.Beitragsgrundlage.pvTragung2027 true 400000 = ⟨0, 41000, 50200⟩ ∧
    ASVG.Beitragsgrundlage.pvTragung2027 false 400000 = ⟨41000, 0, 50200⟩ := by
  decide

/-! ## Ausgleichstaxe nach BEinstG § 9 Abs 2 (Kalenderjahr 2027, BGBl. II Nr. 360/2026)

Verordnung für 2026 (`NOR40273186`, BGBl. II Nr. 280/2025, Art. 1): „[…] beträgt für das Kalenderjahr 2026
für jede einzelne Person, die zu beschäftigen wäre, für Dienstgeber:innen mit 25 bis 99 Dienstnehmer:innen
monatlich 344 Euro, für Dienstgeber:innen mit 100 bis 399 Dienstnehmer:innen monatlich 485 Euro und für
Dienstgeber:innen mit 400 oder mehr Dienstnehmer:innen monatlich 512 Euro“ (außer Kraft mit Ablauf des
31. Dezember 2026).

Verordnung für 2027 (BGBl. II Nr. 360/2026, ausgegeben am 4. Dezember 2026): „[…] beträgt für das
Kalenderjahr 2027 für jede einzelne Person, die zu beschäftigen wäre, für Dienstgeber:innen mit 25 bis 99
Dienstnehmer:innen monatlich 356 Euro, für Dienstgeber:innen mit 100 bis 399 Dienstnehmer:innen monatlich
501 Euro und für Dienstgeber:innen mit 400 oder mehr Dienstnehmer:innen monatlich 529 Euro.“
-/

/-- Änderungstest 11 (Ausgleichstaxe 2026 vs. 2027, `NOR40273186` vs. BGBl. II Nr. 360/2026): Die Taxe
    je fehlender Person steigt in jeder Stufe (344, 485, 512 auf 356, 501, 529 Euro). Ein Betrieb mit 120
    Dienstnehmern ohne begünstigte Person (vier fehlen) zahlt 2026 monatlich 1 940 Euro, 2027 2 004 Euro; ein
    Betrieb mit 30 Dienstnehmern (eine Person fehlt) 344 Euro, dann 356 Euro; ein Betrieb mit 400
    Dienstnehmern (16 fehlen) 8 192 Euro, dann 8 464 Euro. Für 2028 gibt es noch keinen Betrag (`none`). -/
theorem test_ausgleichstaxe_2027 :
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2026 ⟨120, []⟩ = some 194000 ∧
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2027 ⟨120, []⟩ = some 200400 ∧
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2026 ⟨30, []⟩ = some 34400 ∧
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2027 ⟨30, []⟩ = some 35600 ∧
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2026 ⟨400, []⟩ = some 819200 ∧
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2027 ⟨400, []⟩ = some 846400 ∧
    BEinstG.Beschaeftigungspflicht.taxeMonatCent 2028 ⟨120, []⟩ = none := by
  decide

/-! ## AlVG §§ 26 und 26a (Weiterbildungsgeld und Bildungsteilzeitgeld, außer Kraft seit 1. April 2025)

Fassung bis 31. März 2025 (`NOR40182408`, `NOR40190607`): § 26 Abs 1 Einleitung: „Personen, die eine
Bildungskarenz gemäß § 11 oder eine Freistellung gegen Entfall des Arbeitsentgeltes gemäß § 12 AVRAG in
Anspruch nehmen und die Anwartschaft auf Arbeitslosengeld erfüllen, gebührt für die vereinbarte Dauer ein
Weiterbildungsgeld in der Höhe des Arbeitslosengeldes, mindestens jedoch in der Höhe von 14,53 Euro
täglich, bei Erfüllung der nachstehenden Voraussetzungen:“

Ab 1. April 2025 keine Fassung im RIS (Abfrage mit `--datum 2025-04-01`: „Nichts gefunden“); § 80 Abs 19
(`NOR40280227`, erstmals in `NOR40268880` ab 19. März 2025, BGBl. I Nr. 7/2025): „Die §§ 26 und 26a jeweils
samt Überschrift treten mit Ablauf des 31. März 2025 außer Kraft.“ Übergangsrecht § 81 Abs 19
(`NOR40269865`): „§ 26 und § 26a gelten für Personen, deren Bezug von Weiterbildungsgeld oder von
Bildungsteilzeitgeld spätestens am 31. März 2025 begonnen hat, für die verbleibende, zuerkannte
Bezugsdauer weiter.“
-/

/-- Änderungstest 12 (AlVG §§ 26, 26a, Stichtag 1.4.2025, `NOR40182408` vs. keine Fassung, § 80 Abs 19 und
    § 81 Abs 19): Für einen Zeitraum bis 31. März 2025 gilt das alte Recht; ab 1. April 2025 gilt es nur
    noch nach Übergangsrecht (Bezug spätestens am 31. März 2025 begonnen), sonst gibt es nur die
    Weiterbildungsbeihilfe als Kann-Leistung (`nurBeihilfe`), auch ab 2027. -/
theorem test_alvg_26_aufgehoben_2025 :
    AlVG.Weiterbildungsgeld.rechtslage ⟨2025, 3, 31⟩ {} = .altesRecht ∧
    AlVG.Weiterbildungsgeld.rechtslage ⟨2025, 4, 1⟩ {} = .nurBeihilfe ∧
    AlVG.Weiterbildungsgeld.rechtslage ⟨2025, 4, 1⟩ { bezugBegonnen := some ⟨2025, 3, 15⟩ } =
      .uebergangsrecht ∧
    AlVG.Weiterbildungsgeld.rechtslage ⟨2027, 1, 1⟩ {} = .nurBeihilfe ∧
    AlVG.Weiterbildungsgeld.anwendbar .altesRecht = true ∧
    AlVG.Weiterbildungsgeld.anwendbar .nurBeihilfe = false := by
  decide

/-! ## FLAG § 41 Abs 4 lit f (Wegfall der Altersausnahme ab 1. Jänner 2028, BGBl. I Nr. 62/2026)

Fassung bis 31. Dezember 2027 (`NOR40279689`): „f) Arbeitslöhne von Personen, die ab dem Kalendermonat
gewährt werden, der dem Monat folgt, in dem sie das 60. Lebensjahr vollendet haben,“ gehören nicht zur
Beitragsgrundlage. Fassung ab 1. Jänner 2028 (`NOR40279691`): lit f ist aufgehoben. Inkrafttreten:
§ 55 Abs 72 Z 2 (`NOR40280955`): „§ 39 Abs. 2 lit. b in der Fassung des genannten Bundesgesetzes tritt mit
1. Jänner 2028 in Kraft. Gleichzeitig tritt § 41 Abs. 4 lit. f außer Kraft.“
-/

/-- Änderungstest 13 (FLAG § 41 Abs 4 lit f ab 1.1.2028, `NOR40283073` vs. `NOR40283074`): Bei 4 000 Euro
    Monatsbezug einer Person über 60 beträgt der Dienstgeberbeitrag 2027 nichts (lit f) und ab 2028 volle
    104,60 Euro (2,615 % des Bezugs, lit f weggefallen); bei einer Person unter 60 sinkt er von 144,60 Euro (2027:
    3,615 %) auf 104,60 Euro (2028). -/
theorem test_flag_41_lit_f_2028 :
    FLAG.Dienstgeberbeitrag.beitrag 2027 400000 true none = some 0 ∧
    FLAG.Dienstgeberbeitrag.beitrag 2028 400000 true none = some 10460 ∧
    FLAG.Dienstgeberbeitrag.beitrag 2027 400000 false none = some 14460 ∧
    FLAG.Dienstgeberbeitrag.beitrag 2028 400000 false none = some 10460 := by
  decide

/-! ## EStG § 16 Abs 1 Z 7a (Mobiliar für den Arbeitsplatz in der Wohnung, ab 1. Jänner 2027, BGBl. I Nr. 62/2026)

Fassung bis 31. Dezember 2026 (`NOR40274823`), lit a: „Ausgaben für ergonomisch geeignetes Mobiliar (insbesondere
Schreibtisch, Drehstuhl, Beleuchtung) für einen vom Arbeitnehmer in der Wohnung eingerichteten Arbeitsplatz bis zu
insgesamt 300 Euro (Höchstbetrag pro Kalenderjahr), wenn der Arbeitnehmer zumindest 26 Telearbeitstage gemäß § 26 Z 9
lit. a im Kalenderjahr geleistet hat.“

Fassung ab 1. Jänner 2027 (`NOR40282687`): „[…] für ergonomisch geeignetes Mobiliar (insbesondere Schreibtisch, Drehstuhl,
Beleuchtung) für einen vom Arbeitnehmer in der Wohnung eingerichteten Arbeitsplatz bis zu insgesamt 300 Euro
(Höchstbetrag pro Kalenderjahr), wenn der Arbeitnehmer auf Grund einer mit dem Arbeitgeber getroffenen Vereinbarung seine
berufliche Tätigkeit (auch) in der Wohnung ausgeübt hat.“ Erstmals bei der Veranlagung für 2027 und für
Lohnzahlungszeiträume, die nach dem 31. Dezember 2026 enden (§ 124b Z 497, `NOR40280839`).
-/

/-- Änderungstest 15 (EStG § 16 Abs 1 Z 7a ab 1.1.2027, `NOR40274823` vs. `NOR40282687`): Bis 2026 steht der Abzug
    für Mobiliar (hier 250 Euro Ausgaben) erst ab 26 Telearbeitstagen zu: bei 20 Tagen nichts, bei 26 Tagen 250 Euro,
    nie mehr als 300 Euro. Ab 2027 kommt es nicht mehr auf die Tage an, sondern auf die Vereinbarung mit dem
    Arbeitgeber: mit Vereinbarung stehen die 250 Euro zu (auch bei wenigen Tagen), ohne Vereinbarung nichts (auch bei
    30 Tagen); der Höchstbetrag von 300 Euro bleibt. -/
theorem test_estg_16_z7a_mobiliar_2027 :
    EStG.Werbungskosten.mobiliarCent 20 25000 = 0 ∧
    EStG.Werbungskosten.mobiliarCent 26 25000 = 25000 ∧
    EStG.Werbungskosten.mobiliarCent 30 40000 = 30000 ∧
    EStG.Werbungskosten.mobiliarCent2027 true 25000 = 25000 ∧
    EStG.Werbungskosten.mobiliarCent2027 false 25000 = 0 ∧
    EStG.Werbungskosten.mobiliarCent2027 true 40000 = 30000 := by
  decide

/-! ## KStG § 22 Abs 1 (24 % über 1 000 000 Euro, ab 1. Jänner 2028, BGBl. I Nr. 62/2026)

Fassung bis 31. Dezember 2027 (`NOR40269396`): „Die Körperschaftsteuer vom Einkommen (§ 7 Abs. 2) oder vom Gesamtbetrag der
Einkünfte beschränkt Steuerpflichtiger im Sinne des § 21 beträgt für das Kalenderjahr 2023 24% und für die Kalenderjahre ab
2024 23%.“

Fassung ab 1. Jänner 2028 (`NOR40279875`): „[…] beträgt 23%. Für Einkommensteile über 1 000 000 Euro erhöht sich der
Steuersatz auf 24%. Dies gilt sinngemäß für die Körperschaftsteuer vom Gesamtbetrag der Einkünfte beschränkt
Steuerpflichtiger gemäß § 1 Abs. 3 Z 1. Dabei bleiben ausländische Einkünfte, die von der Besteuerung im Inland
ausgenommen sind, außer Ansatz.“ Inkrafttreten: § 26c Z 102 lit a (`NOR40282426`): „§ 22 Abs. 1 und 1a, § 24 Abs. 2a sowie
§ 24a Abs. 3, jeweils in der Fassung BGBl. I Nr. 62/2026, treten mit 1. Jänner 2028 in Kraft und sind erstmalig für
Wirtschaftsjahre anzuwenden, die nach dem 31. Dezember 2027 beginnen.“
-/

/-- Änderungstest 16 (KStG § 22 Abs 1 ab 1.1.2028, `NOR40269396` vs. `NOR40279875`): Bis 2027 gilt für jedes Einkommen
    23 % (2 000 000 Euro: 460 000 Euro Steuer); ab 2028 nur bis 1 000 000 Euro, für den Teil darüber 24 %
    (2 000 000 Euro: 470 000 Euro). Genau an der Grenze (1 000 000 Euro) sind es 230 000 Euro; auf einen Euro darüber (100 Cent)
    entfallen ab 2028 24 Cent Steuer, 2027 waren es 23 Cent. Die Staffel setzt das Modell vereinfacht beim Jahr an (Wirtschaftsjahre, die nach dem
    31. Dezember 2027 beginnen, nicht modelliert). -/
theorem test_kstg_22_staffel_2028 :
    KStG.Koerperschaftsteuer.steuerJahr 2027 200000000 = some 46000000 ∧
    KStG.Koerperschaftsteuer.steuerJahr 2028 200000000 = some 47000000 ∧
    KStG.Koerperschaftsteuer.steuerJahr 2028 100000000 = some 23000000 ∧
    KStG.Koerperschaftsteuer.steuerJahr 2028 100000100 = some 23000024 ∧
    KStG.Koerperschaftsteuer.steuerJahr 2027 100000100 = some 23000023 := by
  decide

/-! ## NoVAG § 3 Abs 2 Z 3 und Abs 3 Z 7 (Einsatzfahrzeuge der Feuerwehr, ab 1. Jänner 2027, BGBl. I Nr. 104/2026)

Fassung bis 31. Dezember 2026 (`NOR40273766`): Abs 3: „Vorgänge in Bezug auf folgende Kraftfahrzeuge sind von der
Normverbrauchsabgabe im Wege der Vergütung (§ 12) befreit, wenn die vorwiegende Verwendung (mehr als 80%) für den
begünstigten Zweck nachgewiesen wird: […] 7. Einsatzfahrzeuge der Feuerwehren 8. Kraftfahrzeuge, die ausschließlich zu
Erprobungs- und Entwicklungszwecken […]“; Abs 2 Z 3 nannte nur Fahrzeuge „durch eine Gebietskörperschaft im Bereich des
öffentlichen Sicherheitsdienstes, des Amtes für Betrugsbekämpfung oder der Justizwache sowie durch das Bundesheer“.

Fassung ab 1. Jänner 2027 (`NOR40281985`): Abs 2 Z 3: „Vorgänge in Bezug auf Kraftfahrzeuge, die als Einsatzfahrzeuge zur
vorwiegenden Verwendung (mehr als 80%) – durch eine Gebietskörperschaft im Bereich des öffentlichen Sicherheitsdienstes,
des Amtes für Betrugsbekämpfung, des Zollamtes Österreich, der Justizwache und des Bundesheeres oder – durch eine
Feuerwehr, jeweils zur Erfüllung ihrer Aufgaben bestimmt sind, sofern die Zulassung für die jeweilige Organisation
bescheinigt wird.“ Abs 3 hat nur noch sieben Ziffern (die frühere Z 7 ist entfallen). Inkrafttreten: § 15 Abs 30 (`NOR40281986`, BGBl. I
Nr. 104/2026): „§ 3 Abs. 2 und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2026 tritt mit 1. Jänner 2027 in Kraft.“
-/

/-- Änderungstest 14 (NoVAG § 3 Abs 2 Z 3 und Abs 3, `NOR40273766` vs. `NOR40281985`): Ein Feuerwehr-Einsatzfahrzeug
    (Pkw, 133 g/km, 30 000 Euro Bemessungsgrundlage, Werte 2026: 2 050 Euro NoVA) mit 90 % Einsatzverwendung ist bei
    einem Vorgang 2026 nur im Wege der Vergütung befreit (zuerst zahlen), bei einem Vorgang 2027 mit Bescheinigung
    unmittelbar befreit. Ohne Bescheinigung und bei genau 80 % Verwendung gilt ab 2027 die Steuer, eine Vergütung gibt
    es nicht mehr. Die übrigen Zwecke des Abs 3 (hier ein Taxi mit 81 %) bleiben im Vergütungsweg. -/
theorem test_novag_3_einsatzfahrzeug_feuerwehr_2027 :
    NoVAG.Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2026, feuerwehrEinsatzProzent := some 90, einsatzBescheinigung := true }
      = .befreitImWegeDerVerguetung 205000 ∧
    NoVAG.Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, feuerwehrEinsatzProzent := some 90, einsatzBescheinigung := true }
      = .befreit .einsatzfahrzeugFeuerwehr ∧
    NoVAG.Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, feuerwehrEinsatzProzent := some 90, einsatzBescheinigung := false }
      = .steuerpflichtig 205000 ∧
    NoVAG.Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, feuerwehrEinsatzProzent := some 80, einsatzBescheinigung := true }
      = .steuerpflichtig 205000 ∧
    NoVAG.Abgabe.ergebnis 2026 { klasse := .pkw, co2 := some 133, bemessungsgrundlage := 3000000 }
      { vorgangJahr := 2027, beguenstigteVerwendungProzent := some 81 }
      = .befreitImWegeDerVerguetung 205000 := by
  decide

/-! ## SchUG § 45 Abs 5 (Abmeldung kraft Gesetzes, ab 1. September 2027, BGBl. I Nr. 105/2026)

Fassung bis 31. August 2027 (`NOR40245011`): „Wenn ein Schüler einer mittleren oder höheren Schule länger als eine Woche oder
fünf nicht zusammenhängende Schultage oder 30 Unterrichtsstunden im Unterrichtsjahr dem Unterricht fernbleibt, ohne das
Fernbleiben zu rechtfertigen (Abs. 3) und auch auf schriftliche Aufforderung hin eine Mitteilung binnen einer Woche nicht
eintrifft, so gilt der Schüler als vom Schulbesuch abgemeldet (§ 33 Abs. 2 lit. c).“

Fassung ab 1. September 2027 (`NOR40282000`): „Wenn ein Schüler einer mittleren oder höheren Schule oder in einem freiwilligen
zehnten oder elften Schuljahr an einer allgemeinbildenden Pflichtschule gemäß § 32 Abs. 2a und 2b länger als eine Woche
oder fünf nicht zusammenhängende Schultage oder 30 Unterrichtsstunden im Unterrichtsjahr dem Unterricht fernbleibt, ohne das
Fernbleiben zu rechtfertigen (Abs. 3) und auch auf schriftliche Aufforderung hin eine Mitteilung unter Angabe einer
Rechtfertigung für das Fernbleiben binnen einer Woche nicht eintrifft, so gilt der Schüler als vom Schulbesuch abgemeldet
(§ 33 Abs. 2 lit. c).“ Inkrafttreten: § 82 Abs 31 Z 3 (`NOR40282004`, BGBl. I Nr. 105/2026): „§ 18 Abs. 1 und 4, § 20 Abs. 2,
§ 23b Abs. 7, § 37 Abs. 1, § 38 Abs. 6, § 40 Abs. 1, § 45 Abs. 5, § 70a Abs. 1, 2 und 3 sowie § 71 Abs. 7a treten mit
1. September 2027 in Kraft.“ Eine Übergangsbestimmung fehlt.
-/

/-- Änderungstest 19 (SchUG § 45 Abs 5, `NOR40245011` vs. `NOR40282000`): Ein nicht schulpflichtiger Schüler einer höheren Schule fehlt
    sechs Schultage ungerechtfertigt, wurde schriftlich aufgefordert und teilt binnen einer Woche mit, ohne eine Rechtfertigung
    anzugeben: Am 31. August 2027 gilt er nicht als abgemeldet, am 1. September 2027 schon; gibt die Mitteilung eine
    Rechtfertigung an, in keiner Fassung. Ein Schüler im freiwilligen zehnten Schuljahr einer allgemeinbildenden Pflichtschule
    (keine mittlere oder höhere Schule) ohne Mitteilung ist bis 31. August 2027 nicht erfasst, ab 1. September 2027 abgemeldet;
    genau fünf Schultage (Grenze, „länger als“) genügen nie, und ein Schulpflichtiger wird nie abgemeldet. Die Fassung bestimmt
    das Datum, an dem die Wochenfrist für die Mitteilung abläuft (Annahme, siehe `SchUG.Fernbleiben`). -/
theorem test_schug_45_abmeldung_2027 :
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 8, 31⟩ false true false
      { zusammenhaengend := 6, mitteilungBinnenWoche := true } = false ∧
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 9, 1⟩ false true false
      { zusammenhaengend := 6, mitteilungBinnenWoche := true } = true ∧
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 9, 1⟩ false true false
      { zusammenhaengend := 6, mitteilungBinnenWoche := true, mitteilungMitRechtfertigung := true } = false ∧
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 8, 31⟩ false false true { zusammenhaengend := 6 } = false ∧
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 9, 1⟩ false false true { zusammenhaengend := 6 } = true ∧
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 9, 1⟩ false true false { zusammenhaengend := 5 } = false ∧
    SchUG.Fernbleiben.abgemeldetAm ⟨2027, 9, 1⟩ true false true { zusammenhaengend := 6 } = false := by
  decide

/-! ## ZPO § 501 Abs 1 (Bagatellberufung, ab 1. Jänner 2027, BGBl. I Nr. 62/2026)

Fassung bis 31. Dezember 2026 (`NOR40106070`): „(1) Hat das Erstgericht über einen Streitgegenstand entschieden, der
an Geld oder Geldeswert 2 700 Euro nicht übersteigt, so kann das Urteil nur wegen Nichtigkeit und wegen einer ihm
zugrunde liegenden unrichtigen rechtlichen Beurteilung der Sache angefochten werden; der § 473a ist nicht anzuwenden.“

Fassung ab 1. Jänner 2027 (`NOR40279836`): wörtlich gleich, aber „3 500 Euro“ statt „2 700 Euro“. Übergang: § 636
Abs 7 (`NOR40283030`): „§ 501 Abs. 1, § 517 Abs. 1 und § 518 Abs. 3 in der Fassung des Budgetbegleitgesetzes 2027-2028,
BGBl. I Nr. 62/2026, treten mit 1. Jänner 2027 in Kraft und sind anzuwenden, wenn das Datum der Entscheidung erster
Instanz nach dem 31. Dezember 2026 liegt.“
-/

/-- Änderungstest 17 (ZPO § 501 Abs 1 ab 1.1.2027, `NOR40106070` vs. `NOR40279836`, § 636 Abs 7): Bei einem
    Streitgegenstand von 3 000 Euro ist die Tatsachenrüge zulässig, wenn die Entscheidung erster Instanz am
    31. Dezember 2026 ergangen ist (Grenze 2 700 Euro), und unzulässig, wenn sie am 1. Jänner 2027 ergangen ist
    (Grenze 3 500 Euro). Genau an den Grenzen: 2 700,00 Euro ist 2026 Bagatelle, 2 700,01 Euro nicht; 3 500,00 Euro ist
    2027 Bagatelle, 3 500,01 Euro nicht. Nichtigkeit und unrichtige rechtliche Beurteilung gehen immer. Maßgebend ist
    das Datum der Entscheidung, nicht das der Berufung: eine Berufung im Jahr 2027 gegen ein Urteil von 2026 hat die
    alte Grenze. -/
theorem test_zpo_501_bagatellberufung_2027 :
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2026, 12, 31⟩ 300000 false .uebrige = true ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2027, 1, 1⟩ 300000 false .uebrige = false ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2026, 6, 1⟩ 270000 false .uebrige = false ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2026, 6, 1⟩ 270001 false .uebrige = true ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2027, 3, 1⟩ 350000 false .uebrige = false ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2027, 3, 1⟩ 350001 false .uebrige = true ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2027, 3, 1⟩ 300000 false .unrichtigeRechtlicheBeurteilung = true ∧
    ZPO.Verfahrensgang.berufungsgrundZulaessig ⟨2027, 3, 1⟩ 300000 true .uebrige = true ∧
    ZPO.Verfahrensgang.grenzeBagatelle ⟨2026, 12, 31⟩ = 270000 ∧
    ZPO.Verfahrensgang.grenzeBagatelle ⟨2027, 1, 1⟩ = 350000 := by
  decide

/-! ## WiEReG § 2 Z 1 lit a (25 % oder mehr, ab 10. Juli 2027, WiEReG 2027)

Fassung bis 9. Juli 2027 (`NOR40254708`): „Direkter wirtschaftlicher Eigentümer: wenn eine natürliche Person einen Anteil
von Aktien oder Stimmrechten von mehr als 25 vH oder eine Beteiligung von mehr als 25 vH an der Gesellschaft hält […]“.

Ab 10. Juli 2027 gilt das Wirtschaftliche Eigentümer Registergesetz 2027 (BGBl. I Nr. 94/2026, `NOR40281605` ff.); es
verweist für das wirtschaftliche Eigentum auf die Verordnung (EU) 2024/1624 (Art. 52: 25 % oder mehr, siehe
`WiEReG/Eigentuemer.lean`, Abschnitt Spannungen). § 27 Abs 1 (`NOR40281630`): „Mit dem Inkrafttreten dieses Bundesgesetzes
tritt das Wirtschaftliche Eigentümer Registergesetz, BGBl. I Nr. 136/2017, außer Kraft.“
-/

/-- Änderungstest 18 (WiEReG § 2 Z 1 lit a, `NOR40254708` vs. WiEReG 2027 und Verordnung (EU) 2024/1624): Genau 25 %
    (2 500 von 10 000 Anteilen) sind bis 9. Juli 2027 kein wirtschaftliches Eigentum (`mehrAlsViertel`), ab 10. Juli 2027
    schon (`mindestensViertel`); ein Anteil von 25,01 % ist nach beiden Fassungen ausreichend, einer von 24,99 % nach
    keiner. Das Modell rechnet sonst nur mit der Fassung bis 9. Juli 2027 (kein Stichtag im Modul). -/
theorem test_wiereg_viertel_2027 :
    WiEReG.Eigentuemer.mehrAlsViertel 2500 10000 = false ∧
    WiEReG.Eigentuemer.mindestensViertel 2500 10000 = true ∧
    WiEReG.Eigentuemer.mehrAlsViertel 2501 10000 = true ∧
    WiEReG.Eigentuemer.mindestensViertel 2501 10000 = true ∧
    WiEReG.Eigentuemer.mehrAlsViertel 2499 10000 = false ∧
    WiEReG.Eigentuemer.mindestensViertel 2499 10000 = false := by
  decide

-- AP 147b
/-! ## K-MBAG § 3 Abs 2 Z 3 (Einnahmengrenze der Gewerbsmäßigkeit, ab 1. Jänner 2027)

Bis 31. 12. 2026 (`LKT40010567`): „die jährlichen Einnahmen 5.000 Euro und die jährlichen Betriebsstunden 70 Betriebsstunden übersteigen“.
Ab 1. 1. 2027 (`LKT40021124`): „die jährlichen Einnahmen 7.000 Euro und die jährlichen Betriebsstunden 70 Betriebsstunden übersteigen“.
Bis 31. 12. 2026 gilt als Mindestbetrag die Verordnung LGBl. Nr. 93/2024 mit 6.540 Euro.
-/

/-- Änderungstest AP 147b (K-MBAG § 3 Abs 2 Z 3, `LKT40010567` vs. `LKT40021124`): Einnahmen von 6.800 Euro und 71 Betriebsstunden erfüllen bis 31. 12. 2026
    nach dem Gesetzestext (5.000 Euro) und nach der Verordnung (6.540 Euro) die Einnahmen- und Stundengrenze der ausschließlich gewerbsmäßigen Verwendung, ab 1. 1. 2027 nicht mehr (7.000 Euro);
    genau 7.000 Euro oder genau 70 Betriebsstunden genügen nie („übersteigen“). Konzessionsbetrieb und Absicht (Z 1, Z 2) sind hier mit true vorausgesetzt;
    die Funktion beschreibt die notwendige Bedingung des Abs 2, nicht die ganze Ausnahme (Abs 3 und Konzession nach § 77 Schifffahrtsgesetz nicht modelliert). -/
theorem test_motorboot_gewerbe_2027 :
    LandesAbg.Sonderabgaben.gewerbsmaessigAnzunehmen .stichtag2026 .grundbetrag true true 6800 71 = true ∧
    LandesAbg.Sonderabgaben.gewerbsmaessigAnzunehmen .stichtag2026 .geltend true true 6800 71 = true ∧
    LandesAbg.Sonderabgaben.gewerbsmaessigAnzunehmen .ab2027 .geltend true true 6800 71 = false ∧
    LandesAbg.Sonderabgaben.gewerbsmaessigAnzunehmen .ab2027 .geltend true true 7000 71 = false ∧
    LandesAbg.Sonderabgaben.gewerbsmaessigAnzunehmen .ab2027 .geltend true true 7001 71 = true ∧
    LandesAbg.Sonderabgaben.gewerbsmaessigAnzunehmen .ab2027 .geltend true true 7001 70 = false := by
  decide

/-- Vorher/Nachher nach § 20 Abs. 5 FAGG (NOR40279262) für die Pflicht aus § 13a Abs. 1
    (NOR40279256): Bei sonst gleichen Sachverhalten entscheidet das Abschlussdatum. -/
theorem test_fagg_online_ruecktritt_2026 :
    FAGG.OnlineRuecktritt.funktionGeschuldet ⟨some ⟨2026, 9, 30⟩, some true, some true⟩ = .nein ∧
    FAGG.OnlineRuecktritt.funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some true, some true⟩ = .ja := by decide

/-- Vorher/Nachher nach der Tiroler Verordnung LGBl. Nr. 106/2026 (Naturschutzabgabe 2027) je Kubikmeter Abbau, in Hundertstel Cent:
    am 31. 12. 2026 gelten 29 Cent, am 1. 1. 2027 30 Cent. -/
theorem test_tirol_naturschutzabgabe_2027 :
    LandesAbg.NaturabgabenIndex.verlautbart .abbau ⟨2026, 12, 31⟩ = some 2900 ∧
    LandesAbg.NaturabgabenIndex.verlautbart .abbau ⟨2027, 1, 1⟩ = some 3000 := by decide

/-- Änderungstest § 12 Abs 6 BStMG (`NOR40282979`, BGBl. I Nr. 117/2026): Der Preis der Jahresvignette 2027 richtet sich
    nach dem Tag des Erwerbs: bis 31. Dezember 2026 gekauft 106,80 Euro, ab 1. Jänner 2027 gekauft 108,90 Euro. -/
theorem test_bstmg_vignettenpreis_2027 :
    (BStMG.Vignette.preisgrundlage ⟨2026, 12, 31⟩ (BStMG.Vignette.jahresvignette 2027)).map
      (fun p => BStMG.Vignette.preis p .mehrspurig .jahres) = some 10680 ∧
    (BStMG.Vignette.preisgrundlage ⟨2027, 1, 1⟩ (BStMG.Vignette.jahresvignette 2027)).map
      (fun p => BStMG.Vignette.preis p .mehrspurig .jahres) = some 10890 := by decide

/-- Änderungstest § 393a Abs 3 StPO (VfGH G 188/2026, BGBl. I Nr. 121/2026): Ein Freispruch nur wegen Zurechnungsunfähigkeit schloss den Beitrag
    bis 28. Dezember 2026 aus; ab 29. Dezember 2026 und im Anlassfall schließt er ihn nicht mehr aus. -/
theorem test_stpo_393a_zurechnungsunfaehigkeit :
    StPO.BeitragKostenAngeklagter.ersatzanspruchNachZeit false .ja .besteht .nein true false false = .ausgeschlossen ∧
    StPO.BeitragKostenAngeklagter.ersatzanspruchNachZeit false .nein .besteht .nein true false false = .besteht ∧
    StPO.BeitragKostenAngeklagter.ersatzanspruchNachZeit true .ja .besteht .nein true false false = .besteht := by decide

/-- Änderungstest § 165 Abs 5 StGB (BGBl. I Nr. 109/2026): Eine Tat nach § 16b Sanktionengesetz 2024 mit höchstens zwölf Monaten Strafdrohung ist
    für Geldwäscherei ab dem 24. Dezember 2026 eine kriminelle Tätigkeit, für die Tage davor nicht. -/
theorem test_stgb_165_sanktg16b :
    StGB.Hehlerei.istKriminelleTaetigkeit ⟨2026, 12, 23⟩ ⟨12, false, true, false, false, false, true⟩ = false ∧
    StGB.Hehlerei.istKriminelleTaetigkeit ⟨2026, 12, 24⟩ ⟨12, false, true, false, false, false, true⟩ = true := by decide

/-- Änderungstest §§ 4 bis 4b VbVG (ab 24. Dezember 2026): Für eine aufgezählte Straftat mit lebenslanger Strafdrohung sind es nach § 4a höchstens
    100 Tagessätze statt 180 nach § 4b; für frühere Taten ist das Modell offen. -/
theorem test_vbvg_modelle :
    VbVG.Geldbusse.hoechstzahlRichtlinie .lebenslang = some 100 ∧ VbVG.Geldbusse.hoechstzahl .lebenslang = some 180 ∧
    VbVG.Geldbusse.modellAm ⟨2026, 12, 24⟩ .kmg7 false = some .richtlinienumsetzung ∧
    VbVG.Geldbusse.modellAm ⟨2026, 12, 23⟩ .kmg7 false = none ∧
    VbVG.Geldbusse.modellAm ⟨2026, 12, 23⟩ .andere false = some .allgemein := by decide

/-- Änderungstest § 7 Abs 3 GrEStG (BGBl. I Nr. 129/2026): Jahresbeträge (10 500 Euro Steuer auf fünf Jahre) gibt es bei Erklärungen bis 31. März 2026
    und vom 29. Dezember 2026 bis 30. September 2027, danach nicht; für Erklärungen dazwischen ist es offen. -/
theorem test_grestg_jahresbetraege :
    GrEStG.Tarif.jahresbetrag 1050000 5 true true ⟨2026, 3, 31⟩ = .betrag 231000 ∧
    GrEStG.Tarif.jahresbetrag 1050000 5 true true ⟨2026, 12, 28⟩ = .offen ∧
    GrEStG.Tarif.jahresbetrag 1050000 5 true true ⟨2026, 12, 29⟩ = .betrag 231000 ∧
    GrEStG.Tarif.jahresbetrag 1050000 5 true true ⟨2027, 9, 30⟩ = .betrag 231000 ∧
    GrEStG.Tarif.jahresbetrag 1050000 5 true true ⟨2027, 10, 1⟩ = .nichtZulaessig := by decide

/-- Änderungstest § 189 UGB (BGBl. I Nr. 130/2026): Jedes Jahr 800 000 Euro Umsatz: für das Geschäftsjahr 2026 pflichtig, ab 2027 nicht
    mehr (§ 906 Abs 58 Satz 2). Jedes Jahr 1 100 000 Euro: auch 2027 pflichtig. -/
theorem test_ugb_189_grenze_2027 :
    UGB.Rechnungslegung.pflicht ⟨2026, 12, 31⟩ (fun _ => 80000000) 4 = some true ∧
    UGB.Rechnungslegung.pflicht ⟨2027, 1, 1⟩ (fun _ => 80000000) 4 = some false ∧
    UGB.Rechnungslegung.pflicht ⟨2027, 1, 1⟩ (fun _ => 110000000) 4 = some true := by decide

/-- Änderungstest § 125 BAO (BGBl. I Nr. 129/2026): Ein Hof mit 800 000 Euro Umsatz jedes Jahr ist 2026 buchführungspflichtig, 2027 nicht
    mehr, weil schon die Umsätze 2025 und 2026 an einer Million gemessen werden. -/
theorem test_bao_125_grenze_2027 :
    BAO.Pflichten120.pflicht (fun _ => 80000000) 2026 = some true ∧
    BAO.Pflichten120.pflicht (fun _ => 80000000) 2027 = some false := by decide

/-- Änderungstest §§ 198, 211 UGB (BGBl. I Nr. 6/2026): Für Geschäftsjahre ab 2027 wird nach § 198 Abs 7 kein Disagio mehr neu
    abgegrenzt (Fortführung alter Posten: § 908 Abs 11 Satz 3); der wesentliche Finanzierungsaufwand wirkt im Erfüllungsbetrag. -/
theorem test_ugb_198_211_disagio_2027 :
    UGB.BilanzAnsatzInhalt.disagio ⟨2026, 1, 1⟩ 100000 95000 = some 5000 ∧
    UGB.BilanzAnsatzInhalt.disagio ⟨2027, 1, 1⟩ 100000 95000 = none ∧
    UGB.PassivpostenWertansaetze.aufwandUeberLaufzeit ⟨2026, 1, 1⟩ .ja .ja = none ∧
    UGB.PassivpostenWertansaetze.aufwandUeberLaufzeit ⟨2027, 1, 1⟩ .ja .ja = some .ja := by decide

/-- Die Datumsgrenzen in den beiden Fachmodulen stimmen mit § 908 Abs 11 UGB überein. -/
theorem test_ugb_198_211_uebergang_908 (d : Grundlagen.Datum) :
    ((UGB.BilanzAnsatzInhalt.disagio d 2 1).isSome = UGB.UebergangNachhaltigkeitsbericht.paragraf198Abs7Anzuwenden d) ∧
    ((UGB.PassivpostenWertansaetze.aufwandUeberLaufzeit d .ja .ja).isSome =
      UGB.UebergangNachhaltigkeitsbericht.paragraf211Neu d) := by
  unfold UGB.BilanzAnsatzInhalt.disagio UGB.PassivpostenWertansaetze.aufwandUeberLaufzeit
    UGB.UebergangNachhaltigkeitsbericht.paragraf198Abs7Anzuwenden UGB.UebergangNachhaltigkeitsbericht.paragraf211Neu
  constructor <;> split <;> simp_all

/-! ## UStG, Abgabenänderungsgesetz 2026 (BGBl. I Nr. 129/2026), ab 1. Jänner 2027 -/

/-- § 7 Abs 1 Z 3 lit c: Gepäckausfuhr ab 2027 erst bei mehr als 100 Euro (bis Ende 2026: 75 Euro), nach dem Tag der Lieferung. -/
theorem test_ustg_7_gepaeck_100_euro_2027 :
    UStG.Ausfuhr.gepaeckVoraussetzungen ⟨⟨2026, 12, 31⟩, ⟨2027, 1, 15⟩, false, 8000⟩ = true ∧
    UStG.Ausfuhr.gepaeckVoraussetzungen ⟨⟨2027, 1, 1⟩, ⟨2027, 1, 15⟩, false, 8000⟩ = false := by decide

/-- § 3 Abs 3a Z 2: ab 2027 zählt die Eigenschaft als Abnehmer nach Art 3 Abs 4 statt als Nichtunternehmer. -/
theorem test_ustg_3_plattform_2027 :
    UStG.Lieferung.schnittstelleZ2Greift ⟨2026, 12, 31⟩ true true false true true = false ∧
    UStG.Lieferung.schnittstelleZ2Greift ⟨2027, 1, 1⟩ true true false true true = true := by decide

/-- ZDG § 7 Abs 2 (BGBl. I Nr. 126/2026): Wer acht Monate Präsenzdienst geleistet hat, leistet bei Antritt bis 28. Dezember 2026
    noch mindestens vier, ab 29. Dezember 2026 mindestens sechs Monate Zivildienst. -/
theorem test_zdg_2026_mindestdauer :
    ZDG.Dauer.dauerMonate { antritt := ⟨2026, 12, 28⟩, praesenzMonate := 8 } = 4 ∧
    ZDG.Dauer.dauerMonate { antritt := ⟨2026, 12, 29⟩, praesenzMonate := 8 } = 6 := by decide

/-- FreiwG § 7 Abs 1 Z 7 (`NOR40282475`): 36 begründete Wochenstunden (2 160 Minuten) sind bis 31. Dezember 2026 unzulässig, ab
    1. Jänner 2027 zulässig. -/
theorem test_freiwg_2027_wochenzeit :
    FreiwG.Sozialjahr.wochenzeitZulaessig ⟨2026, 12, 31⟩ 2160 .ja = .nein ∧
    FreiwG.Sozialjahr.wochenzeitZulaessig ⟨2027, 1, 1⟩ 2160 .ja = .ja := by decide

/-- WG 2001 §§ 23, 61 Abs 38 (BGBl. I Nr. 127/2026): Ohne Eignung für eine Einsatzfunktion folgen auf den Grundwehrdienst drei Monate
    Zeitsoldat, wenn die Person erst ab 2027 tauglich ist, sonst keine. -/
theorem test_wg_2027_pflichtmonate :
    WG.Grundwehrdienst.pflichtdienstMonate ⟨2026, 12, 31⟩ false = 6 ∧
    WG.Grundwehrdienst.pflichtdienstMonate ⟨2027, 1, 1⟩ false = 9 := by decide +kernel

/-- HGG 2001 §§ 3, 5, 61 Abs 21: Monatsbezug ohne Einsatz und Kaderfunktion beim Referenzbetrag vom Juli 2026, nach altem und neuem
    Recht. -/
theorem test_hgg_2027_monatsbezug :
    HGG.Bezuege.monatsbezugNach ⟨2026, 12, 31⟩ 352235 false false = 62557 ∧
    HGG.Bezuege.monatsbezugNach ⟨2027, 1, 1⟩ 352235 false false = 100035 := by decide +kernel

/-- EStG nach BGBl. I Nr. 129/2026: Buchwertabgänge bei der Basispauschalierung (§ 17 Abs 1) ab 2027 abziehbar. -/
theorem test_estg17_buchwertabgang :
    EStG.Pauschalierung.basisGewinnImJahr 2027 .sonstige 10000000 0 2000000 = some 6500000 ∧
    EStG.Pauschalierung.basisGewinnImJahr 2026 .sonstige 10000000 0 2000000 = none ∧
    EStG.Pauschalierung.basisGewinnImJahr 2026 .sonstige 10000000 0 0 = some 8500000 ∧
    EStG.Pauschalierung.basisGewinnImJahr 2025 .sonstige 10000000 0 0 = none := by decide

/-- § 37 Abs 5 Z 3: Bis 2026 muss ein 60-Jähriger die Erwerbstätigkeit einstellen, ab 2027 genügt die Veräußerung. -/
theorem test_estg37_2027 :
    EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2026 true false .nein 60 false 2026 0 0 0 false false = .nein ∧
    EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2027 true false .nein 60 false 2027 0 0 0 false false = .ja ∧
    EStG.Progressionsermaessigung.ausserordentlichGrundImJahr 2026 true false .nein 61 true 2027 3000000 0 3000000 false false = .ja := by decide

/-- § 63 Abs 3: Ab 2027 genügt auch Pflegemehraufwand für den Freibetragsbescheid. -/
theorem test_estg63_pflege :
    EStG.Freibetragsbescheid.bescheidAbs3MitPflege ⟨2026, ⟨2026, 3, 1⟩, 0, false, .ja⟩ true = .nichtGeregelt ∧
    EStG.Freibetragsbescheid.bescheidAbs3MitPflege ⟨2027, ⟨2027, 3, 1⟩, 0, false, .ja⟩ true = .zuErlassen := by decide

/-- § 27 Abs 6 Z 1 lit f: Festsetzung nur wegen Nachweisverletzung ab 29. 12. 2026 ohne spätere Wertminderung. -/
theorem test_estg27_nachweis :
    EStG.WegzugFolgen.bemessungBeiFestsetzung ⟨2026, 12, 28⟩ true false 100000 40000 70000 false = 30000 ∧
    EStG.WegzugFolgen.bemessungBeiFestsetzung ⟨2026, 12, 29⟩ true false 100000 40000 70000 false = 60000 := by decide

/-- § 26 Z 9: Das Telearbeitspauschale ist ab 2027 nicht mehr steuerfrei. -/
theorem test_estg26_telearbeit_2027 :
    EStG.Arbeitgeberleistungen.telearbeitspauschaleImJahrFreiCent 2026 100 30000 true = 30000 ∧
    EStG.Arbeitgeberleistungen.telearbeitspauschaleImJahrFreiCent 2027 100 30000 true = 0 := by decide

/-- § 32 Abs 4 Z 1 und Abs 5: Record-Tag ab 11. 10. 2027 ohne Aufschlag eines Handelstags; Photovoltaik ab 2027. -/
theorem test_estg32_2027 :
    EStG.SonstigeEinkuenfte.recordTagNachFassung ⟨2027, 10, 8⟩ ⟨2027, 10, 11⟩ = ⟨2027, 10, 11⟩ ∧
    EStG.SonstigeEinkuenfte.recordTagNachFassung ⟨2027, 10, 11⟩ ⟨2027, 10, 12⟩ = ⟨2027, 10, 11⟩ ∧
    EStG.SonstigeEinkuenfte.photovoltaikZurAnderenQuelle 2026 .ja .ja = none ∧
    EStG.SonstigeEinkuenfte.photovoltaikZurAnderenQuelle 2027 .ja .ja = some .ja := by decide

/-- § 77 Abs 5 und § 33 Abs 7 lit a. -/
theorem test_estg77_33 :
    EStG.LohnkontoEinbehaltung.aenderungDurchAufrollenZulaessig 2025 ⟨2026, 2, 1⟩ = none ∧
    EStG.LohnkontoEinbehaltung.aenderungDurchAufrollenZulaessig 2026 ⟨2027, 2, 1⟩ = some true ∧
    EStG.Absetzbetraege.kindermehrLitA 2027 true true = .nein ∧
    EStG.Absetzbetraege.kindermehrLitA 2025 true true = .ja := by decide

/-- § 105a, § 124b Z 500: Den Aktivitätsfreibetrag gibt es erst für Einkünfte ab Jänner 2027; für 2026 bleibt § 41 Abs 1 unverändert. -/
theorem test_estg105a_2027 :
    EStG.Aktivitaetsfreibetrag.voraussetzungen ⟨.maennlich, ⟨1960, 1⟩, true⟩ .aufschub (APG.Pension.datum 2026 12) 0 = false ∧
    EStG.Aktivitaetsfreibetrag.voraussetzungen ⟨.maennlich, ⟨1960, 1⟩, true⟩ .aufschub (APG.Pension.datum 2027 1) 0 = true ∧
    EStG.Aktivitaetsfreibetrag.pflichtveranlagung 2026 { gleichzeitigGesondert := true } true false [1] = true ∧
    EStG.Aktivitaetsfreibetrag.pflichtveranlagung 2027 { gleichzeitigGesondert := true } true false [1] = false := by decide

/-! ## BAO, Abgabenänderungsgesetz 2026 (BGBl. I Nr. 129/2026) und BGBl. I Nr. 97/2025 -/

/-- § 323 Abs 45: Alte Warenautomaten sind erst ab 2029 aufzeichnungs- und belegpflichtig (bisher ab 2027). -/
theorem test_bao_323_automaten_2029 :
    BAO.Uebergang323.automatenregelGilt ⟨2027, 1, 1⟩ ⟨2015, 12, 31⟩ false = false ∧
    BAO.Uebergang323.automatenregelGilt ⟨2028, 12, 31⟩ ⟨2015, 12, 31⟩ false = false ∧
    BAO.Uebergang323.automatenregelGilt ⟨2029, 1, 1⟩ ⟨2015, 12, 31⟩ false = true := by decide

/-- § 49, § 48, § 63 ab 2027: Beschwerdezinsen sind kein eigener Zweck der Mitteilung mehr; das Amt kann die Übertragung aufheben. -/
theorem test_bao_zustaendigkeit_2027 :
    BAO.Zustaendigkeit49.zweckGenannt ⟨2026, 12, 31⟩ .beschwerdezinsen = true ∧
    BAO.Zustaendigkeit49.zweckGenannt ⟨2027, 1, 1⟩ .beschwerdezinsen = false ∧
    BAO.Zustaendigkeit49.uebertragungAufheben ⟨2026, 12, 31⟩ true = none ∧
    BAO.Zustaendigkeit49.uebertragungAufheben ⟨2027, 1, 1⟩ true = some .offen := by decide

/-- § 48d: Ab 2027 kommt es für die Übermittlung nicht mehr darauf an, ob es eine Landesabgabe ist. -/
theorem test_bao_48d_aufzeichnungen_2027 :
    BAO.Geheimhaltung48a.darfAufzeichnungenUebermitteln ⟨2026, 12, 31⟩ true true true = false ∧
    BAO.Geheimhaltung48a.darfAufzeichnungenUebermitteln ⟨2027, 1, 1⟩ true true true = true := by decide

/-- § 299 Abs 2a ab 2027: Bei gleichzeitig gewollten Aufhebungen läuft die Frist ab der späteren Bekanntgabe. -/
theorem test_bao_299_abs2a_2027 :
    BAO.Aufhebung299.fristlaufGleichzeitig true true ⟨2026, 12, 31⟩ 10 12 = none ∧
    BAO.Aufhebung299.fristlaufGleichzeitig true true ⟨2027, 1, 1⟩ 10 12 = some 12 := by decide

/-- § 211 Abs 3a, § 121a Abs 5, § 215a ab 2027: elektronischer Zahlungsauftrag, Anzeige über FinanzOnline, keine Legalzession. -/
theorem test_bao_elektronisch_2027 :
    BAO.Zahlungsfolgen.auftragsweg ⟨2027, 1, 1⟩ true false = .eps ∧
    BAO.Zahlungsfolgen.auftragsweg ⟨2026, 12, 31⟩ true false = .nichtGeregelt ∧
    BAO.Schenkungsmeldung.anzeigeform ⟨2027, 1, 1⟩ true = .finanzOnline ∧
    BAO.Schenkungsmeldung.anzeigeform ⟨2026, 12, 31⟩ true = .nichtGeregelt ∧
    BAO.Gebarung213.legalzessionAufGutschrift ⟨2026, 12, 31⟩ = none ∧
    BAO.Gebarung213.legalzessionAufGutschrift ⟨2027, 1, 1⟩ = some false := by decide

/-- § 239 Abs 2 ab 2028: Rückzahlung nur durch Überweisung, außer beim Verbraucher ohne Zahlungskonto und ohne Anspruch darauf. -/
theorem test_bao_239_ueberweisung_2028 :
    BAO.Rueckzahlung239.rueckzahlungsweg ⟨2027, 12, 31⟩ true false false true = .nichtGeregelt ∧
    BAO.Rueckzahlung239.rueckzahlungsweg ⟨2028, 1, 1⟩ true false false true = .ohneUeberweisungspflicht ∧
    BAO.Rueckzahlung239.rueckzahlungsweg ⟨2028, 1, 1⟩ false false false true = .ueberweisung := by decide

/-- § 153b ab 2027: Ein bestraftes Verbundmitglied macht den Antrag nicht mehr unzulässig, sondern wird selbst ausgeschieden (§ 153d). -/
theorem test_bao_153b_2027 :
    let a := { BAO.BegleitendeKontrolle153a.bao_antragMuster with
      verbund := [BAO.BegleitendeKontrolle153a.bao_unternehmerMuster, BAO.BegleitendeKontrolle153a.bao_bestraft] }
    BAO.BegleitendeKontrolle153a.bao_voraussetzungen153b { a with tag := ⟨2026, 12, 31⟩ } = .nein ∧
    BAO.BegleitendeKontrolle153a.bao_voraussetzungen153b { a with tag := ⟨2027, 1, 1⟩ } = .ja := by decide

/-- § 99b (neu ab 2027): Zustellung an die vertretene Person; vorher gab es die Regel nicht. -/
theorem test_bao_99b_2027 :
    BAO.Zustellung97.zustellTagVertreten ⟨2026, 12, 31⟩ 100 (some 105) = none ∧
    BAO.Zustellung97.zustellTagVertreten ⟨2027, 1, 1⟩ 100 (some 105) = some 106 := by decide

/-- § 227 Abs 4 lit a ab 2027: Verweis auf § 99 Abs 4 und § 99b. -/
theorem test_abgeo_227_verweis_2027 :
    AbgEO.Vollstreckbarkeit.verweisLitA .bis2026 = [.p98abs2] ∧
    AbgEO.Vollstreckbarkeit.verweisLitA .ab2027 = [.p99abs4, .p99b] := by decide
/-- GSpG (BGBl I 128/2026), § 4 Abs 3: Die Tombolagrenze steigt am 29. 12. 2026 von 4 000 auf 10 000 Euro. -/
theorem test_gspg4_tombola :
    GSpG.Begriffe.tombolaGrenzeCent ⟨2026, 12, 28⟩ = 400000 ∧
    GSpG.Begriffe.tombolaGrenzeCent ⟨2026, 12, 29⟩ = 1000000 := by decide

/-- GSpG § 52 Abs 2 und 5: Online-Höchststrafe und Teilnehmerstrafe ab 29. 12. 2026. -/
theorem test_gspg52 :
    GSpG.Strafen.hoechststrafeOnlineEuro ⟨2026, 12, 28⟩ = 60000 ∧
    GSpG.Strafen.hoechststrafeOnlineEuro ⟨2026, 12, 29⟩ = 1000000 ∧
    GSpG.Strafen.teilnehmerHoechststrafe ⟨2026, 12, 28⟩ ⟨2026, 12, 28⟩ (.elektronischeLotterieOhneKonzession true) = some 7500 ∧
    GSpG.Strafen.teilnehmerHoechststrafe ⟨2026, 12, 28⟩ ⟨2026, 12, 29⟩ (.elektronischeLotterieOhneKonzession true) = none := by decide

/-- GSpG § 59 Abs 4: Der Vermittler haftet nach neuem Recht nicht mehr als solcher. -/
theorem test_gspg59_haftung :
    GSpG.Abgabenschuld.haftet ⟨2026, 12, 28⟩ true .vermittler = true ∧
    GSpG.Abgabenschuld.haftet ⟨2026, 12, 29⟩ true .vermittler = false := by decide

/-- GSpG § 57a: Ab Jänner 2027 mindern Boni und Freispiele den Einsatz nicht mehr wie bisher. -/
theorem test_gspg57a_boni :
    GSpG.Gluecksspielabgabe.einsatzCentNach 202612 ⟨1000, 400, false⟩ false 0 = 600 ∧
    GSpG.Gluecksspielabgabe.einsatzCentNach 202701 ⟨1000, 400, false⟩ false 0 = 1000 := by decide

/-- EAG § 73 Abs 1 (BGBl I 112/2026): Für 2027 gibt es keine Erneuerbaren-Förderpauschale. -/
theorem test_eag73_pauschale (ne : EAG.Foerdermittel.Netzebene) :
    EAG.Foerdermittel.pauschaleCent 2027 ne = some 0 := by
  simp [EAG.Foerdermittel.pauschaleCent]

/-- EAG § 10 Abs 2 und § 14 Abs 2: Zähler und Akontierung ab 2027. -/
theorem test_eag_marktpraemie_2027 :
    EAG.Marktpraemie.zaehlerOk ⟨2026, 12, 31⟩ false true false true = false ∧
    EAG.Marktpraemie.zaehlerOk ⟨2027, 1, 1⟩ false true false true = true ∧
    EAG.Marktpraemie.akontierungsbasis 2026 = .referenzmarktpreisVorjahr ∧
    EAG.Marktpraemie.akontierungsbasis 2027 = .referenzmarktpreisKalendermonat := by decide

/-- EAG § 56 neu und § 103 Abs 15 Z 2: Das neue Recht gilt für Förderverträge ab 2027. -/
theorem test_eag56_neu :
    EAG.Investitionszuschuss.neuesRecht ⟨2026, 12, 31⟩ = false ∧
    EAG.Investitionszuschuss.neuesRecht ⟨2027, 1, 1⟩ = true := by decide

/-- AlVG § 22 Abs 1 und 3 ab 2027 (BGBl I 62/2026): Korridorausnahme nur noch für Altfälle, ausländische Pension schließt ohne Schwelle aus. -/
theorem test_alvg22_2027 :
    AlVG.Pensionsleistungen.korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 1, 1⟩ false = .nein ∧
    AlVG.Pensionsleistungen.korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 1, 1⟩ true = .ja ∧
    AlVG.Pensionsleistungen.auslandsleistungSchliesstAus ⟨2026, 12, 31⟩ true false false 1 100000 = false ∧
    AlVG.Pensionsleistungen.auslandsleistungSchliesstAus ⟨2027, 1, 1⟩ true false false 1 100000 = true := by decide +kernel

/-- AMPFG § 11 Abs 7 (BGBl I 138/2026): Selbständige mit Viertel der Höchstbeitragsgrundlage zahlen 2027 bis 2030 4,43 vH. -/
theorem test_ampfg11_abs7 :
    AMPFG.Arbeitslosenversicherung.beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2027 202125 = 8954 ∧
    AMPFG.Arbeitslosenversicherung.beitragSelbstJahr ⟨2100, 2300, 2500⟩ 2031 202125 = 11925 := by decide

/-- AlVG § 39b Abs 6 (BGBl I 62/2026): Auch 2028 wird nicht valorisiert. -/
theorem test_alvg39b_2028 :
    AlVG.UebergangsgeldUmschulungsgeld.anpassungsfaktor 2028 1033 = 1000 ∧
    AlVG.UebergangsgeldUmschulungsgeld.anpassungsfaktor 2029 1033 = 1033 := by decide

/-- AlVG § 70 Abs 3 ab 2027: Befreiung im Beschwerdeverfahren vor dem Bundesverwaltungsgericht. -/
theorem test_alvg70_2027 :
    AlVG.Sonderregeln67bis70.befreiungImBeschwerdeverfahrenBVwG ⟨2026, 12, 31⟩ = .offen ∧
    AlVG.Sonderregeln67bis70.befreiungImBeschwerdeverfahrenBVwG ⟨2027, 1, 1⟩ = .ja := by decide

/-- AlVG § 21 Abs 3 ab 2027 (BGBl I 137/2026): feste Abzugssätze. -/
theorem test_alvg21_abzuege_2027 :
    AlVG.Arbeitslosengeld.nettoAbzugssaetze ⟨2026, 12, 31⟩ = none ∧
    AlVG.Arbeitslosengeld.nettoAbzugssaetze ⟨2027, 1, 1⟩ = some (295, 50, 50) := by decide

/-- AlVG § 1 Abs 2 lit e ab 2027: nicht mehr das Alter, sondern die Leistung schließt aus. -/
theorem test_alvg1_lite_2027 :
    AlVG.Versicherungspflicht.einbezogen ⟨2026, 12, 31⟩ true false true false .ja = .nein ∧
    AlVG.Versicherungspflicht.einbezogen ⟨2027, 1, 1⟩ true false true false .ja = .ja := by decide

/-- ASVG §§ 248c, 828 Abs 2 und 3: Den besonderen Höherversicherungsbetrag gibt es nur für Beitragszeiten vor 2027. -/
theorem test_asvg248c_2027 :
    ASVG.Hoeherversicherung248.gebuehrtBetrag ⟨2026, 12, 31⟩ true true true false = true ∧
    ASVG.Hoeherversicherung248.gebuehrtBetrag ⟨2027, 1, 1⟩ true true true false = false := by decide

/-- IG-L: Das alte Gesetz gilt bis 28. Dezember 2026. -/
theorem test_igl_ende :
    IGL.Grenzwerte.altesRechtGilt ⟨2026, 12, 28⟩ = true ∧ IGL.Grenzwerte.altesRechtGilt ⟨2026, 12, 29⟩ = false := by decide

/-- IG-L 2027 ab 29. Dezember 2026: Der Plug-in-Hybrid (mindestens 50 km elektrisch) war nach § 14 Abs 2 Z 5 alt vom Verbot ausgenommen, nach § 27 Abs 2 neu nicht; bei einer alten Verordnung ist es offen. -/
theorem test_igl_plugin :
    IGL.Fahrverbot.ausnahme14 .emobil = .ausgenommen ∧
    IGL2027.Massnahmen.ausgenommenFahrverbot .verordnung25 { IGL2027.Massnahmen.privatPkw with methanOderPluginHybrid := true } = .nein ∧
    IGL2027.Massnahmen.ausgenommenFahrverbot .altverordnung { IGL2027.Massnahmen.privatPkw with methanOderPluginHybrid := true } = .offen := by decide

/-- IG-L 2027: Die Höchststrafe für eine Anlage ohne Genehmigung steigt von 36 340 auf 41 200 Euro; am 28. Dezember 2026 rechnet das neue Modell nicht. -/
theorem test_igl2027_strafen :
    IGL.Strafen.Ziffer.z1.hoechststrafe = 3634000 ∧ IGL2027.Strafen.Tat.ohneGenehmigung.hoechststrafe = 4120000 ∧
    IGL2027.Strafen.beurteile ⟨2026, 12, 28⟩ .ohneGenehmigung .verordnung25 false false = .altesRecht ∧
    IGL2027.Strafen.beurteile ⟨2026, 12, 29⟩ .ohneGenehmigung .verordnung25 false false = .geldstrafeBis 4120000 := by decide

/-- IG-L 2027: Stickstoffdioxid-Alarmschwelle 200 statt 400 µg/m³; die Grenzwerte der neuen Tabellen gelten ab 2027. -/
theorem test_igl2027_alarm :
    IGL.Grenzwerte.Alarmstoff.stickstoffdioxid.alarmwert = 400 ∧ IGL2027.Grenzwerte.alarmschwelle .no2 = 200 ∧
    IGL2027.Grenzwerte.alarmUeberschritten .no2 [201, 201, 201] = true ∧
    IGL2027.Grenzwerte.jahrUeberschritten 2026 .pm10Tmw 99 99 false = none ∧
    IGL2027.Grenzwerte.jahrUeberschritten 2027 .pm10Tmw 26 26 false = some .ja := by decide
/-- ADBG 2027 (BGBl I 132/2026), Stichtag 1. 1. 2027: Überprüfung binnen 21 statt 28 Tagen. -/
theorem test_adbg_ueberpruefung :
    ADBG.Verfahren.begehrensfristTage .entscheidungOeadr ⟨2026, 12, 31⟩ = some 28 ∧
    ADBG.Verfahren.begehrensfristTage .entscheidungOeadr ⟨2027, 1, 1⟩ = some 21 := by decide

/-- ADBG 2027: Äußerung binnen zwei statt vier Wochen. -/
theorem test_adbg_aeusserung :
    ADBG.Verfahren.aeusserungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = Grundlagen.Wertung.Wertung.ja ∧
    ADBG.Verfahren.aeusserungRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = Grundlagen.Wertung.Wertung.nein := by decide +kernel

/-- ADBG 2027: erster Verfahrensschritt der Rechtskommission binnen 56 statt 42 Tagen. -/
theorem test_adbg_erster_schritt :
    ADBG.Verfahren.ersterSchrittRechtzeitig .rechtskommission ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ ≠
    ADBG.Verfahren.ersterSchrittRechtzeitig .rechtskommission ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ := by decide +kernel

/-- ADBG 2027: neue Ziffern, die eine Ausnahmegenehmigung als Verstoß ausschließt. -/
theorem test_adbg_ziffern :
    ADBG.Ausnahmegenehmigung.ausnahmeZiffern ⟨2026, 12, 31⟩ ≠
    ADBG.Ausnahmegenehmigung.ausnahmeZiffern ⟨2027, 1, 1⟩ := by decide

/-- ADBG 2027: Mannschaftstraining während der Sperre ab 2027 auch ohne Prognose. -/
theorem test_adbg_training :
    ADBG.Pflichten.trainingGestattungZulaessig true ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false Grundlagen.Wertung.Wertung.offen ≠
    ADBG.Pflichten.trainingGestattungZulaessig true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ ⟨2027, 11, 1⟩ false Grundlagen.Wertung.Wertung.offen := by decide +kernel

/-- ADBG 2027: Rückkehrmeldung im Basissegment entfällt. -/
theorem test_adbg_rueckkehr :
    ADBG.Pflichten.rueckkehrMeldungNoetig (some .basis) ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ = Grundlagen.Wertung.Wertung.ja ∧
    ADBG.Pflichten.rueckkehrMeldungNoetig (some .basis) ⟨2027, 1, 1⟩ ⟨2027, 9, 1⟩ = Grundlagen.Wertung.Wertung.nein := by decide

/-- ADBG 2027 § 28 Abs 2: Vorschriftswidrigkeit ab 2027 unerheblich. -/
theorem test_adbg_uebergang :
    ADBG.Uebergang.neuesRecht ⟨2026, 12, 31⟩ = false ∧ ADBG.Uebergang.neuesRecht ⟨2027, 1, 1⟩ = true := by decide

/-- Kärnten ab 2027 (LGBl. Nr. 96/2026): Photovoltaik nicht mehr mitteilungspflichtig; die Dachanlage ist nach dem EABG
    frei. -/
theorem test_kbo_photovoltaik_2027 :
    KBO.verfahrenAm ⟨2026, 12, 31⟩ (.photovoltaik ⟨Grundlagen.Bauen.kilowatt 8, true, 0, true⟩) Grundlagen.Bauen.Lage.hausgarten ≠
    KBO.verfahrenAm ⟨2027, 1, 1⟩ (.photovoltaik ⟨Grundlagen.Bauen.kilowatt 8, true, 0, true⟩) Grundlagen.Bauen.Lage.hausgarten ∧
    EABG.Verfahren.verfahren EABG.Verfahren.hausdach = .frei := by
  decide +kernel

/-- Kärnten ab 2027 (LGBl. Nr. 96/2026): das Notfallverfahren genügt beim Aufzug. -/
theorem test_kag_notfallverfahren :
    KtnAG.Verfahren.inverkehrbringenErfuellt ⟨2026, 12, 31⟩ false true ≠
    KtnAG.Verfahren.inverkehrbringenErfuellt ⟨2027, 1, 1⟩ false true := by decide +kernel

/-- Kärnten ab 2027 (LGBl. Nr. 87/2026): neue Fischerkartenabgabe. -/
theorem test_kfv_2027 : KtnFischG.jahresabgabeCent 2026 ≠ KtnFischG.jahresabgabeCent 2027 := by decide

/-- Stmk LGBl. Nr. 126/2026: § 24 Abs 9 GVBG, ohne Kündigung kein Ende bei Ablauf am 30. Dezember 2026, ab einem Beginn am
31. Dezember 2026 Ende mit dem Jahresablauf. -/
theorem test_stmk_gvbg_abs9 :
    StmkGVBG.Entgeltfortzahlung.endeAbs9 ⟨2025, 12, 31⟩ ⟨2026, 6, 1⟩ true false false false = some .keines ∧
    StmkGVBG.Entgeltfortzahlung.endeAbs9 ⟨2026, 12, 31⟩ ⟨2027, 6, 1⟩ true false false false
      = some (.mitAblauf ⟨2027, 12, 30⟩) := by decide +kernel

/-- Stmk LGBl. Nr. 126/2026: § 30b Abs 2 GVBG, Altersgrenze für die Betreuung nach Abs 1 Z 3. -/
theorem test_stmk_gvbg_30b :
    StmkGVBG.Freistellung.grundTraegt ⟨2026, 12, 30⟩
      { StmkGVBG.Freistellung.beispielFall with grund := .betreuungsausfall, alter := 18 } ≠
    StmkGVBG.Freistellung.grundTraegt ⟨2026, 12, 31⟩
      { StmkGVBG.Freistellung.beispielFall with grund := .betreuungsausfall, alter := 18 } := by decide +kernel

/-- Oö. LGBl. Nr. 100/2026: Mindestbeitrag zum Tourismus 2027. -/
theorem test_ooe_tourismus_2027 :
    TourismusAbg.Tourismusbeitrag.ooeBeitragJahr 2026 .a [(1, 100000)] = some 6900 ∧
    TourismusAbg.Tourismusbeitrag.ooeBeitragJahr 2027 .a [(1, 100000)] = some 7550 := by decide

/-- Tir. LGBl. Nr. 107/2026: Berichtsfrist des Patientenentschädigungsfonds, 30. September statt 30. Juni. -/
theorem test_tir_bericht :
    TirPatEG.Entschaedigung.berichtRechtzeitig ⟨2027, 1, 1⟩ 2025 ⟨2026, 7, 1⟩ = .nein ∧
    TirPatEG.Entschaedigung.berichtRechtzeitig ⟨2027, 1, 1⟩ 2026 ⟨2027, 7, 1⟩ = .ja := by decide +kernel

/-- EABG ab 2027: Keine der neun Bauordnungen antwortet mehr zur Photovoltaik; die Dachanlage ist frei. -/
theorem test_eabg_photovoltaik_laender_2027 :
    Bauordnung.verfahrenAm ⟨2026, 12, 31⟩ .steiermark Bauordnung.pv8 Grundlagen.Bauen.Lage.hausgarten ≠
    Bauordnung.verfahrenAm ⟨2027, 1, 1⟩ .steiermark Bauordnung.pv8 Grundlagen.Bauen.Lage.hausgarten ∧
    EABG.Verfahren.verfahren EABG.Verfahren.hausdach = .frei := by
  decide +kernel

/-- EABG ab 2027: Die Tiroler Solarfiktion (SOG) wird für Ansuchen ab 1. Jänner 2027 nicht mehr gerechnet. -/
theorem test_eabg_tirol_solarfiktion_2027 :
    TirOBG.Verfahren.solarfiktion ⟨⟨2026, 12, 31⟩, false, none, none⟩ 12000 12000 12000 false none ⟨2027, 6, 1⟩ ≠
    TirOBG.Verfahren.solarfiktion ⟨⟨2027, 1, 1⟩, false, none, none⟩ 12000 12000 12000 false none ⟨2027, 6, 1⟩ := by
  decide +kernel

/-- Oö. LGBl. Nr. 121/2026: Mahnklage über 5 000 Euro, 2026 beim Gemeindevorstand, 2027 beim Bürgermeister. -/
theorem test_ooe_gemo_mahnklage_2027 :
    OoeGO.Novelle2027.mahnklage 500000 ⟨2026, 12, 31⟩ = some .vorstand ∧
    OoeGO.Novelle2027.mahnklage 500000 ⟨2027, 1, 1⟩ = some .buergermeister := by decide +kernel

/-- Oö. LGBl. Nr. 121/2026: 16 von 24 Stimmen genügen erst 2027 zur Verleihung einer Ehrung. -/
theorem test_ooe_gemo_ehrung_2027 :
    OoeGO.Novelle2027.ehrungsbeschluss .verleihung ⟨2026, 12, 31⟩ 16 24 = some .nein ∧
    OoeGO.Novelle2027.ehrungsbeschluss .verleihung ⟨2027, 1, 1⟩ 16 24 = some .ja := by decide +kernel

/-- Oö. LGBl. Nr. 121/2026: Die elektronische Abstimmung im Gemeinderat ist erst seit 2027 zulässig. -/
theorem test_ooe_gemo_abstimmung_2027 :
    OoeGO.Novelle2027Verfahren.abstimmungsartZulaessig .technischeVorrichtung .ja .ja .ja .ja ⟨2026, 12, 31⟩ = some .nein ∧
    OoeGO.Novelle2027Verfahren.abstimmungsartZulaessig .technischeVorrichtung .ja .ja .ja .ja ⟨2027, 1, 1⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.Aenderungen
