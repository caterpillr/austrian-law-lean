import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Kraftloserklärungsgesetz 1951: Aufgebotsfristen, Zahlungssperre und Verlustanzeige

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Gesamtfassung des Kraftloserklärungsgesetzes 1951
(Gesetzesnummer 10001907) in der Fassung, die am 29. Dezember 2026 gilt. Die Fassung der §§ 1, 6, 8, 11 und 12 gilt seit 1. Jänner
2005 (§ 19 Abs 3 bis 5, BGBl. I Nr. 112/2003); davor gelten andere Fassungen, die nicht gelesen sind. Dokumentnummern der zitierten Bestimmungen: § 1 `NOR40046959`, § 2 `NOR12025220`,
§ 6 `NOR40046960`, § 7 `NOR12025225`, § 8 `NOR40046961`, § 9 `NOR12025227`, § 10 `NOR12025228`, § 11 `NOR40046962`, § 12 `NOR40046963`,
§ 14 `NOR12025232`, § 17 `NOR12025235`, § 19 `NOR40046964`.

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
* **§ 17 Abs 1 (Wechsel, Schecks, Urkunden nach Art 90 Wechselgesetz):** „Die Kundmachung im Anzeiger und die Zahlungssperre im
  Sinne des § 9 Abs. 2 finden jedoch nicht statt.“
* **§ 12 Abs 2:** „Der Beschluß, mit dem die Urkunde für kraftlos erklärt wird, hat […] die Feststellung zu enthalten, daß die
  Aufgebotsfrist fruchtlos abgelaufen ist.“

## Geltungsbeginn

* Die Aufgebotsfrist des § 7 ist seit 1951 unverändert. Die Regeln über Beginn und Edikt (§ 6, § 8) gelten seit 1. Jänner 2005, nach § 19 Abs 5 für Edikte, deren Entscheidungsdatum nach
  dem 31. Dezember 2004 liegt; §§ 1, 11 und 12 nach § 19 Abs 4 für Anträge nach diesem Tag. Das Modell nimmt den Beginn (Tag des Edikts)
  als Entscheidungsdatum (Lesart).
  Das Modell rechnet nur Aufgebote, deren Beginn ab diesem Tag liegt; davor ist das Ergebnis `offen`.
* Die Verlustanzeige (§ 14) ist in der geltenden Fassung gerechnet; der Stichtag der Fassung von § 14 ist nicht geprüft.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 bei der Justiz: nach der Norm (in den Entscheidungen ‚KEG‘) §§ 7, 9, 10 und 12 (3, 3, 1 und 3
Rechtssätze; §§ 8 und 14 ohne Treffer; die anderen Paragraphen sind nicht nach der Norm abgefragt) und nach den Wörtern ‚Kraftloserklärungsgesetz‘ und ‚Aufgebotsfrist‘ (18 und 15 Treffer).
Gelesen sind von den Wörtertreffern die neueren Entscheidungen, nicht alle. Bei den OGH-Entscheidungen steht die ECLI nicht im
gelesenen Seitentext.

* OGH 8. April 1992, 2 Ob 515/92: Die im Edikt bestimmte Aufgebotsfrist ist eine gerichtliche Entscheidung, die mit Rekurs
  anzufechten ist und in Rechtskraft erwächst; sie wird nicht nachträglich auf Antrag geändert.
* OGH 27. Februar 1992, 6 Ob 506/92: Der Verpflichtete als Antragsteller ist durch eine zu kurze Frist nicht beschwert, weil er mit
  dem Antrag nach § 11 zuwarten kann; nebenbei (‚zumal auch‘): das Gericht wäre an eine zu kurze Frist nicht gebunden.
* OGH 26. August 2004, 6 Ob 130/04t: Eine zu kurze Frist beseitigt die Rechtskraft der Kraftloserklärung nicht; für einen
  Effektenkassa-Bon, der kein Lagerschein ist, war die Frist von zwei Monaten zu kurz.
* OLG Innsbruck 10. Juni 2025, 3 R 28/25d (ECLI:AT:OLG0819:2025:00300R00028.25D.0610.000): Für ein Sparbuch, dessen Inhaber
  identifiziert ist, gilt die Frist des § 7 Z 3, nicht die der Z 1.
