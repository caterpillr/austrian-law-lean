import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.ABGB.Schenkungsanrechnung

/-!
# Fall 1.4: Haus, zwei Söhne, das 100 000-€-Geschenk vor `N` Jahren & Fruchtgenuss

## Sachverhalt

Eine verwitwete Mutter hat zwei Söhne (**Sohn 1** und **Sohn 2**). Bei ihrem Tod hinterlässt sie
ein Haus samt Grundstück im Wert von **400 000 Euro** (`40 000 000` Cent). **`N` Jahre** vor ihrem
Tod hat sie **Sohn 1** bereits **100 000 Euro** (`10 000 000` Cent) geschenkt (normale Schenkung
aus dem Stammvermögen, kein laufendes Einkommen). In einer zusätzlichen Variante (Teil 7) überlässt
sie Sohn 1 stattdessen unentgeltlich den **vollen Fruchtgenuss** (§ 509 ABGB) an Haus und
Grundstück samt Vermietung.

Die Kernfragen: **Für welche `N` ist die 100 000-€-Schenkung im Erbfall relevant — wie viel
bekommt jeder Sohn in den verschiedenen Konstellationen — und zählt ein unentgeltlicher
Fruchtgenuss für Sohn 1 als Schenkung?**

Der Fall arbeitet alle relevanten Fallunterscheidungen durch:

1. **Welche Rolle spielt `N` bei einer Schenkung an ein Kind (Sohn 1)?** (`N = 1`, `N = 5`,
   `N = 25` Jahre — samt VPI-Inflationsaufwertung nach § 755 Abs 1, § 788 ABGB).
2. **Kein Testament (gesetzliche Erbfolge, §§ 753, 755 ABGB):** Mit vs. ohne Anrechnungsverlangen
   von Sohn 2 bzw. Anrechnungserlass der Mutter.
3. **Testament zugunsten von Sohn 1 (Pflichtteil von Sohn 2, §§ 783, 785, 787 ABGB):** Wirkung
   der Hinzurechnung und warum ein Anrechnungserlass zugunsten von Sohn 1 (§ 785) den Anspruch
   von Sohn 2 *nicht* aushebelt.
4. **Gegenprobe — Schenkung an einen Dritten (Freund, Verein oder als Anwendungsbeispiel von OGH
   RS0133335 ein erst später geheirateter Ehepartner, § 782 ABGB):** Hier greift die scharfe
   **2-Jahres-Grenze** (`N ≤ 2` vs. `N > 2` Jahre) samt OGH RS0133711 (vorbehaltener Fruchtgenuss
   hindert Fristbeginn seit ErbRÄG 2015 nicht mehr) und OGH RS0135236 (umfassender
   Änderungsvorbehalt des Stifters schiebt Fristbeginn bis zum Tod auf).
5. **Ausnahmen (§ 784) & eigenes Geschenk von Sohn 2 (§ 787 Abs 2):** Laufende Einkünfte ohne
   Schmälerung des Stammvermögens vs. Abzug vom eigenen Pflichtteil.
6. **Extremfall — Haus (400 000 €) schon vor 15 Jahren an Sohn 1 verschenkt, Nachlass nur noch
   20 000 €:** Warum § 755 Abs 2 Satz 2 („keine Herausgabe“) Sohn 1 *nicht* vor dem
   Pflichtteilsanspruch schützt (§ 758 Abs 3 iVm §§ 783, 789–791 ABGB) — und wie die
   Sachhaftung (§ 789 Abs 3), der unredliche Verlust (§ 790 Abs 1) und die
   Haftungsbeschränkung auf den eigenen Pflichtteilsüberschuss (§ 791 Abs 1) wirken.
7. **Unentgeltlicher Fruchtgenuss für Sohn 1 (§ 509, § 781 ABGB, OGH RS0143694 & RS0133516):**
   Warum die zu Lebzeiten der Mutter gezogenen Mieteinnahmen nach OGH RS0143694 (`2Ob162/25z`,
   20. Jänner 2026) **nicht** hinzugerechnet werden — ein *über den Tod der Mutter hinaus*
   fortbestehendes Fruchtgenussrecht aber mit dem kapitalisierten Wert der Restnutzungsdauer
   berücksichtigt wird.

