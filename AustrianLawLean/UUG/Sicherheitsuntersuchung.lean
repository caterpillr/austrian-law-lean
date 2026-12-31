import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Unfalluntersuchungsgesetz: Geltung, schwerer Unfall, Untersuchungspflicht, Fristen und Strafe im Bereich Schiene (§§ 1, 5, 9, 15, 17, 18, 19, 27)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung des Unfalluntersuchungsgesetzes (Gesetzesnummer 20004333), geltende Fassung am 29. Dezember 2026,
CC BY 4.0. Zitierte Bestimmungen (RIS-Dokumentnummern der geltenden Fassung): § 5 `NOR40228492` (seit 23. Dezember 2020), § 9
`NOR40228494` (seit 23. Dezember 2020), § 15 `NOR40139240`, § 17 `NOR40139242`, § 18 `NOR40139243`, § 19 `NOR40139244` und § 27 `NOR40139257` (seit 16. Mai 2012). Modelliert ist nur der Bereich Schiene, und auch dieser nur in Teilen (siehe „Nicht modelliert“); Schifffahrt, Seilbahnen und Zivilluftfahrt sind
nicht modelliert.

Zitate (Wortlaut nach dem RIS):
* **§ 5 Abs 3 erster Satz:** „Als schwerer Unfall im Bereich Schiene gelten Zugkollisionen oder Zugentgleisungen mit mindestens einem
  Todesopfer oder mindestens fünf Schwerverletzten oder mit beträchtlichem Schaden für die Fahrzeuge, Infrastruktur oder Umwelt“
  sowie „sonstige Unfälle mit den gleichen Folgen und mit offensichtlichen Auswirkungen auf die Regelung der Sicherheit des
  Betriebes der Eisenbahn“.
* **§ 5 Abs 3 zweiter Satz:** „‚beträchtlicher Schaden‘ bedeutet, dass die Kosten von der Sicherheitsuntersuchungsstelle des Bundes
  unmittelbar auf insgesamt mindestens zwei Millionen EUR veranschlagt werden können“.
* **§ 5 Abs 12:** „Als tödliche Verletzung gilt eine Verletzung, die eine Person bei einem Vorfall erlitten hat und die innerhalb von
  30 Tagen nach dem Unfallzeitpunkt den Tod zur Folge hat.“
* **§ 5 Abs 13a:** „Als Schwerverletzter im Bereich Schiene gilt jede verletzte Person, die nach einem Unfall für mehr als 24 Stunden
  in ein Krankenhaus eingewiesen wurde, mit Ausnahme von Personen, die einen Suizidversuch unternommen haben.“
* **§ 5 Abs 8a:** „Als Störung im Bereich Schiene gilt ein anderes Ereignis als ein Unfall oder schwerer Unfall, das den sicheren
  Eisenbahnbetrieb beeinträchtigt oder beeinträchtigen könnte“.
* **§ 9 Abs 2:** „Schwere Unfälle sind jedenfalls zu untersuchen.“ Darüber hinaus „ist eine Sicherheitsuntersuchung von Vorfällen, die
  keine schweren Unfälle sind, immer dann durchzuführen, wenn zu erwarten ist, dass eine Sicherheitsuntersuchung neue Erkenntnisse zur
  Vermeidung künftiger Vorfälle bringt.“
* **§ 9 Abs 3:** „Die Sicherheitsuntersuchungsstelle des Bundes entscheidet unverzüglich, spätestens aber zwei Monate nach Eingang der
  Meldung des Unfalls oder der Störung, darüber, ob eine Untersuchung eingeleitet wird, oder nicht.“
* **§ 9 Abs 7:** „innerhalb einer Woche nach der Entscheidung zu verständigen“ (Eisenbahnagentur der Europäischen Union und
  Sicherheitsbehörde, im Bereich Schiene).
* **§ 15 Abs 3:** „so rasch wie möglich und möglichst nicht später als zwölf Monate nach dem Vorfall“.
* **§ 17:** „innerhalb von zehn Jahren nach Fertigstellung des endgültigen Untersuchungsberichtes neu hervorgekommene Tatsachen bekannt
  werden, auf Grund derer ein anderes Untersuchungsergebnis zu erwarten ist“.
* **§ 18 Abs 2:** „Die Frist für die Aufbewahrung von Akten einer Sicherheitsuntersuchung beträgt bei Unfällen mit Todesopfern 20 Jahre.
  Alle anderen Akten sind 10 Jahre aufzubewahren. Die Fristen beginnen mit Abschluss des Verfahrens der Sicherheitsuntersuchung zu laufen.“
