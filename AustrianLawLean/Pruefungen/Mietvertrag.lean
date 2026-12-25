import AustrianLawLean.MRG.Mietvertrag

/-!
# Prüfung 2: Wohnungsmietvertrag (MRG, ABGB, KSchG und OGH-Klauselkontrolle)

## Dokument (erfundenes Beispiel)

Eine gewerbliche Hausverwaltung (Unternehmerin im Sinn des KSchG) vermietet einer Verbraucherin eine
Altbauwohnung in Wien (Vollanwendungsbereich des MRG, § 1 Abs 1 MRG) mittels Vertragsformblatt:

* **Mietobjekt (§ 1090 ABGB):** Top 7, 62 m², Altbau in Wien (Vollanwendungsbereich MRG).
* **Mietzins (§ 1090 ABGB):** 780 Euro monatlich (78 000 Cent), zweiseitige VPI-Wertsicherung
  (Erhöhung *und* Senkung, § 6 Abs 1 Z 5 KSchG).
* **Vertragsdauer (§ 29 MRG, Fassung seit 1. Jänner 2026):** Befristet auf **5 Jahre (60 Monate)**,
  schriftlich vereinbart; Mieterkündigungsrecht nach 12 Monaten mit 3 Monaten Kündigungsfrist
  (§ 29 Abs 2 MRG). Kein unbeschränktes Kündigungsrecht des Vermieters (§ 30 Abs 3 MRG).
* **Kaution (§ 16b MRG):** 3 Monatsmieten, fruchtbringend auf einem Sparbuch veranlagt und nach
  Mietende samt Zinsen zurückzustellen.
* **Erhaltung, Betriebskosten und Rückstellung:** Mitvermietete Gastherme bleibt Sache des Vermieters
  (§ 3 Abs 2 Z 2a MRG), nur gesetzliche Betriebskosten nach § 21 MRG, keine Vertragserrichtungskosten
  für die Mieterin, kein Vorausverzicht auf Zinsminderung (§ 1096 Abs 1 ABGB), keine pauschale
  Ausmalpflicht (OGH RS0020760) und keine intransparenten Formblattklauseln (§ 6 Abs 3 KSchG).

Derselbe Prüfer wird anschließend auf typische problematische Mietvertragsklauseln losgelassen —
darunter ein **4-Jahres-Vertrag** (der seit 1. Jänner 2026 beim Unternehmer-Vermieter unbefristet wird,
beim privaten Vermieter aber wirksam befristet bleibt!) sowie die Klassiker der OGH-Klauseljudikatur
(pauschale Ausmalpflicht, Thermenerhaltung, Vertragserrichtungskosten, einseitige Wertsicherung,
Zinsminderungsverzicht).

## Was die Prüfung zeigt

Beim Mietvertrag reicht ein einzelnes Gesetz nicht aus: MRG (Anwendungsbereich, Befristung, Kaution,
Erhaltung, Betriebskosten), ABGB (Zinsminderung, Inhaltskontrolle nach § 879 Abs 3), KSchG
(Wertsicherung, Transparenz) und OGH-Rechtsprechung greifen ineinander. Besonders drastisch wirkt die
seit 1. Jänner 2026 geltende Unterscheidung im § 29 Abs 1 Z 3 lit b MRG zwischen Unternehmer-Vermieter
(5 Jahre) und privatem Vermieter (3 Jahre).

## Verwendete Normen

RIS, geltende Fassung am 3. Dezember 2026, CC BY 4.0. Der volle Wortlaut steht in `MRG.Mietvertrag`.

* §§ 1, 3 Abs 2 Z 2a, 16b, 21, 29, 30 Abs 3 MRG (NOR40105099, NOR40167127, NOR40118719, NOR40008322,
  NOR40273695, NOR40026135).
* §§ 879 Abs 3, 1096 Abs 1, 1109 ABGB (NOR12018602, NOR12018825, NOR12018838).
* § 6 Abs 1 Z 5, Abs 2 Z 4, Abs 3 KSchG (NOR40274264).
* OGH RS0112243, RS0020760, RS0115215, RS0135478, RS0134671, RS0133070, RS0112440.

## Nicht modelliert

* Zulässigkeit der konkreten Mietzinshöhe (Richtwertmietzins nach § 16 MRG und Mietpreisbremsen).
* Einzelne Kündigungsgründe nach § 30 Abs 2 MRG und individuelle Aushandlung jenseits von Formblättern.

