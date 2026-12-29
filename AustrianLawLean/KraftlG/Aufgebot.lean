import AustrianLawLean.Grundlagen.Fristende

/-!
# Kraftloserklärungsgesetz 1951: Aufgebotsfristen, Zahlungssperre und Verlustanzeige

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des Kraftloserklärungsgesetzes 1951
(Gesetzesnummer 10001907) in der Fassung, die am 29. Dezember 2026 gilt. Die Fassung der §§ 1, 6, 8, 11 und 12 gilt seit 1. Jänner
2005 (§ 19 Abs 3 bis 5, BGBl. I Nr. 112/2003); davor gelten andere Fassungen, die nicht gelesen sind. Dokumentnummern der zitierten Bestimmungen: § 1 `NOR40046959`, § 2 `NOR12025220`,
§ 6 `NOR40046960`, § 7 `NOR12025225`, § 8 `NOR40046961`, § 9 `NOR12025227`, § 10 `NOR12025228`, § 11 `NOR40046962`, § 12 `NOR40046963`,
§ 14 `NOR12025232`, § 19 `NOR40046964`.

Zitate (Wortlaut der geltenden Fassung):
* **§ 1 Abs 1:** „Urkunden, die abhanden gekommen oder vernichtet worden sind, können nach den folgenden Bestimmungen für kraftlos
  erklärt werden.“
* **§ 2 Abs 2:** „Insbesondere können folgende Urkunden nicht für kraftlos erklärt werden: 1. Staats- und Banknoten; 2. Einlagescheine
  der Zahlenlotterie sowie Lose der Klassenlotterie und der zu wohltätigen Zwecken veranstalteten Lotterien; 3. die Erneuerungsscheine
  (Talons) der Wertpapiere (§ 16); 4. Karten und Marken des täglichen Verkehrs wie Eintritts- und Fahrkarten, Speisemarken und
  ähnliches.“
* **§ 7:** „Die Aufgebotsfrist beträgt: 1. für Urkunden, die auf den Inhaber lauten oder durch Indossament übertragbar und mit einem
  Blankoindossament versehen sind oder denen auf den Inhaber lautende Zins-, Renten- oder Gewinnanteilscheine beigegeben sind, sowie
  für solche auf den Inhaber lautende Scheine selbst ein Jahr; 2. für Lagerscheine, die durch Indossament übertragen werden können,
  zwei Monate; 3. für alle anderen Urkunden sechs Monate.“
* **§ 8:** „Die Aufgebotsfrist läuft vom Tag der Aufnahme des Edikts in die Ediktsdatei und, wenn es sich um eine der im § 7 Z 1
  bezeichneten Urkunden handelt, vom Tag der ersten Kundmachung im Anzeiger. Ist bei den im § 7 Z 2 genannten Urkunden die bedungene
  Lagerzeit noch nicht abgelaufen, so läuft die Aufgebotsfrist vom ersten Tag nach Ablauf der Lagerzeit.“
* **§ 9 Abs 1:** „Durch die Einleitung des Verfahrens wird die Verjährung gegenüber dem Antragsteller mit dem Tag unterbrochen, an dem
  der Antrag beim zuständigen Gericht gestellt wurde.“
* **§ 9 Abs 2 (Zahlungssperre):** „Der Verpflichtete und seine Erfüllungsgehilfen (Filialen, Zahlstellen) dürfen nach Ablauf des Tages,
  an dem ihnen das Edikt zugestellt oder durch den Anzeiger bekanntgeworden ist oder bei Anwendung der gehörigen Sorgfalt bekanntwerden
  konnte, weder auf Grund der Urkunde […] leisten […].“
* **§ 14 Abs 2:** „Sie ist bis zur Kundmachung des Aufgebots, längstens aber bis zum Ablauf des zweiten, auf den Beginn der
  Bekanntmachung folgenden Kalendermonats ohne Unterbrechung fortzusetzen.“
* **§ 12 Abs 2:** „Der Beschluß, mit dem die Urkunde für kraftlos erklärt wird, hat […] die Feststellung zu enthalten, daß die
  Aufgebotsfrist fruchtlos abgelaufen ist.“

## Geltungsbeginn

* Die Aufgebotsfrist des § 7 ist seit 1951 unverändert. Die Regeln über Beginn und Edikt (§ 6, § 8) gelten seit 1. Jänner 2005, nach § 19 Abs 5 für Edikte, deren Entscheidungsdatum nach
  dem 31. Dezember 2004 liegt; §§ 1, 11 und 12 nach § 19 Abs 4 für Anträge nach diesem Tag. Das Modell nimmt den Beginn (Tag des Edikts)
  als Entscheidungsdatum (Lesart).
  Das Modell rechnet nur Aufgebote, deren Beginn ab diesem Tag liegt; davor ist das Ergebnis `offen`.
