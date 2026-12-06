import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.ABGB.Erbunwuerdigkeit
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Delikte

/-!
# Fall 1.3: „Grober Undank“, Familiendiebstahl und Enterbung im Erbrecht

## Sachverhalt

Ein verwitweter Vater hinterlässt einen Nachlass von **300 000 Euro** (`30 000 000` Cent) und
zwei Kinder: Tochter **Anna** und Sohn **Markus** (der selbst zwei Kinder, die Enkel **Tim** und
**Sofie**, hat). Zwei Jahre vor seinem Tod hatte der Vater Markus bereits eine Eigentumswohnung im
Wert von **200 000 Euro** geschenkt.

Danach kommt es zum Zerwürfnis. In der Praxis wird oft pauschal gefragt: *„Kann man Markus wegen
groben Undanks enterben?“* — tatsächlich spielen im österreichischen Recht drei verschiedene
Institute mit ganz unterschiedlichen Schwellen zusammen: **Schenkungswiderruf wegen groben Undanks**
(§§ 948, 949 ABGB), **gesetzliche Erbunwürdigkeit** (§§ 539–542 ABGB) und **testamentarische
Enterbung** (§§ 770–773 ABGB).

Der Fall spielt sechs Zuspitzungen exakt durch:

1. **Bloße Undankbarkeit:** Markus meldet sich selten, hilft nicht im Garten und redet abfällig
   (ohne strafbare Handlung und ohne gröbliche familienrechtliche Pflichtverletzung).
2. **Schwerer Familiendiebstahl (10 000 €):** Markus stiehlt dem Vater 10 000 € Bargeld
   (§ 128 Abs 1 Z 5 iVm § 166 Abs 1 StGB). Verliert er sein Erbrecht — und kann die geschenkte
   Wohnung widerrufen werden?
3. **Einfache vs. schwere Körperverletzung am Vater (§ 83 Abs 1 vs. § 84 Abs 4 StGB) und das
   Eintrittsrecht der Enkel (§ 542 ABGB):** Was passiert, wenn Markus erbunwürdig wird — erben
   dann seine eigenen Kinder Tim und Sofie trotzdem?
4. **Freiwilliger Rücktritt vom Versuch (§ 16 StGB, OGH RS0133137):** Markus versucht einen
   Diebstahl mit Waffe (§ 129 Abs 2 Z 2 StGB) beim Vater, bricht aber rechtzeitig aus freien Stücken ab.
5. **Testamentarische Enterbung & spätere mündliche Versöhnung (§ 773 Abs 1 vs. Abs 2 ABGB):**
   Der Vater enterbt Markus testamentarisch wegen § 770 Z 4 (schweres seelisches Leid), verzeiht ihm
   später mündlich, ändert aber das Testament nicht — einmal bei voller Testierfähigkeit, einmal
   nach Eintritt einer Demenz (Testierunfähigkeit).
6. **Enterbung in guter Absicht (§ 771 ABGB) vs. begründete Strafanzeige (OGH RS0014984):**
   Überschuldeter Lebensstil von Markus zugunsten der Enkel vs. berechtigte Strafanzeige gegen
   den Vater.

## Was der Fall zeigt

Der Fall verknüpft `ABGB/Erbrecht.lean`, `ABGB/Erbunwuerdigkeit.lean`, `StGB/AllgemeinerTeil.lean`
und `StGB/Delikte.lean` samt sechs OGH-Rechtssätzen (`RS0134679`, `RS0133137`, `RS0012838`,
`RS0014984`, `RS0079468`, `RS0079373`) und deckt mehrere hochgradig praxisrelevante Überraschungen
auf — allen voran, dass ein 10 000-€-Diebstahl des Sohnes am Vater wegen der Familienprivilegierung
des § 166 StGB **keine** Erbunwürdigkeit nach § 539 ABGB auslöst (OGH RS0134679), wohl aber den
Schenkungswiderruf wegen groben Undanks nach §§ 948, 949 ABGB ermöglicht.

## Verwendete Normen