## Was der Fall zeigt

Der Fall verbindet `ABGB/Erbrecht.lean` mit `ABGB/Schenkungsanrechnung.lean` (§§ 509, 752–755, 758,
781–785, 787–791 ABGB samt acht OGH-Rechtssätzen) und räumt mit drei verbreiteten Irrtümern auf:
Erstens gibt es bei Schenkungen an ein Kind **gar keine Jahresfrist `N`** (die 2-Jahres-Frist des
§ 782 gilt nur für Nicht-Pflichtteilsberechtigte). Zweitens schützt die Regel „keine Herausgabe“ in
§ 755 Abs 2 Satz 2 den beschenkten Sohn bei gesetzlicher Erbfolge **nicht** vor der
Pflichtteilsergänzung nach § 758 Abs 3 iVm § 789 (beide Wege führen zu 85 000 €, allerdings mit
Sachhaftung nach § 789 Abs 3). Drittens werden Mieteinnahmen aus einem unentgeltlichen
Fruchtgenuss zu Lebzeiten der Mutter nach OGH RS0143694 (`2Ob162/25z`, 2026) **nicht**
hinzugerechnet; pflichtteilsrelevant wird erst ein über den Tod hinaus fortbestehendes
Nutzungsrecht.

## Verwendete Normen

* ABGB §§ 509 (`NOR12018236`), 551 (`NOR40172833`), 752 (`NOR40193075`), 753 (`NOR40173047`),
  755 (`NOR40173049`), 758 (`NOR40193076`), 776 (`NOR40172990`), 781 (`NOR40172995`),
  782 (`NOR40172996`), 783 (`NOR40172997`), 784 (`NOR40172998`), 785 (`NOR40172999`),
  787 (`NOR40173001`), 788 (`NOR40173002`), 789 (`NOR40173003`), 790 (`NOR40173004`),
  791 (`NOR40173005`)
* OGH RS0133335 (`ECLI:AT:OGH0002:2020:RS0133335`), RS0133712 (`ECLI:AT:OGH0002:2021:RS0133712`),
  RS0133711 (`ECLI:AT:OGH0002:2021:RS0133711`), RS0135236 (`ECLI:AT:OGH0002:2024:RS0135236`),
  RS0012960 (`ECLI:AT:OGH0002:1992:RS0012960`), RS0143694 (`ECLI:AT:OGH0002:2026:RS0143694`),
  RS0133516 (`ECLI:AT:OGH0002:2021:RS0133516`), RS0133551 (`ECLI:AT:OGH0002:2021:RS0133551`)

## Nicht modelliert

