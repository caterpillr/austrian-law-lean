import AustrianLawLean.KSchG.GemischterZweck

/-!
# Huber 2018: Die Argumentation des Aufsatzes „Dual-Use-Verträge“

Untersuchungsgegenstand (AGENTS.md Abschnitt 4 Punkt 9): Katharina Huber, Dual-Use-Verträge: Überlegungen
zum Verbraucherbegriff und zur rechtsaktübergreifenden Auslegung, Austrian Law Journal (ALJ) 2018, 89–113
(Jg 5, Heft 2), DOI 10.25364/01.5:2018.2.2, Volltext
<https://unipub.uni-graz.at/alj/download/pdf/3310537> (abgerufen am 6. 12. 2026). **Lizenz:** Der Kopf des
PDF nennt „(CC-BY) 3.0 license“, die Titelaufnahme (Landingpage) bei uniPUB Graz „Creative Commons
Namensnennung 4.0 International Lizenz“; die beiden Angaben stimmen nicht überein, beide Lizenzen erlauben die
Nachnutzung mit Namensnennung. Der Aufsatz ist **Gegenstand der Untersuchung, nie Beleg**: Dieses Modul
importiert das Rechtsmodell `KSchG.GemischterZweck`, nie umgekehrt, und keine Rechtsaussage im Modell stützt
sich auf den Aufsatz. Zitate aus dem Aufsatz sind kurz, wörtlich und mit Seitenzahl (S. 89 bis 113,
Zählung der Fundstellenzeile).

## Was die Formalisierung prüfen kann und was nicht

Auslegungsargumente (Wortlaut, Geschichte, Systematik, Zweck) sind keine Logik. Ob ein Erwägungsgrund
beachtlich ist, ob zwei Richtlinien kohärent sind, ob eine Typisierung der Unterlegenheit trägt, sind
Auslegungsergebnisse, über die man streiten kann; die Formalisierung nimmt sie deshalb als **Annahmen**
(Felder von `Welt`, jeweils mit Seite und kurzem Zitat) und prüft nur, was daraus **folgt**. Ihre
Schlussregeln (`R_…`) sind meine Lesart des Aufsatzes und stehen ebenso mit Seite und Zitat da; wo der
Aufsatz „spricht dafür“, „kann“ oder „scheint“ sagt, steht das im Docstring. Prüfbar sind:

1. welche Folgerung aus welchen Annahmen und Regeln folgt (jeder Satz nimmt genau die nötigen
   Voraussetzungen; ein überflüssiger Parameter würde den Unused-Variable-Linter und damit `--wfail`
   auslösen),
2. ob eine Annahme für einen Schluss nötig ist (Gegenmodelle `…_noetig`, `…_scheitert`),
3. ob der Aufsatz für sich widerspruchsfrei ist (`praemissen_erfuellbar`),
4. was Hubers Ergebnis im Rechtsmodell `KSchG.GemischterZweck` bedeutet (Teil 2).

Nicht prüfbar sind, ob die Annahmen **wahr** sind, ob der Aufsatz **überzeugt**, ob das **Unionsrecht** die
Überwiegensregel verlangt (der Aufsatz selbst sagt: der EuGH ist zuständig) und die Gewichtung der
Argumente gegeneinander.

## Aufbau und Zuordnung Aufsatz → Lean

| Aufsatz | Lean |
|---|---|
| IV.A.1 Wortlaut, Geschichte (S. 93 f) | `Welt.wortlautLegtGewichtungFest`, `Welt.historieErzwingtAusschliesslichkeit` |
| IV.A.2.a Gruber/Bay Wa (S. 94 f) | `R_gruber`, `gruber_nicht_per_se` |
| IV.A.2.b VRRL, Erwägungsgrund 17 (S. 95 bis 106) | `R_erwGr`, `R_kohaerenz`, `R_gleicheBegriffe`, `systematik_spricht_fuer_ueberwiegen` |
| IV.A.3 Zweck (S. 106 f) | `R_telos`, `telos_spricht_fuer_ueberwiegen` |
| IV.A.4 Zwischenfazit (S. 107 f) | `R_guteGruende`, `gute_gruende_aus_systematik`, `gute_gruende_aus_teleologie` |
| IV.B.1 richtlinienkonforme Auslegung (S. 108 f) | `R_vorrang`, `kschg_bedingt`, `kschg_unbedingt` |
| IV.B.2 autonom-nationales Recht (S. 109 f) | `autonom_national_ist_ausschliesslichkeit`, `mittellosung_nicht_festgelegt` |
| IV.B.3 § 344 UGB (S. 110 bis 112) | `R_344`, `K_344`, `huber_praemissen_unvertraeglich_mit_344` |
| IV, Schluss: Fertigparkett (S. 112) | `fertigparkett_weicht_ab`, `aufspaltung_widerspricht_these` |
| V Zusammenfassung (S. 112 f) | die Sätze der Teile 1 und 2 |

## Befunde

1. **Welche Folgerung aus welchen Prämissen (`systematik_spricht_fuer_ueberwiegen`,
   `telos_spricht_fuer_ueberwiegen`, `gruber_nicht_per_se`, `kschg_bedingt`):** Der Aufsatz hat drei
   voneinander unabhängige Stützen für „die Überwiegensregel spricht für die Verbrauchereigenschaft“:
   die Systematik mit Erwägungsgrund 17 (sieben Annahmen und drei Schlussregeln), den Zweck (zwei Prämissen) und die Abwehr des
   Gruber-Tests (zwei Prämissen). Daraus folgt nur „es sprechen gute Gründe dafür“ (`guteGruende`), nicht
   „die Richtlinie verlangt es“; erst die richtlinienkonforme Auslegung macht daraus eine Regel für § 1 KSchG,
   und zwar bedingt: **falls** die Richtlinie das Überwiegen verlangt (`kschg_bedingt`).