* OGH 17. Oktober 2002, 8 Ob 206/02f: Abhanden gekommen (§ 1 Abs 1 nennt daneben vernichtete Urkunden) ist nicht, was sich in fremden,
  aber bekannten Händen befindet.

## Spannungen

### Eine zu kurze Frist im Edikt steht neben der längeren Frist des Gesetzes
**Art:** Ergänzung

**Wortlaut:** § 7: „Die Aufgebotsfrist beträgt: 1. für Urkunden, die auf den Inhaber lauten“ (`NOR12025225`)

**Rechtsprechung:** OGH 8. April 1992, 2 Ob 515/92: Die Frist des Edikts erwächst in Rechtskraft. OGH 27. Februar 1992, 6 Ob 506/92:
Der antragstellende Verpflichtete ist durch eine zu kurze Frist nicht beschwert, weil er mit dem Antrag nach § 11 zuwarten kann; nebenbei
(‚zumal auch‘): das Gericht wäre an eine zu kurze Frist nicht gebunden. OGH 26. August 2004, 6 Ob 130/04t: Die Kraftloserklärung nach
zu kurzer Frist bleibt rechtskräftig.

**Modell:** Die Frist des Edikts ist eine eigene Eingabe in Monaten. Eine längere oder gleiche Frist gilt (`anmeldung_edikt_laenger`); bei
einer kürzeren ist das Ergebnis zwischen beiden Enden `offen` (`anmeldung_edikt_abweichend`).

## Lesarten

* **Fristrechnung:** Das Verfahren richtet sich nach dem AußStrG (§ 1 Abs 2). Dessen § 23 Abs 1 verweist auf die §§ 125 und 126
  ZPO: Eine Monatsfrist endet am Tag des gleichen Datums (§ 125 Abs 2 ZPO, Klemmregel `Datum.plusMonate`), und ein Ende an einem
  Samstag, Sonntag, Feiertag oder Karfreitag rückt auf den nächsten Werktag (§ 126 Abs 2 ZPO, `AussStrG.Fristen.verschoben`).
  Dass die Aufgebotsfrist eine Frist des Verfahrens in diesem Sinn ist, ist eine Lesart.
* **Frühjahr 2020:** § 1 Abs 1 1. COVID-19-JuBG unterbrach die verfahrensrechtlichen Fristen in gerichtlichen Verfahren bis 30. April
  2020; sie begannen neu (`Grundlagen.GerichtsfristFruehjahr2020`). Ob die Aufgebotsfrist darunter fällt, ist eine Lesart: Zwischen dem
  alten und dem neu gerechneten Ende ist das Ergebnis `offen`.
* **Ein Aufgebot auf Lagerscheine** (§ 8 Satz 2): Ist die Lagerzeit beim Edikt noch nicht abgelaufen, beginnt die Frist am Tag nach
  dem Ende der Lagerzeit. Am Tag des Endes selbst gilt die Lagerzeit als noch nicht abgelaufen (Lesart).
* **Formen des Übertragens** (Indossament, Blankoindossament): Das Modell unterscheidet nur die Urkundenarten nach § 7.

## Befunde

* **Die Frist hängt an der Urkundenart, nicht am Wert.** Inhaberpapiere und Scheine mit Zins- oder Rentenscheinen haben zwölf Monate,
  Lagerscheine zwei, alle anderen sechs (`inhaber_laengste`). Das Modell rechnet die Frist nicht aus dem Wert der Urkunde.
* **Eine Anmeldung nach Fristablauf** ist nicht fristgerecht. § 10 Abs 2 sagt, verspätete Anmeldungen seien trotzdem zu prüfen, und
  schließt nur die Wiedereinsetzung aus. Das Modell bildet die Rechtzeitigkeit nach, nicht die Prüfung und nicht die Folge.
* **Der Beschluss kommt erst nach dem Ablauf.** Bis zum letzten Tag der Frist ist sie nicht abgelaufen (`nein`), danach schon
  (`ja`); bei den 2020 unterbrochenen Fristen und bei einer im Edikt zu kurz bestimmten Frist liegt dazwischen ein Zeitraum `offen`. Das Modell verlangt nicht die Zustellung des Edikts an alle
  Beteiligten (§ 6), nur den Ablauf.
