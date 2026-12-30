import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Anteile
import AustrianLawLean.EStG.Vermietung
import AustrianLawLean.UStG.Vermietung
import AustrianLawLean.KStG.Koerperschaftsteuer
import AustrianLawLean.PSG.Privatstiftung
import AustrianLawLean.PSG.Grunderwerb

/-!
# Fall 5.4: Das Zinshaus in der Familien-GmbH

## Sachverhalt

Karin und Peter Berger (frei erfunden) besitzen ein Zinshaus in Wien mit acht Wohnungen und einem
Büro. Der Grundstückswert nach § 6 Abs 4 GrEStG beträgt 800 000 Euro, der gemeine Wert 1 000 000 Euro.
Ihre Tochter Lena (die ihre erste Wohnung in Fall 3.1 gekauft hat) und ihr Sohn Jonas sollen das Haus
einmal bekommen. Karin und Peter gründen deshalb Ende 2026 die „Berger Immobilien GmbH“, zwei
Gründer wie in Fall 5.2: 10 000 Euro Stammkapital, je 5 000 Euro Stammeinlage, je 2 500 Euro eingezahlt,
Notariatsakt. Im Jänner 2027 kauft die GmbH das Zinshaus von den beiden um 900 000 Euro; davon entfallen
nach einem Gutachten 600 000 Euro auf das Gebäude. Die acht Wohnungen bringen 60 000 Euro Miete im
Jahr (netto), das Büro, das an eine Steuerberatungs-GmbH (zum vollen Vorsteuerabzug berechtigt)
vermietet wird, 12 000 Euro (netto); für das Büro wird zur Umsatzsteuer optiert. Im Jahr 2027 lässt
die GmbH die Fassade sanieren; auf das Büro entfällt davon 3 000 Euro Vorsteuer. Im Jahr 2029
fallen 30 000 Euro Aufwand für Instandhaltung, Verwaltung und Zinsen an. Ab 2031 vermietet die GmbH
das Büro an eine Arztpraxis, die keinen Vorsteuerabzug hat.

Im Dezember 2028 übergeben Karin und Peter alle Anteile der GmbH je zur Hälfte an Lena und Jonas
(Schenkung).

Was kostet der Kauf an Grunderwerbsteuer, und wie viel wäre es gewesen, wenn Lena selbst vom Vater
gekauft hätte? Wie wird die GmbH besteuert, wie die Miete umsatzsteuerlich, was ist abzuschreiben? Wann
fällt bei der Übergabe der Anteile Grunderwerbsteuer an, wer schuldet sie, und wie viel? Was wäre, wenn
nur 70 Prozent übergeben und weitere 10 Prozent später folgten? Und in der Variante: Wenn Karin und Peter
das Haus (oder die Anteile) in eine Privatstiftung widmen statt an die Kinder zu übergeben?

## Was der Fall zeigt

Ein Zinshaus berührt neun Module aus sechs Gesetzen: GrEStG (Steuer, Anteile), EStG (Vermietung), UStG (Vermietung,
Steuersatz), KStG (Körperschaftsteuer), PSG (Privatstiftung, Grunderwerb) und GmbHG (Gründung).

* **Kauf durch die GmbH (`kauf_durch_gmbh`):** Die GmbH gehört nicht zum begünstigten Personenkreis
  (`GrEStG.Steuer`, § 7 Abs 1 Z 1 lit c): Der Kauf um 900 000 Euro über dem Grundstückswert ist
  entgeltlich und kostet 3,5 Prozent des Kaufpreises, 31 500 Euro. Hätte Lena selbst vom Vater
  gekauft, gälte der Erwerb als unentgeltlich und der Stufentarif vom Grundstückswert: 18 250 Euro.
  Die Gründung wie bei Nora und Selma ist in Ordnung.
* **Vermietung (`vermietung_umsatzsteuer`, `vermietung_ertragsteuer`):** Die Wohnungsmieten
  unterliegen 10 Prozent Umsatzsteuer (6 000 Euro im Jahr), das Büro mit Option 20 Prozent (2 400 Euro);
  ohne Option wäre das Büro steuerfrei und die Vorsteuer daraus verloren. Die GmbH hat nur Einkünfte aus
  Gewerbebetrieb (§ 7 Abs 3 KStG), keine aus Vermietung; die AfA richtet sich nach § 8 EStG
  (Wohnzwecke 1,5 Prozent, im ersten Jahr bis 4,5, im zweiten bis 3 Prozent): 27 000, 18 000 und
  9 000 Euro Höchstbetrag. 2029 ergibt das ein Einkommen von 33 000 Euro und 7 590 Euro
  Körperschaftsteuer (23 Prozent).