* Schenkungen auf den Todesfall (§ 956 ABGB), Pflichtausstattung nach § 1220 ABGB, mehrere
  konkurrierende Geschenknehmer (§ 789 Abs 2 ABGB) sowie Stundung (§ 790 Abs 2 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.4: Haus, zwei Söhne, das 100 000-€-Geschenk vor `N` Jahren & Fruchtgenuss (ABGB §§ 509, 752–755, 758, 781–791) | `sohn1_kein_zeitlimit_und_vpi_aufwertung`, `gesetzliche_erbfolge_haus_und_geschenk`, `testament_sohn1_pflichtteil_sohn2_trotz_erlass785`, `dritter_zwei_jahres_grenze_alle_varianten`, `extremfall_haus_vorab_verschenkt_758_abs3_und_789`, `fruchtgenuss_sohn1_lebenszeit_vs_fortbestand`

namespace AustrianLawLean.Faelle.SchenkungVorDemTod

open ABGB.Erbrecht ABGB.Schenkungsanrechnung

/-- Nachlasswert (Haus + Grundstück) in Cent: 400 000 Euro. -/
def hausNachlassCent : Nat := 40000000

/-- Nominales Geschenk an Sohn 1 in Cent: 100 000 Euro. -/
def geschenk100kCent : Nat := 10000000

/-- Teil 1 (Welche `N` Jahre zählen bei einer Schenkung an Sohn 1 — und wie wirkt die Inflation?):
    **Frage:** Die Mutter hat Sohn 1 vor `N` Jahren 100 000 € geschenkt. Gibt es eine Jahresgrenze
    `N` (etwa 2, 5 oder 10 Jahre), ab der das Geschenk nicht mehr zählt?
    **Antwort:** Nein! Für eine Schenkung an ein pflichtteilsberechtigtes Kind (Sohn 1) gilt im
    Pflichtteilsrecht (§ 783 Abs 1 ABGB, OGH RS0133335) — und ebenso auf Verlangen des Bruders bei
    gesetzlicher Erbfolge (§ 753 ABGB) — **überhaupt keine Zeitgrenze**: egal ob `N = 1`, `N = 5`
    oder `N = 25` Jahre (oder jedes andere `N`), das Geschenk bleibt relevant. `N` wirkt sich aber
    über die **VPI-Aufwertung** (§ 755 Abs 1, § 788 ABGB) aus: Ist der Verbraucherpreisindex seit
    der Schenkung um 20 % gestiegen (z. B. von 100 auf 120), zählt das 100 000-€-Geschenk beim Tod
    mit **120 000 €**! -/
theorem sohn1_kein_zeitlimit_und_vpi_aufwertung (uebergang tod : AustrianLawLean.Grundlagen.Datum) :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨uebergang, tod, false⟩,
        anrechnungErlassen785 := false }
    pruefeHinzurechnungPflichtteil s false = .hinzuzurechnenUnbefristet783 ∧
    aufgewerteterWertCent geschenk100kCent 1000 1200 (by omega) = 12000000 :=
  ⟨kind_schenkung_immer_unbefristet uebergang tod false false, by decide⟩

/-- Teil 2 (Kein Testament — gesetzliche Erbfolge der beiden Söhne, §§ 753, 755 ABGB):
    **Frage:** Die Mutter stirbt ohne Testament (Haus 400 000 €, aufgewertetes Geschenk an Sohn 1:
    100 000 €). Wie viel bekommt jeder Sohn, wenn Sohn 2 Anrechnung verlangt — und was ändert ein
    Anrechnungserlass der Mutter?
    **Antwort:** Verlangt Sohn 2 Anrechnung (§ 753 ABGB), wird das Geschenk hinzugerechnet
    (500 000 € ÷ 2 = 250 000 € pro Sohn) und bei Sohn 1 abgezogen (§ 755 Abs 2): **Sohn 2 erhält
    250 000 €** aus dem Nachlass, **Sohn 1 erhält 150 000 €** (beide haben gesamt je 250 000 €).
    Bei 20 % VPI-Aufwertung (120 000 €) steigt Sohn 2 auf **260 000 €** und Sohn 1 sinkt auf
    **140 000 €**. Hat die Mutter die Anrechnung wirksam erlassen (§ 753), bleibt es bei je
    **200 000 €** aus dem Nachlass. -/
theorem gesetzliche_erbfolge_haus_und_geschenk :
    let mitAnr100 := rechneGesetzlichZweiKinder hausNachlassCent geschenk100kCent true
    let mitAnr120 := rechneGesetzlichZweiKinder hausNachlassCent 12000000 true
    let erlassen := rechneGesetzlichZweiKinder hausNachlassCent geschenk100kCent false
    mitAnr100.auszahlungKind1Cent = 15000000 ∧
    mitAnr100.auszahlungKind2Cent = 25000000 ∧
    mitAnr120.auszahlungKind1Cent = 14000000 ∧
    mitAnr120.auszahlungKind2Cent = 26000000 ∧
    erlassen.auszahlungKind1Cent = 20000000 ∧
    erlassen.auszahlungKind2Cent = 20000000 := by
  decide

