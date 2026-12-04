import AustrianLawLean.ABGB.Erbrecht
import AustrianLawLean.ABGB.Schenkungsanrechnung

/-!
# Fall 7: Haus, zwei Söhne und das 100 000-€-Geschenk vor `N` Jahren

## Sachverhalt

Eine verwitwete Mutter hat zwei Söhne (**Sohn 1** und **Sohn 2**). Bei ihrem Tod hinterlässt sie
ein Haus samt Grundstück im Wert von **400 000 Euro** (`40 000 000` Cent). **`N` Jahre** vor ihrem
Tod hat sie **Sohn 1** bereits **100 000 Euro** (`10 000 000` Cent) geschenkt (normale Schenkung
aus dem Stammvermögen, kein laufendes Einkommen).

Die Kernfrage: **Für welche `N` ist die 100 000-€-Schenkung im Erbfall relevant — und wie viel
bekommt jeder Sohn in den verschiedenen Konstellationen?**

Der Fall arbeitet alle relevanten Fallunterscheidungen durch:

1. **Welche Rolle spielt `N` bei einer Schenkung an ein Kind (Sohn 1)?** (`N = 1`, `N = 5`,
   `N = 25` Jahre — samt VPI-Inflationsaufwertung nach § 755 Abs 1, § 788 ABGB).
2. **Kein Testament (gesetzliche Erbfolge, §§ 753, 755 ABGB):** Mit vs. ohne Anrechnungsverlangen
   von Sohn 2 bzw. Anrechnungserlass der Mutter.
3. **Testament zugunsten von Sohn 1 (Pflichtteil von Sohn 2, §§ 783, 785, 787 ABGB):** Wirkung
   der Hinzurechnung und warum ein Anrechnungserlass zugunsten von Sohn 1 (§ 785) den Anspruch
   von Sohn 2 *nicht* aushebelt.
4. **Gegenprobe — Schenkung an einen Dritten (Freund, Verein oder künftiger Ehepartner vor der
   Hochzeit, § 782 ABGB):** Hier greift die scharfe **2-Jahres-Grenze** (`N ≤ 2` vs. `N > 2` Jahre)
   samt OGH RS0133711 (Fruchtgenuss hindert Fristbeginn seit ErbRÄG 2015 nicht mehr) und OGH
   RS0135236 (umfassender Änderungsvorbehalt des Stifters schiebt Fristbeginn bis zum Tod auf).
5. **Ausnahmen (§ 784) & eigenes Geschenk von Sohn 2 (§ 787 Abs 2):** Laufende Einkünfte ohne
   Schmälerung des Stammvermögens vs. Abzug vom eigenen Pflichtteil.
6. **Extremfall — Haus (400 000 €) schon vor 15 Jahren an Sohn 1 verschenkt, Nachlass nur noch
   20 000 €:** Krasser Unterschied zwischen gesetzlicher Erbfolge (§ 755 Abs 2 Satz 2: keine
   Herausgabe!) und Pflichtteilsrecht (§ 789 Abs 1: persönliche Haftung des Geschenknehmers auf
   85 000 € Fehlbetrag!).

## Was der Fall zeigt

Der Fall verbindet `ABGB/Erbrecht.lean` mit `ABGB/Schenkungsanrechnung.lean` (§§ 752–755, 781–789
ABGB samt OGH RS0133335, RS0133712, RS0133711, RS0135236 und RS0012960) und räumt mit dem
weitverbreiteten Irrtum auf, dass eine Schenkung an ein Kind „nach zwei Jahren verjährt“ wäre:
Bei einem Kind gibt es **gar keine Jahresfrist `N`** — die 2-Jahres-Frist des § 782 ABGB gilt
ausschließlich für Nicht-Pflichtteilsberechtigte.

## Verwendete Normen

* ABGB §§ 752 (`NOR40193075`), 753 (`NOR40173047`), 755 (`NOR40173049`), 781 (`NOR40172995`),
  782 (`NOR40172996`), 783 (`NOR40172997`), 784 (`NOR40172998`), 785 (`NOR40172999`),
  787 (`NOR40173001`), 788 (`NOR40173002`), 789 (`NOR40173003`)
* OGH RS0133335 (`ECLI:AT:OGH0002:2020:RS0133335`), RS0133712 (`ECLI:AT:OGH0002:2021:RS0133712`),
  RS0133711 (`ECLI:AT:OGH0002:2021:RS0133711`), RS0135236 (`ECLI:AT:OGH0002:2024:RS0135236`),
  RS0012960 (`ECLI:AT:OGH0002:1992:RS0012960`)

## Nicht modelliert