* ABGB §§ 539 (`NOR40172824`), 540 (`NOR40172825`), 541 (`NOR40172826`), 542 (`NOR40172827`),
  732 (`NOR40172958`), 733 (`NOR40172959`), 758 (`NOR40193076`), 770 (`NOR40172983`),
  771 (`NOR40172984`), 772 (`NOR40172985`), 773 (`NOR40172986`), 948 (`NOR12018674`),
  949 (`NOR12018675`)
* StGB §§ 16 (`NOR12029557`), 83 (`NOR40217848`), 84 (`NOR40177255`), 128 (`NOR40177261`),
  129 (`NOR40177262`), 166 (`NOR40177266`)

## Nicht modelliert

* Schenkungsanrechnung auf den Pflichtteil (§§ 781–791 ABGB), 3-Jahres-Verjährung der
  Schenkungswiderrufsklage (§ 1487 ABGB, OGH RS0018928) und Pflichtteilsminderung (§ 776 ABGB,
  siehe Fall 1.2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.GroberUndankUndEnterbung

open ABGB.Erbrecht ABGB.Erbunwuerdigkeit StGB.AllgemeinerTeil StGB.Delikte

/-- Nachlasswert des Vaters in Cent: 300 000 Euro. -/
def nachlassVaterCent : Nat := 30000000

/-- Teil 1 (Bloße Undankbarkeit ohne strafbare Handlung):
    **Frage:** Markus meldet sich selten beim Vater und hilft nicht im Haushalt (keine strafbare
    Handlung, keine gröbliche familienrechtliche Pflichtverletzung). Kann der Vater ihm die
    geschenkte Wohnung wegen „groben Undanks“ wegnehmen oder ihn enterben?
    **Antwort:** Nein zu allem. „Grober Undank“ (§ 948 ABGB) verlangt zwingend eine strafrechtlich
    verfolgbare Verletzung an Leib, Ehre, Freiheit oder Vermögen (plus hinreichende Schwere und
    Kränkungsbewusstsein, OGH RS0079468, RS0079373); und ohne gesetzlichen Enterbungsgrund
    (§§ 770, 771 ABGB) bleibt Markus erbberechtigt (`1/2` = 150 000 €) und voll pflichtteilsberechtigt. -/
theorem blosser_undank_weder_widerruf_noch_enterbung :
    let undank : UndankSachverhalt :=
      { strafrechtlichVerfolgbareVerletzung948 := false,
        schwerGenugFuerEntziehung := false,
        bewusstseinKraenkung := true,
        verziehen := false,
        schenkerLebtNoch := true,
        nochInNaturOderWertVorhanden949 := true }
    let ent : EnterbungsSachverhalt :=
      { grund := .keiner,
        letztwilligeVerfuegungFormgueltig := true,
        grundUrsaechlich772Abs2 := true,
        widerrufen773Abs1 := false,
        verziehen := false,
        widerrufUnmoeglichWegenTestierunfaehigkeit := false }
    pruefeSchenkungswiderrufUndank undank = .keinGroberUndank ∧
    pruefeEnterbung ent = .keinEnterbungsgrund := by
  decide

/-- Teil 2 (Schwerer Familiendiebstahl 10 000 € — § 128 Abs 1 Z 5 iVm § 166 Abs 1 StGB,
    OGH RS0134679 und §§ 948, 949 ABGB):
    **Frage:** Markus stiehlt dem Vater 10 000 € Bargeld (ohne Waffe). Wird Markus dadurch
    erbunwürdig (§ 539 ABGB) — und was passiert mit der früher geschenkten Eigentumswohnung?
    **Antwort:** Überraschend: **Keine Erbunwürdigkeit nach § 539 ABGB**, wohl aber **Widerruf der
    geschenkten Wohnung wegen groben Undanks (§§ 948, 949 ABGB)**! Weil Markus Verwandter in
    gerader Linie ist, senkt § 166 Abs 1 StGB die Strafdrohung des schweren Diebstahls (§ 128 Abs 1
    Z 5: sonst bis 3 Jahre) auf höchstens **6 Monate** — damit ist die > 1-Jahres-Schwelle des
    § 539 ABGB nach OGH RS0134679 nicht erreicht. Für den Schenkungswiderruf (§ 948 ABGB) gilt die
    1-Jahres-Grenze dagegen nicht: selbst nach dem Tod des Vaters geht das Widerrufsrecht nach § 949
    ABGB auf die Erben des Vaters über (sofern der Vater nicht verziehen hat und noch etwas in Natur
    oder Wert vorhanden ist — zu beachten ist, dass Markus hier selbst Miterbe bleibt, das
    Widerrufsrecht also der Verlassenschaft bzw. Erbengemeinschaft zukommt).
    Hinweis zum Modell: Im `DiebstahlSachverhalt` ist `naherAngehoeriger := true` ehrlich gesetzt;
    dieses Feld wirkt in `pruefeDiebstahl` aber nur bei der Entwendung geringwertiger Sachen
    (§ 141 Abs 3 StGB, hier wegen 10 000 € nicht einschlägig), sodass die allgemeine
    Familienprivilegierung anschließend über `strafrahmenImFamilienkreis166` (§ 166 Abs 1 StGB)
    angewendet wird. -/
theorem familiendiebstahl_10000_erbunwuerdigkeit_vs_schenkungswiderruf :
    let diebstahl10k : DiebstahlSachverhalt :=
      { gewahrsamsbruch := true, bereicherungsvorsatz := true,
        sachenWerteCent := [1000000], sonstigeQualifikation128 := false,
        einbruch := .keinEinbruch, entwendungMotivUndGeringerWert := false,
        naherAngehoeriger := true, andererAngehoerigerInHausgemeinschaft := false,
        bodenerzeugnisGeringerWert := false }
    let basisRahmen :=
      match pruefeDiebstahl diebstahl10k with
      | .strafbar r => r
      | _ => .straflos
    let rahmen166 := strafrahmenImFamilienkreis166 basisRahmen true .naherAngehoeriger false
    let eu : ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true,
        tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true,
        versuch := .strafbarVollendet,
        effektiveStrafdrohung := rahmen166,
        vereitelungLetzterWille540 := false,
        schweresSeelischesLeid541 := false,
        groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false,
        verziehen := false }
    let undank : UndankSachverhalt :=
      { strafrechtlichVerfolgbareVerletzung948 := true,
        schwerGenugFuerEntziehung := true,
        bewusstseinKraenkung := true,
        verziehen := false,
        schenkerLebtNoch := false,
        nochInNaturOderWertVorhanden949 := true }
    basisRahmen = .freiheitsstrafeMonate 0 36 ∧
    rahmen166 = .freiheitsstrafeMonate 0 6 ∧
    pruefeErbunwuerdigkeit eu = .nichtErbunwuerdig ∧
    pruefeSchenkungswiderrufUndank undank = .widerrufbarDurchErben949 := by
  decide