* Die Verlustanzeige (§ 14) ist in der geltenden Fassung gerechnet; der Stichtag der Fassung von § 14 ist nicht geprüft.

## Rechtsprechung

Die Abfrage des Nachtabrufs war fehlerhaft: Sie fragte unter der Abkürzung „KWG 1979“ (Kreditwesengesetz) und liefert damit
Treffer, die nicht zu diesem Gesetz gehören. Sie wird hier nicht verwendet. Eine Abfrage unter dem richtigen Titel steht aus
(`judikatur "Kraftloserklärungsgesetz" --gericht Justiz`); bis dahin ist die Rechtsprechung `nicht abgefragt`, und das Modell bildet
keinen Rechtssatz ab.

## Lesarten

* **Monate** (§ 7 Z 2 und 3): Die Frist endet am Tag des gleichen Datums im letzten Monat (Klemmregel `Datum.plusMonate`). Diese
  Zählweise ist eine Lesart nach § 32 Abs 2 AVG; das Gesetz sagt nur „beträgt“.
* **Verschiebung** eines Fristendes auf einen freien Tag: Das Gesetz sagt nichts. Das Modell rechnet beide Regeln (§ 33 Abs 2 AVG und
  Art 5 EuFrÜb, `Fristende.endeAvgOderArt5`) und lässt den Zwischenraum offen. Ein Gericht, das nach dem AußStrG entscheidet, ist
  kein Verwaltungsorgan; welche Regel gilt, ist eine offene Lesart.
* **Ein Aufgebot auf Lagerscheine** (§ 8 Satz 2): Ist die Lagerzeit beim Edikt noch nicht abgelaufen, beginnt die Frist am Tag nach
  dem Ende der Lagerzeit. Am Tag des Endes selbst gilt die Lagerzeit als noch nicht abgelaufen (Lesart).
* **„Auf den Inhaber lautend“** (§ 14 Abs 1) ist eine Eingabe; das Modell unterscheidet die Urkundenarten nach § 7 und nicht die
  Formen des Übertragens (Indossament, Blankoindossament).

## Befunde

* **Die Frist hängt an der Urkundenart, nicht am Wert.** Inhaberpapiere und Scheine mit Zins- oder Rentenscheinen haben zwölf Monate,
  Lagerscheine zwei, alle anderen sechs (`inhaber_laengste`). Das Modell rechnet die Frist nicht aus dem Wert der Urkunde.
* **Eine Anmeldung nach Fristablauf** ist nicht fristgerecht. § 10 Abs 2 sagt, verspätete Anmeldungen seien trotzdem zu prüfen, und
  schließt nur die Wiedereinsetzung aus. Das Modell bildet die Rechtzeitigkeit nach, nicht die Prüfung und nicht die Folge.
* **Der Beschluss kommt erst nach dem Ablauf.** Ein Tag innerhalb der Frist macht die Kraftloserklärung unzulässig (`nein`), ein Tag
  nach beiden möglichen Enden zulässig (`ja`), dazwischen `offen`. Das Modell verlangt nicht die Zustellung der Ediktsdatei an alle
  Beteiligten (§ 6), nur den Ablauf.
* **Zahlungssperre ab dem Tag nach der Zustellung** (§ 9 Abs 2: „nach Ablauf des Tages“): Am Tag der Zustellung selbst gilt sie noch
  nicht (`zahlungssperreWirkt`).

## Nicht modelliert

* § 1 Abs 2 und § 2 Abs 1 (Verfahren nach dem AußStrG; bestehende Vorschriften über Kraftloserklärung bleiben in Geltung), § 3 bis
  § 5 (Antrag, erste Anfrage, Inhalt des Edikts), § 6 Abs 2 (fortlaufende Kundmachung im Anzeiger), § 9 Abs 3 (Vorlage der Urkunde),
  § 10 Abs 1 und 3 (Einstellung, Einsicht), § 11 (zweite Anfrage), § 12 Abs 1 und 3 (weitere Erhebungen, Zustellung), § 13 (Wirkung
  des Beschlusses), § 15 (Zahlungspflicht ohne Kraftloserklärung, Jahresfrist nach der Verjährung), § 16 und § 16a (Talons,
  Anzeiger und Entgelt), § 17 (Wechsel, Schecks und Postsparbücher), § 18 und § 19 (Übergangsrecht).