* **Zahlungssperre ab dem Tag nach der Zustellung** (§ 9 Abs 2: „nach Ablauf des Tages“): Am Tag der Zustellung oder Kenntnis selbst gilt sie noch
  nicht (`zahlungssperreBegonnen`). Bei Wechseln, Schecks und den anderen Urkunden nach Art 90 Wechselgesetz findet sie nicht statt
  (§ 17 Abs 1 Satz 2; Eingabe `wechselrechtlich`).

## Nicht modelliert

* § 1 Abs 2 und § 2 Abs 1 (Verfahren nach dem AußStrG; bestehende Vorschriften über Kraftloserklärung bleiben in Geltung), § 3 bis
  § 5 (Antrag, erste Anfrage, Inhalt des Edikts; wer antragsberechtigt ist, § 3 Abs 1, prüft das Modell nicht), § 6 Abs 2 (fortlaufende Kundmachung im Anzeiger), § 9 Abs 3 (Vorlage der Urkunde),
  § 10 Abs 1 und 3 (Einstellung, Einsicht), § 11 (zweite Anfrage; nach Abs 2 wird das Verfahren eingestellt und die Urkunde nicht für kraftlos erklärt, was Ergebnisse ändert), § 12 Abs 1 und 3 (weitere Erhebungen, Zustellung), § 13 (Wirkung
  des Beschlusses, befreiende Leistung; ändert Ergebnisse), § 15 (Zahlungspflicht ohne Kraftloserklärung, Jahresfrist nach der Verjährung), § 16 und § 16a (Talons: während
  des Verfahrens über die Haupturkunde unwirksam und mit ihr kraftlos; Anzeiger und Entgelt), § 17 (Wechsel, Schecks und
  Postsparbücher, außer dem Entfall der Zahlungssperre), § 18 und § 19 (Übergangsrecht).
* § 14 Abs 1: welche Urkunden eine Verlustanzeige haben können (nur auf den Inhaber lautende, die für kraftlos erklärt werden
  können; nicht Einlagebücher, Versicherungsscheine, Pfandscheine und andere). `verlustanzeigeLaeuft` prüft nur die Dauer.
* Das Entgelt des Herausgebers des Anzeigers (§ 16a Abs 2) und die Gebühr für die Einschaltung (§ 10 Abs 1): Verordnung, nicht
  gelesen.
* Die Frist des § 14 Abs 2 (‚längstens … Kalendermonats‘, die Obergrenze nach dem zweiten Kalendermonat) ist als Obergrenze modelliert; die Kundmachung des Aufgebots
  selbst (Ende der Bekanntmachung) hängt von der Eingabe ab.

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert 10001907/p2/abs1: bestehende Vorschriften zur Kraftloserklärung bleiben unberührt.
@nicht-modelliert 10001907/p9/abs3: die Vorlage der Urkunde ist nicht modelliert.
@nicht-modelliert 10001907/p14/abs1: welche Urkunden eine Verlustanzeige haben können, ist nicht geprüft.
@nicht-modelliert 10001907/p14/abs3: die Wirkung gegen den Verpflichteten ist nicht modelliert.
@nicht-modelliert 10001907/p9/abs1: die Unterbrechung der Verjährung ist nicht modelliert.
@nicht-modelliert 10001907/p9/abs2/satz2-4: Ende und Ausnahmen der Zahlungssperre sind nicht gerechnet.
-/

-- Modultabelle: §§ 1, 2, 7, 8, 9, 12, 14, 17 KraftlG 1951 | `inhaber_laengste`, `anmeldung_samstag`, `kraftlos_grenze`, `verlustanzeige_grenze`

namespace AustrianLawLean.KraftlG.Aufgebot

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-- Die Urkundenarten des § 7 (Aufgebotsfrist). Die Zuordnung zur Nummer 1 (auf den Inhaber lautend, Blankoindossament, Zins- oder
    Rentenscheine) ist eine Eingabe, das Modell prüft die Form nicht. Ein Sparbuch mit identifiziertem Inhaber gehört nach OLG
    Innsbruck 3 R 28/25d zu Nummer 3. `indossamentLagerschein` (Nummer 2) ist nur ein Lagerschein, der durch Indossament übertragen
    werden kann; ein anderer Lagerschein gehört zu `sonstige` (sechs Monate). -/