/-- Teil 3 (Einfache vs. schwere Körperverletzung am Vater und echtes Eintrittsrecht der Enkel
    über `stammNachErbunwuerdigkeit` nach § 542 ABGB):
    **Frage:** Im Streit verletzt Markus den Vater vorsätzlich. Macht es für § 539 ABGB einen
    Unterschied, ob die Verletzung leicht (§ 83 Abs 1: 10 Tage) oder schwer (§ 84 Abs 4: 30 Tage)
    ist — und erben bei Erbunwürdigkeit des lebenden Markus seine Kinder Tim und Sofie trotzdem?
    **Antwort:** Ja zu beidem! Eine einfache Körperverletzung (§ 83 Abs 1: bis 1 Jahr = 12 Monate)
    reicht **nicht** für § 539 ABGB (Markus bleibt erbberechtigt und erhält 150 000 €, seine Kinder
    erhalten 0 €); eine schwere vorsätzliche Körperverletzung (§ 84 Abs 4: 6 Monate bis 5 Jahre —
    nach der im Modul begründeten Auslegung als vorsätzliches Grunddelikt iSd § 539) macht Markus
    dagegen **erbunwürdig**. Über `stammNachErbunwuerdigkeit` (§ 542 ABGB) fällt der lebende Markus
    auf 0 € und seine Kinder Tim und Sofie treten an seine Stelle (je `1/4` = **75 000 €**),
    während Anna ihre Hälfte (**150 000 €**) behält! -/