* **Berichtigung der Vorsteuer (`berichtigung_buero`):** Endet die Option 2031, ist die Vorsteuer für
  das Büro in den 19 Jahren nach der erstmaligen Verwendung (2027) jährlich zu einem Zwanzigstel
  zurückzuzahlen: 150 Euro je Jahr.
* **Anteile an die Kinder (`anteile_an_kinder`):** 100 Prozent der Anteile gehen auf neue Gesellschafter
  über: Gesellschafterwechsel nach § 1 Abs 3 Z 1 GrEStG. Eine Anteilsvereinigung (Z 2) liegt nicht vor,
  weil Lena und Jonas je nur 50 Prozent halten, es sei denn, sie bilden eine Erwerbergruppe (einheitliche
  Leitung). Steuerschuldner ist die GmbH, bei Erwerbergruppe der Erwerber (§ 9 Z 3). Die GmbH ist eine
  Immobiliengesellschaft; weil aber alle Gesellschafter vor und nach dem Vorgang dem begünstigten
  Personenkreis angehören (Annahme: Eltern und Kinder), wird vom Grundstückswert mit 0,5 Prozent
  besteuert: 4 000 Euro statt 35 000 Euro vom gemeinen Wert bei Fremden.
* **Etappen helfen nicht (`etappen_innerhalb_sieben_jahre`):** 70 Prozent im Jahr 2028 sind für sich
  steuerfrei, weitere 10 Prozent nach fünf Jahren (60 Monate) führen die Summe auf 80 Prozent binnen
  sieben Jahren und lösen Z 1 aus. Nach mehr als sieben Jahren (85 Monate) nicht.
* **Variante Privatstiftung (`variante_stiftung_haus`, `variante_stiftung_anteile`,
  `variante_stiftung_pflichten`):** Das Haus unentgeltlich an die Privatstiftung gewidmet kostet 18 250
  Euro Stufentarif und 28 000 Euro Stiftungseingangssteueräquivalent, 46 250 Euro, die Tochter zahlte
  18 250 Euro. Werden stattdessen die Anteile an die Stiftung übertragen, gehört die Stiftung nicht zum begünstigten
  Personenkreis: 3,5 Prozent vom gemeinen Wert, 35 000 Euro (ein mögliches Äquivalent nach § 7 Abs 2 ist
  offen), und die Stiftung schuldet als Erwerberin. Die Stiftungserklärung mit 800 000 Euro Vermögen
  ist vollständig; der Widerruf ist möglich, weil Karin und Peter natürliche Personen sind und ihn sich
  vorbehalten haben, wäre aber ausgeschlossen, wenn die GmbH Stifterin wäre; Karin und Peter als
  Begünstigte dürfen nicht in den Vorstand.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
GrEStG § 1 (`NOR40269926`), § 3 (`NOR40269927`), § 4 (`NOR40273537`), § 5 (`NOR12049301`), § 6
(`NOR40269929`), § 7 (`NOR40273538`), § 9 (`NOR40273543`), § 18 (`NOR40282691`); EStG § 8
(`NOR40225594`), § 16 (`NOR40274823`), § 28 (`NOR40261067`), § 124b (`NOR40280839`); KStG § 7
(`NOR40254334`; ab 1. Jänner 2027 `NOR40282424`), § 22 (`NOR40269396`), § 24 (`NOR40269397`); UStG § 6 (`NOR40273856`), § 10
(`NOR40278068`), § 12 (`NOR40263528`); PSG § 1 (`NOR40070515`), § 3 (`NOR12037009`), § 4
(`NOR40022047`), § 5 (`NOR40217654`), § 7 (`NOR12037013`), § 9 (`NOR12037015`), § 10
(`NOR12037016`), § 15 (`NOR40124537`), § 33 (`NOR12037039`), § 34 (`NOR12037040`), § 35
(`NOR40119948`); GmbHG § 4 (`NOR40208405`), § 6 (`NOR40258368`), § 6a (`NOR40098230`), § 10
(`NOR40258370`).

## Nicht modelliert

* Die Einbringung des Hauses in die GmbH nach dem Umgründungssteuergesetz (stattdessen der Kauf);
  Grundbuchseintragung und Eintragungsgebühr (siehe Fall 3.1), Notarkosten, Immobilienertragsteuer der
  Verkäufer (siehe `EStG.Immobilienertragsteuer`, 30 Prozent auf den Veräußerungsgewinn), Grundsteuer.