2. **Lücken und ergänzte Prämissen (`objektiv_genuegt_ist_noetig`, `bruecke_fehlt`,
   `ohne_bruecke_nicht_unbedingt`, `these_bestimmt_lesart_nicht`,
   `huber_praemissen_unvertraeglich_mit_344`):** (a) Die Kohärenz der Richtlinien wird allein aus objektiven
   Gründen bejaht, obwohl der Aufsatz selbst feststellt, dass es keine subjektiven Anhaltspunkte gibt (S. 106).
   Der Aufsatz stellt die Frage selbst (S. 99: „ob ein subjektiver Wille zur Kohärenz erwiesen werden muss oder ob auch
   objektive Kohärenzkriterien genügen“) und beantwortet sie mit der Vereinigungstheorie und dem evolutiven Charakter
   des Unionsrechts (S. 99 f, 103, 106). Offen bleibt nur, ob aus „subjektive und objektive Erwägungen sind zu
   berücksichtigen“ folgt, dass die objektiven allein tragen; dieser Schritt ist die Lücke, nicht ein Schweigen.
   Dass `objektivGenuegtOhneWillen` ein eigenes Feld ist, ist eine Entscheidung der Formalisierung (sie steht als
   Disjunkt in `R_kohaerenz`); `objektiv_genuegt_ist_noetig` zeigt deshalb nur, dass diese Zeile der Formalisierung
   nötig ist, nicht, dass der Aufsatz sie verschweigt. (b) Von „gute Gründe“ zum Inhalt der Richtlinie fehlt eine Brücke; die
   Fußnote 130 setzt den Inhalt voraus, statt ihn zu zeigen, und der Text überlässt die Frage dem EuGH (S. 107).
   (c) Die These „nicht überwiegend gehört zum Betrieb ⇒ Verbrauchergeschäft“ nennt nur eine hinreichende
   Bedingung; den Gegenschluss („überwiegend ⇒ Unternehmer“), den das Modell als Lesart `ueberwiegen`
   verwendet, enthält sie nicht. (d) „Unabhängig davon, ob § 344 UGB analog anzuwenden ist“ (S. 111 f): Der Aufsatz beschreibt § 344 UGB selbst als
   Zweifelsregel (S. 110: Voraussetzung sei „Zweifel (non liquet) hinsichtlich des sachlichen Zusammenhangs“) und stützt
   die Unabhängigkeit ausdrücklich auf den Vorrang der richtlinienkonformen Auslegung (`R_vorrang`, S. 108 f, 112).
   `nurBeweislage344` ist daher keine verschwiegene Prämisse; die Abhängigkeit entsteht erst durch `K_344`, eine
   Regel der Formalisierung (nicht Hubers und nicht ausdrücklich des OGH, der in 7 Ob 94/14w nur sagt, das Gruber-Kriterium
   stehe „im Einklang mit der Wertung“ des § 344 UGB). `unabhaengig_von_344` zeigt, was gelten müsste, wenn `K_344` gälte.
3. **Überflüssige Prämissen (`gute_gruende_aus_systematik`, `gute_gruende_aus_teleologie`,
   `zulaessig_ueber_mindestharmonisierung`, `systematik_spricht_fuer_ueberwiegen`):** Für „gute Gründe“ genügt
   in der Formalisierung die Systematik allein und der Zweck allein (die Disjunktion in `R_guteGruende` ist die Lesart
   der Formalisierung; der Aufsatz sagt „Es sprechen gute Gründe“ nach beiden Abschnitten, ohne zu sagen, ob jeder
   allein trägt). Dass es **keine ausdrückliche Anordnung** zur rechtsaktübergreifenden Auslegung gibt (S. 102,
   106), kommt in keinem Schluss vor. Für die schwache Folgerung „das Überwiegen ist für § 1 KSchG
   **zulässig**“ trägt in der Formalisierung allein die Mindestharmonisierung (S. 107 f) zusammen mit dem Wortsinn; dann
   wäre Abschnitt IV.A dafür entbehrlich. `R_mindest` und `kschgUeberwiegenZulaessig` sind aber nicht Hubers Schluss: Der Aufsatz
   erwähnt die Mindestharmonisierung nur in einem Satz (S. 107 f, zur VGK-RL) und strebt die stärkere Folgerung
   (Vorrang, S. 108 f) an; für diese ist IV.A nicht entbehrlich. Die Auslegung der Materialien (S. 109,
   „Auf Dual-Use-Geschäfte wurde nicht Bezug genommen“) hat in keinem Schluss eine Rolle.
4. **Abweichung vom Modell und von der Rechtsprechung (`these_unvereinbar_mit_gruber`,
   `fertigparkett_weicht_ab`, `pkw_weicht_ab`, `aufspaltung_widerspricht_these`,
   `nach_richtlinie_2019_771_greift_vorrang_nicht`):** Mit jeder Grenze „ganz untergeordnet“ unter der
   Hälfte ist Hubers These mit dem Gruber-Test **unvereinbar**, nicht bloß eine andere Gewichtung. Beim
   Fertigparkett (hier mit 333 Promille beruflich angenommen) ergibt Huber Verbraucher, der OGH
   Unternehmer; ebenso beim Pkw eines Freiberuflers. Dem Vorschlag der Aufspaltung steht sie entgegen; der Aufsatz selbst mahnt dazu nur zur „Vorsicht“ (S. 112).
   Zur Rechtsprechung seit 2018 siehe `KSchG.GemischterZweck`: Der OGH bleibt bei Gruber im Gerichtsstand
   (6 Ob 119/21z); im materiellen Verbrauchergeschäft steht es zuletzt in 7 Ob 94/14w (2015), RS0065326 führt es nur bis 6 Ob 238/10h und bei „zur Gänze Unternehmensgeschäft“ (4 Ob 121/19a). Und die Richtlinie, an deren Inhalt
   die richtlinienkonforme Auslegung hängt, ist inzwischen ersetzt: Erwägungsgrund 22 der Richtlinie (EU)
   2019/771 überlässt die Frage den Mitgliedstaaten.

## Nicht modelliert

* Die Zwischenstufen der Abschnitte IV.A.2.b.i und ii (Streit um die rechtsaktübergreifende Auslegung im
  Allgemeinen, Vereinigungstheorie) sind auf zwei Annahmen verdichtet (`fragmentarischSchadet`,
  `subjektiverKohaerenzWille`); die Fußnotenliteratur ist nicht erfasst.
* Die Vorlagepflicht nach Art 267 Abs 3 AEUV (S. 107): Sie ist eine Rechtsfolge der Unklarheit, keine Prämisse
  des Inhalts, und fehlt im Modell.
* Die Auslegung der Schutzzwecke im Einzelnen (Informationsmodell, effet utile, S. 104 bis 107) und die
  Frage der Beweislast und der Erkennbarkeit (S. 110 f).