* Das Entgelt des Herausgebers des Anzeigers (§ 16a Abs 2) und die Gebühr für die Einschaltung (§ 10 Abs 1): Verordnung, nicht
  gelesen.
* Die Frist des § 14 Abs 2 (‚längstens … Kalendermonats‘, die Obergrenze nach dem zweiten Kalendermonat) ist als Obergrenze modelliert; die Kundmachung des Aufgebots
  selbst (Ende der Bekanntmachung) hängt von der Eingabe ab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 7, 8, 9, 12, 14 KraftlG 1951 | `inhaber_laengste`, `anmeldung_samstag`, `kraftlos_grenze`, `verlustanzeige_grenze`

namespace AustrianLawLean.KraftlG.Aufgebot

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Urkundenarten des § 7 (Aufgebotsfrist). Die Zuordnung zur Nummer 1 (auf den Inhaber lautend, Blankoindossament, Zins- oder
    Rentenscheine) ist eine Eingabe, das Modell prüft die Form nicht. -/
inductive Urkundenart where
  | inhaberpapier
  | lagerschein
  | sonstige
  deriving DecidableEq, Repr

/-- § 7 Z 1 bis 3: die Aufgebotsfrist in Monaten (ein Jahr sind zwölf Monate). -/
def aufgebotsfristMonate : Urkundenart → Nat
  | .inhaberpapier => 12
  | .lagerschein => 2
  | .sonstige => 6

/-- § 8 Satz 2: Der Beginn für Lagerscheine. Ist die Lagerzeit (Ende `lagerEnde`) beim Edikt `edikt` noch nicht abgelaufen
    (`edikt ≤ lagerEnde`, Lesart), beginnt die Frist am Tag danach; sonst am Tag des Edikts. -/
def lagerFristBeginn (edikt lagerEnde : Datum) : Datum :=
  if Datum.le edikt lagerEnde then lagerEnde.folgetag else edikt

/-- Stichtag 1. Jänner 2005 (§ 19 Abs 5 für §§ 6 und 8; Lesart: der Beginn gilt als Entscheidungsdatum). -/
def geltungAb2005 (stichtag : Datum) : Bool :=
  Datum.le ⟨2005, 1, 1⟩ stichtag

/-- COVID-19: Die Fristen waren vom 22. März bis 30. April 2020 gehemmt (COVID-19-Justiz-Begleitgesetz für die Gerichte;
    Lesart, hier nicht gegen die Fassung geprüft). Berührt eine Frist diesen Zeitraum, verschiebt sich ihr Ende um höchstens
    die Dauer der Hemmung (Lesart: 40 Tage); ein `ja` nach dem Ende wird dann `offen`, ein `nein` vor dem Ende bleibt. -/