## Zusammenhang mit Prüfung 10

`Pruefungen.Mietvertragscheck` (Prüfung 10) nimmt den Vertrag, wie er vorliegt (Tatsachen, Abschlusstag,
Klauseln mit Zahlen), leitet die Eingaben dieser Prüfung daraus ab und beweist, dass jeder Mangel dieser
Prüfung auch dort vorkommt (`abwaerts_p2`, `abwaerts_p2_zu_kurz`). Die Mindestdauer der Befristung wählen beide nach dem Tag des Abschlusses
(§ 49k Abs 4 MRG); der Mustervertrag ist am 1. März 2026 geschlossen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 2: Wohnungsmietvertrag (MRG, ABGB, KSchG & OGH-Klauselkontrolle) | `muster_mietvertrag_zulaessig`, `vier_jahre_unternehmer_vs_privat`, `klassiker_ausmalen_therme_errichtungskosten`

namespace AustrianLawLean.Pruefungen.Mietvertrag

open MRG.Mietvertrag

/-- Der ausgefüllte Muster-Wohnungsmietvertrag im MRG-Vollanwendungsbereich (Unternehmer-Vermieter). -/
def musterMietvertrag : Wohnungsmietvertrag :=
  { bereich := .voll
    abschluss := ⟨2026, 3, 1⟩
    vermieterUnternehmer := true
    mieterVerbraucher := true
    formblatt := true
    mietobjekt := some "Wien, Top 7, 62 m² (Altbau)"
    mietzinsCent := some 78000
    dauer := some (.befristet 60 true 12 3)
    kaution := some { monatsmieten := 3, fruchtbringendMitZinsen := true }
    wertsicherung := .zweiseitig
    vermieterKuendigungUnbeschraenkt := false
    thermeErhaltungAufMieter := false
    fremdeBetriebskostenUeberwaelzt := false
    vertragserrichtungskostenAufMieter := false
    verzichtAufZinsminderung := false
    pauschaleAusmalpflicht := false
    intransparenteKlausel := false }

/-- **Frage:** Besteht der Muster-Mietvertrag (5 Jahre Befristung, Unternehmer-Vermieter,
    MRG-Vollanwendungsbereich) die Prüfung auf Vollständigkeit und Klauselkonformität?
    **Antwort:** Ja. Alle wesentlichen Vertragsbestandteile sind vorhanden und keine der geprüften
    zwingenden Normen oder OGH-Klauselgrenzen ist verletzt (`pruefe musterMietvertrag = []`). -/
theorem muster_mietvertrag_zulaessig :
    vollstaendigkeitsMaengel musterMietvertrag = [] ∧
    klauselMaengel musterMietvertrag = [] ∧
    zulaessig musterMietvertrag = true ∧
    giltAlsUnbefristet musterMietvertrag = false := by
  decide

/-- **Frage:** Gegenbeispiel A (Neuerung seit 1. Jänner 2026): Derselbe Vertrag wird nur auf 4 Jahre
    (48 Monate) befristet. Was passiert beim Unternehmer-Vermieter — und was bei einem privaten
    Vermieter?
    **Antwort:** Beim Unternehmer-Vermieter ist die 4-Jahres-Befristung seit 1. Jänner 2026 zu kurz
    (§ 29 Abs 1 Z 3 lit b MRG verlangt 5 Jahre = 60 Monate), sodass der Vertrag kraft Gesetzes als
    unbefristet gilt (§ 29 Abs 3 lit a). Beim privaten Vermieter (Nicht-Unternehmer) reichen weiter
    3 Jahre (36 Monate) — dort bleibt der 4-Jahres-Vertrag wirksam befristet. -/
theorem vier_jahre_unternehmer_vs_privat :
    let unternehmer4 := { musterMietvertrag with dauer := some (.befristet 48 true 12 3) }
    let privat4 := { musterMietvertrag with
      vermieterUnternehmer := false, dauer := some (.befristet 48 true 12 3) }
    pruefe unternehmer4 = [.befristungZuKurz] ∧
    giltAlsUnbefristet unternehmer4 = true ∧
    pruefe privat4 = [] ∧
    giltAlsUnbefristet privat4 = false := by
  decide

