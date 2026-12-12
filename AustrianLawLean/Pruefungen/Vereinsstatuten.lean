import AustrianLawLean.VerG.Statuten

/-!
# Prüfung 1: Statuten des „Wiener Schach- und Denksportvereins (WSDV)“

## Dokument (erfundenes Beispiel)

Zur Erprobung der zweistufigen Dokumentenprüfung (Vollständigkeit nach § 3 Abs 2 VerG und
Rechtskonformität nach §§ 1, 4, 5, 6, 8, 21 VerG samt OGH-Rechtsprechung) wird hier ein fiktiver
Vereinsstatuten-Entwurf als Datenstruktur abgebildet und geprüft:

* **Gründer (§ 1 Abs 1):** 4 natürliche Personen. **Rechnungsjahr (§ 21 Abs 1):** 12 Monate (Kalenderjahr).
* **§ 1 Name und Sitz:** „Wiener Schach- und Denksportverein (WSDV)“, Sitz in Wien (Inland, Ort der
  tatsächlichen Hauptverwaltung; Name verweist auf den Zweck, nicht irreführend, nicht verwechselbar).
* **§ 2 Zweck:** Förderung des Schach- und Denksports, ideell, nicht auf Gewinn berechnet; das
  Vereinsvermögen darf ausschließlich für den Vereinszweck verwendet werden.
* **§ 3 Tätigkeiten und Mittel:** Turniere, Trainingsabende, Jugendkurse; Aufbringung durch
  Mitgliedsbeiträge, Spenden und Subventionen.
* **§ 4 Mitgliedschaft:** Aufnahme durch Vorstandsbeschluss; Ende durch Tod, freiwilligen Austritt
  oder Ausschluss bei grober Pflichtverletzung.
* **§ 5 Rechte und Pflichten:** Teilnahme an Veranstaltungen, Stimmrecht in der Generalversammlung;
  Beitragspflicht und Förderung der Vereinsinteressen.
* **§ 6 Organe:** Generalversammlung (alle 2 Jahre; Einberufung auch auf Verlangen von 1/10 der
  Mitglieder), Vorstand als Leitungsorgan (3 natürliche Personen: Obfrau, Schriftführer, Kassier;
  klare Geschäftsführung und Vertretung ohne unzulässige Beschränkung im Außenverhältnis), kein
  Aufsichtsorgan, 2 unabhängige Rechnungsprüfer (nicht im Vorstand, von der Generalversammlung gewählt).
* **§ 7 Bestellung und Funktionsdauer:** Vorstand und Rechnungsprüfer werden von der Generalversammlung
  auf 2 Jahre gewählt.
* **§ 8 Beschlussfassung:** Einfache Mehrheit der abgegebenen Stimmen; Statutenänderung mit 2/3-Mehrheit.
* **§ 9 Schlichtungseinrichtung:** Paritätisches, unbefangenes Gremium (jede Partei nennt ein Mitglied,
  diese wählen eine Vorsitzende), beiderseitiges Gehör, ordentlicher Rechtsweg nach spätestens 6 Monaten
  offen (kein Ausschluss des Rechtswegs).
* **§ 10 Auflösung:** Beschluss der Generalversammlung mit 2/3-Mehrheit; verbleibendes Vermögen fällt an
  eine gemeinnützige Jugendsportorganisation.

Anschließend wird derselbe Prüfer auf sechs gezielt fehlerhafte Statuten-Entwürfe angewendet — darunter
drei typische Fehler, bei denen die Rechtsprechung des OGH hinzukommt (Mitgliederversammlung als
Schlichtungseinrichtung, einseitige Schlichterbestellung durch den Obmann, Rechtswegausschluss ohne
ZPO-Schiedsgericht; Letzteren verbietet schon § 8 Abs 1 Satz 3 VerG, der OGH sagt dazu, dass ein bloß in
den Statuten so genanntes »Schiedsgericht« keines nach §§ 577 ff ZPO ist).

## Was die Prüfung zeigt

Ein Statutenentwurf lässt sich wie ein ausgefülltes Formular in Lean hinschreiben (`wsdvStatuten`).
`pruefe` prüft zunächst die 11 Pflichtpunkte des § 3 Abs 2 VerG und anschließend die zwingenden
Organ-, Frist- und Schlichtungsvorgaben samt OGH-Rechtsprechung. Jeder bestandene Check und jeder
gefundene Mangel ist ein bewiesener Satz.

## Verwendete Normen

RIS, geltende Fassung am 3. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in `VerG.Statuten`.