/-- Teil 3 (Testament zugunsten von Sohn 1 — Pflichtteil von Sohn 2, §§ 783, 785, 787 ABGB):
    **Frage:** Die Mutter setzt Sohn 1 per Testament als Alleinerben für das 400 000-€-Haus ein und
    erlässt ihm die Anrechnung seiner früheren 100 000-€-Schenkung (§ 785 ABGB). Wie hoch ist der
    Pflichtteil von Sohn 2?
    **Antwort:** **125 000 €** (statt 100 000 € ohne Hinzurechnung)! Der Anrechnungserlass nach
    § 785 ABGB befreit nur Sohn 1 bei der Ermittlung *seines eigenen* Pflichtteils — **Sohn 2**
    kann die unbefristete Hinzurechnung nach § 783 Abs 1 ABGB trotzdem verlangen
    (`(400 000 + 100 000) × 1/4 = 125 000 €`, +25 000 € mehr)! -/
theorem testament_sohn1_pflichtteil_sohn2_trotz_erlass785 :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨⟨2002, 3, 10⟩, ⟨2027, 3, 10⟩, false⟩,
        anrechnungErlassen785 := true }
    let ptOhne := rechnePflichtteilMitSchenkung hausNachlassCent 0 0 0 Quote.viertel (some Quote.viertel) 0 false
    let ptMit := rechnePflichtteilMitSchenkung hausNachlassCent 0 geschenk100kCent 0 Quote.viertel
      (some Quote.viertel) geschenk100kCent false
    pruefeHinzurechnungPflichtteil s true = .befreitFuerEigenenPflichtteil785 ∧
    pruefeHinzurechnungPflichtteil s false = .hinzuzurechnenUnbefristet783 ∧
    ptOhne.geldpflichtteilCent = 10000000 ∧
    ptMit.geldpflichtteilCent = 12500000 := by
  decide

/-- Teil 4 (Wann zählt `N ≤ 2` Jahre wirklich? — Schenkung an einen Dritten nach § 782 ABGB samt
    OGH RS0133711 und RS0135236):
    **Frage:** Angenommen, die Mutter schenkte die 100 000 € nicht Sohn 1, sondern einem guten
    Freund (Nicht-Pflichtteilsberechtigter). Für welche `N` zählt das Geschenk beim Pflichtteil?
    **Antwort:** Hier gilt die scharfe **2-Jahres-Grenze** (§ 782 Abs 1 ABGB):
    * `N = 1` Jahr (Übergang 10. 3. 2026, Tod 10. 3. 2027): hinzurechnungspflichtig → Pflichtteil Sohn 2 = **125 000 €**.
    * `N = 3` Jahre (Übergang 10. 3. 2024): **verfristet** → Pflichtteil Sohn 2 nur **100 000 €** —
      und nach **OGH RS0133711** läuft diese 2-Jahres-Frist seit dem ErbRÄG 2015 auch dann ab, wenn
      sich die Mutter ein Fruchtgenussrecht vorbehalten hatte!
    * `N = 10` Jahre bei einer Privatstiftung mit alle Punkte umfassendem, vom Stifter allein
      auszuübendem **Änderungsvorbehalt** (**OGH RS0135236**): Das Vermögensopfer tritt erst mit
      dem Tod ein → **doch** hinzurechnungspflichtig (**125 000 €**)! -/