* Ob die Annahmen wahr sind (siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Literatur.Huber2018

open AustrianLawLean.KSchG.GemischterZweck

/-! ## Teil 1: Die Auslegungsargumente als Annahmen und Schlussregeln -/

/-- Eine Bewertung der Auslegungsfragen des Aufsatzes: Jedes Feld ist ein Auslegungsergebnis oder eine
    Tatsachenbehauptung, die der Aufsatz aufstellt oder voraussetzt, als wahr oder falsch. Der Aufsatz
    behauptet eine bestimmte Belegung (`huberWelt`); die Sätze zeigen, was daraus folgt und was nicht. -/
structure Welt where
  /-- (S. 93) „Bei welcher Gewichtung nicht mehr von einem Verbrauchervertrag ausgegangen wird, ergibt sich aus
      dem Wortlaut nicht.“ Der Wortlaut der Verbrauchsgüterkauf-RL legt die Gewichtung fest: Nach Huber nein. -/
  wortlautLegtGewichtungFest : Prop
  /-- (S. 94) „Angesichts späterer Entwicklungen spricht die historische Auslegung nicht dafür, dass nur bei
      Handeln zu ausschließlich nicht-unternehmerischen Zwecken von einem Verbrauchervertrag die Rede ist.“
      Die Geschichte erzwingt die Ausschließlichkeit (so Faber, Lurger/Augenhofer): Nach Huber nein. -/
  historieErzwingtAusschliesslichkeit : Prop
  /-- (S. 95) „Der EuGH führte in der Entscheidung in der Rs Gruber/Bay Wa viele prozessrechtliche Gründe an,
      die sich nicht auf den materiellrechtlichen Verbraucherbegriff übertragen lassen“. -/
  gruberGruendeProzessual : Prop
  /-- (S. 95) Das teleologische Argument des Gruber-Urteils (kein Schutzbedürfnis bei teilweisem
      Geschäftszweck) trägt den Test auch im materiellen Recht allein. Der Aufsatz räumt es ein und sagt:
      „Dennoch kann daraus noch nicht der in der Rs Gruber/Bay Wa angewendete Vernachlässigbarkeitstest per se
      für das materielle Recht herangezogen werden.“ -/
  gruberTeleologieGenuegtAllein : Prop
  /-- (S. 95) Der Vernachlässigbarkeitstest ist „per se“ auf das materielle Recht (Verbrauchsgüterkauf-RL)
      übertragbar. -/
  gruberUebertragbarPerSe : Prop
  /-- (S. 95) „ErwGr 17 S 2 VRRL sieht aber die Überwiegensregel vor, wonach ein Verbrauchergeschäft vorliegt,
      wenn der gewerbliche Zweck im Gesamtzusammenhang des Vertrags nicht überwiegend ist.“ (Der Wortlaut des
      Erwägungsgrundes ist im Kopf von `KSchG.GemischterZweck` aus EUR-Lex zitiert.) -/
  erwGr17Ueberwiegen : Prop
  /-- (S. 102) „[...] so folgt daraus, dass dieser bei der Auslegung des Verbraucherbegriffes iSd Art 2 Z 1 VRRL
      zu berücksichtigen ist, obwohl sich dieser im nicht verfügenden Teil der Richtlinie befindet.“ -/
  erwGr17Beachtlich : Prop
  /-- (S. 95) Art 2 Z 1 der Verbraucherrechte-RL ist im Sinn der Überwiegensregel auszulegen. -/
  vrrlUeberwiegen : Prop
  /-- (S. 106) „Im gegenständlichen Fall erfolgt keine ausdrückliche Anordnung zur rechtsaktübergreifenden
      Auslegung und daher bestehen keine subjektiven Anhaltspunkte im Gesetzgeberwillen.“ Hier: Es gibt
      einen erkennbaren Willen des Gesetzgebers zur Kohärenz. -/
  subjektiverKohaerenzWille : Prop
  /-- (S. 103) „Eine zumindest angestrebte Kohärenz zwischen den Richtlinien belegt der Kommissionsvorschlag
      zur VRRL“; dazu die Verknüpfung (Änderung der VGK-RL durch die VRRL) und die inhaltliche Kohärenz
      (S. 104 f): objektive Anhaltspunkte für die Kohärenz von VGK-RL und VRRL. -/
  objektiveKohaerenzGruende : Prop
  /-- **Lücke im Schluss, keine verschwiegene Prämisse.** Objektive Anhaltspunkte genügen für die Kohärenz auch ohne
      subjektiven Willen. Der Aufsatz stellt die Frage (S. 99: „ob ein subjektiver Wille zur Kohärenz erwiesen werden
      muss oder ob auch objektive Kohärenzkriterien genügen“) und antwortet (S. 100): „[...] sind daher sowohl der
      subjektive Gesetzgebungswille heranzuziehen als auch objektive Erwägungen vorzunehmen.“ Dass das Objektive
      allein trägt, wenn das Subjektive nichts ergibt, sagt er nicht wörtlich (so aber S. 106: „objektive
      Anhaltspunkte für eine Systembildung [...] ergeben haben“). -/
  objektivGenuegtOhneWillen : Prop
  /-- (S. 102) Die zeitliche Differenz (die ältere Richtlinie wird mit dem Erwägungsgrund der jüngeren
      ausgelegt) schadet der Kohärenz: Der Aufsatz sagt, sie „spricht per se noch nicht gegen eine Kohärenz
      dieser Richtlinien“. -/
  zeitDifferenzSchadet : Prop
  /-- (S. 98) Der fragmentarische Charakter des Unionsprivatrechts schadet der Kohärenz: „Von oben genannten
      Literaturmeinungen abweichend, steht dem fragmentarischen Charakter daher nicht entgegen, dass das
      Privatrecht der EU als ein System von kohärenten Normen [...] interpretiert werden sollte.“ -/
  fragmentarischSchadet : Prop
  /-- (S. 102) „Im gegenständlichen Fall erfolgt keine ausdrückliche Anordnung zur rechtsaktübergreifenden
      Auslegung.“ Kommt in keinem Schluss vor (siehe Befund 3). -/
  keineAusdruecklicheAnordnung : Prop
  /-- Die Verbrauchsgüterkauf-RL und die Verbraucherrechte-RL sind kohärent, so dass eine
      rechtsaktübergreifende Auslegung gerechtfertigt ist (S. 106, Zusammenfassung vii). -/
  kohaerenz : Prop
  /-- (S. 99) Grundmann: „Im Zweifel seien gleiche Begriffe in Parallelakten gleich auszulegen.“ -/
  gleicheBegriffeGleichAuslegen : Prop
  /-- Die rechtsaktübergreifende (systematische) Auslegung spricht für die Überwiegensregel bei der
      Verbrauchsgüterkauf-RL (S. 112, Zusammenfassung Nr. 3: „Argumente für die Anwendbarkeit der
      Überwiegensregel im Anwendungsbereich der VGK-RL kann die rechtsaktübergreifende Auslegung [...]
      liefern“). -/
  systematikSpricht : Prop
  /-- (S. 107) „Die Ungleichgewichtslage wird insofern typisiert, als angenommen wird, dass hinsichtlich des
      Vertragsteils, der zu privaten Zwecken abgeschlossen wird, die Person in einer schwächeren Position
      ist.“ -/
  typisierung : Prop
  /-- (S. 107) Costea: „[...] wurde der objektive Charakter des Vertrages unabhängig von den konkreten
      Kenntnissen, die die betreffende Person haben mag, oder den Informationen, über die sie tatsächlich
      verfügt, betont.“ -/
  objektiverCharakter : Prop
  /-- Der Zweck (Interessenausgleich, Typisierung) spricht für die Überwiegensregel (S. 107). -/
  teleologieSpricht : Prop
  /-- (S. 107) „Es sprechen gute Gründe für eine Heranziehung der Überwiegensregel, wie sie auch in ErwGr 17
      VRRL geregelt ist, im Anwendungsbereich der VGK-RL.“ -/
  guteGruende : Prop
  /-- Die Verbrauchsgüterkauf-RL verlangt (nach Auslegung durch den EuGH) die Überwiegensregel. Der Aufsatz
      stellt das nicht fest: (S. 107) „Letztendlich ist die Frage der Einordnung von Dual-Use-Verträgen vom EuGH
      zu klären.“ -/
  rlVerlangtUeberwiegen : Prop
  /-- (S. 107 f) Die Verbrauchsgüterkauf-RL ist eine Mindestharmonisierung (Art 8 Abs 2): Der Aufsatz sagt, der
      OGH „hätte die Überwiegensregel als eine für den Verbraucher günstige Regelung angewendet werden können“. -/
  mindestharmonisierung : Prop
  /-- (S. 108) „IZm der Wortlautinterpretation kommen mehrere Auslegungsvarianten in Betracht, nämlich bspw,
      dass ein Verbraucher derjenige ist, für den das Geschäft „nicht überwiegend“ oder „nur untergeordnet“ zu
      einem Betrieb gehört (§ 1 Z 2 KSchG).“ Der Wortsinn des § 1 KSchG lässt „nicht überwiegend“ zu. -/
  wortsinnLaesstZu : Prop
  /-- Die Überwiegensregel ist für § 1 Abs 1 KSchG als Regel richtig (S. 109: Das Geschäft, „das nicht
      überwiegend zum Betrieb des Unternehmens gehört“, lässt sich „als Verbrauchergeschäft [...]
      klassifizieren“). -/
  kschgUeberwiegen : Prop
  /-- Die Überwiegensregel ist für § 1 Abs 1 KSchG zulässig (schwächer als `kschgUeberwiegen`). -/
  kschgUeberwiegenZulaessig : Prop
  /-- (S. 110) „Nach hA gilt § 344 Abs 1 UGB analog im KSchG.“ -/
  analog344 : Prop
  /-- § 344 UGB betrifft nur die Beweislage bei Zweifeln über Tatsachen (die Zuordnung), nicht die Schwelle des
      beruflichen Anteils. Der Aufsatz nennt § 344 UGB selbst eine „Zweifelsregel“ mit der Voraussetzung „Zweifel (non
      liquet) hinsichtlich des sachlichen Zusammenhangs“ (S. 110) und sagt (S. 113, Zusammenfassung Nr. 6), die Regel sei
      „nicht auf den Anwendungsbereich des KSchG zu übertragen“ und spreche „nicht gegen die Anwendbarkeit der
      Überwiegensregel“. -/
  nurBeweislage344 : Prop
  /-- (S. 111) „Das KSchG enthält zwingende Normen zum Schutz des Verbrauchers und geht von einer typisierten
      Ungleichgewichtslage aus.“ -/
  unterschiedlicheWertungen : Prop
  /-- (S. 111) „Es wird dabei nach hA nicht auf die objektive Erkennbarkeit, sondern auf die Absicht des
      konkret Vertragsabschließenden im Zeitpunkt des Vertragsabschlusses abgestellt.“ -/
  absichtMassgeblich : Prop
  /-- Jünger als der Aufsatz (nicht von Huber): Die Richtlinie lässt die Frage den Mitgliedstaaten frei
      (Erwägungsgrund 22 der Richtlinie (EU) 2019/771, siehe Kopf von `KSchG.GemischterZweck`). -/
  rlFreistellung : Prop

/-! ### Schlussregeln -/

/-- **R_erwGr** (S. 101 f): Ist die Überwiegensregel im Erwägungsgrund 17 und ist dieser bei der Auslegung
    des Art 2 Z 1 zu berücksichtigen, ist Art 2 Z 1 der Verbraucherrechte-RL in diesem Sinn auszulegen. -/
def R_erwGr (W : Welt) : Prop :=
  W.erwGr17Ueberwiegen → W.erwGr17Beachtlich → W.vrrlUeberwiegen

/-- **R_kohaerenz** (S. 98 bis 106): Es gibt objektive Anhaltspunkte, die zeitliche Differenz und der
    fragmentarische Charakter schaden nicht, und der Wille (subjektiv oder, als Lesart der Formalisierung, objektiv allein)
    genügt: dann sind die Richtlinien kohärent. -/
def R_kohaerenz (W : Welt) : Prop :=
  W.objektiveKohaerenzGruende → ¬W.zeitDifferenzSchadet → ¬W.fragmentarischSchadet →
    (W.subjektiverKohaerenzWille ∨ W.objektivGenuegtOhneWillen) → W.kohaerenz

/-- **R_gleicheBegriffe** (S. 99 und 106): Ist die Verbraucherrechte-RL im Sinn des Überwiegens auszulegen,
    sind die Richtlinien kohärent und gilt die Vermutung gleicher Auslegung gleicher Begriffe, spricht die
    Systematik für das Überwiegen bei der Verbrauchsgüterkauf-RL. -/
def R_gleicheBegriffe (W : Welt) : Prop :=
  W.vrrlUeberwiegen → W.kohaerenz → W.gleicheBegriffeGleichAuslegen → W.systematikSpricht

/-- **R_telos** (S. 107): Typisierung der Unterlegenheit im privaten Teil und objektiver Charakter des
    Vertrags sprechen für das Überwiegen: „Ist dieser private Teil der „wesentliche“ Teil des Vertrages
    scheint es gerechtfertigt, dass diese Person in den Genuss des Verbraucherschutzes kommt.“ Ein
    „scheint“, kein „folgt“. -/
def R_telos (W : Welt) : Prop :=
  W.typisierung → W.objektiverCharakter → W.teleologieSpricht

/-- **R_gruber** (S. 95): Sind die Gründe des Gruber-Urteils prozessrechtlich und trägt das teleologische
    Argument den Test nicht allein, ist der Test nicht „per se“ übertragbar. -/
def R_gruber (W : Welt) : Prop :=
  W.gruberGruendeProzessual → ¬W.gruberTeleologieGenuegtAllein → ¬W.gruberUebertragbarPerSe

/-- **R_guteGruende** (S. 107): Spricht die Systematik oder der Zweck für das Überwiegen, gibt es „gute
    Gründe“ dafür. -/
def R_guteGruende (W : Welt) : Prop :=
  (W.systematikSpricht ∨ W.teleologieSpricht) → W.guteGruende

/-- **R_vorrang** (S. 108): Richtlinienkonforme Auslegung als Vorrangregel: „[...] ist vom Vorrang jener
    Methode auszugehen, die zu einem RL-konformen Ergebnis führt.“ Lässt der Wortsinn das Überwiegen zu und
    verlangt die Richtlinie es, gilt es für § 1 KSchG. -/
def R_vorrang (W : Welt) : Prop :=
  W.wortsinnLaesstZu → W.rlVerlangtUeberwiegen → W.kschgUeberwiegen

/-- **R_mindest** (S. 107 f): Bei Mindestharmonisierung und passendem Wortsinn ist das Überwiegen als für den
    Verbraucher günstigere Regel für § 1 KSchG zulässig. -/
def R_mindest (W : Welt) : Prop :=
  W.mindestharmonisierung → W.wortsinnLaesstZu → W.kschgUeberwiegenZulaessig

/-- **R_344** (S. 110 f, Huber): Unterschiedliche Wertungen von KSchG und UGB und die Absicht des Vertrags-
    schließenden als Maßstab sprechen gegen die analoge Anwendung des § 344 UGB im KSchG. Der Aufsatz sagt
    „gute Argumente“, nicht „zwingend“; hier als Schlussregel gelesen. -/
def R_344 (W : Welt) : Prop :=
  W.unterschiedlicheWertungen → W.absichtMassgeblich → ¬W.analog344

/-- **K_344** (nicht von Huber und **keine Aussage des OGH**, sondern eine Regel der Formalisierung, die den OGH
    zuspitzt: 7 Ob 94/14w Pkt 1.2 sagt nur, das Gruber-Kriterium stehe „im Einklang mit der Wertung“ des § 344 UGB, und
    RS0065326 [T2], dass § 344 UGB auch bei Geschäften „sowohl im privaten als auch im Unternehmensinteresse“ zum
    Tragen kommt): Gilt § 344 UGB für das KSchG und betrifft er mehr als die Beweislage, gilt das Überwiegen nicht. -/
def K_344 (W : Welt) : Prop :=
  W.analog344 → ¬W.nurBeweislage344 → ¬W.kschgUeberwiegen

/-- Alle Schlussregeln und alle Annahmen, die der Aufsatz ausdrücklich macht (ohne die Folgerungen, ohne die
    ergänzten Annahmen und ohne `K_344`; `R_kohaerenz` enthält aber das Disjunkt `objektivGenuegtOhneWillen`). -/
def Ausdruecklich (W : Welt) : Prop :=
  R_erwGr W ∧ R_kohaerenz W ∧ R_gleicheBegriffe W ∧ R_telos W ∧ R_gruber W ∧ R_guteGruende W ∧
  R_vorrang W ∧ R_mindest W ∧ R_344 W ∧
  W.erwGr17Ueberwiegen ∧ W.erwGr17Beachtlich ∧ W.objektiveKohaerenzGruende ∧
  ¬W.subjektiverKohaerenzWille ∧ ¬W.zeitDifferenzSchadet ∧ ¬W.fragmentarischSchadet ∧
  W.keineAusdruecklicheAnordnung ∧ W.gleicheBegriffeGleichAuslegen ∧ W.typisierung ∧
  W.objektiverCharakter ∧ W.gruberGruendeProzessual ∧ ¬W.gruberTeleologieGenuegtAllein ∧
  ¬W.wortlautLegtGewichtungFest ∧ ¬W.historieErzwingtAusschliesslichkeit ∧ W.mindestharmonisierung ∧
  W.wortsinnLaesstZu ∧ W.unterschiedlicheWertungen ∧ W.absichtMassgeblich

/-- Die Belegung, die der Aufsatz behauptet, samt den ergänzten Annahmen (alle wahr) und dem
    Ergebnis: Alle ausdrücklichen Annahmen, alle Folgerungen und die ergänzten Annahmen gelten
    gleichzeitig. Die Lesart des OGH (`K_344`) gilt hier vakuum: Die Analogie ist abgelehnt. -/
def huberWelt : Welt where
  wortlautLegtGewichtungFest := False
  historieErzwingtAusschliesslichkeit := False
  gruberGruendeProzessual := True
  gruberTeleologieGenuegtAllein := False
  gruberUebertragbarPerSe := False
  erwGr17Ueberwiegen := True
  erwGr17Beachtlich := True
  vrrlUeberwiegen := True
  subjektiverKohaerenzWille := False
  objektiveKohaerenzGruende := True
  objektivGenuegtOhneWillen := True
  zeitDifferenzSchadet := False
  fragmentarischSchadet := False
  keineAusdruecklicheAnordnung := True
  kohaerenz := True
  gleicheBegriffeGleichAuslegen := True
  systematikSpricht := True
  typisierung := True
  objektiverCharakter := True
  teleologieSpricht := True
  guteGruende := True
  rlVerlangtUeberwiegen := True
  mindestharmonisierung := True
  wortsinnLaesstZu := True
  kschgUeberwiegen := True
  kschgUeberwiegenZulaessig := True
  analog344 := False
  nurBeweislage344 := True
  unterschiedlicheWertungen := True
  absichtMassgeblich := True
  rlFreistellung := False

/-! ### Folgerungen -/

/-- **Folgerung (Systematik):** Die rechtsaktübergreifende Auslegung spricht für das Überwiegen bei der
    Verbrauchsgüterkauf-RL. Nötig sind die drei Schlussregeln, die Annahmen zum Erwägungsgrund, zur
    Kohärenz, zur Zeit, zum fragmentarischen Charakter und zu den gleichen Begriffen und, als Lesart der Formalisierung,
    dass objektive Kohärenz ohne subjektiven Willen genügt (`t_objektiv`). Nicht nötig: `keineAusdruecklicheAnordnung`
    und `subjektiverKohaerenzWille` (in der Disjunktion trägt die rechte Seite). -/
theorem systematik_spricht_fuer_ueberwiegen (W : Welt)
    (r1 : R_erwGr W) (r2 : R_kohaerenz W) (r3 : R_gleicheBegriffe W)
    (f_erwgr : W.erwGr17Ueberwiegen) (f_beachtlich : W.erwGr17Beachtlich)
    (f_objektiv : W.objektiveKohaerenzGruende) (f_zeit : ¬W.zeitDifferenzSchadet)
    (f_fragment : ¬W.fragmentarischSchadet) (f_gleich : W.gleicheBegriffeGleichAuslegen)
    (t_objektiv : W.objektivGenuegtOhneWillen) : W.systematikSpricht :=
  r3 (r1 f_erwgr f_beachtlich) (r2 f_objektiv f_zeit f_fragment (Or.inr t_objektiv)) f_gleich

/-- Die ergänzte Annahme „objektive Kohärenz genügt“ ist für `R_kohaerenz` in der hier gewählten Fassung nötig (das Disjunkt steht in der Regel selbst; der Satz bestätigt diese Wahl): Es gibt eine Belegung, in der alle
    ausdrücklich genannten Annahmen und Regeln der Systematik gelten (mit „keine subjektiven Anhaltspunkte“),
    die Systematik aber nicht für das Überwiegen spricht. -/
theorem objektiv_genuegt_ist_noetig :
    ∃ W : Welt, R_erwGr W ∧ R_kohaerenz W ∧ R_gleicheBegriffe W ∧ W.erwGr17Ueberwiegen ∧
      W.erwGr17Beachtlich ∧ W.objektiveKohaerenzGruende ∧ ¬W.zeitDifferenzSchadet ∧
      ¬W.fragmentarischSchadet ∧ W.gleicheBegriffeGleichAuslegen ∧ ¬W.subjektiverKohaerenzWille ∧
      ¬W.objektivGenuegtOhneWillen ∧ ¬W.systematikSpricht :=
  ⟨{ huberWelt with objektivGenuegtOhneWillen := False, kohaerenz := False, systematikSpricht := False },
   by simp [R_erwGr, R_kohaerenz, R_gleicheBegriffe, huberWelt]⟩

/-- **Folgerung (Zweck):** Typisierung und objektiver Charakter sprechen für das Überwiegen. -/
theorem telos_spricht_fuer_ueberwiegen (W : Welt) (r : R_telos W) (f_typ : W.typisierung)
    (f_objektiv : W.objektiverCharakter) : W.teleologieSpricht :=
  r f_typ f_objektiv

/-- **Folgerung (Gruber):** Der Vernachlässigbarkeitstest ist nicht „per se“ auf das materielle Recht
    übertragbar. -/
theorem gruber_nicht_per_se (W : Welt) (r : R_gruber W) (f_prozess : W.gruberGruendeProzessual)
    (f_teleo : ¬W.gruberTeleologieGenuegtAllein) : ¬W.gruberUebertragbarPerSe :=
  r f_prozess f_teleo

/-- **Zwischenfazit, erster Weg:** „Gute Gründe“ folgen schon aus der Systematik allein. Der Zweck ist für
    diesen Satz entbehrlich. -/
theorem gute_gruende_aus_systematik (W : Welt) (r : R_guteGruende W) (h : W.systematikSpricht) :
    W.guteGruende :=
  r (Or.inl h)

/-- **Zwischenfazit, zweiter Weg:** „Gute Gründe“ folgen auch aus dem Zweck allein. Die Systematik (die
    Seiten 95 bis 106 zu Erwägungsgrund 17 und Kohärenz) ist für diesen Satz entbehrlich. -/
theorem gute_gruende_aus_teleologie (W : Welt) (r : R_guteGruende W) (h : W.teleologieSpricht) :
    W.guteGruende :=
  r (Or.inr h)

/-- Die Brücke von „gute Gründe“ zum Inhalt der Richtlinie fehlt: Es gibt eine Belegung, in der alle
    ausdrücklichen Annahmen und Regeln gelten, es gute Gründe gibt und die Richtlinie das Überwiegen nicht
    verlangt. -/
theorem bruecke_fehlt :
    ∃ W : Welt, R_guteGruende W ∧ R_vorrang W ∧ W.guteGruende ∧ ¬W.rlVerlangtUeberwiegen :=
  ⟨{ huberWelt with rlVerlangtUeberwiegen := False, kschgUeberwiegen := False },
   by simp [R_guteGruende, R_vorrang, huberWelt]⟩

/-- **Folgerung (richtlinienkonforme Auslegung), bedingt:** Lässt der Wortsinn des § 1 KSchG das Überwiegen
    zu, gilt es für § 1 KSchG, **falls** die Richtlinie es verlangt. Das ist, was die Regel R_vorrang trägt. -/
theorem kschg_bedingt (W : Welt) (r : R_vorrang W) (f_wortsinn : W.wortsinnLaesstZu) :
    W.rlVerlangtUeberwiegen → W.kschgUeberwiegen :=
  r f_wortsinn

/-- **Folgerung (richtlinienkonforme Auslegung), unbedingt:** Gilt das Überwiegen für § 1 KSchG ohne
    Vorbehalt, braucht der Schluss zusätzlich die Brücke `t_bruecke` („gute Gründe“ ergeben den Inhalt der
    Richtlinie), die der Aufsatz nicht aufstellt (siehe `bruecke_fehlt`). Die Fußnote 130 setzt sie voraus:
    (S. 109) „Es ist aber davon auszugehen, dass der Gesetzgeber mit § 1 KSchG den Verbraucherbegriff iSd
    VGK-RL inkl Überwiegensregel umsetzen wollte“. -/
theorem kschg_unbedingt (W : Welt) (r : R_vorrang W) (f_wortsinn : W.wortsinnLaesstZu)
    (f_gute : W.guteGruende) (t_bruecke : W.guteGruende → W.rlVerlangtUeberwiegen) :
    W.kschgUeberwiegen :=
  r f_wortsinn (t_bruecke f_gute)

/-- Ohne die Brücke folgt nichts: Es gibt eine Belegung, in der alle ausdrücklichen Regeln und Annahmen
    gelten (auch die guten Gründe), die Überwiegensregel aber für § 1 KSchG nicht gilt. -/
theorem ohne_bruecke_nicht_unbedingt :
    ∃ W : Welt, R_vorrang W ∧ W.wortsinnLaesstZu ∧ W.guteGruende ∧ ¬W.kschgUeberwiegen :=
  ⟨{ huberWelt with rlVerlangtUeberwiegen := False, kschgUeberwiegen := False },
   by simp [R_vorrang, huberWelt]⟩

/-- **Folgerung (schwach):** Das Überwiegen ist für § 1 KSchG **zulässig**, allein aus der
    Mindestharmonisierung und dem Wortsinn. Der gesamte Abschnitt IV.A des Aufsatzes (Auslegung der
    Richtlinie, S. 93 bis 108) ist für diesen Satz entbehrlich; ebenso die Gleichung „gute Gründe ⇒ Inhalt“. -/
theorem zulaessig_ueber_mindestharmonisierung (W : Welt) (r : R_mindest W)
    (f_mindest : W.mindestharmonisierung) (f_wortsinn : W.wortsinnLaesstZu) :
    W.kschgUeberwiegenZulaessig :=
  r f_mindest f_wortsinn

/-- **Folgerung (§ 344 UGB, Huber):** Aus den unterschiedlichen Wertungen und dem Absichtsmaßstab folgt, dass
    § 344 UGB nicht analog im KSchG gilt (soweit „gute Argumente“ als Schluss gelesen werden). -/
theorem analog344_nicht (W : Welt) (r : R_344 W) (f_wertung : W.unterschiedlicheWertungen)
    (f_absicht : W.absichtMassgeblich) : ¬W.analog344 :=
  r f_wertung f_absicht

/-- **„Unabhängig davon“ (S. 111 f) unter der Regel `K_344` der Formalisierung:** Gilt § 344 UGB analog und gilt die Lesart des
    OGH (`K_344`), dann sind Hubers Annahmen für die richtlinienkonforme Auslegung (`R_vorrang`, Wortsinn,
    Richtlinie verlangt das Überwiegen) nur dann verträglich, wenn § 344 UGB bloß die Beweislage betrifft. -/
theorem huber_praemissen_unvertraeglich_mit_344 (W : Welt) (k : K_344 W) (ha : W.analog344)
    (hn : ¬W.nurBeweislage344) (r : R_vorrang W) (hs : W.wortsinnLaesstZu)
    (hl : W.rlVerlangtUeberwiegen) : False :=
  k ha hn (r hs hl)

/-- Der Aufsatz sagt, die Regel gelte „unabhängig“ von § 344 UGB: Unter der Regel `K_344` der Formalisierung stimmt
    das nur, wenn entweder die Analogie scheitert (`analog344_nicht`) oder § 344 UGB nur die Beweislage betrifft.
    Ohne `K_344` folgt die Unabhängigkeit schon aus `R_vorrang` (`kschg_bedingt` verwendet `analog344` nicht). -/
theorem unabhaengig_von_344 (W : Welt) (k : K_344 W) (r : R_vorrang W) (hs : W.wortsinnLaesstZu)
    (hl : W.rlVerlangtUeberwiegen) : ¬W.analog344 ∨ W.nurBeweislage344 := by
  by_cases ha : W.analog344
  · by_cases hn : W.nurBeweislage344
    · exact Or.inr hn
    · exact (huber_praemissen_unvertraeglich_mit_344 W k ha hn r hs hl).elim
  · exact Or.inl ha

/-- Nach der Richtlinie (EU) 2019/771, Erwägungsgrund 22, stellt die Richtlinie die Frage den
    Mitgliedstaaten frei. Bewiesen ist nur, dass `R_vorrang`, der Wortsinn und `rlFreistellung` zusammen mit
    `¬kschgUeberwiegen` erfüllbar sind; `rlFreistellung` ist ein Feld ohne Verbindung zu `rlVerlangtUeberwiegen` (die
    Belegung setzt dieses selbst auf `False`), der Satz zeigt also nicht, dass die Freistellung den Vorrang
    ausschließt. Das ist die rechtliche Wertung dahinter (Erwägungsgrund 22 sagt „freistehen“, nicht „verlangt nicht“). -/
theorem nach_richtlinie_2019_771_greift_vorrang_nicht :
    ∃ W : Welt, R_vorrang W ∧ W.wortsinnLaesstZu ∧ W.rlFreistellung ∧ ¬W.rlVerlangtUeberwiegen ∧
      ¬W.kschgUeberwiegen :=
  ⟨{ huberWelt with rlVerlangtUeberwiegen := False, kschgUeberwiegen := False, rlFreistellung := True },
   by simp [R_vorrang, huberWelt]⟩

/-! ### Nicht-Leerheit: Die Belegung des Aufsatzes -/

/-- Die ausdrücklichen Annahmen und Regeln des Aufsatzes sind gleichzeitig erfüllbar, und zwar mit allen
    Folgerungen und den ergänzten Annahmen. Das zeigt, dass die Hypothesen der Sätze oben nicht leer sind; es ist
    **kein** Nachweis, dass der Aufsatz widerspruchsfrei argumentiert (die Felder sind unverbundene Aussagen, jede
    Belegung der Folgerungen auf `True` genügt). -/
theorem praemissen_erfuellbar :
    Ausdruecklich huberWelt ∧ huberWelt.systematikSpricht ∧ huberWelt.teleologieSpricht ∧
      huberWelt.guteGruende ∧ huberWelt.kschgUeberwiegen ∧ K_344 huberWelt :=
  by
  refine ⟨?_, trivial, trivial, trivial, trivial, fun h => nomatch h⟩
  simp [Ausdruecklich, R_erwGr, R_kohaerenz, R_gleicheBegriffe, R_telos, R_gruber, R_guteGruende,
    R_vorrang, R_mindest, R_344, huberWelt]

/-! ## Teil 2: Was Hubers These im Rechtsmodell bedeutet -/

/-- Eine Regel, ob bei gegebenem beruflichem Zweckanteil ein Verbrauchergeschäft vorliegt. -/
abbrev Regel := Zweckanteil → Bool

/-- **Hubers These** (S. 109 und 112): „[...] lässt sich daher ein Geschäft, das nicht überwiegend zum Betrieb
    des Unternehmens gehört, als Verbrauchergeschäft [...] klassifizieren“: Bis zur Hälfte beruflich ist das
    Geschäft ein Verbrauchergeschäft. Das ist nur eine **hinreichende** Bedingung. -/
def HuberHinreichend (R : Regel) : Prop :=
  ∀ z : Zweckanteil, z.promille ≤ 500 → R z = true

/-- **Gruber-Test als notwendige Bedingung** (EuGH C-464/01, Tenor): Verbraucher nur, wenn der berufliche
    Zweck „nur eine ganz untergeordnete Rolle spielt“, hier: höchstens `g` Promille. -/
def GruberNotwendig (g : Nat) (R : Regel) : Prop :=
  ∀ z : Zweckanteil, R z = true → z.promille ≤ g

/-- Die Lesart `ueberwiegen` des Rechtsmodells erfüllt Hubers These (und mehr, siehe
    `these_bestimmt_lesart_nicht`). -/
theorem modell_ueberwiegen_erfuellt_these (w : Wertung) :
    HuberHinreichend (verbraucherGanz .ueberwiegen w) := by
  intro z hz
  simp [verbraucherGanz]
  omega

/-- **Stillschweigend (Gegenschluss):** Hubers These (hinreichend) bestimmt die Lesart nicht: Auch die Regel
    „immer Verbraucher“ erfüllt sie, die Lesart `ueberwiegen` ist davon verschieden. Das Modell nimmt als
    `ueberwiegen` den Gegenschluss mit hinzu („überwiegend beruflich ⇒ Unternehmer“), wie es Erwägungsgrund 17
    nur als „sollte“ und nicht als Ausschluss sagt. -/
theorem these_bestimmt_lesart_nicht (w : Wertung) :
    ∃ R : Regel, HuberHinreichend R ∧ R ≠ verbraucherGanz .ueberwiegen w := by
  refine ⟨fun _ => true, fun _ _ => rfl, ?_⟩
  intro h
  have := congrFun h Zweckanteil.beruflich
  simp [verbraucherGanz, Zweckanteil.beruflich] at this

/-- Die Vernachlässigbarkeit mit Grenze unter der Hälfte erfüllt Hubers These nicht. -/
theorem vernachlaessigbar_verletzt_these (w : Wertung) (hw : w.grenzePromille < 500) :
    ¬HuberHinreichend (verbraucherGanz .vernachlaessigbar w) := by
  intro h
  have := h ⟨500, by decide⟩ (by decide)
  simp [verbraucherGanz] at this
  omega

/-- Die Ausschließlichkeit erfüllt Hubers These nicht. -/
theorem ausschliesslichkeit_verletzt_these (w : Wertung) :
    ¬HuberHinreichend (verbraucherGanz .ausschliesslichkeit w) := by
  intro h
  have := h ⟨1, by decide⟩ (by decide)
  simp [verbraucherGanz] at this

/-- Die Vernachlässigbarkeit ist genau der Gruber-Test mit der Grenze der Wertung. -/
theorem vernachlaessigbar_ist_gruber (w : Wertung) :
    GruberNotwendig w.grenzePromille (verbraucherGanz .vernachlaessigbar w) := by
  intro z hz
  simpa [verbraucherGanz] using hz

/-- **Hubers These ist mit dem Gruber-Test unvereinbar**, sobald „ganz untergeordnet“ weniger als die Hälfte
    heißt: Keine Regel erfüllt beide. Das ist mehr als eine andere Gewichtung (Befund 4). -/
theorem these_unvereinbar_mit_gruber (g : Nat) (hg : g < 500) :
    ¬∃ R : Regel, HuberHinreichend R ∧ GruberNotwendig g R := by
  rintro ⟨R, hR, hG⟩
  have h1 := hR ⟨500, by decide⟩ (by decide)
  have h2 := hG ⟨500, by decide⟩ h1
  simp at h2
  omega

/-- Bei Grenze mindestens der Hälfte sind die beiden verträglich (die Annahme `g < 500` ist nötig): Die Regel
    `ueberwiegen` erfüllt beide. -/
theorem these_vertraeglich_mit_grosser_grenze (g : Nat) (hg : 500 ≤ g) :
    ∃ R : Regel, HuberHinreichend R ∧ GruberNotwendig g R :=
  ⟨verbraucherGanz .ueberwiegen ⟨g⟩, modell_ueberwiegen_erfuellt_these ⟨g⟩, by
    intro z hz
    simp [verbraucherGanz] at hz
    omega⟩

/-- **Fertigparkett:** Nach Hubers These ist der Käufer (333 Promille beruflich angenommen) Verbraucher,
    welche Regel auch gilt, die sie erfüllt; nach dem OGH (Gruber-Kriterium, Grenze unter 333) Unternehmer. -/
theorem fertigparkett_weicht_ab (w : Wertung) (hw : w.grenzePromille < 333) :
    (∀ R : Regel, HuberHinreichend R → R fertigparkett = true) ∧
    einordnung .vernachlaessigbar w fertigparkett = .gesamtUnternehmer := by
  refine ⟨fun R hR => hR fertigparkett (by simp [fertigparkett]), ?_⟩
  exact (fertigparkett_je_nach_lesart w hw).2.1

/-- **Pkw eines Freiberuflers** (200 Promille angenommen): Hubers These ergibt Verbraucher, der OGH
    (Gruber-Kriterium mit Grenze unter 200 Promille) Unternehmer. 5 Ob 113/09t (Reparatur eines auch beruflich
    genutzten Oldtimer-Pkw, Hilfs- und Nebengeschäft) nennt keinen Zweckanteil und ist kein Kauf. -/
theorem pkw_weicht_ab (w : Wertung) (hw : w.grenzePromille < 200) :
    (∀ R : Regel, HuberHinreichend R → R pkwFreiberufler = true) ∧
    einordnung .vernachlaessigbar w pkwFreiberufler = .gesamtUnternehmer := by
  refine ⟨fun R hR => hR pkwFreiberufler (by simp [pkwFreiberufler]), ?_⟩
  exact (pkw_je_nach_lesart w hw).1

/-- **Aufspaltung (S. 112):** Hubers These macht beim Fertigparkett den „gesamten Vertrag“ zum
    Verbrauchergeschäft („und nicht nur der private Teil“); zum Vorschlag der Aufspaltung sagt der Aufsatz
    nur „Vorsicht geboten“ und lehnt ihn nicht ausdrücklich ab; bei teilbarer Leistung teilt die Aufspaltung ihn
    und der berufliche Teil bleibt Unternehmergeschäft. -/
theorem aufspaltung_widerspricht_these (w : Wertung) :
    einordnungMitAufspaltung .ueberwiegen w true fertigparkett = .gespalten ∧
    teilIstVerbrauchergeschaeft (einordnungMitAufspaltung .ueberwiegen w true fertigparkett) false =
      false ∧
    teilIstVerbrauchergeschaeft (einordnung .ueberwiegen w fertigparkett) false = true := by
  simp [einordnungMitAufspaltung, einordnung, verbraucherGanz, teilIstVerbrauchergeschaeft,
    fertigparkett]

/-- Hubers Beschreibung des bisherigen autonomen Rechts (S. 108: „[...] werden Dual-Use-Verträge jedenfalls
    zur Gänze als Unternehmensgeschäft beurteilt“) ist die Lesart `ausschliesslichkeit`: Das stimmt mit der
    Rechtsprechung überein (OGH RS0115515, 4 Ob 121/19a). -/
theorem autonom_national_ist_ausschliesslichkeit (w : Wertung) (z : Zweckanteil) :
    verbraucherGanz .ausschliesslichkeit w z = true ↔ z.promille = 0 := by
  simp [verbraucherGanz]

/-- Die „Mittellösung“ (S. 109: „[...] eine Mittellösung in Form des Vernachlässigbarkeitstests oder auch der
    Überwiegensregel“) legt nichts fest: Beide Lesarten unterscheiden sich (beim Anteil 400 Promille und
    Grenze 100). Der Aufsatz sagt dort „scheint“; einen Satz, der die Wahl entscheidet, enthält er nicht. -/
theorem mittellosung_nicht_festgelegt :
    verbraucherGanz .vernachlaessigbar wertung100 ⟨400, by decide⟩ ≠
      verbraucherGanz .ueberwiegen wertung100 ⟨400, by decide⟩ := by
  decide

end AustrianLawLean.Literatur.Huber2018