* Dass Eltern und Kinder alle zum „Personenkreis des § 26a Abs 1 Z 1 GGG“ gehören, wird angenommen
  (`Anteile.Vorgang.alleAngehoerige`); die Schenkungsmeldung. Ob Lena und Jonas eine Erwerbergruppe
  bilden, ist offen (beide Fälle gerechnet).
* Gemischt genutzte Gebäude bei der AfA (hier: Wohnzwecke, 1,5 Prozent), Mindestkörperschaftsteuer, Kapitalertragsteuer
  auf Ausschüttungen, Kommunalsteuer; die Stiftungs-Körperschaftsteuer (Zwischenbesteuerung), die
  Frage, ob die Vermietung des Hauses durch die Privatstiftung mit § 1 Abs 2 PSG vereinbar ist, und
  das Stiftungseingangssteueräquivalent bei Widmung von Anteilen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 5.4: Das Zinshaus in der Familien-GmbH (GrEStG, EStG, UStG, KStG, PSG, GmbHG) | `kauf_durch_gmbh`, `anteile_an_kinder`, `etappen_innerhalb_sieben_jahre`, `variante_stiftung_haus`

namespace AustrianLawLean.Faelle.Zinshaus

open GrEStG PSG

/-- Das Zinshaus: Grundstückswert 800 000 Euro, gemeiner Wert 1 000 000 Euro, die GmbH vermietet nur
    (Vermögen und Einkünfte zu 100 Prozent aus Grundstücken). -/
def gmbh : Anteile.Gesellschaft := ⟨1000, 1000, .offen⟩

/-- Der Vorgang nach § 1 Abs 3 bei Fremden: Grundstückswert und gemeiner Wert wie im Sachverhalt. -/
def vorgangFremde : Anteile.Vorgang := ⟨80000000, 100000000, gmbh, false⟩

/-- Teil 1: Der Kauf durch die GmbH um 900 000 Euro (Grundstückswert 800 000 Euro) ist entgeltlich und
    kostet 3,5 Prozent von 900 000 Euro: 31 500 Euro. Käme Lena als Tochter statt der GmbH, wäre der
    Erwerb unentgeltlich: 18 250 Euro (Stufentarif vom Grundstückswert). Die Gründung der GmbH wie in
    Fall 5.2 ist in Ordnung. -/
theorem kauf_durch_gmbh :
    let kauf : Steuer.Erwerb := { gegenleistung := 90000000, grundstueckswert := 80000000,
                                  verhaeltnis := .sonstige }
    Steuer.einstufung kauf = .entgeltlich ∧ Steuer.steuer kauf ⟨2026, 3, 1⟩ = some 3150000 ∧
    Steuer.einstufung { kauf with verhaeltnis := .geradeLinie } = .unentgeltlich ∧
    Steuer.steuer { kauf with verhaeltnis := .geradeLinie } ⟨2026, 3, 1⟩ = some 1825000 ∧
    GmbHG.Gruendung.befund GmbHG.Gruendung.mindestStammeinlage GmbHG.Gruendung.beispielVertrag
      = .tauglich := by
  decide

/-- Teil 2a: Umsatzsteuer. Die Wohnungsmieten (60 000 Euro netto) sind steuerpflichtig mit 10 Prozent,
    6 000 Euro im Jahr, und berechtigen zum Vorsteuerabzug; ein Verzicht ist dort weder nötig noch
    zulässig. Das Büro (12 000 Euro netto): Mit Option an die zum vollen Vorsteuerabzug berechtigte
    Steuerberatungs-GmbH 20 Prozent, 2 400 Euro, mit Vorsteuerabzug; ohne Option steuerfrei ohne
    Vorsteuerabzug. Für die Arztpraxis (nicht berechtigt) ist die Option unzulässig. -/
theorem vermietung_umsatzsteuer :
    UStG.Vermietung.behandlung .wohnzwecke true true = .steuerpflichtig .zehn ∧
    UStG.Vermietung.optionZulaessig .wohnzwecke true = false ∧
    UStG.Steuersatz.steuer .zehn 6000000 = 600000 ∧
    UStG.Vermietung.vorsteuerabzug (UStG.Vermietung.behandlung .wohnzwecke false true) = true ∧
    UStG.Vermietung.behandlung .geschaeftsraum true true = .steuerpflichtig .normal ∧
    UStG.Steuersatz.steuer .normal 1200000 = 240000 ∧
    UStG.Vermietung.vorsteuerabzug (UStG.Vermietung.behandlung .geschaeftsraum true true) = true ∧
    UStG.Vermietung.behandlung .geschaeftsraum false true = .steuerfrei ∧
    UStG.Vermietung.vorsteuerabzug (UStG.Vermietung.behandlung .geschaeftsraum false true) = false ∧
    UStG.Vermietung.optionZulaessig .geschaeftsraum false = false := by
  decide