* §§ 1, 3, 4, 5, 6, 8, 21 VerG 2002 (NOR40029812, NOR40029814, NOR40029815, NOR40134922,
  NOR40029817, NOR40029819, NOR40029832).
* OGH RS0134379 (`ECLI:AT:OGH0002:2023:RS0134379`), RS0094154 (`ECLI:AT:OGH0002:1996:RS0094154`),
  RS0121457 (`ECLI:AT:OGH0002:2006:RS0121457`), RS0122426 (`ECLI:AT:OGH0002:2007:RS0122426`).

## Nicht modelliert

* Sprachliche und inhaltliche Auslegung einzelner Statutenformulierungen (z. B. ob der Name konkret
  mit einem bereits eingetragenen Verein verwechselbar ist): Parameter in der Datenstruktur.
* Gemeinnützigkeitsrecht nach §§ 34 ff BAO (steuerliche Begünstigung) und große Vereine (§ 22 VerG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Pruefungen.Vereinsstatuten

open VerG.Statuten

/-- Die ausgefüllten Musterstatuten des fiktiven „Wiener Schach- und Denksportvereins (WSDV)“. -/
def wsdvStatuten : Statuten :=
  { gruenderAnzahl := 4
    rechnungsjahrMonate := 12
    name := some
      { text := "Wiener Schach- und Denksportverein (WSDV)"
        laesstSchlussAufZweckZu := true
        nichtIrrefuehrend := true
        nichtVerwechselbar := true }
    sitz := some
      { ort := "Wien"
        imInland := true
        tatsaechlicheHauptverwaltung := true }
    zweck := some
      { beschreibung := "Förderung des Schach- und Denksports"
        ideell := true
        nichtAufGewinnBerechnet := true
        vermoegenNurFuerZweck := true }
    taetigkeitenUndMittel := some "Turniere, Training; Mitgliedsbeiträge, Spenden, Subventionen"
    mitgliedschaft := some "Aufnahme durch Vorstand; Ende durch Tod, Austritt oder Ausschluss"
    rechteUndPflichten := some "Teilnahme, Stimmrecht; Beitragspflicht und Vereinsförderung"
    organe := some
      { mitgliederversammlungIntervallJahre := 2
        minderheitenQuorumZaehler := 1
        minderheitenQuorumNenner := 10
        leitungsorganPersonen := 3
        leitungsorganNurNatuerlichePersonen := true
        geschaeftsfuehrungUndVertretungKlar := true
        aussenvertretungInhaltlichBeschraenkt := false
        aufsichtsorgan := none
        rechnungsprueferAnzahl := 2
        rechnungsprueferUnabhaengig := true
        rechnungsprueferDurchMitgliederversammlung := true }
    bestellungUndFunktionsdauer := some "Wahl durch die Generalversammlung auf 2 Jahre"
    beschlussfassung := some "Einfache Mehrheit; Statutenänderung mit 2/3-Mehrheit"
    schlichtung := some
      { art := .paritaetischUndUnbefangen
        beiderseitigesGehoer := true
        schliesstRechtswegAus := false
        echtesZpoSchiedsgericht := false
        wartefristMonate := 6 }
    aufloesungUndVermoegensverwertung := some
      "Auflösung mit 2/3-Mehrheit; Vermögen an gemeinnützige Jugendsportorganisation" }

/-- **Frage:** Sind die Musterstatuten des WSDV vollständig (§ 3 Abs 2 VerG) und entsprechen sie allen
    geprüften zwingenden Regeln des VerG und der OGH-Rechtsprechung?
    **Antwort:** Ja. Weder bei der Vollständigkeitsprüfung noch bei der Rechtskonformitätsprüfung
    tritt ein Mangel auf (`pruefe wsdvStatuten = []`). -/
theorem wsdv_vollstaendig_und_rechtskonform :
    vollstaendigkeitsMaengel wsdvStatuten = [] ∧
    rechtskonformitaetsMaengel wsdvStatuten = [] ∧
    zulaessig wsdvStatuten = true := by
  decide

/-- **Frage:** Gegenbeispiel A (Unvollständigkeit): In einem Entwurf fehlt die Bestimmung über die
    freiwillige Auflösung und Vermögensverwertung (§ 3 Abs 2 Z 11 VerG). Erkennt der Prüfer das?
    **Antwort:** Nein, der Entwurf ist nicht zulässig: `pruefe` meldet exakt den fehlenden
    Pflichtpunkt `.aufloesungUndVermoegensverwertung`. -/
theorem entwurf_ohne_aufloesung :
    let entwurf := { wsdvStatuten with aufloesungUndVermoegensverwertung := none }
    pruefe entwurf = [.fehltPflichtinhalt .aufloesungUndVermoegensverwertung] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel B (Organfehler): Der Verein will nur einen Obmann (Ein-Personen-Vorstand)
    und der Kassier soll zugleich als Rechnungsprüfer fungieren. Ist das zulässig?
    **Antwort:** Nein. § 5 Abs 3 VerG verlangt mindestens zwei Personen im Leitungsorgan, und § 5 Abs 5
    iVm Abs 4 Satz 4 verbietet, dass Rechnungsprüfer dem geprüften Leitungsorgan angehören. -/
theorem entwurf_ein_mann_vorstand_und_kassier_pruefer :
    let fehlerOrgane : Organregelung :=
      { mitgliederversammlungIntervallJahre := 2
        minderheitenQuorumZaehler := 1
        minderheitenQuorumNenner := 10
        leitungsorganPersonen := 1
        leitungsorganNurNatuerlichePersonen := true
        geschaeftsfuehrungUndVertretungKlar := true
        aussenvertretungInhaltlichBeschraenkt := false
        aufsichtsorgan := none
        rechnungsprueferAnzahl := 2
        rechnungsprueferUnabhaengig := false
        rechnungsprueferDurchMitgliederversammlung := true }
    let entwurf := { wsdvStatuten with organe := some fehlerOrgane }
    pruefe entwurf = [.leitungsorganZuKlein, .rechnungsprueferNichtUnabhaengig] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel C (OGH-Rechtsprechung zur Schlichtung): Die Statuten bestimmen die
    Generalversammlung als Schlichtungseinrichtung und schließen den ordentlichen Rechtsweg aus (ohne
    Schiedsvertrag nach §§ 577 ff ZPO). Ist das zulässig?
    **Antwort:** Nein. Nach OGH RS0134379 kann die Mitgliederversammlung nicht Schlichtungseinrichtung
    sein, und nach § 8 Abs 1 Satz 3 VerG sowie OGH RS0121457 genügt eine bloße Statutenklausel nicht
    für den Ausschluss des ordentlichen Rechtswegs. -/
theorem entwurf_mv_schlichtung_und_rechtswegausschluss :
    let fehlerSchlichtung : Schlichtungsregelung :=
      { art := .mitgliederversammlung
        beiderseitigesGehoer := true
        schliesstRechtswegAus := true
        echtesZpoSchiedsgericht := false
        wartefristMonate := 6 }
    let entwurf := { wsdvStatuten with schlichtung := some fehlerSchlichtung }
    pruefe entwurf = [.schlichtungIstMitgliederversammlung, .rechtswegUnzulaessigAusgeschlossen] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel D (Unfaire Besetzung): Der Obmann darf beide Schlichter allein
    bestellen, die dann eine Vorsitzende wählen. Ist diese Klausel zulässig?
    **Antwort:** Nein. Nach OGH RS0094154 verstößt eine solche einseitige Besetzung gegen Art 6 EMRK
    und ist nach § 879 Abs 1 ABGB nichtig. -/
theorem entwurf_obmann_bestellt_schlichter :
    let fehlerSchlichtung : Schlichtungsregelung :=
      { art := .einseitigDurchObmann
        beiderseitigesGehoer := true
        schliesstRechtswegAus := false
        echtesZpoSchiedsgericht := false
        wartefristMonate := 6 }
    let entwurf := { wsdvStatuten with schlichtung := some fehlerSchlichtung }
    pruefe entwurf = [.schlichtungEinseitigBesetzt] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel E (Mitgliederversammlung zu selten und Minderheitenrecht beschnitten):
    Die Generalversammlung soll nur alle 6 Jahre tagen, und für eine außerordentliche Einberufung
    soll ein Viertel (25 %) der Mitglieder nötig sein. Zulässig?
    **Antwort:** Nein. § 5 Abs 2 VerG schreibt zwingend höchstens 5 Jahre und ein Minderheitenrecht von
    einem Zehntel (10 %) vor. -/
theorem entwurf_mv_sechs_jahre_und_viertel_quorum :
    let fehlerOrgane : Organregelung :=
      { mitgliederversammlungIntervallJahre := 6
        minderheitenQuorumZaehler := 1
        minderheitenQuorumNenner := 4
        leitungsorganPersonen := 3
        leitungsorganNurNatuerlichePersonen := true
        geschaeftsfuehrungUndVertretungKlar := true
        aussenvertretungInhaltlichBeschraenkt := false
        aufsichtsorgan := none
        rechnungsprueferAnzahl := 2
        rechnungsprueferUnabhaengig := true
        rechnungsprueferDurchMitgliederversammlung := true }
    let entwurf := { wsdvStatuten with organe := some fehlerOrgane }
    pruefe entwurf = [.mitgliederversammlungZuSelten, .minderheitenrechtZuStreng] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel F (Gewinnorientierung und Sitz im Ausland): Der Verein soll Gewinne an
    die Mitglieder ausschütten und seinen Sitz in München haben. Zulässig nach dem VerG 2002?
    **Antwort:** Nein. Ein Verein nach dem VerG darf nicht auf Gewinn berechnet sein (§ 1 Abs 2) und
    muss seinen Sitz im Inland haben (§ 4 Abs 2). -/
theorem entwurf_gewinn_und_auslandssitz :
    let entwurf :=
      { wsdvStatuten with
          sitz := some { ort := "München", imInland := false, tatsaechlicheHauptverwaltung := true }
          zweck := some
            { beschreibung := "Gewinnausschüttung an Mitglieder"
              ideell := false
              nichtAufGewinnBerechnet := false
              vermoegenNurFuerZweck := false } }
    pruefe entwurf = [.sitzUnzulaessig, .zweckUnzulaessig] ∧
    zulaessig entwurf = false := by
  decide

/-- Fehlt in den Statuten der Pflichtpunkt `p` des § 3 Abs 2 VerG? -/
def fehlt (s : Statuten) : Pflichtpunkt → Bool
  | .name => s.name.isNone
  | .sitz => s.sitz.isNone
  | .zweck => s.zweck.isNone
  | .taetigkeitenUndMittel => s.taetigkeitenUndMittel.isNone
  | .mitgliedschaft => s.mitgliedschaft.isNone
  | .rechteUndPflichten => s.rechteUndPflichten.isNone
  | .organe => s.organe.isNone
  | .bestellungUndFunktionsdauer => s.bestellungUndFunktionsdauer.isNone
  | .beschlussfassung => s.beschlussfassung.isNone
  | .schlichtung => s.schlichtung.isNone
  | .aufloesungUndVermoegensverwertung => s.aufloesungUndVermoegensverwertung.isNone

/-- **Frage:** Allgemeiner Satz: Kann man die Musterstatuten durch Weglassen des Namens, Sitzes,
    Zwecks oder der Schlichtung in irgendeiner Kombination noch „retten“?
    **Antwort:** Nein — fehlt auch nur einer der elf Pflichtpunkte des § 3 Abs 2 VerG, meldet die
    Prüfung genau diesen Mangel, und jeder beliebige Statutenentwurf ist unzulässig. -/
theorem fehlender_pflichtpunkt_nie_zulaessig (s : Statuten) (p : Pflichtpunkt)
    (h : fehlt s p = true) :
    Mangel.fehltPflichtinhalt p ∈ pruefe s ∧ zulaessig s = false := by
  have hm : Mangel.fehltPflichtinhalt p ∈ pruefe s := by
    cases p <;> simp_all [fehlt, pruefe, vollstaendigkeitsMaengel, wenn]
  refine ⟨hm, ?_⟩
  unfold zulaessig
  cases hp : pruefe s with
  | nil => rw [hp] at hm; contradiction
  | cons _ _ => rfl

/-- Sonderfall von `fehlender_pflichtpunkt_nie_zulaessig`: ohne Vereinsnamen nie zulässig. -/
theorem fehlender_name_nie_zulaessig (s : Statuten) (h : s.name = none) :
    zulaessig s = false :=
  (fehlender_pflichtpunkt_nie_zulaessig s .name (by simp [fehlt, h])).2

/-! ## Der Prüfbericht als Text

Nur Ausgabe: Die Funktionen unten machen aus der Mängelliste von `pruefe` einen lesbaren Bericht (Stufe, Norm mit
RIS-Dokumentnummer, Rechtssatz des OGH). Sie ändern an der Prüfung nichts; die Normen und Rechtssätze stehen im Kopf
von `VerG.Statuten`. Die Seite »Ausprobieren: Vereinsstatuten« der Webseite zeigt die Ausgabe der `#eval`-Zeilen am Ende. -/

/-- Z-Nummer und Kurzbeschreibung eines Pflichtpunkts des § 3 Abs 2 VerG. -/
def punktText : Pflichtpunkt → String
  | .name => "Z 1: Vereinsname"
  | .sitz => "Z 2: Vereinssitz"
  | .zweck => "Z 3: Vereinszweck"
  | .taetigkeitenUndMittel => "Z 4: Tätigkeiten und Aufbringung der Mittel"
  | .mitgliedschaft => "Z 5: Erwerb und Beendigung der Mitgliedschaft"
  | .rechteUndPflichten => "Z 6: Rechte und Pflichten der Mitglieder"
  | .organe => "Z 7: Organe und ihre Aufgaben"
  | .bestellungUndFunktionsdauer => "Z 8: Bestellung der Organe und Funktionsdauer"
  | .beschlussfassung => "Z 9: Erfordernisse für Beschlüsse"
  | .schlichtung => "Z 10: Schlichtung von Streitigkeiten"
  | .aufloesungUndVermoegensverwertung => "Z 11: freiwillige Auflösung und Vermögensverwertung"

/-- Stufe, Beschreibung, Norm mit Dokumentnummer und Rechtssatz eines Mangels. -/
def mangelText : Mangel → String × String × String × String
  | .fehltPflichtinhalt p =>
      ("Vollständigkeit", s!"Der Pflichtpunkt fehlt: {punktText p}.", "§ 3 Abs 2 VerG 2002 (NOR40029814)", "keiner")
  | .zuWenigeGruender =>
      ("Rechtskonformität", "Weniger als zwei Gründer.", "§ 1 Abs 1 VerG 2002 (NOR40029812)", "keiner")
  | .zweckUnzulaessig =>
      ("Rechtskonformität", "Der Zweck ist nicht ideell oder auf Gewinn berechnet, oder das Vermögen ist nicht auf den Zweck beschränkt.",
       "§ 1 Abs 1 und 2 VerG 2002 (NOR40029812)", "keiner")
  | .nameUnzulaessig =>
      ("Rechtskonformität", "Der Name lässt keinen Schluss auf den Zweck zu, ist irreführend oder verwechselbar.",
       "§ 4 Abs 1 VerG 2002 (NOR40029815)", "keiner")
  | .sitzUnzulaessig =>
      ("Rechtskonformität", "Der Sitz liegt nicht im Inland oder nicht am Ort der tatsächlichen Hauptverwaltung.",
       "§ 4 Abs 2 VerG 2002 (NOR40029815)", "keiner")
  | .mitgliederversammlungZuSelten =>
      ("Rechtskonformität", "Die Mitgliederversammlung tagt nicht zumindest alle fünf Jahre.",
       "§ 5 Abs 2 VerG 2002 (NOR40134922)", "keiner")
  | .minderheitenrechtZuStreng =>
      ("Rechtskonformität", "Das Minderheitenrecht zur Einberufung ist strenger als ein Zehntel der Mitglieder.",
       "§ 5 Abs 2 VerG 2002 (NOR40134922)", "keiner")
  | .leitungsorganZuKlein =>
      ("Rechtskonformität", "Das Leitungsorgan besteht aus weniger als zwei Personen.",
       "§ 5 Abs 3 VerG 2002 (NOR40134922)", "keiner")
  | .leitungsorganKeineNatuerlichenPersonen =>
      ("Rechtskonformität", "Im Leitungsorgan ist eine juristische Person vorgesehen.",
       "§ 5 Abs 3 VerG 2002 (NOR40134922)", "keiner")
  | .vertretungUnklar =>
      ("Rechtskonformität", "Geschäftsführung oder Außenvertretung sind nicht klar und umfassend geregelt.",
       "§ 3 Abs 2 Z 7 VerG 2002 (NOR40029814)", "keiner")
  | .aussenvertretungUnzulaessigBeschraenkt =>
      ("Rechtskonformität", "Die Vertretungsbefugnis ist im Außenverhältnis inhaltlich beschränkt; das wirkt nur im Innenverhältnis.",
       "§ 6 Abs 3 VerG 2002 (NOR40029817)", "keiner")
  | .aufsichtsorganFehlerhaft =>
      ("Rechtskonformität", "Das Aufsichtsorgan erfüllt Größe, Natürlichkeit, Bestellung oder Unabhängigkeit nicht.",
       "§ 5 Abs 4 VerG 2002 (NOR40134922)", "keiner")
  | .rechnungsprueferZuWenige =>
      ("Rechtskonformität", "Es sind weniger als zwei Rechnungsprüfer vorgesehen.",
       "§ 5 Abs 5 VerG 2002 (NOR40134922)", "keiner")
  | .rechnungsprueferNichtUnabhaengig =>
      ("Rechtskonformität", "Die Rechnungsprüfer sind nicht unabhängig und unbefangen oder gehören dem Leitungsorgan an.",
       "§ 5 Abs 5 iVm Abs 4 Satz 4 VerG 2002 (NOR40134922)", "keiner")
  | .rechnungsprueferNichtDurchMV =>
      ("Rechtskonformität", "Die Rechnungsprüfer werden nicht von der Mitgliederversammlung ausgewählt.",
       "§ 5 Abs 5 VerG 2002 (NOR40134922)", "keiner")
  | .schlichtungIstMitgliederversammlung =>
      ("Rechtskonformität", "Die Mitgliederversammlung ist als Schlichtungseinrichtung vorgesehen.",
       "§ 8 Abs 1 VerG 2002 (NOR40029819)", "OGH RS0134379")
  | .schlichtungEinseitigBesetzt =>
      ("Rechtskonformität", "Die Schlichtungseinrichtung wird einseitig besetzt (Verstoß gegen Art 6 EMRK, nichtig nach § 879 Abs 1 ABGB).",
       "§ 8 Abs 2 VerG 2002 (NOR40029819)", "OGH RS0094154")
  | .keinBeiderseitigesGehoer =>
      ("Rechtskonformität", "Den Streitparteien wird kein beiderseitiges Gehör gewährt.",
       "§ 8 Abs 2 Satz 2 VerG 2002 (NOR40029819)", "keiner")
  | .rechtswegUnzulaessigAusgeschlossen =>
      ("Rechtskonformität", "Der ordentliche Rechtsweg ist ausgeschlossen, ohne dass ein Schiedsgericht nach §§ 577 ff ZPO besteht.",
       "§ 8 Abs 1 Satz 3 VerG 2002 (NOR40029819)", "OGH RS0121457")
  | .schlichtungsfristZuLang =>
      ("Rechtskonformität", "Die Wartefrist bis zum ordentlichen Rechtsweg ist länger als sechs Monate.",
       "§ 8 Abs 1 Satz 2 VerG 2002 (NOR40029819)", "OGH RS0122426")
  | .rechnungsjahrUnzulaessig =>
      ("Rechtskonformität", "Das Rechnungsjahr ist länger als zwölf Monate.",
       "§ 21 Abs 1 Satz 4 VerG 2002 (NOR40029832)", "keiner")

/-- „1 Mangel“, „0 Mängel“, „9 Mängel“. -/
def maengelText (n : Nat) : String := if n == 1 then "1 Mangel" else s!"{n} Mängel"

/-- Ein Mangel als Block des Prüfberichts (Nummer `i`). -/
def mangelBlock (i : Nat) (m : Mangel) : String :=
  let (stufe, text, norm, rs) := mangelText m
  String.intercalate "\n"
    [s!"[{i}] {text}",
     s!"    Stufe:        {stufe}",
     s!"    Norm:         {norm}",
     s!"    Rechtssatz:   {rs}"]

/-- Der Prüfbericht für Statuten `s` mit der Überschrift `titel`. -/
def bericht (titel : String) (s : Statuten) : String :=
  let ms := pruefe s
  let ergebnis :=
    if ms.isEmpty then "kein Mangel; die Statuten sind im Modell zulässig"
    else s!"{maengelText ms.length}; die Statuten sind im Modell nicht zulässig"
  let kopf :=
    [s!"PRÜFBERICHT: {titel}",
     s!"Gründer: {s.gruenderAnzahl}, Rechnungsjahr: {s.rechnungsjahrMonate} Monate.",
     s!"Vollständigkeit (§ 3 Abs 2 VerG): {maengelText (vollstaendigkeitsMaengel s).length}; Rechtskonformität: {maengelText (rechtskonformitaetsMaengel s).length}.",
     s!"Ergebnis: {ergebnis}."]
  String.intercalate "\n" (kopf ++ [""] ++ (ms.zipIdx.map fun (m, i) => mangelBlock (i + 1) m ++ "\n") ++
    ["Keine Rechtsauskunft. Die Wertungen (Name, Sitz, Zweck) sind Parameter der Datenstruktur."])

/-! ## Der erfundene Entwurf mit Mängeln -/

/-- **Der Entwurf mit Mängeln:** dieselben Statuten wie `wsdvStatuten`, aber ohne Bestimmung über die Auflösung, mit
    Sitz in München, Gewinnausschüttung, Mitgliederversammlung alle sechs Jahre (Einberufung erst bei einem Viertel
    der Mitglieder), einem Ein-Personen-Vorstand, dem Obmann als Rechnungsprüfer und der Mitgliederversammlung als
    Schlichtungseinrichtung mit Ausschluss des Rechtswegs. -/
def beispielEntwurf : Statuten :=
  { wsdvStatuten with
      sitz := some { ort := "München", imInland := false, tatsaechlicheHauptverwaltung := true }
      zweck := some
        { beschreibung := "Gewinnausschüttung an Mitglieder"
          ideell := false
          nichtAufGewinnBerechnet := false
          vermoegenNurFuerZweck := false }
      organe := some
        { mitgliederversammlungIntervallJahre := 6
          minderheitenQuorumZaehler := 1
          minderheitenQuorumNenner := 4
          leitungsorganPersonen := 1
          leitungsorganNurNatuerlichePersonen := true
          geschaeftsfuehrungUndVertretungKlar := true
          aussenvertretungInhaltlichBeschraenkt := false
          aufsichtsorgan := none
          rechnungsprueferAnzahl := 2
          rechnungsprueferUnabhaengig := false
          rechnungsprueferDurchMitgliederversammlung := true }
      schlichtung := some
        { art := .mitgliederversammlung
          beiderseitigesGehoer := true
          schliesstRechtswegAus := true
          echtesZpoSchiedsgericht := false
          wartefristMonate := 6 }
      aufloesungUndVermoegensverwertung := none }

/-- Nur ein Fehler: Der Obmann bestellt die Schlichter allein (OGH RS0094154). -/
def entwurfObmann : Statuten :=
  { wsdvStatuten with
      schlichtung := some
        { art := .einseitigDurchObmann
          beiderseitigesGehoer := true
          schliesstRechtswegAus := false
          echtesZpoSchiedsgericht := false
          wartefristMonate := 6 } }

/-- Der Entwurf mit Mängeln hat genau neun Mängel (einen der Vollständigkeit, acht der Rechtskonformität);
    der Prüfbericht der Webseite zeigt sie. -/
theorem beispiel_entwurf_neun_maengel :
    (vollstaendigkeitsMaengel beispielEntwurf).length = 1 ∧
    (rechtskonformitaetsMaengel beispielEntwurf).length = 8 ∧
    (pruefe beispielEntwurf).length = 9 := by
  decide

/-- **Weitere Mängel der Rechtskonformität:** Ein Entwurf (nur als Wert, ohne Text) mit den elf Mängeln, die `beispielEntwurf`
    nicht hat: ein Gründer, ein Rechnungsjahr von 13 Monaten, ein Name ohne Schluss auf den Zweck, juristische Personen im
    Leitungsorgan, unklare Geschäftsführung, im Außenverhältnis beschränkte Vertretung, ein Aufsichtsorgan mit zwei Personen,
    ein Rechnungsprüfer, nicht von der Mitgliederversammlung ausgewählt, Schlichtung ohne beiderseitiges Gehör und mit
    Wartefrist von sieben Monaten. -/
def entwurfWeitere : Statuten :=
  { wsdvStatuten with
      gruenderAnzahl := 1
      rechnungsjahrMonate := 13
      name := some
        { text := "Verein"
          laesstSchlussAufZweckZu := false
          nichtIrrefuehrend := true
          nichtVerwechselbar := true }
      organe := some
        { mitgliederversammlungIntervallJahre := 2
          minderheitenQuorumZaehler := 1
          minderheitenQuorumNenner := 10
          leitungsorganPersonen := 3
          leitungsorganNurNatuerlichePersonen := false
          geschaeftsfuehrungUndVertretungKlar := false
          aussenvertretungInhaltlichBeschraenkt := true
          aufsichtsorgan := some
            { personen := 2
              nurNatuerlichePersonen := true
              durchMitgliederversammlungBestellt := true
              unabhaengigUndUnvereinbarGewahrt := true }
          rechnungsprueferAnzahl := 1
          rechnungsprueferUnabhaengig := true
          rechnungsprueferDurchMitgliederversammlung := false }
      schlichtung := some
        { art := .paritaetischUndUnbefangen
          beiderseitigesGehoer := false
          schliesstRechtswegAus := false
          echtesZpoSchiedsgericht := false
          wartefristMonate := 7 } }

/-- Ein leerer Entwurf (nur als Wert): kein einziger der elf Pflichtpunkte ist vorhanden. -/
def entwurfLeer : Statuten :=
  { wsdvStatuten with
      name := none, sitz := none, zweck := none, taetigkeitenUndMittel := none, mitgliedschaft := none
      rechteUndPflichten := none, organe := none, bestellungUndFunktionsdauer := none, beschlussfassung := none
      schlichtung := none, aufloesungUndVermoegensverwertung := none }

/-- Die weiteren Mängel von `entwurfWeitere` (alle elf Mängel der Rechtskonformität, die `beispielEntwurf` nicht hat) und die
    elf fehlenden Pflichtpunkte von `entwurfLeer`; zusammen kommt jede Art von Mangel in einem der Berichte der Webseite vor. -/
theorem entwuerfe_weitere_und_leer :
    pruefe entwurfWeitere =
      [.zuWenigeGruender, .rechnungsjahrUnzulaessig, .nameUnzulaessig, .leitungsorganKeineNatuerlichenPersonen,
       .vertretungUnklar, .aussenvertretungUnzulaessigBeschraenkt, .aufsichtsorganFehlerhaft, .rechnungsprueferZuWenige,
       .rechnungsprueferNichtDurchMV, .keinBeiderseitigesGehoer, .schlichtungsfristZuLang] ∧
    pruefe entwurfLeer =
      [.fehltPflichtinhalt .name, .fehltPflichtinhalt .sitz, .fehltPflichtinhalt .zweck,
       .fehltPflichtinhalt .taetigkeitenUndMittel, .fehltPflichtinhalt .mitgliedschaft,
       .fehltPflichtinhalt .rechteUndPflichten, .fehltPflichtinhalt .organe,
       .fehltPflichtinhalt .bestellungUndFunktionsdauer, .fehltPflichtinhalt .beschlussfassung,
       .fehltPflichtinhalt .schlichtung, .fehltPflichtinhalt .aufloesungUndVermoegensverwertung] := by
  decide

/-- Der Entwurf als Text, wie die Gründer ihn lesen. -/
def formularText : String :=
  String.intercalate "\n"
    ["STATUTEN (erfundener Entwurf des „Wiener Schach- und Denksportvereins (WSDV)“)",
     "Gründer: 4 Personen. Rechnungsjahr: Kalenderjahr.",
     "§ 1 Name und Sitz: „Wiener Schach- und Denksportverein (WSDV)“, Sitz in München.",
     "§ 2 Zweck: Der Verein schüttet Gewinne aus Turnieren an die Mitglieder aus.",
     "§ 3 Tätigkeiten und Mittel: Turniere, Trainingsabende, Jugendkurse; Mitgliedsbeiträge, Spenden und Subventionen.",
     "§ 4 Mitgliedschaft: Aufnahme durch Vorstandsbeschluss; Ende durch Tod, Austritt oder Ausschluss bei grober Pflichtverletzung.",
     "§ 5 Rechte und Pflichten: Teilnahme und Stimmrecht; Beitragspflicht und Förderung der Vereinsinteressen.",
     "§ 6 Organe: Die Generalversammlung tagt alle sechs Jahre; sie ist auf Verlangen eines Viertels der Mitglieder einzuberufen. Der Vorstand ist der Obmann allein. Rechnungsprüfer sind zwei Personen, darunter der Obmann.",
     "§ 7 Bestellung: Vorstand und Rechnungsprüfer werden von der Generalversammlung auf zwei Jahre gewählt.",
     "§ 8 Beschlüsse: einfache Mehrheit; Statutenänderung mit Zweidrittelmehrheit.",
     "§ 9 Schlichtung: Die Generalversammlung entscheidet Streitigkeiten aus dem Vereinsverhältnis endgültig; der Rechtsweg ist ausgeschlossen."]

#eval IO.println formularText
#eval IO.println (bericht "Statuten-Entwurf mit Mängeln (beispielEntwurf)" beispielEntwurf)
#eval IO.println (bericht "Statuten des WSDV (wsdvStatuten, zulässig)" wsdvStatuten)
#eval IO.println (bericht "Nur die Schlichter bestimmt der Obmann (entwurfObmann)" entwurfObmann)
#eval IO.println (bericht "Weitere Mängel der Rechtskonformität (entwurfWeitere)" entwurfWeitere)
#eval IO.println (bericht "Ein leerer Entwurf (entwurfLeer)" entwurfLeer)

end AustrianLawLean.Pruefungen.Vereinsstatuten