theorem dritter_zwei_jahres_grenze_alle_varianten :
    let basis : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := false,
        empfaengerBeiTodPflichtteilsberechtigt := false,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨⟨2026, 3, 10⟩, ⟨2027, 3, 10⟩, false⟩,
        anrechnungErlassen785 := false }
    let s1Jahr := basis
    let s3Jahre := { basis with opfer := ⟨⟨2024, 3, 10⟩, ⟨2027, 3, 10⟩, false⟩ }
    let s10JahreStiftung := { basis with opfer := ⟨⟨2017, 3, 10⟩, ⟨2027, 3, 10⟩, true⟩ }
    let ptFuer (s : SchenkungPflichtteil) :=
      let g := if istHinzuzurechnen (pruefeHinzurechnungPflichtteil s false) then geschenk100kCent else 0
      (rechnePflichtteilMitSchenkung hausNachlassCent 0 g 0 Quote.viertel none g false).geldpflichtteilCent
    pruefeHinzurechnungPflichtteil s1Jahr false = .hinzuzurechnenFristgerecht782 ∧
    pruefeHinzurechnungPflichtteil s3Jahre false = .verfristetUeberZweiJahre782 ∧
    pruefeHinzurechnungPflichtteil s10JahreStiftung false = .hinzuzurechnenFristgerecht782 ∧
    ptFuer s1Jahr = 12500000 ∧
    ptFuer s3Jahre = 10000000 ∧
    ptFuer s10JahreStiftung = 12500000 := by
  decide

/-- Teil 5 (Ausnahme § 784 ABGB & eigenes Geschenk von Sohn 2 nach § 787 Abs 2 ABGB):
    **Frage:** (a) Was ändert sich, wenn die 100 000 € aus laufenden Einkünften ohne Schmälerung
    des Stammvermögens geschenkt wurden? (b) Was, wenn umgekehrt Sohn 2 (der auf den Pflichtteil
    gesetzte Sohn) selbst die 100 000 € bekommen hat?
    **Antwort:** (a) Schenkungen aus laufenden Einkünften ohne Schmälerung des Stammvermögens sind
    nach **§ 784 ABGB** ausgenommen (weder hinzu- noch anzurechnen). (b) Hat Sohn 2 selbst die
    100 000 € erhalten, steigt sein Pflichtteil rechnerisch zwar auf 125 000 €, sein eigenes
    Geschenk wird aber nach **§ 787 Abs 2 ABGB** abgezogen → er erhält nur noch **25 000 €**! -/
theorem ausnahme784_und_eigenes_geschenk_sohn2 :
    let sAusEink : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .ausEinkuenftenOhneStammvermoegen,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨⟨2026, 3, 10⟩, ⟨2027, 3, 10⟩, false⟩,
        anrechnungErlassen785 := false }
    let ptSohn2Eigenes := rechnePflichtteilMitSchenkung hausNachlassCent 0 geschenk100kCent
      geschenk100kCent Quote.viertel (some Quote.viertel) geschenk100kCent false
    pruefeHinzurechnungPflichtteil sAusEink false = .ausgenommen784 ∧
    ptSohn2Eigenes.erhoehterPflichtteilCent = 12500000 ∧
    ptSohn2Eigenes.geldpflichtteilCent = 2500000 := by
  decide