/-- Teil 2b: Ertragsteuer. Die GmbH hat Einkünfte aus Gewerbebetrieb (§ 7 Abs 3 KStG). Die AfA für das
    Gebäude (600 000 Euro, Betriebsvermögen, Wohnzwecke) beträgt höchstens 27 000 Euro im ersten, 18 000
    Euro im zweiten und 9 000 Euro ab dem dritten Jahr. 2029 (drittes Jahr): Miete 72 000 Euro minus AfA
    9 000 Euro minus 30 000 Euro Aufwand = 33 000 Euro Einkommen, 23 Prozent Körperschaftsteuer
    7 590 Euro. Bei gewerblicher Nutzung des Gebäudes (nicht Wohnzwecke) wären es 2,5 Prozent. -/
theorem vermietung_ertragsteuer :
    EStG.Vermietung.einkunftsart true true = .gewerbebetrieb ∧
    EStG.Vermietung.afaHoechstbetrag true (.betriebsvermoegen true) 60000000 1 = 2700000 ∧
    EStG.Vermietung.afaHoechstbetrag true (.betriebsvermoegen true) 60000000 2 = 1800000 ∧
    EStG.Vermietung.afaHoechstbetrag true (.betriebsvermoegen true) 60000000 3 = 900000 ∧
    EStG.Vermietung.afaHoechstbetrag true (.betriebsvermoegen false) 60000000 3 = 1500000 ∧
    KStG.Koerperschaftsteuer.satz 2029 = some 23 ∧
    KStG.Koerperschaftsteuer.einkommen 7200000 (900000 + 3000000) = 3300000 ∧
    KStG.Koerperschaftsteuer.steuer 23 3300000 = 759000 := by
  decide

/-- Teil 2c: Die Option für das Büro endet 2031 (die Arztpraxis ist nicht zum Vorsteuerabzug berechtigt).
    Das ist eine Änderung der Verhältnisse im vierten Jahr nach der erstmaligen Verwendung (2027): Ein
    Zwanzigstel der Büro-Vorsteuer von 3 000 Euro, 150 Euro, ist zurückzuzahlen. Im Jahr der
    erstmaligen Verwendung selbst (2027) und nach 2046 gäbe es keine Berichtigung. -/
theorem berichtigung_buero :
    UStG.Vermietung.optionZulaessig .geschaeftsraum false = false ∧
    UStG.Vermietung.berichtigung 300000 2027 2031 true false = -15000 ∧
    UStG.Vermietung.berichtigung 300000 2027 2027 true false = 0 ∧
    UStG.Vermietung.berichtigung 300000 2027 2047 true false = 0 := by
  decide

/-- Teil 3: Die Übergabe aller Anteile je zur Hälfte an Lena und Jonas. Gesellschafterwechsel (Z 1):
    100 Prozent der Anteile gehen auf neue Gesellschafter über. Anteilsvereinigung (Z 2): nur bei
    Erwerbergruppe, sonst nicht (je 50 Prozent). Steuerschuldner: die GmbH (§ 9 Z 3 lit b), bei
    Erwerbergruppe der Erwerber. Die GmbH ist eine Immobiliengesellschaft. Gehören alle Gesellschafter
    dem begünstigten Personenkreis an: 0,5 Prozent vom Grundstückswert, 4 000 Euro; sonst wären es 3,5
    Prozent vom gemeinen Wert, 35 000 Euro. -/
theorem anteile_an_kinder :
    Anteile.immobiliengesellschaft gmbh = .ja ∧
    Anteile.z1 true 0 [⟨0, 500, false⟩, ⟨0, 500, false⟩] = true ∧
    Anteile.z2 true 0 [500, 500] false = false ∧
    Anteile.tatbestand true false = .gesellschafterwechsel ∧
    Anteile.schuldner true false ⟨2028, 12, 1⟩ = some .gesellschaft ∧
    Anteile.z2 true 0 [500, 500] true = true ∧
    Anteile.schuldner true true ⟨2028, 12, 1⟩ = some .erwerberDerVereinigung ∧
    Anteile.steuer { vorgangFremde with alleAngehoerige := true } ⟨2028, 12, 1⟩ = some 400000 ∧
    Anteile.steuer vorgangFremde ⟨2028, 12, 1⟩ = some 3500000 := by
  decide