* **§ 19:** „Der Bericht ist bis spätestens 30. September jeden Jahres zu veröffentlichen“.
* **§ 27 Abs 1:** „eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu Euro 20 000, im Falle
  ihrer Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen.“ Die Tat „sofern nicht eine gerichtlich
  strafbare Handlung vorliegt“.

Zählweise (Annahme): Der Tag, an dem das Ereignis fällt, zählt nicht mit (§ 902 Abs 2 ABGB). Eine Monatsfrist endet am Tag gleicher
Zahl (`Datum.plusMonate`); fehlt er, am letzten Tag des Monats. Eine Jahresfrist endet am Tag gleicher Zahl im Folgejahr (`plusJahre`).

Verschiebung (Lesart): Dieses Gesetz sagt nicht, ob ein Fristende, das auf einen Samstag, Sonntag, Feiertag oder Karfreitag fällt,
rückt. Für die Entscheidungs-, Verständigungs- und Wiederaufnahmefrist rechnet das Modell beide Enden (§ 33 Abs 2 AVG und Art 5
EuFrÜb, `Fristende.endeAvgOderArt5`) und lässt die Frage dazwischen `offen`. Die Aufbewahrungsfrist hat keine Handlung am Ende; das
Modell gibt den Tag mit gleicher Zahl aus.

Fassungen (Fassung ab Stichtag, sonst `none`): Für die Entscheidung über die Untersuchung und die Verständigung (§ 9) und die
Begriffe (§ 5) gilt die Fassung seit 23. Dezember 2020; für die Fristen des § 17 und § 18 und für § 27 die Fassung seit 16. Mai 2012.
Die datierten Funktionen (`schwererUnfallZum`, `entscheidungRechtzeitig`, `wiederaufnahmeRechtzeitig`, `aufbewahrungBis`,
`verwaltungsuebertretung`) geben vor diesen Tagen `none`; die übrigen Funktionen rechnen die jetzige Fassung ohne Datum. Gelesen sind inzwischen die früheren Fassungen: § 17 und § 18 hatten 2006 bis 2012
zehn Jahre für die Wiederaufnahme und 30 und 20 Jahre für die Aufbewahrung (`NOR40069557`, `NOR40069558`); § 5 hatte 2017 bis 2020 einen anderen
Wortlaut zu Abs 3 (`NOR40194195`); § 9 hatte bis 2020 keine Frist von zwei Monaten (`NOR40166278`).

## Geltungsbeginn

Die Fassungen der Begriffe und Fristen stehen oben. Für § 1 (Geltung) gilt die Fassung seit 16. Mai 2012 (`NOR40139226`); die Fassung
2006 bis 2012 ist nicht gelesen. `gilt` hat deshalb keine Datumsprüfung: Die Antwort für Vorfälle vor dem 16. Mai 2012 ist nur
vorläufig, bis die frühere Fassung gelesen ist. Das Gesetz tritt nach § 33 Abs 1 mit 1. Jänner 2006 in Kraft. Für Vorfälle im Bereich Schiene vor dem 23. Dezember 2020 (§§ 5, 9)
bzw. dem 16. Mai 2012 (§§ 15, 17, 18, 19, 27) gibt das Modell keine Antwort. § 33 Abs 3 (Fassung nach dem Informationsfreiheits-
Anpassungsgesetz, 1. September 2025) ändert § 8 (Geheimhaltung) und § 11 Abs 3; § 8 ist für § 27 bedeutsam und hier nicht modelliert:
ob eine Information geschützt ist, ist Teil der Eingabe „Tat liegt vor“ (`tatVorliegt`).

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (RIS, Justiz, VwGH, VfGH, Landesverwaltungsgerichte; Suchworte „Unfalluntersuchungsgesetz“,
„Sicherheitsuntersuchungsstelle“, „schwerer Unfall“ mit „Schienenfahrzeug“ oder „Eisenbahn“, „Sicherheitsuntersuchung“ mit „Frist“):
keine Entscheidung zu den Fristen der §§ 9, 17, 18 oder zur Strafe nach § 27. Treffer: VwGH 2007/13/0041 (Vergleich in einer
Umsatzsteuerfrage), VfGH UA79/2022 (Organbezeichnung), Landesverwaltungsgerichte (Sonderrechte nach § 2 und § 6 UUG 2005, keine
Fristen), VwGH 2012/12/0119 und 2013/12/0101 (Dienstrecht der Stelle). BVwG: W187 2271707-1 (1. August 2023: die Ablehnung einer
Wiederaufnahme nach § 17 ist kein Bescheid; Fall der Luftfahrt) und W219 2003444-1 (31. Oktober 2014, Antrag nach § 17, eingestellt);
beide sind hier nicht modelliert; auch ein Antragsrecht Beteiligter nach § 17 bildet das Modell nicht ab. Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* Ein schwerer Unfall im Bereich Schiene liegt bei einer Zugkollision oder Zugentgleisung schon mit einem einzigen Todesopfer innerhalb
  von 30 Tagen vor (`zug_toetung_genuegt`); bei einem anderen Unfall gilt die Schwelle nur, wenn die Auswirkung auf die Sicherheit des
  Betriebes (oder das Sicherheitsmanagement) offensichtlich ist (`sonstiger_ohne_auswirkung_nicht_schwer`).