/-- Teil 6 (Extremfall Überempfang — Haus um 400 000 € schon vor 15 Jahren verschenkt, Nachlass
    nur noch 20 000 € — samt Gegenfall Pflichtteils- und Erbverzicht nach § 551 ABGB):
    **Frage:** Die Mutter hat das 400 000-€-Haus schon 15 Jahre vor dem Tod an Sohn 1 verschenkt;
    im Nachlass sind nur noch 20 000 €. Schützt § 755 Abs 2 Satz 2 („keine Herausgabe“) Sohn 1
    bei gesetzlicher Erbfolge vor einer Zahlung an Sohn 2 — und was ändert ein Pflichtteilsverzicht,
    ein Erbverzicht (§ 551) oder eine Pflichtteilsminderung (§ 776)?
    **Antwort:** Das hängt vom erbrechtlichen Status von Sohn 2 ab:
    * **Volle Pflichtteilsberechtigung (`.berechtigt`):** § 755 Abs 2 Satz 2 schützt Sohn 1
      **nicht** vor dem Pflichtteilsanspruch! Zwar erhält Sohn 2 *aus der Erbteilung* nach § 755
      nur die 20 000 € (0 € Herausgabe aus § 755), aber nach **§ 758 Abs 3 ABGB** kann er sich auch
      als gesetzlicher Erbe auf seinen erhöhten Pflichtteil (`1/4 × 420 000 = 105 000 €`) stützen
      und von Sohn 1 die fehlenden **85 000 €** nach §§ 783, 789 verlangen — genau gleich wie bei
      Beschränkung auf den Pflichtteil durch Testament! Zahlt Sohn 1 nicht, haftet er im Normalfall
      **nur mit dem geschenkten Haus** (§ 789 Abs 3), mit seinem gesamten Vermögen erst bei
      unredlichem Verlust (§ 790 Abs 1), und höchstens bis zum Überschuss über seinen eigenen
      Pflichtteil (§ 791 Abs 1).
    * **Pflichtteilsverzicht (§ 551, `.pflichtteilsverzicht`):** Das gesetzliche Erbrecht bleibt,
      der Pflichtteil entfällt (§ 758 Abs 1) → Sohn 2 bekommt nur die **20 000 €** aus dem Nachlass,
      Sohn 1 zahlt **0 €** (hier schützt § 755 Abs 2 Satz 2 wirklich!).
    * **Erbverzicht (§ 551 Abs 2, `.erbverzicht`):** Umfasst im Zweifel auch den Pflichtteil →
      Sohn 2 erhält **0 €**.
    * **Pflichtteilsminderung (§ 776, `.gemindert776`):** Geminderter Pflichtteil `1/8 × 420 000 =
      52 500 €` → 20 000 € Nachlass + **32 500 €** Ergänzung von Sohn 1. -/
theorem extremfall_haus_vorab_verschenkt_758_abs3_und_789 :
    let eRedlich := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .berechtigt
    let eUnredlich := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true true .berechtigt
    let ePfv := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .pflichtteilsverzicht
    let eEv := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .erbverzicht
    let eGemindert := rechneGesetzlichMitPflichtteilsschutz 2000000 40000000 true false .gemindert776
    let pTestament := rechnePflichtteilMitSchenkung 2000000 0 40000000 0 Quote.viertel
      (some Quote.viertel) 40000000 false
    eRedlich.ausErbteilung755Cent = 2000000 ∧
    eRedlich.herausgabeAusErbteilung755Cent = 0 ∧
    eRedlich.pflichtteilsergaenzung758Abs3Cent = 8500000 ∧
    eRedlich.effektivGesamtKind2Cent = 10500000 ∧
    eRedlich.haftungsartKind1 = .sachhaftungMitGeschenk789Abs3 ∧
    eUnredlich.haftungsartKind1 = .gesamtesVermoegenBeiUnredlichemVerlust790 ∧
    pTestament.haftungGeschenknehmer789Cent = 8500000 ∧
    pTestament.haftungsart = .sachhaftungMitGeschenk789Abs3 ∧
    ePfv.effektivGesamtKind2Cent = 2000000 ∧
    ePfv.pflichtteilsergaenzung758Abs3Cent = 0 ∧
    ePfv.haftungsartKind1 = .keineHaftung ∧
    eEv.effektivGesamtKind2Cent = 0 ∧
    eGemindert.pflichtteilsergaenzung758Abs3Cent = 3250000 ∧
    eGemindert.effektivGesamtKind2Cent = 5250000 :=
  ueberempfang_758_abs3_und_sachhaftung_789_abs3