inductive Urkundenart where
  | inhaberpapier
  | indossamentLagerschein
  | sonstige
  deriving DecidableEq, Repr

/-- § 7 Z 1 bis 3: die Aufgebotsfrist in Monaten (ein Jahr sind zwölf Monate).
    * @key 10001907/p7/t1/satz1, 10001907/p7/z1, 10001907/p7/z2, 10001907/p7/z3/satz1 -/
def aufgebotsfristMonate : Urkundenart → Nat
  | .inhaberpapier => 12
  | .indossamentLagerschein => 2
  | .sonstige => 6

/-- § 8 Satz 2: Der Beginn für Lagerscheine. Ist die Lagerzeit (Ende `lagerEnde`) beim Edikt `edikt` noch nicht abgelaufen
    (`edikt ≤ lagerEnde`, Lesart), beginnt die Frist am Tag danach; sonst am Tag des Edikts.
    * @key 10001907/p8/t1/satz2 -/
def lagerFristBeginn (edikt lagerEnde : Datum) : Datum :=
  if Datum.le edikt lagerEnde then lagerEnde.folgetag else edikt

/-- Stichtag 1. Jänner 2005 (§ 19 Abs 5 für §§ 6 und 8; Lesart: der Beginn gilt als Entscheidungsdatum). -/
def geltungAb2005 (stichtag : Datum) : Bool :=
  Datum.le ⟨2005, 1, 1⟩ stichtag

/-- § 8: der rechnerische letzte Tag einer Aufgebotsfrist von `monate` Monaten (Monatsrechnung ab dem Beginn). -/
def aufgebotsfristRechnerisch (monate : Nat) (beginn : Datum) : Datum :=
  beginn.plusMonate monate

/-- § 7 mit § 1 Abs 2 KraftlG, § 23 Abs 1 AußStrG und §§ 125, 126 ZPO: der letzte Tag der Aufgebotsfrist ab dem Tag `ab`, ohne die
    Unterbrechung von 2020. -/
def aufgebotsfristEndeTag (monate : Nat) (ab : Tag) : Tag :=
  AustrianLawLean.AussStrG.Fristen.verschoben Fristende.argKalender (aufgebotsfristRechnerisch monate (Datum.ofTag ab)).toTag

/-- Das Ende einer Frist von `monate` Monaten: ohne Unterbrechung ein Tag. Unterbrach § 1 Abs 1 1. COVID-19-JuBG die Frist, liegt es
    zwischen dem alten und dem ab 1. Mai 2020 neu gerechneten Tag (Lesart, siehe Kopf). -/
def fristEndeMonate (monate : Nat) (beginn : Datum) : Fristende.Ende :=
  Fristende.Ende.aus (aufgebotsfristEndeTag monate beginn.toTag)
    (Grundlagen.GerichtsfristFruehjahr2020.letzterTag (aufgebotsfristEndeTag monate) beginn.toTag)

/-- Das Ende der Aufgebotsfrist aus der gesetzlichen Frist (§ 7) und der im Edikt bestimmten (`ediktMonate`, § 5 Abs 2 Z 3). Ist die Frist
    des Edikts mindestens so lang wie die des § 7, gilt sie (rechtskräftige gerichtliche Entscheidung, OGH 2 Ob 515/92). Ist sie kürzer,
    liegt das Ende zwischen beiden (Spannung im Kopf). -/
def aufgebotsfristEnde (u : Urkundenart) (ediktMonate : Nat) (beginn : Datum) : Fristende.Ende :=
  let g := fristEndeMonate (aufgebotsfristMonate u) beginn
  let e := fristEndeMonate ediktMonate beginn
  if aufgebotsfristMonate u ≤ ediktMonate then e
  else Fristende.Ende.aus (min g.frueh e.frueh) (max g.spaet e.spaet)