* Schwere Unfälle sind jedenfalls zu untersuchen; für andere Vorfälle gibt das Modell kein `nein`, weil der Text es nicht sagt
  (`untersuchungPflicht`, Beispiel `leicht_offen`).
* Die Entscheidung über die Untersuchung ist eine Höchstfrist; das Ende steht zwischen dem rechnerischen Tag und dem verschobenen Tag
  (`entscheidungRechtzeitig`).

## Nicht modelliert

* § 5 Abs 1 (Umfang der Bereiche Schifffahrt und Seilbahn), Abs 2 (Kategorien der Unfälle), Abs 4 bis 7 (Seilbahn, Schifffahrt),
  Abs 9 bis 11 (schwere Störung, Ursachen) und Abs 13 (schwere Verletzung nach den Kriterien a bis f: nur Schwerverletzte nach Abs 13a
  werden gezählt).
* § 9 Abs 1 und 1a (Zuständigkeit, Zusammenarbeit an der Grenze), Abs 4 bis 6 (spätere Einleitung, Statistik, Strafverfahren).
* § 6 bis § 8 (Verfahrensgrundsätze, Befangenheit, Geheimhaltungspflicht: nur über die Eingabe „Tat liegt vor“ berührt), § 10 bis § 13
  (Sachverständige, Untersuchungsbefugnisse, Unterstützung durch die Organe des öffentlichen Sicherheitsdienstes, Dokumentation),
  § 11 Abs 3 bis 6 (Geheimhaltung von Beweismitteln, Strafverfahren, Vertrauensperson, Rückverfolgbarkeit).
* § 14 (Stellungnahmeverfahren: vorläufiger Bericht, mindestens vier Wochen), § 15 Abs 1, 2, 4 bis 6 (Inhalt, Verteilung, Verordnung),
  § 16 (Sicherheitsempfehlungen), § 20 (Vorfallstatistik), § 21 bis § 25 (Zivilluftfahrt, Zusammenarbeit der Behörden, Drittstaaten,
  Untersuchungsberichte aus Drittstaaten, Verkehrssicherheitsbeirat), § 26 (EU-Umsetzung).
* § 15 Abs 3 zwölf Monate: „möglichst nicht später“ ist eine Sollfrist ohne Rechtsfolge im Gesetz (`veroeffentlichungSoll`, keine
  Frist im Sinne des Modells). Zwischenberichte nach § 15 Abs 3 (jährlich): eine Pflicht der Stelle, noch nicht modelliert.
* § 28 (Übergangsbestimmungen Luftfahrt und Schifffahrt), § 29 (Personal), § 30 (Verweisung), § 31 (Sprache).
* § 8 (Geheimhaltung, Fassung seit 1. September 2025): ob eine Information nach diesem Gesetz geschützt ist, geht als Tatsache in die Tat
  ein (§ 27 Abs 1), das Modell prüft es nicht.