theorem kv_schwelle_und_enkel_eintrittsrecht :
    let kvLeicht : Koerperverletzung :=
      { schuld := .verletzungsvorsatz, gesundheitsschaedigungTage := 10, anSichSchwer := false,
        geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
        qualifikation84Abs5 := false, opferAngehoeriger := false,
        taeterGesundheitsberuf := false, groessereZahlMenschen := false }
    let kvSchwer := { kvLeicht with gesundheitsschaedigungTage := 30 }
    let euLeicht : ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true,
        tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true,
        versuch := .strafbarVollendet,
        effektiveStrafdrohung := strafrahmenKv kvLeicht,
        vereitelungLetzterWille540 := false,
        schweresSeelischesLeid541 := false,
        groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false,
        verziehen := false }
    let euSchwer := { euLeicht with effektiveStrafdrohung := strafrahmenKv kvSchwer }
    let erbfallMit (s : ErbunwuerdigkeitSachverhalt) : Erbfall :=
      { ehegatte := none,
        ersteLinie := [.lebend 1, stammNachErbunwuerdigkeit 2 [.lebend 20, .lebend 21] s],
        zweiteLinie := leereZweiteLinie,
        dritteLinie := leereDritteLinie,
        vierteLinie := leereVierteLinie,
        lebensgefaehrte := none }
    let vSchwer := gesetzlicheErbfolge (erbfallMit euSchwer)
    let vLeicht := gesetzlicheErbfolge (erbfallMit euLeicht)
    pruefeErbunwuerdigkeit euLeicht = .nichtErbunwuerdig ∧
    pruefeErbunwuerdigkeit euSchwer = .erbunwuerdig539 ∧
    (erbquoteVon (.verwandter 1) vSchwer).centAnteil nachlassVaterCent = 15000000 ∧
    (erbquoteVon (.verwandter 2) vSchwer).centAnteil nachlassVaterCent = 0 ∧
    (erbquoteVon (.verwandter 20) vSchwer).centAnteil nachlassVaterCent = 7500000 ∧
    (erbquoteVon (.verwandter 21) vSchwer).centAnteil nachlassVaterCent = 7500000 ∧
    (erbquoteVon (.verwandter 2) vLeicht).centAnteil nachlassVaterCent = 15000000 ∧
    (erbquoteVon (.verwandter 20) vLeicht).centAnteil nachlassVaterCent = 0 := by
  decide

/-- Teil 4 (Freiwilliger Rücktritt vom Versuch verhindert Erbunwürdigkeit — § 16 StGB &
    OGH RS0133137):
    **Frage:** Markus plant einen Diebstahl mit Waffe (§ 129 Abs 2 Z 2 StGB, von § 166 ausgenommen:
    6 Monate bis 5 Jahre) beim Vater, gibt die Ausführung aber aus freien Stücken rechtzeitig auf.
    Ist er dennoch erbunwürdig?
    **Antwort:** Nein. Weil der freiwillige Rücktritt (§ 16 StGB) die Versuchsstrafbarkeit aufhebt
    (`pruefeVersuch = .straflosRuecktritt`), steht er nach **OGH RS0133137** der Annahme von
    Erbunwürdigkeit nach § 539 ABGB entgegen. -/
theorem ruecktritt_vom_versuch_rettet_erbrecht :
    let versuch : VersuchsLage :=
      { vorsaetzlich := true, ausfuehrungsnah := true, vollendet := false,
        absolutUntauglich := false, fehlgeschlagen := false, freiwilligerRuecktritt := true }
    let eu : ErbunwuerdigkeitSachverhalt :=
      { tatGegenVerstorbenenOderNachlass := true,
        tatGegenNahenAngehoerigen541 := false,
        deliktNurVorsaetzlich := true,
        versuch := pruefeVersuch versuch,
        effektiveStrafdrohung := .freiheitsstrafeMonate 6 60,
        vereitelungLetzterWille540 := false,
        schweresSeelischesLeid541 := false,
        groeblichePflichtverletzungElternKind541 := false,
        verstorbenerKonnteNichtEnterben541 := false,
        verziehen := false }
    pruefeVersuch versuch = .straflosRuecktritt ∧
    pruefeErbunwuerdigkeit eu = .nichtErbunwuerdig := by
  decide