/-- § 10 Abs 2: Rechtzeitigkeit einer Anmeldung Dritter am Tag `tag`. Vor 2005 `offen`. Die Folge der Versäumnis (Prüfung bis zum
    Beschluss, keine Wiedereinsetzung) ist hier nicht modelliert. -/
def anmeldungFristgerecht (u : Urkundenart) (ediktMonate : Nat) (beginn tag : Datum) : Wertung :=
  if geltungAb2005 beginn then (aufgebotsfristEnde u ediktMonate beginn).rechtzeitig tag.toTag else .offen

/-- § 12 Abs 2 (fruchtloser Ablauf), nur die Frist: ob die Aufgebotsfrist am Tag `tag` abgelaufen ist; Klage und Einstellung (§ 10,
    § 11 Abs 2, § 12 Abs 1) sind nicht berücksichtigt. Vor 2005 `offen`. -/
def kraftloserklaerungFristAbgelaufen (u : Urkundenart) (ediktMonate : Nat) (beginn tag : Datum) : Wertung :=
  if geltungAb2005 beginn then Wertung.nicht ((aufgebotsfristEnde u ediktMonate beginn).rechtzeitig tag.toTag) else .offen

/-- § 9 Abs 2: Die Zahlungssperre wirkt nach Ablauf des Tages `kenntnis` (Lesart: ab dem folgenden Tag). `kenntnis` ist der früheste
    Tag, an dem dem Verpflichteten das Edikt zugestellt oder durch den Anzeiger bekanntgeworden ist oder bei gehöriger Sorgfalt
    bekanntwerden konnte. `wechselrechtlich`: Wechsel, Scheck oder andere Urkunde nach Art 90 Wechselgesetz; dort findet die Sperre
    nicht statt (§ 17 Abs 1 Satz 2). Nur der Beginn ist modelliert: Das Ende der Sperre (Einstellung, Kraftloserklärung; § 9 Abs 2
    Satz 2) und die Ausnahmen des § 9 Abs 2 Satz 3 und 4 sind nicht gerechnet.
    * @key 10001907/p9/abs2/satz1 -/
def zahlungssperreBegonnen (kenntnis tag : Datum) (wechselrechtlich : Bool) : Bool :=
  !wechselrechtlich && Datum.lt kenntnis tag

/-- § 14 Abs 2: letzter Tag der Verlustanzeige: das Ende des zweiten Kalendermonats nach dem Beginn der Bekanntmachung. -/
def verlustanzeigeLetzterTag (beginn : Datum) : Datum :=
  let g := beginn.monat - 1 + 2
  let j := beginn.jahr + g / 12
  let m := g % 12 + 1
  ⟨j, m, Datum.tageImMonat j m⟩

/-- § 14 Abs 2: Die Bekanntmachung läuft am Tag `tag` noch. `offen` bis zum letzten Tag (das Aufgebot kann sie früher beenden),
    `nein` danach.
    * @key 10001907/p14/abs2/satz3 -/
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
    Verkehrs, also auch `nein`. Andere Urkunden sind `offen` (§ 1 Abs 1 erlaubt es, § 2 Abs 1 lässt bestehende Vorschriften gelten).
    * @key 10001907/p2/abs2 -/
def kraftloserklaerbar : Urkundengattung → Wertung
  | .staatsOderBanknote => .nein
  | .lotterieEinlageOderLos => .nein
  | .talon => .nein
  | .verkehrskarte => .nein
  | .aehnlicheMarke => .nein
  | .sonstige => .offen

/-- § 1 Abs 1: Die Urkunde muss abhanden gekommen oder vernichtet sein (notwendige Bedingung, Eingabe `verloren`), und die Gattung
    darf nicht ausgeschlossen sein. In fremden, aber bekannten Händen ist eine Urkunde nicht abhanden gekommen (OGH 8 Ob 206/02f). Beide Bedingungen müssen erfüllt sein: die Verknüpfung ist `und` nach Kleene. -/
def kraftloserklaerbarNach (g : Urkundengattung) (verloren : Wertung) : Wertung :=
  Wertung.und (kraftloserklaerbar g) verloren

/-! ## Beispiele und Sätze -/