* § 27 Abs 2 (Verteilung der Strafgelder) und die Schuld- und Strafbemessung nach dem VStG (nicht modelliert).
* § 15 Abs 4 Z 4 verweist auf „§ 9 Abs. 5“; das Strafverfahren steht seit 2020 in Abs 6 (mutmaßlicher Redaktionsfehler, Issue #1560, nicht entschieden).

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 20004333/p1/abs3: Ausnahme für Vorfälle mit ausschließlicher Beteiligung der in der Richtlinie 2009/18/EG genannten Schiffe: Schifffahrt, nicht modelliert.
@nicht-modelliert 20004333/p1/abs5: Gemeinsamer Unfalluntersuchungsbericht bei zivilen und militärischen Fahrzeugen: Zusammenarbeit ohne Zahl oder Frist.
@nicht-modelliert 20004333/p5/abs1/satz1, 20004333/p5/abs1/z2, 20004333/p5/abs1/z3, 20004333/p5/abs1/s1, 20004333/p5/abs2, 20004333/p5/abs4, 20004333/p5/abs5, 20004333/p5/abs6, 20004333/p5/abs7: Umfang von Schifffahrt und Seilbahn und deren Unfallbegriffe: nur der Bereich Schiene ist modelliert.
@nicht-modelliert 20004333/p5/abs8, 20004333/p5/abs9, 20004333/p5/abs10, 20004333/p5/abs11, 20004333/p5/abs13, 20004333/p5/abs14, 20004333/p5/abs15: Allgemeine Störung, schwere Störung, Vorfall, Ursachen, schwere Verletzung nach Kriterien a bis f, Sicherheitsuntersuchung und Beauftragte: Begriffe, soweit nicht in den Eingaben; gerechnet werden Schwerverletzte nach Abs 13a.
@nicht-modelliert 20004333/p9/abs1, 20004333/p9/abs1a, 20004333/p9/abs4, 20004333/p9/abs5, 20004333/p9/abs6: Bestimmung des Beauftragten, Zusammenarbeit an der Grenze, spätere Einleitung, Statistik und Strafverfahren: keine eigene Frist.
@nicht-modelliert 20004333/p15/abs1, 20004333/p15/abs2, 20004333/p15/abs4, 20004333/p15/abs5, 20004333/p15/abs6: Inhalt, Verteilung, Verwertungsverbot im Strafverfahren und Verordnung zum Untersuchungsbericht: noch nicht gerechnet.
@nicht-modelliert 20004333/p18/abs1: Sicherung der Akten gegen unbefugten Zugriff: Pflicht ohne Zahl oder Frist.
@nicht-modelliert 20004333/p27/abs2: Die Strafgelder fließen der Gebietskörperschaft zu: ohne Wirkung auf die Strafe.
@nicht-modelliert 20004333/p33/abs2, 20004333/p33/abs3: Inkrafttreten späterer Fassungen; die modellierten Stichtage stehen in `fassung2020` und `fassung2012`.

-/
-- Modultabelle: §§ 5, 9, 15, 17, 18, 19, 27 Unfalluntersuchungsgesetz im Bereich Schiene (schwerer Unfall, Untersuchungspflicht, Fristen, Strafe) | `zug_toetung_genuegt`, `sonstiger_ohne_auswirkung_nicht_schwer`, `uug_gerichtlich_keine_verwaltungsstrafe`

namespace AustrianLawLean.UUG.Sicherheitsuntersuchung

open AustrianLawLean.Grundlagen

/-- Stichtag der Fassung der §§ 5 und 9 seit 23. Dezember 2020. Davor liefert das Modell keine Antwort.

    @key 20004333/p33/abs1 -/
def fassung2020 : Datum := ⟨2020, 12, 23⟩

/-- Stichtag der Fassung der §§ 15, 17, 18 und 27 seit 16. Mai 2012. Davor liefert das Modell keine Antwort. -/
def fassung2012 : Datum := ⟨2012, 5, 16⟩

/-- Geltung (§ 1 Abs 1, 2 und 4): der Vorfall gehört zum Bereich Schiene (§ 5 Abs 1 Z 1) und ist im Inland passiert, oder er ist
    außerhalb passiert und ein Schienenfahrzeug ist von österreichischen Behörden genehmigt oder von einem österreichischen
    Eisenbahnunternehmen eingesetzt, und kein anderer Staat untersucht ihn; die militärische Untersuchung ist ausgenommen.
    Jede Eingabe ist eine Wertung, weil die Fälle (etwa die Genehmigung) Auslegung verlangen können. -/
structure Geltung where
  /-- § 5 Abs 1 Z 1: Vorfall im Bereich Schiene. -/
  imBereichSchiene : Wertung.Wertung
  /-- Vorfall im Inland. -/
  inland : Wertung.Wertung
  /-- Außerhalb Österreichs, Fahrzeug in Österreich genehmigt oder eingesetzt. -/
  auslandOesterreichisch : Wertung.Wertung
  /-- Ein anderer Staat untersucht. -/
  anderStaatUntersucht : Wertung.Wertung
  /-- § 1 Abs 4: Heeresvorfall, den eine militärische Untersuchungskommission untersucht. -/
  militaerisch : Wertung.Wertung

/-- Gilt das Gesetz für den Vorfall (§ 1 Abs 1, 2 und 4)?

    @key 20004333/p1/abs1, 20004333/p1/abs2, 20004333/p1/abs4, 20004333/p5/abs1/z1 -/
def gilt (g : Geltung) : Wertung.Wertung :=
  Wertung.Wertung.und g.imBereichSchiene
    (Wertung.Wertung.und
      (Wertung.Wertung.oder g.inland
        (Wertung.Wertung.und g.auslandOesterreichisch (Wertung.Wertung.nicht g.anderStaatUntersucht)))
      (Wertung.Wertung.nicht g.militaerisch))

/-- Die Art des Vorfalls im Bereich Schiene, soweit § 5 Abs 3 sie unterscheidet. -/
inductive Art where
  /-- Zugkollision. -/
  | zugKollision
  /-- Zugentgleisung. -/
  | zugEntgleisung
  /-- Ein sonstiger Unfall (§ 5 Abs 3 zweiter Halbsatz: nur mit den gleichen Folgen und mit offensichtlichen Auswirkungen auf die
      Sicherheit des Betriebes). -/
  | anderer
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Vorfalls im Bereich Schiene. Jedes Feld ist eine Pflichteingabe ohne Voreinstellung. -/
structure SchieneVorfall where
  /-- Der Vorfall ist ein Unfall nach § 5 Abs 2 (unerwünschtes oder unbeabsichtigtes plötzliches Ereignis mit schädlichen Folgen). -/
  istUnfall : Wertung.Wertung
  /-- Die Art nach § 5 Abs 3. -/
  art : Art
  /-- Zahl der Personen, deren tödliche Verletzung innerhalb von 30 Tagen den Tod zur Folge hat (§ 5 Abs 12). -/
  toetungen : Nat
  /-- Zahl der Schwerverletzten nach § 5 Abs 13a (mehr als 24 Stunden im Krankenhaus; Suizidversuche ausgenommen). -/
  schwerverletzte : Nat
  /-- Die Kosten sind unmittelbar auf mindestens zwei Millionen Euro veranschlagbar (§ 5 Abs 3 zweiter Satz: „beträchtlicher Schaden“). -/
  schaden2Mio : Wertung.Wertung
  /-- Offensichtliche Auswirkungen auf die Regelung der Sicherheit des Betriebes der Eisenbahn, des Betriebes von Schienenfahrzeugen
      oder des Verkehrs auf der Eisenbahn oder auf das Sicherheitsmanagement (§ 5 Abs 3 erster Satz, zweiter Halbsatz; nur für
      `anderer` von Belang). Die Eingabe fasst die Alternativen des Gesetzes zusammen. -/
  sicherheitsauswirkung : Wertung.Wertung

/-- Die Folgen nach § 5 Abs 3: ein Todesopfer oder fünf Schwerverletzte oder beträchtlicher Schaden.

    @key 20004333/p5/abs3, 20004333/p5/abs12, 20004333/p5/abs13a -/
def folgen (v : SchieneVorfall) : Wertung.Wertung :=
  Wertung.Wertung.oder (Wertung.Wertung.ofBool (decide (1 ≤ v.toetungen) || decide (5 ≤ v.schwerverletzte))) v.schaden2Mio

/-- Ein schwerer Unfall im Bereich Schiene (§ 5 Abs 3): ein Unfall, der bei einer Zugkollision oder Zugentgleisung die Folgen hat, oder
    ein sonstiger Unfall mit den gleichen Folgen und offensichtlichen Auswirkungen auf die Sicherheit des Betriebes.

    @key 20004333/p5/abs3 -/
def schwererUnfall (v : SchieneVorfall) : Wertung.Wertung :=
  Wertung.Wertung.und v.istUnfall
    (match v.art with
     | .zugKollision => folgen v
     | .zugEntgleisung => folgen v
     | .anderer => Wertung.Wertung.und (folgen v) v.sicherheitsauswirkung)

/-- Die Fassung seit 23. Dezember 2020 wird mit dem Datum des Vorfalls gewählt: davor `none` (die frühere Fassung ist nicht gerechnet). -/
def schwererUnfallZum (vorfall : Datum) (v : SchieneVorfall) : Option Wertung.Wertung :=
  if Datum.lt vorfall fassung2020 then none else some (schwererUnfall v)

/-- Eine Störung im Bereich Schiene (§ 5 Abs 8a): ein anderes Ereignis als ein Unfall oder schwerer Unfall, das den sicheren Betrieb
    beeinträchtigt oder beeinträchtigen könnte.

    @key 20004333/p5/abs8a -/
def stoerung (keinUnfall beeintraechtigtOderKoennte : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und keinUnfall beeintraechtigtOderKoennte

/-- Untersuchungspflicht (§ 9 Abs 2): Schwere Unfälle sind jedenfalls zu untersuchen; andere Vorfälle, wenn zu erwarten ist, dass die
    Untersuchung neue Erkenntnisse bringt (`neueErkenntnis`). Im Bereich Schiene „kann“ die Stelle Unfälle und Störungen untersuchen,
    die unter leicht veränderten Bedingungen zu schweren Unfällen hätten führen können (`beinaheSchwer`); dort bleibt die Pflicht
    `offen`. Der Text nennt kein `nein`.

    @key 20004333/p9/abs2 -/
def untersuchungPflicht (schwer neueErkenntnis beinaheSchwer : Wertung.Wertung) : Wertung.Wertung :=
  match Wertung.Wertung.oder schwer (Wertung.Wertung.und neueErkenntnis beinaheSchwer.nicht) with
  | .ja => .ja
  | _ => .offen

/-- Entscheidung über die Untersuchung (§ 9 Abs 3): „unverzüglich, spätestens aber zwei Monate nach Eingang der Meldung“. Das
    Modell rechnet nur die Höchstfrist; „unverzüglich“ ist eine Pflicht ohne Zahl und bleibt ungerechnet. `ja`, wenn sie bis zum frühen
    Ende einlangt, `nein` nach dem späten Ende, sonst `offen` (Lesart der Verschiebung). `none` vor dem 23. Dezember 2020.

    @key 20004333/p9/abs3 -/
def entscheidungRechtzeitig (eingang entschieden : Datum) : Option Wertung.Wertung :=
  if Datum.lt eingang fassung2020 then none
  else some ((Fristende.endeAvgOderArt5 (eingang.plusMonate 2)).rechtzeitig entschieden.toTag)

/-- Verständigung der Eisenbahnagentur und der Sicherheitsbehörde (§ 9 Abs 7): wird eine Untersuchung eingeleitet, innerhalb einer
    Woche nach der Entscheidung. `entscheidung`: Tag der Entscheidung, eine Untersuchung einzuleiten.

    @key 20004333/p9/abs7 -/
def verstaendigungEnde (entscheidung : Datum) : Option Fristende.Ende :=
  if Datum.lt entscheidung fassung2020 then none
  else some (Fristende.endeAvgOderArt5 (entscheidung.plusTage 7))

/-- Veröffentlichung des endgültigen Berichts (§ 15 Abs 3): „möglichst nicht später als zwölf Monate nach dem Vorfall“. Eine Sollfrist,
    die das Gesetz nicht mit einer Rechtsfolge verbindet; das Modell gibt nur den Richtwert aus.

    @key 20004333/p15/abs3 -/
def veroeffentlichungSoll (vorfall : Datum) : Datum :=
  vorfall.plusMonate 12

/-- Der Sicherheitsbericht über das Vorjahr ist bis zum 30. September des Jahres zu veröffentlichen (§ 19); der Tag ist fest, ohne
    Verschiebung im Text.

    @key 20004333/p19/t1 -/
def berichtBis (jahr : Nat) : Datum :=
  ⟨jahr, 9, 30⟩

/-- Wiederaufnahme (§ 17): Neue Tatsachen müssen innerhalb von zehn Jahren nach Fertigstellung des Berichts bekannt werden (`bekannt`)
    (Höchstfrist, Verschiebung offen). Tatsachen, die schon vor der Fertigstellung bekannt waren, sind nach dem Wortlaut nicht „nach
    Fertigstellung“ bekannt geworden: `offen`. `none` vor dem 16. Mai 2012.

    @key 20004333/p17/t1 -/
def wiederaufnahmeRechtzeitig (fertig bekannt : Datum) : Option Wertung.Wertung :=
  if Datum.lt fertig fassung2012 then none
  else if Datum.lt bekannt fertig then some .offen
  else if Datum.le bekannt (fertig.plusJahre 10) then some .ja
  else some (match (Fristende.endeAvgOderArt5 (fertig.plusJahre 10)).rechtzeitig bekannt.toTag with
    | .nein => .nein
    | _ => .offen)

/-- Die Wiederaufnahme ist anzuordnen (§ 17), wenn die Tatsachen rechtzeitig bekannt wurden und ein anderes Ergebnis zu erwarten ist
    (`anderesErgebnis`). -/
def wiederaufnahmeAnzuordnen (fertig bekannt : Datum) (anderesErgebnis : Wertung.Wertung) : Option Wertung.Wertung :=
  (wiederaufnahmeRechtzeitig fertig bekannt).map (fun r => Wertung.Wertung.und r anderesErgebnis)

/-- Aufbewahrung der Akten einer Sicherheitsuntersuchung (§ 18 Abs 2; die Funktion rechnet nur Akten einer Untersuchung; für andere
    Akten über Vorfälle liegt nach § 18 Abs 2 Satz 2 eine Frist von 10 Jahren nahe): 20 Jahre bei Unfällen mit Todesopfern, sonst 10 Jahre, ab dem Abschluss des Verfahrens (Tag mit
    gleicher Zahl; eine Verschiebung wirkt hier nicht, weil keine Handlung an dem Tag hängt). `none` vor dem 16. Mai 2012.

    @key 20004333/p18/abs2 -/
def aufbewahrungBis (abschluss : Datum) (mitTodesopfern : Bool) : Option Datum :=
  if Datum.lt abschluss fassung2012 then none
  else some (if mitTodesopfern then abschluss.plusJahre 20 else abschluss.plusJahre 10)

/-- Verwaltungsübertretung nach § 27 Abs 1 (Weitergabe geschützter Informationen, Behinderung, Verweigerung oder Vernichtung von
    Aufzeichnungen, Nichtinformation der zuständigen Stellen). `tatVorliegt` ist die Eingabe, ob eines dieser Verhalten vorliegt
    (einschließlich der Geschütztheit der Information nach § 8). `ja`, wenn es vorliegt und keine gerichtlich strafbare Handlung
    (`gerichtlich`) vorliegt; `nein`, wenn es nicht vorliegt oder gerichtlich strafbar ist; sonst `offen`. Die Höchststrafe ist
    20 000 Euro, die Ersatzfreiheitsstrafe bis zu sechs Wochen. `none` für Taten vor dem 16. Mai 2012.

    @key 20004333/p27/abs1 -/
def verwaltungsuebertretung (tatVorliegt gerichtlich : Wertung.Wertung) (tat : Datum) : Option Wertung.Wertung :=
  if Datum.lt tat fassung2012 then none
  else some (Wertung.Wertung.und tatVorliegt (Wertung.Wertung.nicht gerichtlich))

/-- Höchstbetrag der Geldstrafe nach § 27 Abs 1 in Euro. -/
def geldstrafeHoechstEuro : Nat := 20000

/-- Höchstdauer der Ersatzfreiheitsstrafe nach § 27 Abs 1 in Wochen. -/
def ersatzfreiheitsstrafeHoechstWochen : Nat := 6

/-! ## Beispiele und Sätze -/

/-- Eine Zugkollision mit einem Todesopfer innerhalb von 30 Tagen (ein Unfall, Kosten nicht geschätzt). -/
def beispielZugUnglueck : SchieneVorfall :=
  { istUnfall := .ja, art := .zugKollision, toetungen := 1, schwerverletzte := 0, schaden2Mio := .nein,
    sicherheitsauswirkung := .offen }

/-- Ein sonstiger Unfall mit fünf Schwerverletzten, aber ohne offensichtliche Auswirkung auf die Sicherheit des Betriebes. -/
def beispielSonstigerUnfall : SchieneVorfall :=
  { istUnfall := .ja, art := .anderer, toetungen := 0, schwerverletzte := 5, schaden2Mio := .nein,
    sicherheitsauswirkung := .nein }

/-- Die Zugkollision mit einem Todesopfer ist ein schwerer Unfall, sobald sie ein Unfall ist. -/
theorem zug_toetung_genuegt (v : SchieneVorfall) (hu : v.istUnfall = .ja) (ha : v.art ≠ .anderer)
    (ht : 1 ≤ v.toetungen) :
    schwererUnfall v = .ja := by
  cases h : v.art <;>
    simp_all [schwererUnfall, folgen, Wertung.Wertung.oder, Wertung.Wertung.und, Wertung.Wertung.ofBool]

/-- Bei einem sonstigen Unfall ohne offensichtliche Auswirkung auf die Sicherheit des Betriebes ist er kein schwerer Unfall. -/
theorem sonstiger_ohne_auswirkung_nicht_schwer (v : SchieneVorfall) (ha : v.art = .anderer)
    (hs : v.sicherheitsauswirkung = .nein) :
    schwererUnfall v ≠ .ja := by
  have key : ∀ x : Wertung.Wertung, Wertung.Wertung.und x .nein = .nein := by
    intro x
    cases x <;> rfl
  simp [schwererUnfall, ha, hs, key]

/-- Eine Zugkollision mit einem Todesopfer ist beispielhaft ein schwerer Unfall. -/
example : schwererUnfall beispielZugUnglueck = .ja := by decide +kernel

/-- Der sonstige Unfall ohne Auswirkung auf die Sicherheit ist kein schwerer Unfall. -/
example : schwererUnfall beispielSonstigerUnfall = .nein := by decide +kernel

/-- Mit fünf Schwerverletzten, aber mit offensichtlicher Auswirkung, wäre er ein schwerer Unfall. -/
example : schwererUnfall { beispielSonstigerUnfall with sicherheitsauswirkung := .ja } = .ja := by decide +kernel

/-- Bei vier Schwerverletzten und ohne Todesopfer ist die Zugkollision für sich genommen kein schwerer Unfall (Grenze). -/
example : schwererUnfall { beispielZugUnglueck with toetungen := 0, schwerverletzte := 4 } = .nein := by decide +kernel

example : schwererUnfall { beispielZugUnglueck with toetungen := 0, schwerverletzte := 5 } = .ja := by decide +kernel

/-- Ein schwerer Unfall ist jedenfalls zu untersuchen (§ 9 Abs 2 erster Satz), auch wenn keine neue Erkenntnis erwartet wird. -/
example : untersuchungPflicht .ja .nein .nein = .ja := by decide +kernel

example : untersuchungPflicht .nein .ja .nein = .ja ∧ untersuchungPflicht .nein .ja .ja = .offen := by decide +kernel

example : gilt ⟨.ja, .ja, .nein, .nein, .nein⟩ = .ja ∧ gilt ⟨.ja, .nein, .ja, .ja, .nein⟩ = .nein := by decide +kernel

example : entscheidungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .ja := by decide +kernel

/-- Bei einem Vorfall, der nicht schwer ist und dessen Erkenntnisgewinn offen ist, bleibt die Pflicht offen (`leicht_offen`). -/
theorem leicht_offen : untersuchungPflicht .nein .offen .nein = .offen := by decide +kernel

/-- Eine gerichtlich strafbare Handlung ist keine Verwaltungsübertretung nach § 27 (Taten ab 16. Mai 2012). -/
theorem uug_gerichtlich_keine_verwaltungsstrafe (tat : Datum) (h : Datum.lt tat fassung2012 = false) :
    verwaltungsuebertretung .ja .ja tat = some .nein := by
  unfold verwaltungsuebertretung
  simp [h, Wertung.Wertung.und, Wertung.Wertung.nicht]

example : verwaltungsuebertretung .ja .nein ⟨2020, 1, 1⟩ = some .ja := by decide +kernel

example : verwaltungsuebertretung .ja .offen ⟨2020, 1, 1⟩ = some .offen := by decide +kernel

example : verwaltungsuebertretung .nein .nein ⟨2020, 1, 1⟩ = some .nein := by decide +kernel

example : verwaltungsuebertretung .ja .nein ⟨2012, 5, 15⟩ = none := by decide +kernel

example : aufbewahrungBis ⟨2024, 3, 1⟩ true = some ⟨2044, 3, 1⟩ := by decide +kernel

example : aufbewahrungBis ⟨2024, 3, 1⟩ false = some ⟨2034, 3, 1⟩ := by decide +kernel

example : aufbewahrungBis ⟨2024, 2, 29⟩ false = some ⟨2034, 2, 28⟩ := by decide +kernel

example : berichtBis 2026 = ⟨2026, 9, 30⟩ := rfl

example : schwererUnfallZum ⟨2020, 12, 22⟩ beispielZugUnglueck = none ∧
    schwererUnfallZum ⟨2020, 12, 23⟩ beispielZugUnglueck = some .ja := by decide +kernel
example : stoerung .ja .ja = .ja ∧ stoerung .nein .ja = .nein := by decide +kernel
example : (verstaendigungEnde ⟨2020, 12, 22⟩).isNone = true := by decide +kernel
example : wiederaufnahmeRechtzeitig ⟨2012, 5, 15⟩ ⟨2020, 1, 1⟩ = none ∧
    wiederaufnahmeRechtzeitig ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    wiederaufnahmeRechtzeitig ⟨2016, 3, 1⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel
example : wiederaufnahmeAnzuordnen ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = some .ja := by decide +kernel

end AustrianLawLean.UUG.Sicherheitsuntersuchung