/-- Teil 7 (Unentgeltlicher Fruchtgenuss für Sohn 1 — Mieteinnahmen zu Lebzeiten vs. Fortbestand
    über den Tod hinaus, §§ 509, 781, 783, 787 ABGB + OGH RS0143694 & RS0133516):
    **Frage:** Die Mutter behält das Eigentum am 400 000-€-Haus, überlässt Sohn 1 aber unentgeltlich
    den vollen Fruchtgenuss (§ 509 ABGB), sodass Sohn 1 zehn Jahre lang vermietet und 120 000 €
    Nettomieten kassiert (Sohn 2 bekommt davon nichts). Zählt dieser Fruchtgenuss im Erbfall als
    Schenkung?
    **Antwort:** Das hängt scharf von **zwei Zeiträumen** ab:
    * **Die 120 000 € Mieteinnahmen zu Lebzeiten der Mutter zählen NICHT!** In Anwendung von
      **OGH RS0143694** (`2Ob162/25z`, 20. Jänner 2026 — der Rechtssatz spricht wörtlich von einem
      Nutzungsrecht „eines Dritten“) findet eine Hinzurechnung eines vom Erblasser eingeräumten
      Nutzungsrechts an einer in der Verlassenschaft verbliebenen (oder hinzuzurechnenden)
      Liegenschaft für den **der Lebenszeit des Erblassers entsprechenden Zeitraum nicht statt**.
      Endet der Fruchtgenuss mit dem Tod der Mutter, fällt das Haus unbelastet (400 000 €) in den
      Nachlass und Sohn 2 bekommt seinen Pflichtteil nur von 400 000 € (**100 000 €**, nicht von
      520 000 €).
    * **Läuft der Fruchtgenuss über den Tod der Mutter hinaus weiter** (z. B. lebenslanger
      Fruchtgenuss des Sohnes 1 mit kapitalisiertem Restwert von **160 000 €** ab dem Todestag):
      Das belastete Haus ist im Nachlass nur noch **240 000 €** wert (Anwendung von OGH RS0133516),
      aber der weiterlaufende Fruchtgenuss (160 000 €) wird als Folgerung aus dem weiten
      Schenkungsbegriff des § 781 Abs 2 Z 6 ABGB (OGH RS0133551) iVm § 783 ABGB hinzugerechnet →
      Bemessungsgrundlage wieder **400 000 €** → Sohn 2 erhält seinen Pflichtteil vom **vollen
      unbelasteten Haus** (**100 000 €** statt nur 60 000 €), und Sohn 1 muss sich die 160 000 €
      auf seinen eigenen Pflichtteil (100 000 €) anrechnen lassen (§ 787 Abs 2 → eigener
      Restpflichtteil **0 €**). -/
theorem fruchtgenuss_sohn1_lebenszeit_vs_fortbestand :
    let endetMitTod := bewerteFruchtgenussFuerPflichtteil ⟨hausNachlassCent, 12000000, false, 0⟩
    let laeuftFort := bewerteFruchtgenussFuerPflichtteil ⟨hausNachlassCent, 12000000, true, 16000000⟩
    let ptSohn2Fort := rechnePflichtteilMitSchenkung laeuftFort.nachlasswertHausCent 0
      laeuftFort.hinzurechnungRestnutzungAbTodCent 0 Quote.viertel (some Quote.viertel)
      laeuftFort.hinzurechnungRestnutzungAbTodCent false
    let ptSohn1Fort := rechnePflichtteilMitSchenkung laeuftFort.nachlasswertHausCent 0
      laeuftFort.hinzurechnungRestnutzungAbTodCent laeuftFort.hinzurechnungRestnutzungAbTodCent
      Quote.viertel (some Quote.viertel) laeuftFort.hinzurechnungRestnutzungAbTodCent false
    endetMitTod.hinzurechnungLebenszeitMietenCent = 0 ∧
    endetMitTod.nachlasswertHausCent = 40000000 ∧
    endetMitTod.bemessungsgrundlageCent = 40000000 ∧
    laeuftFort.hinzurechnungLebenszeitMietenCent = 0 ∧
    laeuftFort.nachlasswertHausCent = 24000000 ∧
    laeuftFort.hinzurechnungRestnutzungAbTodCent = 16000000 ∧
    laeuftFort.bemessungsgrundlageCent = 40000000 ∧
    ptSohn2Fort.geldpflichtteilCent = 10000000 ∧
    ptSohn1Fort.geldpflichtteilCent = 0 := by
  decide

end AustrianLawLean.Faelle.SchenkungVorDemTod