/-- § 7: Inhaberpapiere haben die längste Frist, Lagerscheine die kürzeste. -/
theorem inhaber_laengste :
    aufgebotsfristMonate .indossamentLagerschein < aufgebotsfristMonate .sonstige ∧
    aufgebotsfristMonate .sonstige < aufgebotsfristMonate .inhaberpapier := by decide +kernel

/-- § 7 Z 3 an der Grenze: Beginn am 15. März 2026, die Frist endet am 15. September 2026 (ein Dienstag, kein freier Tag), am
    16. September ist die Anmeldung nicht mehr rechtzeitig. -/
theorem aufgebot_anmeldung_grenze :
    anmeldungFristgerecht .sonstige 6 ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .ja ∧
    anmeldungFristgerecht .sonstige 6 ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = .nein := by decide +kernel

/-- Nicht-Leerheit mit Verschiebung: Beginn am 1. Februar 2026, die Frist endet am 1. August 2026 (Samstag). Nach § 126 Abs 2 ZPO
    gilt der Montag, der 3. August: bis dahin rechtzeitig, am 4. August nicht. -/
theorem anmeldung_samstag :
    anmeldungFristgerecht .sonstige 6 ⟨2026, 2, 1⟩ ⟨2026, 8, 3⟩ = .ja ∧
    anmeldungFristgerecht .sonstige 6 ⟨2026, 2, 1⟩ ⟨2026, 8, 4⟩ = .nein := by decide +kernel

/-- Vor 2005 ist die Anmeldung nicht geprüft: `offen` (der Stichtag selbst ist `geltungAb2005`). -/
theorem anmeldung_vor_2005 : geltungAb2005 ⟨2004, 12, 31⟩ = false ∧ geltungAb2005 ⟨2005, 1, 1⟩ = true ∧
    anmeldungFristgerecht .sonstige 6 ⟨2004, 12, 31⟩ ⟨2005, 3, 1⟩ = .offen := by decide +kernel

/-- Edikt mit abweichender Frist (zwei statt sechs Monate, Beginn 15. März 2026): bis zum 15. Mai rechtzeitig, danach bis zum
    15. September `offen`, dann `nein`; am 15. September ist der Ablauf `offen`. -/
theorem anmeldung_edikt_abweichend :
    anmeldungFristgerecht .sonstige 2 ⟨2026, 3, 15⟩ ⟨2026, 5, 15⟩ = .ja ∧
    anmeldungFristgerecht .sonstige 2 ⟨2026, 3, 15⟩ ⟨2026, 5, 18⟩ = .offen ∧
    anmeldungFristgerecht .sonstige 2 ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = .nein ∧
    kraftloserklaerungFristAbgelaufen .sonstige 2 ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .offen := by decide +kernel

/-- Edikt mit längerer Frist (zwölf statt sechs Monate, Beginn 15. März 2026): sie gilt. Am 15. Jänner 2027 ist die Anmeldung
    rechtzeitig und die Frist nicht abgelaufen. -/
theorem anmeldung_edikt_laenger :
    anmeldungFristgerecht .sonstige 12 ⟨2026, 3, 15⟩ ⟨2027, 1, 15⟩ = .ja ∧
    kraftloserklaerungFristAbgelaufen .sonstige 12 ⟨2026, 3, 15⟩ ⟨2027, 1, 15⟩ = .nein := by decide +kernel

/-- Frühjahr 2020: Ein Aufgebot vom 1. Februar 2020 über sechs Monate endet ohne Unterbrechung am Montag, dem 3. August, neu gerechnet
    ab 1. Mai am Montag, dem 2. November 2020 (der 1. November ist ein Sonntag). Dazwischen `offen`, danach `nein`. -/
theorem anmeldung_2020 :
    anmeldungFristgerecht .sonstige 6 ⟨2020, 2, 1⟩ ⟨2020, 8, 3⟩ = .ja ∧ anmeldungFristgerecht .sonstige 6 ⟨2020, 2, 1⟩ ⟨2020, 8, 4⟩ = .offen ∧
    anmeldungFristgerecht .sonstige 6 ⟨2020, 2, 1⟩ ⟨2020, 11, 2⟩ = .offen ∧
    anmeldungFristgerecht .sonstige 6 ⟨2020, 2, 1⟩ ⟨2020, 11, 3⟩ = .nein := by decide +kernel

