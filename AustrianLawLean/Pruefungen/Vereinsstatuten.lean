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
drei typische Fehler, die erst aus der Rechtsprechung des OGH folgen (Mitgliederversammlung als
Schlichtungseinrichtung, einseitige Schlichterbestellung durch den Obmann, Rechtswegausschluss ohne
ZPO-Schiedsgericht).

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

end AustrianLawLean.Pruefungen.Vereinsstatuten