def covidHemmungBeruehrt (beginn tag ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && Datum.le tag (ende.plusTage 40)

/-- § 7 in Verbindung mit § 8: der rechnerische letzte Tag der Aufgebotsfrist (Monatsrechnung ab dem Beginn). -/
def aufgebotsfristRechnerisch (u : Urkundenart) (beginn : Datum) : Datum :=
  beginn.plusMonate (aufgebotsfristMonate u)

/-- § 10 Abs 2: Rechtzeitigkeit einer Anmeldung Dritter am Tag `tag`: Frist nach § 7 mit Verschiebung nach der Lesart
    (`Fristende.rechtzeitigAvgOderArt5`). Vor 2005 `offen`. Die Folge der Versäumnis (keine Wiedereinsetzung) ist hier nicht modelliert. -/
def anmeldungFristgerecht (u : Urkundenart) (beginn tag : Datum) : Wertung :=
  if geltungAb2005 beginn then
    let w := Fristende.rechtzeitigAvgOderArt5 (aufgebotsfristRechnerisch u beginn) tag
    if covidHemmungBeruehrt beginn tag (aufgebotsfristRechnerisch u beginn) && w = .nein then .offen else w
  else .offen

/-- § 12 Abs 2 (fruchtloser Ablauf), nur die Frist: ob der Ablauf der Aufgebotsfrist am Tag `tag` vorüber ist; Klage und Einstellung (§ 10, § 12 Abs 1) sind nicht berücksichtigt. `ja`, wenn der Tag nach
    dem spätesten möglichen Ende liegt; `nein`, wenn er bis zum frühesten möglichen Ende fällt; dazwischen `offen`. Vor 2005 `offen`. -/
def kraftloserklaerungFristAbgelaufen (u : Urkundenart) (beginn tag : Datum) : Wertung :=
  if geltungAb2005 beginn then
    let e := Fristende.endeAvgOderArt5 (aufgebotsfristRechnerisch u beginn)
    let w : Wertung :=
      if e.spaet < tag.toTag then .ja
      else if tag.toTag ≤ e.frueh then .nein
      else .offen
    if covidHemmungBeruehrt beginn tag (aufgebotsfristRechnerisch u beginn) && w = .ja then .offen else w
  else .offen

/-- § 9 Abs 2: Die Zahlungssperre wirkt nach Ablauf des Tages der Zustellung des Edikts (Lesart: ab dem folgenden Tag). Nur der Beginn
    ist modelliert: Das Ende der Sperre (Einstellung, Kraftloserklärung; § 9 Abs 2 Satz 2) und die Ausnahmen (§ 9 Abs 2 Satz 3, § 17 Abs 1)
    sind nicht gerechnet. -/
def zahlungssperreWirkt (zustellung tag : Datum) : Bool :=
  Datum.lt zustellung tag

/-- § 14 Abs 2: letzter Tag der Verlustanzeige: das Ende des zweiten Kalendermonats nach dem Beginn der Bekanntmachung. -/
def verlustanzeigeLetzterTag (beginn : Datum) : Datum :=
  let g := beginn.monat - 1 + 2
  let j := beginn.jahr + g / 12
  let m := g % 12 + 1
  ⟨j, m, Datum.tageImMonat j m⟩

/-- § 14 Abs 2: Die Bekanntmachung läuft am Tag `tag` noch. `offen` bis zum letzten Tag (das Aufgebot kann sie früher beenden),
    `nein` danach. -/
def verlustanzeigeLaeuft (beginn tag : Datum) : Wertung :=
  if Datum.lt (verlustanzeigeLetzterTag beginn) tag then .nein else .offen

/-- § 2 Abs 2: Urkundengattungen, die nicht für kraftlos erklärt werden können (Nummern 1 bis 4), und die Gattung, die das Gesetz
    mit „ähnliches“ nennt (Lesart: `nein`). -/
inductive Urkundengattung where
  | staatsOderBanknote
  | lotterieEinlageOderLos
  | talon
  | verkehrskarte
  | aehnlicheMarke
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Z 1 bis 4: `nein` für die genannten Gattungen. Lesart: „und ähnliches“ bezieht sich auf die Karten und Marken des täglichen
    Verkehrs, also auch `nein`. Andere Urkunden sind `offen` (§ 1 Abs 1 erlaubt es, § 2 Abs 1 lässt bestehende Vorschriften gelten). -/
def kraftloserklaerbar : Urkundengattung → Wertung
  | .staatsOderBanknote => .nein
  | .lotterieEinlageOderLos => .nein
  | .talon => .nein
  | .verkehrskarte => .nein
  | .aehnlicheMarke => .nein
  | .sonstige => .offen

/-- § 1 Abs 1: Die Urkunde muss abhanden gekommen oder vernichtet sein (notwendige Bedingung, Eingabe `verloren`), und die Gattung
    darf nicht ausgeschlossen sein. Beide Bedingungen müssen erfüllt sein: die Verknüpfung ist `und` nach Kleene. -/
def kraftloserklaerbarNach (g : Urkundengattung) (verloren : Wertung) : Wertung :=
  Wertung.und (kraftloserklaerbar g) verloren

/-! ## Beispiele und Sätze -/

/-- § 7: Inhaberpapiere haben die längste Frist, Lagerscheine die kürzeste. -/
theorem inhaber_laengste :
    aufgebotsfristMonate .lagerschein < aufgebotsfristMonate .sonstige ∧
    aufgebotsfristMonate .sonstige < aufgebotsfristMonate .inhaberpapier := by decide

/-- § 7 Z 3 an der Grenze: Beginn am 15. März 2026, die Frist endet am 15. September 2026 (ein Dienstag, kein freier Tag), am
    16. September ist die Anmeldung nicht mehr rechtzeitig. -/
theorem anmeldung_grenze :
    anmeldungFristgerecht .sonstige ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .ja ∧
    anmeldungFristgerecht .sonstige ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = .nein := by decide

/-- Nicht-Leerheit mit Verschiebung: Beginn am 1. Februar 2026, die Frist endet am 1. August 2026 (Samstag). Nach beiden Lesarten
    gilt der Montag, der 3. August: bis dahin rechtzeitig, am 4. August nicht. -/
theorem anmeldung_samstag :
    anmeldungFristgerecht .sonstige ⟨2026, 2, 1⟩ ⟨2026, 8, 3⟩ = .ja ∧
    anmeldungFristgerecht .sonstige ⟨2026, 2, 1⟩ ⟨2026, 8, 4⟩ = .nein := by decide

/-- Vor 2005 ist die Anmeldung nicht geprüft: `offen` (der Stichtag selbst ist `geltungAb2005`). -/
theorem anmeldung_vor_2005 : geltungAb2005 ⟨2004, 12, 31⟩ = false ∧ geltungAb2005 ⟨2005, 1, 1⟩ = true := by decide

/-- COVID-19: Ein Aufgebot vom 1. Februar 2020 hat eine Frist bis 1. August 2020 (ein Samstag, also Montag, 3. August), die die Zeit vom
    22. März bis 30. April 2020 umfasst. Eine Anmeldung am 1. April bleibt `ja` (die Hemmung verlängert nur), am 4. August `offen`
    statt `nein`, weil die Hemmung das Ende verschiebt. -/
theorem anmeldung_covid_offen :
    anmeldungFristgerecht .sonstige ⟨2020, 2, 1⟩ ⟨2020, 4, 1⟩ = .ja ∧ anmeldungFristgerecht .sonstige ⟨2020, 2, 1⟩ ⟨2020, 8, 4⟩ = .offen := by decide

/-- § 12 Abs 2 an der Grenze: am letzten Tag der Frist (15. September 2026) ist die Kraftloserklärung `nein`, am 16. September `ja`. -/
theorem kraftlos_grenze :
    kraftloserklaerungFristAbgelaufen .sonstige ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .nein ∧
    kraftloserklaerungFristAbgelaufen .sonstige ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = .ja := by decide

/-- Am Samstag, dem 1. August 2026, ist die Kraftloserklärung `nein`: die Frist läuft nach beiden Lesarten bis zum Montag, dem 3. August. -/
theorem kraftlos_samstag_nein : kraftloserklaerungFristAbgelaufen .sonstige ⟨2026, 2, 1⟩ ⟨2026, 8, 1⟩ = .nein := by decide

/-- § 9 Abs 2: Am Tag der Zustellung gilt die Zahlungssperre noch nicht, am folgenden Tag schon. -/
theorem zahlungssperre_grenze :
    zahlungssperreWirkt ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = false ∧ zahlungssperreWirkt ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ = true := by decide

/-- § 14 Abs 2: Der letzte Tag der Verlustanzeige nach einem Beginn im März ist der 31. Mai, nach einem Beginn im Dezember der 28. Februar
    des Folgejahres (Jahreswechsel, Nicht-Schaltjahr). -/
theorem verlustanzeige_letzter_tag :
    verlustanzeigeLetzterTag ⟨2026, 3, 15⟩ = ⟨2026, 5, 31⟩ ∧
    verlustanzeigeLetzterTag ⟨2026, 12, 1⟩ = ⟨2027, 2, 28⟩ := by decide

/-- § 14 Abs 2: am 31. Mai `offen`, am 1. Juni `nein` (die Bekanntmachung darf nicht länger laufen). -/
theorem verlustanzeige_grenze :
    verlustanzeigeLaeuft ⟨2026, 3, 15⟩ ⟨2026, 5, 31⟩ = .offen ∧
    verlustanzeigeLaeuft ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩ = .nein := by decide

/-- § 8 Satz 2: Lagerzeit noch nicht abgelaufen (Ende am 31. März, Edikt am 1. März): die Frist beginnt am 1. April. Ist sie vor dem Edikt
    schon abgelaufen (Ende 28. Februar), beginnt sie mit dem Edikt. -/
theorem lager_beginn :
    lagerFristBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ ∧
    lagerFristBeginn ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = ⟨2026, 3, 1⟩ := by decide

/-- § 2 Abs 2 Z 1 bis 4 sind ausgeschlossen (`nein`); „ähnliches“ bleibt offen. -/
theorem nicht_kraftloserklaerbar :
    kraftloserklaerbar .staatsOderBanknote = .nein ∧ kraftloserklaerbar .talon = .nein ∧
    kraftloserklaerbar .aehnlicheMarke = .nein ∧ kraftloserklaerbar .sonstige = .offen := by decide

/-- Feststehend schlägt offen: eine ausgeschlossene Gattung bleibt `nein`, auch wenn der Verlust offen ist. Eine zulässige Gattung
    ohne geklärten Verlust bleibt `offen`, nicht `ja`. -/
theorem verlust_und_gattung :
    kraftloserklaerbarNach .staatsOderBanknote .offen = .nein ∧ kraftloserklaerbarNach .sonstige .ja = .offen := by decide

end AustrianLawLean.KraftlG.Aufgebot