/-- Frühjahr 2020, Kraftloserklärung: am 20. September 2020 `offen` (nicht sicher abgelaufen), am 3. November `ja`. -/
theorem kraftlos_2020 :
    kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2020, 2, 1⟩ ⟨2020, 9, 20⟩ = .offen ∧
    kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2020, 2, 1⟩ ⟨2020, 11, 3⟩ = .ja := by decide +kernel

/-- § 12 Abs 2 an der Grenze: am letzten Tag der Frist (15. September 2026) ist die Aufgebotsfrist noch nicht abgelaufen (`nein`), am 16. September schon (`ja`). -/
theorem kraftlos_grenze :
    kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = .nein ∧
    kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = .ja := by decide +kernel

/-- Am Samstag, dem 1. August 2026, ist die Aufgebotsfrist noch nicht abgelaufen (`nein`): die Frist läuft bis zum Montag, dem 3. August. -/
theorem kraftlos_samstag_nein : kraftloserklaerungFristAbgelaufen .sonstige 6 ⟨2026, 2, 1⟩ ⟨2026, 8, 1⟩ = .nein := by decide +kernel

/-- § 9 Abs 2: Am Tag der Zustellung oder Kenntnis gilt die Zahlungssperre noch nicht, am folgenden Tag schon; für Wechsel und
    Schecks nie (§ 17 Abs 1). -/
theorem zahlungssperre_grenze :
    zahlungssperreBegonnen ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ false = false ∧ zahlungssperreBegonnen ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ false = true ∧
    zahlungssperreBegonnen ⟨2026, 3, 10⟩ ⟨2026, 3, 11⟩ true = false := by decide +kernel

/-- § 14 Abs 2: Der letzte Tag der Verlustanzeige nach einem Beginn im März ist der 31. Mai, nach einem Beginn im Dezember der 28. Februar
    des Folgejahres (Jahreswechsel, Nicht-Schaltjahr). -/
theorem verlustanzeige_letzter_tag :
    verlustanzeigeLetzterTag ⟨2026, 3, 15⟩ = ⟨2026, 5, 31⟩ ∧
    verlustanzeigeLetzterTag ⟨2026, 12, 1⟩ = ⟨2027, 2, 28⟩ := by decide +kernel

/-- § 14 Abs 2: am 31. Mai `offen`, am 1. Juni `nein` (die Bekanntmachung darf nicht länger laufen). -/
theorem verlustanzeige_grenze :
    verlustanzeigeLaeuft ⟨2026, 3, 15⟩ ⟨2026, 5, 31⟩ = .offen ∧
    verlustanzeigeLaeuft ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩ = .nein := by decide +kernel

/-- § 8 Satz 2: Lagerzeit noch nicht abgelaufen (Ende am 31. März, Edikt am 1. März): die Frist beginnt am 1. April. Ist sie vor dem Edikt
    schon abgelaufen (Ende 28. Februar), beginnt sie mit dem Edikt. -/
theorem lager_beginn :
    lagerFristBeginn ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ ∧
    lagerFristBeginn ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = ⟨2026, 3, 1⟩ := by decide +kernel

/-- § 2 Abs 2 Z 1 bis 4 sind ausgeschlossen (`nein`), auch ‚ähnliches‘ der Z 4 (Lesart); andere Urkunden bleiben `offen`. -/
theorem nicht_kraftloserklaerbar :
    kraftloserklaerbar .staatsOderBanknote = .nein ∧ kraftloserklaerbar .talon = .nein ∧
    kraftloserklaerbar .aehnlicheMarke = .nein ∧ kraftloserklaerbar .sonstige = .offen := by decide +kernel

/-- Feststehend schlägt offen: eine ausgeschlossene Gattung bleibt `nein`, auch wenn der Verlust offen ist. Eine zulässige Gattung
    ohne geklärten Verlust bleibt `offen`, nicht `ja`. -/
theorem verlust_und_gattung :
    kraftloserklaerbarNach .staatsOderBanknote .offen = .nein ∧ kraftloserklaerbarNach .sonstige .ja = .offen := by decide +kernel

end AustrianLawLean.KraftlG.Aufgebot