/-- Teil 5 (Testamentarische Enterbung & mündliche Versöhnung — Asymmetrie in § 773 Abs 1 vs. 2):
    **Frage:** Der Vater hat Markus wegen Zufügung schweren seelischen Leids (§ 770 Z 4 ABGB)
    formgültig testamentarisch enterbt. Ein Jahr später versöhnen sie sich mündlich, der Vater
    ändert aber das Testament nicht. Gilt die Enterbung noch?
    **Antwort:** Es kommt auf die **Testierfähigkeit** des Vaters an! War der Vater noch
    testierfähig und hätte das Testament widerrufen können, bleibt die Enterbung mangels Widerruf
    (§ 773 Abs 1 ABGB) **wirksam**. Konnte er sie hingegen wegen eingetretener Demenz
    (Testierunfähigkeit) nicht mehr widerrufen, macht die zu erkennen gegebene Verzeihung die
    Enterbung nach **§ 773 Abs 2 ABGB unwirksam**! -/
theorem enterbung_versoehnung_testierfaehig_vs_demenz :
    let e : EnterbungsSachverhalt :=
      { grund := .schweresSeelischesLeid770Z4,
        letztwilligeVerfuegungFormgueltig := true,
        grundUrsaechlich772Abs2 := true,
        widerrufen773Abs1 := false,
        verziehen := true,
        widerrufUnmoeglichWegenTestierunfaehigkeit := false }
    pruefeEnterbung e = .wirksamEnterbt770 ∧
    pruefeEnterbung { e with widerrufUnmoeglichWegenTestierunfaehigkeit := true } =
      .unwirksamVerzeihungBeiTestierunfaehigkeit773Abs2 :=
  verzeihung_enterbung_testierfaehig_vs_unfaehig

/-- Teil 6 (Enterbung in guter Absicht § 771 ABGB vs. begründete Strafanzeige OGH RS0014984):
    **Frage:** (a) Markus ist hoch verschuldet und verschwenderisch — kann der Vater ihm den
    Pflichtteil entziehen, damit die Gläubiger nicht zugreifen? (b) Was, wenn Markus den Vater
    wegen einer tatsächlich begangenen Straftat bei der Polizei anzeigt?
    **Antwort:** (a) Ja, aber nur **zugunsten von Markus' Kindern** (Tim und Sofie, Enterbung in
    guter Absicht nach § 771 ABGB) und nur per formgültiger letztwilliger Verfügung (OGH RS0012838).
    (b) Nein — die Erstattung einer **begründeten Strafanzeige** gegen den Erblasser ist nach
    **OGH RS0014984** niemals ein Enterbungsgrund! -/
theorem gute_absicht_771_vs_begruendete_strafanzeige :
    let eGut : EnterbungsSachverhalt :=
      { grund := .guteAbsicht771 true true,
        letztwilligeVerfuegungFormgueltig := true,
        grundUrsaechlich772Abs2 := true,
        widerrufen773Abs1 := false,
        verziehen := false,
        widerrufUnmoeglichWegenTestierunfaehigkeit := false }
    let eOhneTestament := { eGut with letztwilligeVerfuegungFormgueltig := false }
    let eAnzeige := { eGut with grund := .begruendeteStrafanzeige }
    pruefeEnterbung eGut = .wirksamEnterbtInGuterAbsicht771 ∧
    pruefeEnterbung eOhneTestament = .formunwirksamOhneLetztwilligeVerfuegung ∧
    pruefeEnterbung eAnzeige = .keinEnterbungsgrund := by
  decide

end AustrianLawLean.Faelle.GroberUndankUndEnterbung