* Schenkungen auf den Todesfall (§ 956 ABGB), Pflichtausstattung nach § 1220 ABGB und mehrere
  konkurrierende Geschenknehmer (§ 789 Abs 2 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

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
theorem sohn1_kein_zeitlimit_und_vpi_aufwertung (nJahre : Nat) :
    let s : SchenkungPflichtteil :=
      { empfaengerBeiSchenkungPflichtteilsberechtigt := true,
        empfaengerBeiTodPflichtteilsberechtigt := true,
        verlangenderDamalsBerechtigt782Abs2 := true,
        ausnahme784 := .keine,
        trotzAusnahmeVereinbart := false,
        opfer := ⟨12 * nJahre, false⟩,
        anrechnungErlassen785 := false }
    pruefeHinzurechnungPflichtteil s false = .hinzuzurechnenUnbefristet783 ∧
    aufgewerteterWertCent geschenk100kCent 1000 1200 (by omega) = 12000000 :=
  ⟨kind_schenkung_immer_unbefristet (12 * nJahre) false false, by decide⟩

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
        opfer := ⟨300, false⟩,
        anrechnungErlassen785 := true }
    let ptOhne := rechnePflichtteilMitSchenkung hausNachlassCent 0 0 0 Quote.viertel
    let ptMit := rechnePflichtteilMitSchenkung hausNachlassCent 0 geschenk100kCent 0 Quote.viertel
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
    * `N = 1` Jahr (`12 ≤ 24` Monate): hinzurechnungspflichtig → Pflichtteil Sohn 2 = **125 000 €**.
    * `N = 3` Jahre (`36 > 24` Monate): **verfristet** → Pflichtteil Sohn 2 nur **100 000 €** —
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
        opfer := ⟨12, false⟩,
        anrechnungErlassen785 := false }
    let s1Jahr := basis
    let s3Jahre := { basis with opfer := ⟨36, false⟩ }
    let s10JahreStiftung := { basis with opfer := ⟨120, true⟩ }
    let ptFuer (s : SchenkungPflichtteil) :=
      let g := if istHinzuzurechnen (pruefeHinzurechnungPflichtteil s false) then geschenk100kCent else 0
      (rechnePflichtteilMitSchenkung hausNachlassCent 0 g 0 Quote.viertel).geldpflichtteilCent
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
        opfer := ⟨12, false⟩,
        anrechnungErlassen785 := false }
    let ptSohn2Eigenes := rechnePflichtteilMitSchenkung hausNachlassCent 0 geschenk100kCent geschenk100kCent Quote.viertel
    pruefeHinzurechnungPflichtteil sAusEink false = .ausgenommen784 ∧
    ptSohn2Eigenes.erhoehterPflichtteilCent = 12500000 ∧
    ptSohn2Eigenes.geldpflichtteilCent = 2500000 := by
  decide

/-- Teil 6 (Extremfall Überempfang — Haus um 400 000 € schon vor 15 Jahren verschenkt, Nachlass
    nur noch 20 000 €):
    **Frage:** Die Mutter hat das 400 000-€-Haus schon 15 Jahre vor dem Tod an Sohn 1 verschenkt;
    im Nachlass sind nur noch 20 000 €. Muss Sohn 1 etwas an Sohn 2 zahlen?
    **Antwort:** Das hängt davon ab, ob gesetzliche Erbfolge (§ 755) oder Pflichtteilsrecht (§ 789)
    greift!
    * Bei **gesetzlicher Erbfolge (§ 755 Abs 2 Satz 2)**: Sohn 2 bekommt die 20 000 €, Sohn 1
      bekommt 0 € aus dem Nachlass, schuldet aber **keine Herausgabe** (0 €)!
    * Im **Pflichtteilsrecht (§ 789 Abs 1)**: Der erhöhte Pflichtteil von Sohn 2 beträgt
      `1/4 × (20 000 + 400 000) = 105 000 €`. Der Nachlass deckt 20 000 € — für die fehlenden
      **85 000 €** haftet Sohn 1 persönlich als Geschenknehmer (begrenzt durch die geschenkte
      Sache, § 789 Abs 3)! -/
theorem extremfall_haus_vorab_verschenkt_755_vs_789 :
    let g := rechneGesetzlichZweiKinder 2000000 40000000 true
    let p := rechnePflichtteilMitSchenkung 2000000 0 40000000 0 Quote.viertel
    g.auszahlungKind1Cent = 0 ∧
    g.auszahlungKind2Cent = 2000000 ∧
    g.herausgabeKind1Cent = 0 ∧
    p.erhoehterPflichtteilCent = 10500000 ∧
    p.ausNachlassCent = 2000000 ∧
    p.haftungGeschenknehmer789Cent = 8500000 :=
  ueberempfang_gesetzlich_vs_pflichtteil

end AustrianLawLean.Faelle.SchenkungVorDemTod