/-- **Frage:** Gegenbeispiel B (OGH-Klauselklassiker im Altbau-Formblatt): Der Vertrag verpflichtet
    die Mieterin pauschal zum Ausmalen bei Auszug, überwälzt die Erhaltung der mitvermieteten
    Gastherme und verrechnet 300 Euro Vertragserrichtungskosten. Was meldet der Prüfer?
    **Antwort:** Nein, unzulässig: Der Prüfer meldet alle drei Verstöße — § 3 Abs 2 Z 2a MRG
    (OGH RS0134671), Vertragserrichtungskosten (OGH RS0112440) und pauschale Ausmalpflicht im
    Formblatt (§ 879 Abs 3 ABGB, OGH RS0020760). -/
theorem klassiker_ausmalen_therme_errichtungskosten :
    let entwurf := { musterMietvertrag with
      thermeErhaltungAufMieter := true
      vertragserrichtungskostenAufMieter := true
      pauschaleAusmalpflicht := true }
    pruefe entwurf =
      [.thermeUeberwaelzungUnzulaessig, .vertragserrichtungskostenUnzulaessig,
       .pauschaleAusmalpflichtNichtig] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel C (Einseitige Wertsicherung und Kündigungsverzicht): Die Miete soll sich
    nur bei steigendem VPI erhöhen (nie sinken), und die Mieterin soll 2 Jahre (24 Monate) auf ihr
    Kündigungsrecht verzichten. Zulässig?
    **Antwort:** Nein. Der Mieterkündigungsverzicht darf bei Befristung höchstens 12 Monate betragen
    (§ 29 Abs 2 MRG), und eine Wertsicherung nur nach oben verstößt im Verbrauchergeschäft gegen
    § 6 Abs 1 Z 5 KSchG (OGH RS0115215). -/
theorem einseitige_wertsicherung_und_zwei_jahre_verzicht :
    let entwurf := { musterMietvertrag with
      dauer := some (.befristet 60 true 24 3)
      wertsicherung := .nurNachOben }
    pruefe entwurf = [.mieterKuendigungsrechtEingeschraenkt, .einseitigeWertsicherungUnwirksam] ∧
    zulaessig entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel D (Zinsminderungsverzicht im Einfamilienhaus): Ein privater Vermieter
    vermietet ein Einfamilienhaus (MRG-Vollausnahme, § 1 Abs 2 Z 5 MRG) auf 2 Jahre und schließt die
    Zinsminderung im Voraus aus. Was ist erlaubt und was nicht?
    **Antwort:** Die 2-Jahres-Befristung ist in der MRG-Vollausnahme zulässig (dort gilt § 29 MRG
    nicht). Der Vorausverzicht auf Zinsminderung bleibt aber auch dort zwingend nichtig
    (§ 1096 Abs 1 Satz 3 ABGB). -/
theorem einfamilienhaus_zwei_jahre_ok_zinsminderung_nicht :
    let entwurf := { musterMietvertrag with
      bereich := .ausnahme
      vermieterUnternehmer := false
      dauer := some (.befristet 24 true 24 6)
      verzichtAufZinsminderung := true }
    pruefe entwurf = [.zinsminderungsverzichtUnwirksam] ∧
    giltAlsUnbefristet entwurf = false := by
  decide

/-- **Frage:** Gegenbeispiel E (Kaution ohne Zinsen und unbeschränktes Kündigungsrecht im
    Teilanwendungsbereich): In einer vermieteten Neubau-Eigentumswohnung (§ 1 Abs 4 MRG) behält der
    Vermieter die Kaution unverzinst auf dem Girokonto und bedingt sich ein freies Kündigungsrecht aus.
    Zulässig?
    **Antwort:** Nein. Sowohl § 16b MRG (fruchtbringende Kautionsveranlagung samt Zinsen, RS0133070)
    als auch § 30 Abs 3 MRG (Kündigungsschutz) gelten ausdrücklich auch im Teilanwendungsbereich
    (§ 1 Abs 4 MRG). -/
theorem teilanwendungsbereich_kaution_und_kuendigungsschutz :
    let entwurf := { musterMietvertrag with
      bereich := .teil
      kaution := some { monatsmieten := 3, fruchtbringendMitZinsen := false }
      vermieterKuendigungUnbeschraenkt := true }
    pruefe entwurf = [.vermieterKuendigungUnzulaessig, .kautionNichtFruchtbringend] ∧
    zulaessig entwurf = false := by
  decide

end AustrianLawLean.Pruefungen.Mietvertrag