/-- Teil 3, Etappen: 70 Prozent im Dezember 2028 (Monat 0) lösen keine Steuer aus, weitere 10 Prozent
    60 Monate später führen die Summe der Übergänge binnen sieben Jahren auf 80 Prozent (Z 1); 85
    Monate später nicht. -/
theorem etappen_innerhalb_sieben_jahre :
    Anteile.z1 true 0 [⟨0, 700, false⟩] = false ∧
    Anteile.z1 true 0 [⟨0, 700, false⟩, ⟨60, 100, false⟩] = true ∧
    Anteile.z1 true 0 [⟨0, 700, false⟩, ⟨85, 100, false⟩] = false := by
  decide

/-- Teil 4a: Das Haus unentgeltlich an die Privatstiftung gewidmet: Stufentarif 18 250 Euro plus
    Stiftungseingangssteueräquivalent 28 000 Euro, zusammen 46 250 Euro. Dieselbe Widmung an die
    Tochter: 18 250 Euro. -/
theorem variante_stiftung_haus :
    let haus : Steuer.Erwerb := { gegenleistung := 0, grundstueckswert := 80000000,
                                  verhaeltnis := .sonstige }
    let t : Grundlagen.Datum := ⟨2026, 3, 1⟩
    Grunderwerb.steuerStiftung haus false t t = some 4625000 ∧
    Steuer.steuer { haus with verhaeltnis := .geradeLinie } t = some 1825000 := by
  decide

/-- Teil 4b: Die Anteile statt des Hauses an die Privatstiftung: Gesellschafterwechsel (Z 1) und
    zugleich Anteilsvereinigung (Z 2); Steuerschuldnerin ist die Stiftung. Die Stiftung gehört nicht
    zum begünstigten Personenkreis (juristische Person), die Familienausnahme greift nicht: 3,5 Prozent
    vom gemeinen Wert, 35 000 Euro (ein möglicher Zuschlag nach § 7 Abs 2 GrEStG ist nicht modelliert). -/
theorem variante_stiftung_anteile :
    Anteile.z1 true 0 [⟨0, 1000, false⟩] = true ∧ Anteile.z2 true 0 [1000] false = true ∧
    Anteile.schuldner true true ⟨2028, 12, 1⟩ = some .erwerberDerVereinigung ∧
    Anteile.steuer vorgangFremde ⟨2028, 12, 1⟩ = some 3500000 ∧
    Anteile.steuer { vorgangFremde with alleAngehoerige := true } ⟨2028, 12, 1⟩ = some 400000 := by
  decide

/-- Teil 4c: Die Stiftungserklärung (800 000 Euro Vermögen, Zweck, Begünstigte Karin und Peter, Name und
    Sitz, Stifterangaben, unbestimmte Dauer, Urkunde) ist vollständig; mit nur 60 000 Euro fehlt das
    Mindestvermögen. Als natürliche Personen mit Widerrufsvorbehalt können Karin und Peter (gemeinsam)
    die entstandene Stiftung widerrufen, ohne Vorbehalt nicht; eine GmbH als Stifterin nie. Karin und
    Peter als Begünstigte dürfen nicht im Vorstand sein; drei unabhängige Mitglieder, zwei davon in der
    EU oder im EWR, genügen. -/
theorem variante_stiftung_pflichten :
    let erkl : Privatstiftung.Erklaerung := ⟨some 80000000, true, false, true, true, true, true, true⟩
    Privatstiftung.vollstaendig erkl = true ∧
    Privatstiftung.fehlt { erkl with widmung := some 6000000 } = [.mindestvermoegen] ∧
    Privatstiftung.widerrufZulaessig ⟨true, true, false, false, false, true⟩ = true ∧
    Privatstiftung.widerrufZulaessig ⟨true, false, false, false, false, true⟩ = false ∧
    Privatstiftung.widerrufZulaessig ⟨true, true, true, false, false, true⟩ = false ∧
    Privatstiftung.ausuebungOk 2 2 false = true ∧ Privatstiftung.ausuebungOk 2 1 false = false ∧
    Privatstiftung.vorstandOk [⟨true, false, false⟩, ⟨true, false, false⟩, ⟨false, false, false⟩]
      = true ∧
    Privatstiftung.vorstandOk [⟨true, true, false⟩, ⟨true, false, false⟩, ⟨true, false, false⟩]
      = false := by
  decide

end AustrianLawLean.Faelle.Zinshaus
