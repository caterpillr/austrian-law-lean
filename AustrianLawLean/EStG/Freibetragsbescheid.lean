import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.EStG.LohnsteuerkarteGemeinde

/-!
# Freibetragsbescheid, Berücksichtigung beim Arbeitgeber und Mitteilungspflicht (§§ 63, 64 und 65 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 63 (`NOR40274894`), § 64 (`NOR12052813`), § 65 (`NOR12049967`).

Das Finanzamt erlässt auf Antrag des Arbeitnehmers einen Freibetragsbescheid mit einer Mitteilung zur Vorlage beim Arbeitgeber
(§ 63), der Arbeitgeber berücksichtigt den Freibetrag beim Steuerabzug (§ 64), und der Arbeitnehmer muss mitteilen, wenn die
Aufwendungen nicht in der berücksichtigten Höhe angefallen sind (§ 65). Die Abzüge vor dem Lohnsteuertarif stehen in
`LohnsteuerAbzugsposten` (§ 62 Z 8), der Tarif in `Lohnsteuertarif` (§ 66). Die Paragraphen §§ 16, 18, 34, 35, 72, 77 und 105
(Pakete 1 und 2 und spätere) werden nur genannt.

**Geltungszeitraum.** § 63 und § 64 gelten nach den RIS-Hinweisen für die heutigen Veranlagungsjahre (§ 63 Abs 1 bis 7 in
der Fassung ab 24. 12. 2025, § 64 Abs 1 ab 1. 1. 1994). § 65 fällt unter § 127 Abs 1 EStG 1988 (Wortlaut im Kopf von `LohnsteuerkarteGemeinde`: nicht mehr anzuwenden für Lohnzahlungszeiträume, die nach dem 31. Dezember 1993 enden), der RIS-Hinweis lautet auf ein Ende des Bezugszeitraums bis 31.12.1993;
§ 65 nennt den Jahresausgleich nach § 72 Abs 2 Z 3. Nur `paragraph65Anwendbar` ruft das Prädikat `LohnsteuerkarteGemeinde.anwendbar` auf; die übrigen Regeln dieses Moduls gelten für § 63 und § 64 ohnehin heute. Für § 63 gilt zusätzlich ein Hinweis auf den Bezugszeitraum nach § 124b Z 461 und 488; § 124b
(Paket 2) wurde nicht gelesen, die Übergangsregeln sind nicht modelliert.

Zitate:
* **§ 63 EStG 1988:**
  * § 63 Abs 1 Satz 1: „Das Finanzamt hat auf Antrag des Arbeitnehmers für die Berücksichtigung bestimmter Werbungskosten, Sonderausgaben und außergewöhnlicher Belastungen beim Steuerabzug vom Arbeitslohn gemeinsam mit einem Veranlagungsbescheid einen Freibetragsbescheid und eine Mitteilung zur Vorlage beim Arbeitgeber zu erlassen oder einen betragsmäßig niedrigeren Freibetrag festzusetzen.“
  * § 63 Abs 1 Satz 2: „Der Freibetragsbescheid und eine Mitteilung sind jeweils für das dem Veranlagungszeitraum zweitfolgende Jahr zu erstellen, wenn bei der Veranlagung mindestens einer der folgenden Beträge berücksichtigt wurde:“
  * § 63 Abs 1 Z 1: „Werbungskosten, die weder gemäß § 62 noch gemäß § 67 Abs. 12 oder § 77 Abs. 3 zu berücksichtigen sind,“
  * § 63 Abs 1 Z 2: „Sonderausgaben im Sinne des § 18 Abs. 1 Z 1, 1a, 6 und 7,“
  * § 63 Abs 1 Z 3: „außergewöhnliche Belastungen gemäß § 34 Abs. 6 mit Ausnahme von Aufwendungen zur Beseitigung von Katastrophenschäden,“
  * § 63 Abs 1 Z 4: „Freibeträge gemäß §§ 35 und 105.“
  * § 63 Abs 1 Schlussteil Satz 1: „Dem Freibetragsbescheid sind die gemäß Z 1 bis 4 im Einkommensteuerbescheid berücksichtigten Beträge zugrunde zu legen.“
  * § 63 Abs 1 Schlussteil Satz 2: „Ein Freibetragsbescheid ist jedoch nicht zu erlassen:“
  * § 63 Abs 1 Strich 1: „Nach dem 30. November des Kalenderjahres, für das der Freibetragsbescheid zu ergehen hätte,“
  * § 63 Abs 1 Strich 2: „bei Wegfall der unbeschränkten Steuerpflicht,“
  * § 63 Abs 1 Strich 3: „bei einem jährlichen Freibetrag unter 90 Euro,“
  * § 63 Abs 1 Strich 4: „wenn bei jener Veranlagung, auf Grund derer ein Freibetragsbescheid zu erlassen wäre, die Einkommensteuer die angerechnete Lohnsteuer übersteigt und Vorauszahlungen festgesetzt werden.“
  * § 63 Abs 2: „Auf der Mitteilung zur Vorlage beim Arbeitgeber sind der Freibetrag sowie das Kalenderjahr, für das der Freibetrag festgesetzt wurde, auszuweisen.“
  * § 63 Abs 3 Satz 1: „Das Finanzamt hat auf Antrag des Arbeitnehmers losgelöst von einem Veranlagungsverfahren einen Freibetragsbescheid für das laufende Kalenderjahr zu erlassen, wenn glaubhaft gemacht wird, dass im Kalenderjahr“
  * § 63 Abs 3 Strich 1: „zusätzliche Werbungskosten im Sinne des Abs. 1 Z 1 von mindestens 900 Euro oder“
  * § 63 Abs 3 Strich 2: „Aufwendungen zur Beseitigung von Katastrophenschäden im Sinne des § 34 Abs. 6 vorliegen.“
  * § 63 Abs 3 Schlussteil Satz 1: „Der Antrag muss bis zum 31. Oktober gestellt werden.“
  * § 63 Abs 3 Schlussteil Satz 2: „Gleichzeitig mit der Erlassung eines solchen Freibetragsbescheides ist eine Mitteilung zur Vorlage beim Arbeitgeber im Sinne des Abs. 1 zu erstellen.“
  * § 63 Abs 3 Schlussteil Satz 3: „Die Einschränkung des Abs. 1 Z 3 ist bei diesem Freibetragsbescheid nicht anzuwenden.“
  * § 63 Abs 4: „Wird der einem Freibetragsbescheid zugrundeliegende Einkommensteuerbescheid abgeändert, so sind der Freibetragsbescheid und die Mitteilung zur Vorlage beim Arbeitgeber anzupassen.“
  * § 63 Abs 5 Satz 1: „Wurde für ein Kalenderjahr ein Freibetragsbescheid erlassen, ist dieser mit Erlassung eines neuen Freibetragsbescheides zu widerrufen.“
  * § 63 Abs 5 Satz 2: „Der Widerruf ist auch auf der Mitteilung zur Vorlage beim Arbeitgeber anzuführen.“
  * § 63 Abs 6: „Für beschränkt steuerpflichtige Arbeitnehmer und für Arbeitnehmer, die gemäß § 1 Abs. 4 als unbeschränkt steuerpflichtig behandelt werden, ist kein Freibetragsbescheid zu erstellen.“
  * § 63 Abs 7: „Das Finanzamt kann abweichend von den Bestimmungen im Abs. 1 bei Aufwendungen im Sinne des Abs. 1 Z 1 und 2 gegenüber den bei der Veranlagung berücksichtigten Beträgen niedrigere Beträge als Freibeträge festsetzen, wenn die berücksichtigten Aufwendungen offensichtlich nur einmalig und nicht wiederkehrend getätigt werden.“
* **§ 64 EStG 1988:**
  * § 64 Abs 1 Satz 1: „Der Arbeitgeber hat den auf der Mitteilung zur Vorlage beim Arbeitgeber (§ 63) ausgewiesenen Freibetrag beim Steuerabzug vom Arbeitslohn zu berücksichtigen und die Mitteilung zum Lohnkonto zu nehmen.“
  * § 64 Abs 1 Satz 2: „Der Arbeitnehmer kann auf der Mitteilung zur Vorlage beim Arbeitgeber erklären, daß anstelle des ausgewiesenen Freibetrages ein niedrigerer Betrag bei der Lohnverrechnung zu berücksichtigen ist.“
  * § 64 Abs 2: „Wechselt der Arbeitnehmer während des Kalenderjahres den Arbeitgeber, so hat dieser auf dem Lohnkonto und dem Lohnzettel die Summe der bisher berücksichtigten Freibeträge auszuweisen und dem Arbeitnehmer die Mitteilung zur Vorlage beim Arbeitgeber auszuhändigen.“
* **§ 65 EStG 1988:**
  * § 65 Satz 1: „Wurden von einem Arbeitnehmer die dem Freibetragsbescheid zugrunde gelegten Aufwendungen nicht in der berücksichtigten Höhe getätigt, so hat dies der Arbeitnehmer, wenn er keinen Jahresausgleich gemäß § 72 Abs. 2 Z 3 beantragt, dem Finanzamt bis 30. Juni nach Ablauf des betreffenden Kalenderjahres mitzuteilen.“
  * § 65 Satz 2: „Die Mitteilung kann in Form einer Erklärung für die Einkommensteuer oder für den Jahresausgleich von Amts wegen erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 63, 64, 65 je „EStG 1988 §<Nr>“: 0 Treffer (heißt nur: unter
dieser Zitierung ist im RIS Justiz nichts verzeichnet). VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung (keine Rechtsprechung gefunden).

## Befunde

* **Eine Ausnahme genügt (`ausschluss_genuegt`):** Trifft einer der vier Ausschlüsse des Abs 1 Schlussteil oder Abs 6 zu, ergeht kein
  Freibetragsbescheid, auch wenn alle Beträge positiv sind; die Ausschlüsse gehen der offenen Wertung nach Abs 7 vor
  (`ausschluss_vor_einmalig`).
* **Die Grenze von 90 Euro ist ein „unter“ (`grenze_90_euro`):** Ein jährlicher Freibetrag von genau 90 Euro genügt, 89,99 Euro nicht.
* **Ein „nach dem 30. November“ ist der 1. Dezember (`grenze_30_november`):** Der 30. November selbst gehört noch zur Frist.
* **Die Grenze von 900 Euro im Abs 3 ist ein „mindestens“ (`abs3_grenze_900`):** Genau 900 Euro genügen. Antrag bis 31. Oktober
  einschließlich.
* **Abs 7 wirkt nur auf Z 1 und Z 2 (`abs7_nur_z1_z2`):** Sind nur Freibeträge (Z 4) berücksichtigt, ist die Wertung „einmalig“ ohne Wirkung.
* **Der Freibetrag ist die Summe der vier Beträge (`freibetrag_summe_vier`):** Z 1 bis 4 gehen je einmal ein.
* **Ohne berücksichtigten Betrag kein Bescheid (`keine_betraege_unter_90`):** Der Freibetrag null liegt unter 90 Euro.

**Annahmen:** Beträge in Cent. Der Ausschluss „nach dem 30. November des Kalenderjahres, für das der Freibetragsbescheid zu
ergehen hätte“ wird auf das zweitfolgende Jahr des Veranlagungsjahres bezogen (Abs 1 Satz 2), auf das laufende Jahr beim
Bescheid nach Abs 3 nur über die Antragsfrist. Ob die Ausschlüsse des Abs 1 Schlussteil auch für den Bescheid nach Abs 3 gelten,
sagt Abs 3 nur für Z 3 (Satz 3); das Modell wendet sie dort nicht an (Lesart, beide Lesarten siehe `Abs3Ergebnis`). Wo
der Text einen Betrag „festsetzt“, wird nur die Summe und ihre Obergrenze ausgewiesen, nicht das Ermessen des Finanzamts.

## Nicht modelliert

* @nicht-modelliert p65/t1/satz2: Bloße Zulassung einer Form der Mitteilung (Erklärung für die Einkommensteuer oder den Jahresausgleich von Amts wegen); die Mitteilungspflicht selbst steht in `mitteilungspflichtig`, eine Rechtsfolge der Form nennt der Satz nicht.

## Mutationstest

`tools/mutiere.py`: 84 Mutanten, 70 gültig, 67 getötet. Überlebende (3), äquivalent: 30. November, 31. Oktober und 30. Juni jeweils um einen Tag erhöht ergibt einen ungültigen Kalendertag (31. November, 32. Oktober, 31. Juni), für gültige Daten ist das Ergebnis gleich.
Die Rangfolge Verspätung vor zu geringem Betrag in `bescheidAbs3` ist durch `abs3_grenze_900` festgelegt. Sätze ohne brechenden Mutanten: `ausschluss_genuegt`, `abs3_monoton` (allgemeine Aussagen bzw. Monotonie, der Mutator erzeugt keinen brechenden Mutanten),
`geltender_freibetrag_beispiele` (`geltenderFreibetrag` hat keinen gültigen Mutanten: jede Änderung ergibt einen Typfehler). Ebenso `bescheidAbs1` und `mitteilungZu`.

**Änderung BGBl. I Nr. 129/2026** (§ 63 Abs 3, `NOR40282702`, ab 1. Jänner 2027): neuer Spiegelstrich „Pflegemehraufwendungen im Sinne des § 34 Abs. 6 dritter und fünfter Teilstrich, die nicht bereits nach Abs. 1 berücksichtigt werden,“. Modelliert in `bescheidAbs3MitPflege`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63 bis 65 EStG 1988 (Freibetragsbescheid und Mitteilung) | `bescheid_monoton`, `abs3_monoton`, `keine_betraege_unter_90`

namespace AustrianLawLean.EStG.Freibetragsbescheid

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## § 63 Abs 1: Der Freibetrag aus der Veranlagung -/

/-- Die bei der Veranlagung berücksichtigten Beträge, die einen Freibetragsbescheid auslösen (Abs 1 Z 1 bis 4), in Cent. -/
structure Veranlagungsbetraege where
  /-- Z 1: Werbungskosten, die weder nach § 62 noch nach § 67 Abs 12 oder § 77 Abs 3 zu berücksichtigen sind. -/
  werbungskostenCent : Nat
  /-- Z 2: Sonderausgaben im Sinne des § 18 Abs 1 Z 1, 1a, 6 und 7. -/
  sonderausgabenCent : Nat
  /-- Z 3: Außergewöhnliche Belastungen gemäß § 34 Abs 6 mit Ausnahme von Aufwendungen zur Beseitigung von Katastrophenschäden. -/
  aussergewoehnlicheBelastungenCent : Nat
  /-- Z 4: Freibeträge gemäß §§ 35 und 105. -/
  freibetraegeCent : Nat
  deriving DecidableEq, Repr

/-- § 63 Abs 1 Schlussteil Satz 1: Dem Freibetragsbescheid sind die gemäß Z 1 bis 4 im Einkommensteuerbescheid berücksichtigten Beträge
    zugrunde zu legen: der Freibetrag ist ihre Summe.
    @key p63/abs1/z1
    @key p63/abs1/z2
    @key p63/abs1/z3
    @key p63/abs1/z4
    @key p63/abs1/s1/satz1 -/
def freibetragssumme (b : Veranlagungsbetraege) : Nat :=
  b.werbungskostenCent + b.sonderausgabenCent + b.aussergewoehnlicheBelastungenCent + b.freibetraegeCent

/-- Jeder der vier Beträge geht in die Summe ein, keiner doppelt. -/
theorem freibetrag_summe_vier :
    freibetragssumme { werbungskostenCent := 1, sonderausgabenCent := 10, aussergewoehnlicheBelastungenCent := 100,
                       freibetraegeCent := 1000 } = 1111 := by
  decide

/-- Das Veranlagungsjahr, für das der Freibetragsbescheid gilt: das zweitfolgende (Abs 1 Satz 2). -/
def bescheidjahr (veranlagungsjahr : Nat) : Nat := veranlagungsjahr + 2

/-- Die Art der Steuerpflicht (Abs 6). -/
inductive Steuerpflicht where
  | unbeschraenkt
  | beschraenkt
  /-- Behandelt wie unbeschränkt steuerpflichtig nach § 1 Abs 4. -/
  | alsUnbeschraenktBehandeltParagraph1Abs4
  deriving DecidableEq, Repr

/-- Gründe, aus denen kein Freibetragsbescheid zu erlassen ist. -/
inductive Ausschluss where
  /-- Strich 1: nach dem 30. November des Kalenderjahres, für das der Bescheid zu ergehen hätte. -/
  | nach30November
  /-- Strich 2: Wegfall der unbeschränkten Steuerpflicht. -/
  | wegfallUnbeschraenkteSteuerpflicht
  /-- Strich 3: jährlicher Freibetrag unter 90 Euro. -/
  | freibetragUnter90Euro
  /-- Strich 4: Einkommensteuer übersteigt die angerechnete Lohnsteuer und es werden Vorauszahlungen festgesetzt. -/
  | vorauszahlungenFestgesetzt
  /-- Abs 6: beschränkt Steuerpflichtige und nach § 1 Abs 4 als unbeschränkt Steuerpflichtige Behandelte. -/
  | beschraenktOderParagraph1Abs4
  deriving DecidableEq, Repr

/-- Die Angaben zur Frage, ob ein Freibetragsbescheid zu erlassen ist (Abs 1, 6 und 7). -/
structure Lage where
  /-- Das Veranlagungsjahr, dessen Bescheid die Beträge berücksichtigt. -/
  veranlagungsjahr : Nat
  /-- Die berücksichtigten Beträge. -/
  betraege : Veranlagungsbetraege
  /-- Tag, an dem der Bescheid erlassen würde. -/
  bescheidtag : Datum
  /-- Die unbeschränkte Steuerpflicht fällt weg (Strich 2). -/
  unbeschraenkteSteuerpflichtFaelltWeg : Bool
  /-- Bei der Veranlagung übersteigt die Einkommensteuer die angerechnete Lohnsteuer und es werden Vorauszahlungen festgesetzt (Strich 4). -/
  steuerUeberLohnsteuerMitVorauszahlungen : Bool
  /-- Die Art der Steuerpflicht (Abs 6). -/
  steuerpflicht : Steuerpflicht
  /-- Abs 7: Die Aufwendungen der Z 1 und 2 werden „offensichtlich nur einmalig und nicht wiederkehrend getätigt“ (Wertung). -/
  nurEinmalig : Wertung

/-- Der Ausschluss, der zuerst zutrifft (in der Reihenfolge Strich 1 bis 4, dann Abs 6), falls einer zutrifft. -/
def ausschluss (l : Lage) : Option Ausschluss :=
  if (⟨bescheidjahr l.veranlagungsjahr, 11, 30⟩ : Datum).lt l.bescheidtag then some .nach30November
  else if l.unbeschraenkteSteuerpflichtFaelltWeg then some .wegfallUnbeschraenkteSteuerpflicht
  else if freibetragssumme l.betraege < 9000 then some .freibetragUnter90Euro
  else if l.steuerUeberLohnsteuerMitVorauszahlungen then some .vorauszahlungenFestgesetzt
  else if l.steuerpflicht != .unbeschraenkt then some .beschraenktOderParagraph1Abs4
  else none

/-- Das Ergebnis der Prüfung nach Abs 1. -/
inductive Bescheid where
  /-- Ein Freibetragsbescheid mit diesem Freibetrag (Cent) ist zu erlassen, mit Mitteilung für das Jahr `bescheidjahr`. -/
  | zuErlassen (freibetragCent : Nat)
  /-- Das Finanzamt kann einen niedrigeren Betrag als diesen Höchstbetrag (Cent) festsetzen (Abs 7). -/
  | niedrigererMoeglich (hoechstbetragCent : Nat)
  /-- Aus diesem Grund ist kein Freibetragsbescheid zu erlassen. -/
  | nichtZuErlassen (grund : Ausschluss)
  /-- Ob die Aufwendungen offensichtlich nur einmalig sind, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Bescheid, wenn kein Ausschluss zutrifft: Liegen Werbungskosten oder Sonderausgaben (Z 1 und 2) vor, entscheidet die Wertung nach
    Abs 7 („offensichtlich nur einmalig“) über die Möglichkeit eines niedrigeren Betrags; sonst ist der Freibetrag die Summe. -/
def bescheidOhneAusschluss (b : Veranlagungsbetraege) (nurEinmalig : Wertung) : Bescheid :=
  if b.werbungskostenCent + b.sonderausgabenCent = 0 then .zuErlassen (freibetragssumme b)
  else match nurEinmalig with
    | .ja => .niedrigererMoeglich (freibetragssumme b)
    | .nein => .zuErlassen (freibetragssumme b)
    | .offen => .offen

/-- Der Freibetragsbescheid nach Abs 1 samt Ausnahmen (Abs 1 Schlussteil Satz 2, Abs 6) und Abs 7. Die feststehenden Ausschlüsse gehen
    vor (ohne berücksichtigten Betrag liegt der Freibetrag unter 90 Euro, Strich 3). Sonst gilt Abs 1 Satz 2; liegen Werbungskosten oder
    Sonderausgaben (Z 1 und 2) vor, entscheidet die Wertung nach Abs 7 über die Möglichkeit eines niedrigeren Betrags.
    @key p63/abs1/satz1
    @key p63/abs1/satz2
    @key p63/abs1/s1/satz2
    @key p63/abs1/strich1
    @key p63/abs1/strich2
    @key p63/abs1/strich3
    @key p63/abs1/strich4
    @key p63/abs6
    @key p63/abs7 -/
def bescheidAbs1 (l : Lage) : Bescheid :=
  match ausschluss l with
  | some g => .nichtZuErlassen g
  | none => bescheidOhneAusschluss l.betraege l.nurEinmalig

/-- Ein Ergebnistyp mit Offen-Ausgang: flach. -/
instance : Verfeinerbar Bescheid := Verfeinerbar.flach Bescheid.offen

/-- Ein Beispiel mit Nicht-Leerheit: 2 000 Euro Sonderausgaben im Veranlagungsjahr 2024, Bescheid am 10. 10. 2025 (unbeschränkt
    steuerpflichtig, keine Vorauszahlungen, nicht einmalig). -/
def musterLage : Lage where
  veranlagungsjahr := 2024
  betraege := { werbungskostenCent := 0, sonderausgabenCent := 200000, aussergewoehnlicheBelastungenCent := 0, freibetraegeCent := 0 }
  bescheidtag := ⟨2025, 10, 10⟩
  unbeschraenkteSteuerpflichtFaelltWeg := false
  steuerUeberLohnsteuerMitVorauszahlungen := false
  steuerpflicht := .unbeschraenkt
  nurEinmalig := .nein

/-- Das Muster ergibt einen Freibetragsbescheid über 2 000 Euro für das Jahr 2026; mit einmaligen Aufwendungen kann der Betrag niedriger
    sein, mit offener Wertung bleibt das offen. -/
theorem muster_bescheid :
    bescheidAbs1 musterLage = .zuErlassen 200000 ∧ bescheidjahr musterLage.veranlagungsjahr = 2026 ∧
    bescheidAbs1 { musterLage with nurEinmalig := .ja } = .niedrigererMoeglich 200000 ∧
    bescheidAbs1 { musterLage with nurEinmalig := .offen } = .offen := by
  decide

/-- Grenze der 90 Euro: Genau 90 Euro genügen, 89,99 Euro nicht (Strich 3: „unter 90 Euro“). -/
theorem grenze_90_euro :
    bescheidAbs1 { musterLage with betraege := { werbungskostenCent := 0, sonderausgabenCent := 9000,
                                                  aussergewoehnlicheBelastungenCent := 0, freibetraegeCent := 0 } } = .zuErlassen 9000 ∧
    bescheidAbs1 { musterLage with betraege := { werbungskostenCent := 0, sonderausgabenCent := 8999,
                                                  aussergewoehnlicheBelastungenCent := 0, freibetraegeCent := 0 } } =
      .nichtZuErlassen .freibetragUnter90Euro := by
  decide

/-- Grenze des 30. November des Jahres 2026: Am 30. 11. 2026 ja, am 1. 12. 2026 nein (Strich 1: „nach dem 30. November“). -/
theorem grenze_30_november :
    bescheidAbs1 { musterLage with bescheidtag := ⟨2026, 11, 30⟩ } = .zuErlassen 200000 ∧
    bescheidAbs1 { musterLage with bescheidtag := ⟨2026, 12, 1⟩ } = .nichtZuErlassen .nach30November := by
  decide

/-- Die vier Ausschlüsse und Abs 6, jeder an einem Beispiel. -/
theorem ausschluesse_beispiele :
    bescheidAbs1 { musterLage with unbeschraenkteSteuerpflichtFaelltWeg := true } = .nichtZuErlassen .wegfallUnbeschraenkteSteuerpflicht ∧
    bescheidAbs1 { musterLage with steuerUeberLohnsteuerMitVorauszahlungen := true } = .nichtZuErlassen .vorauszahlungenFestgesetzt ∧
    bescheidAbs1 { musterLage with steuerpflicht := .beschraenkt } = .nichtZuErlassen .beschraenktOderParagraph1Abs4 ∧
    bescheidAbs1 { musterLage with steuerpflicht := .alsUnbeschraenktBehandeltParagraph1Abs4 } =
      .nichtZuErlassen .beschraenktOderParagraph1Abs4 := by
  decide

/-- Ein zutreffender Ausschluss genügt: Es ergeht dann kein Bescheid, gleich, welche Wertung nach Abs 7 vorliegt. -/
theorem ausschluss_genuegt (l : Lage) (g : Ausschluss) (h : ausschluss l = some g) :
    bescheidAbs1 l = .nichtZuErlassen g := by
  unfold bescheidAbs1
  rw [h]

/-- Feststehend schlägt offen: Trifft ein Ausschluss zu, ist das Ergebnis auch bei offener Wertung „kein Bescheid“, nicht offen. -/
theorem ausschluss_vor_einmalig :
    bescheidAbs1 { musterLage with unbeschraenkteSteuerpflichtFaelltWeg := true, nurEinmalig := .offen } =
      .nichtZuErlassen .wegfallUnbeschraenkteSteuerpflicht := by
  decide

/-- Keine Beträge berücksichtigt: Der Freibetrag von null liegt unter 90 Euro, es ergeht kein Bescheid. -/
theorem keine_betraege_unter_90 :
    bescheidAbs1 { musterLage with betraege := { werbungskostenCent := 0, sonderausgabenCent := 0,
                                                  aussergewoehnlicheBelastungenCent := 0, freibetraegeCent := 0 } } =
      .nichtZuErlassen .freibetragUnter90Euro := by
  decide

/-- Abs 7 wirkt nur auf Z 1 und Z 2: Bei reinen Freibeträgen der Z 4 bleibt die Wertung ohne Wirkung. -/
theorem abs7_nur_z1_z2 (w : Wertung) :
    bescheidAbs1 { musterLage with betraege := { werbungskostenCent := 0, sonderausgabenCent := 0,
                                                  aussergewoehnlicheBelastungenCent := 0, freibetraegeCent := 50000 }, nurEinmalig := w } =
      .zuErlassen 50000 := by
  cases w <;> decide

/-- **Monotonie:** Entscheidet man die Wertung „nur einmalig“, ändert das ein entschiedenes Ergebnis nicht. -/
theorem bescheid_monoton (l : Lage) :
    Monoton (fun w : Wertung => bescheidAbs1 { l with nurEinmalig := w }) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change bescheidAbs1 { l with nurEinmalig := w } = Bescheid.offen ∨
    bescheidAbs1 { l with nurEinmalig := w } = bescheidAbs1 { l with nurEinmalig := w' }
  have key : ∀ v, bescheidAbs1 { l with nurEinmalig := v } =
      (match ausschluss l with | some g => Bescheid.nichtZuErlassen g | none => bescheidOhneAusschluss l.betraege v) :=
    fun _ => rfl
  rw [key w, key w']
  rcases h' with rfl | rfl
  · cases ausschluss l with
    | some g => right; rfl
    | none =>
      dsimp only
      unfold bescheidOhneAusschluss
      by_cases hz : l.betraege.werbungskostenCent + l.betraege.sonderausgabenCent = 0
      · right; simp only [hz, ↓reduceIte]
      · left; simp only [hz, ↓reduceIte]
  · right; rfl

/-! ## § 63 Abs 2: Mitteilung zur Vorlage beim Arbeitgeber -/

/-- § 63 Abs 2: Auf der Mitteilung sind der Freibetrag und das Kalenderjahr auszuweisen.
    @key p63/abs2 -/
structure Mitteilung where
  /-- Der Freibetrag in Cent. -/
  freibetragCent : Nat
  /-- Das Kalenderjahr, für das der Freibetrag festgesetzt wurde. -/
  kalenderjahr : Nat
  deriving DecidableEq, Repr

/-- Die Mitteilung zu einem Bescheid nach Abs 1: Der Freibetrag aus dem Bescheid und das zweitfolgende Jahr. Bei der Bescheidart niedrigerer Betrag möglich und bei offen gibt es sie hier nicht (der Betrag steht nicht fest). -/
def mitteilungZu (veranlagungsjahr : Nat) (b : Bescheid) : Option Mitteilung :=
  match b with
  | .zuErlassen n => some { freibetragCent := n, kalenderjahr := bescheidjahr veranlagungsjahr }
  | _ => none

/-- Die Mitteilung trägt Freibetrag und Jahr. -/
theorem mitteilung_beispiel :
    mitteilungZu 2024 (bescheidAbs1 musterLage) = some { freibetragCent := 200000, kalenderjahr := 2026 } ∧
    mitteilungZu 2024 .offen = none := by
  decide

/-! ## § 63 Abs 3: Bescheid ohne Veranlagungsverfahren -/

/-- Die Angaben zum Antrag nach Abs 3. -/
structure Antrag3 where
  /-- Das laufende Kalenderjahr. -/
  kalenderjahr : Nat
  /-- Der Tag der Antragstellung. -/
  antragstag : Datum
  /-- Zusätzliche Werbungskosten im Sinne des Abs 1 Z 1 im Kalenderjahr in Cent (Strich 1). -/
  zusaetzlicheWerbungskostenCent : Nat
  /-- Aufwendungen zur Beseitigung von Katastrophenschäden im Sinne des § 34 Abs 6 liegen vor (Strich 2). -/
  katastrophenschaeden : Bool
  /-- Die Voraussetzungen sind glaubhaft gemacht (Wertung). -/
  glaubhaftGemacht : Wertung

/-- Das Ergebnis nach Abs 3. -/
inductive Abs3Ergebnis where
  /-- Ein Freibetragsbescheid für das laufende Jahr ist zu erlassen (mit gleichzeitiger Mitteilung). -/
  | zuErlassen
  /-- Der Antrag kam nach dem 31. Oktober. -/
  | antragVerspaetet
  /-- Keiner der Striche trifft zu: Abs 3 verlangt dann keinen Bescheid, regelt ihn aber nicht. -/
  | nichtGeregelt
  /-- Ob die Voraussetzungen glaubhaft gemacht sind, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 63 Abs 3 Satz 1 und Schlussteil Satz 1: Auf Antrag bis zum 31. Oktober erlässt das Finanzamt losgelöst von einer Veranlagung einen
    Freibetragsbescheid für das laufende Kalenderjahr, wenn glaubhaft gemacht wird, dass zusätzliche Werbungskosten von mindestens
    900 Euro oder Aufwendungen zur Beseitigung von Katastrophenschäden vorliegen.
    @key p63/abs3/satz1
    @key p63/abs3/strich1
    @key p63/abs3/strich2
    @key p63/abs3/s1/satz1 -/
def bescheidAbs3 (a : Antrag3) : Abs3Ergebnis :=
  if (⟨a.kalenderjahr, 10, 31⟩ : Datum).lt a.antragstag then .antragVerspaetet
  else if a.zusaetzlicheWerbungskostenCent < 90000 && !a.katastrophenschaeden then .nichtGeregelt
  else match a.glaubhaftGemacht with
    | .ja => .zuErlassen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Ein Ergebnistyp mit Offen-Ausgang: flach. -/
instance : Verfeinerbar Abs3Ergebnis := Verfeinerbar.flach Abs3Ergebnis.offen

/-- § 63 Abs 3 Schlussteil Satz 2: Gleichzeitig mit der Erlassung eines solchen Bescheides ist eine Mitteilung zur Vorlage beim
    Arbeitgeber zu erstellen.
    @key p63/abs3/s1/satz2 -/
def mitteilungGleichzeitig (e : Abs3Ergebnis) : Bool :=
  match e with
  | .zuErlassen => true
  | _ => false

/-- § 63 Abs 3 Schlussteil Satz 3: Die Einschränkung des Abs 1 Z 3 (Ausnahme der Katastrophenschäden) ist bei diesem Bescheid nicht
    anzuwenden: Beim Bescheid nach Abs 3 zählen die Aufwendungen für Katastrophenschäden mit, beim Bescheid nach Abs 1 nicht.
    @key p63/abs3/s1/satz3 -/
def z3Beruecksichtigt (nachAbs3 : Bool) (belastungenOhneKatastropheCent katastropheCent : Nat) : Nat :=
  if nachAbs3 then belastungenOhneKatastropheCent + katastropheCent else belastungenOhneKatastropheCent

/-- Muster für Abs 3: 900 Euro zusätzliche Werbungskosten, Antrag am 31. Oktober, glaubhaft. -/
def musterAntrag3 : Antrag3 where
  kalenderjahr := 2026
  antragstag := ⟨2026, 10, 31⟩
  zusaetzlicheWerbungskostenCent := 90000
  katastrophenschaeden := false
  glaubhaftGemacht := .ja

/-- Grenzfälle des Abs 3: Antrag am 31. Oktober ja, am 1. November nein; 900 Euro genügen, 899,99 Euro nicht; Katastrophenschäden
    genügen ohne Betrag; die Mitteilung folgt dem Bescheid. Treffen Verspätung und zu geringer Betrag oder offene Glaubhaftmachung zusammen, gilt die Verspätung (Rangfolge als Lesart festgelegt: Die Frist ist
    die erste Voraussetzung des Satzes, und eine verspätete Eingabe wird nicht mehr nach ihrem Inhalt beurteilt). -/
theorem abs3_grenze_900 :
    bescheidAbs3 musterAntrag3 = .zuErlassen ∧
    bescheidAbs3 { musterAntrag3 with antragstag := ⟨2026, 11, 1⟩ } = .antragVerspaetet ∧
    bescheidAbs3 { musterAntrag3 with zusaetzlicheWerbungskostenCent := 89999 } = .nichtGeregelt ∧
    bescheidAbs3 { musterAntrag3 with zusaetzlicheWerbungskostenCent := 0, katastrophenschaeden := true } = .zuErlassen ∧
    bescheidAbs3 { musterAntrag3 with glaubhaftGemacht := .offen } = .offen ∧
    bescheidAbs3 { musterAntrag3 with glaubhaftGemacht := .nein } = .nichtGeregelt ∧
    bescheidAbs3 { musterAntrag3 with antragstag := ⟨2026, 11, 1⟩, zusaetzlicheWerbungskostenCent := 0 } = .antragVerspaetet ∧
    bescheidAbs3 { musterAntrag3 with antragstag := ⟨2026, 11, 1⟩, glaubhaftGemacht := .offen } = .antragVerspaetet ∧
    mitteilungGleichzeitig .zuErlassen = true ∧ mitteilungGleichzeitig .nichtGeregelt = false := by
  decide

/-- Katastrophenschäden zählen nur beim Bescheid nach Abs 3 mit. -/
theorem z3_katastrophe :
    z3Beruecksichtigt true 100 40 = 140 ∧ z3Beruecksichtigt false 100 40 = 100 := by
  decide

/-- Entscheidet man die Glaubhaftmachung, ändert das ein entschiedenes Ergebnis nicht. -/
theorem abs3_monoton (a : Antrag3) :
    Monoton (fun w : Wertung => bescheidAbs3 { a with glaubhaftGemacht := w }) := by
  intro w w' h
  have h' : w = Wertung.offen ∨ w = w' := h
  change bescheidAbs3 { a with glaubhaftGemacht := w } = Abs3Ergebnis.offen ∨
    bescheidAbs3 { a with glaubhaftGemacht := w } = bescheidAbs3 { a with glaubhaftGemacht := w' }
  rcases h' with rfl | rfl
  · unfold bescheidAbs3
    split
    · right; rfl
    · split
      · right; rfl
      · left; rfl
  · right; rfl

/-! ## § 63 Abs 4 und 5: Anpassung und Widerruf -/

/-- § 63 Abs 4: Wird der zugrunde liegende Einkommensteuerbescheid abgeändert, sind Freibetragsbescheid und Mitteilung anzupassen:
    der Freibetrag ist dann die Summe der neuen Beträge; sonst bleibt er.
    @key p63/abs4 -/
def angepassterFreibetrag (alt : Nat) (bescheidGeaendert : Bool) (neu : Veranlagungsbetraege) : Nat :=
  if bescheidGeaendert then freibetragssumme neu else alt

/-- Anpassung nur bei Änderung des Einkommensteuerbescheides. -/
theorem anpassung_beispiele :
    let neu : Veranlagungsbetraege := { werbungskostenCent := 0, sonderausgabenCent := 30000, aussergewoehnlicheBelastungenCent := 0, freibetraegeCent := 0 }
    angepassterFreibetrag 200000 true neu = 30000 ∧ angepassterFreibetrag 200000 false neu = 200000 := by
  decide

/-- § 63 Abs 5 Satz 1: Wurde für ein Kalenderjahr ein Freibetragsbescheid erlassen, wird er mit Erlassung eines neuen widerrufen: Es gilt
    der zuletzt erlassene (Liste der Freibeträge in der Reihenfolge der Erlassung).
    @key p63/abs5/satz1 -/
def geltenderFreibetrag (bescheideInReihenfolge : List Nat) : Option Nat := bescheideInReihenfolge.getLast?

/-- § 63 Abs 5 Satz 2: Der Widerruf ist auch auf der Mitteilung anzuführen: Die Mitteilung zum neuen Bescheid nennt den Widerruf, wenn
    für das Jahr schon ein früherer Bescheid galt.
    @key p63/abs5/satz2 -/
def widerrufAufMitteilung (fruehererBescheidFuerDasJahr : Bool) : Bool := fruehererBescheidFuerDasJahr

/-- Es gilt der zuletzt erlassene Bescheid; ohne Bescheid gilt keiner. -/
theorem geltender_freibetrag_beispiele :
    geltenderFreibetrag [100, 200, 150] = some 150 ∧ geltenderFreibetrag [] = none ∧ geltenderFreibetrag [5] = some 5 := by
  decide

/-! ## § 64: Berücksichtigung beim Arbeitgeber -/

/-- § 64 Abs 1: Der Arbeitgeber berücksichtigt den auf der Mitteilung ausgewiesenen Freibetrag beim Steuerabzug (Satz 1); der
    Arbeitnehmer kann auf der Mitteilung erklären, dass anstelle des ausgewiesenen Freibetrags ein niedrigerer Betrag zu berücksichtigen
    ist (Satz 2). Eine Erklärung eines höheren Betrags deckt der Satz nicht (`none`).
    @key p64/abs1/satz1
    @key p64/abs1/satz2 -/
def beruecksichtigterFreibetrag (ausgewiesenCent : Nat) (erklaertCent : Option Nat) : Option Nat :=
  match erklaertCent with
  | none => some ausgewiesenCent
  | some e => if e ≤ ausgewiesenCent then some e else none

/-- § 64 Abs 2: Wechselt der Arbeitnehmer den Arbeitgeber, weist dieser die Summe der bisher berücksichtigten Freibeträge auf Lohnkonto
    und Lohnzettel aus.
    @key p64/abs2 -/
def summeBisherBeruecksichtigt (bisherCent : List Nat) : Nat := bisherCent.foldl (· + ·) 0

/-- Grenzfälle des Abs 1: ohne Erklärung der ausgewiesene Betrag, mit niedrigerer Erklärung dieser, mit gleicher derselbe, mit höherer
    keiner; Summe beim Wechsel. -/
theorem abs64_beispiele :
    beruecksichtigterFreibetrag 1000 none = some 1000 ∧ beruecksichtigterFreibetrag 1000 (some 400) = some 400 ∧
    beruecksichtigterFreibetrag 1000 (some 1000) = some 1000 ∧ beruecksichtigterFreibetrag 1000 (some 1001) = none ∧
    beruecksichtigterFreibetrag 1000 (some 0) = some 0 ∧
    summeBisherBeruecksichtigt [100, 200, 300] = 600 ∧ summeBisherBeruecksichtigt [] = 0 := by
  decide

/-! ## § 65: Mitteilungspflicht des Arbeitnehmers -/

/-- § 65 ist nach dem RIS-Hinweis nur bis zum Veranlagungsjahr 1993 anwendbar (siehe Kopf). -/
def paragraph65Anwendbar (jahr : Nat) : Bool := LohnsteuerkarteGemeinde.anwendbar (some 1989) jahr

/-- § 65 Satz 1: Sind die dem Freibetragsbescheid zugrunde gelegten Aufwendungen nicht in der berücksichtigten Höhe getätigt worden
    (getätigt weniger als berücksichtigt), hat der Arbeitnehmer das dem Finanzamt mitzuteilen, wenn er keinen Jahresausgleich nach
    § 72 Abs 2 Z 3 beantragt.
    @key p65/t1/satz1 -/
def mitteilungspflichtig (beruecksichtigtCent getaetigtCent : Nat) (jahresausgleichBeantragt : Bool) : Bool :=
  decide (getaetigtCent < beruecksichtigtCent) && !jahresausgleichBeantragt

/-- Die Mitteilung ist rechtzeitig, wenn sie spätestens am 30. Juni nach Ablauf des Kalenderjahres `jahr` erfolgt. -/
def mitteilungRechtzeitig (mitteilung : Datum) (jahr : Nat) : Bool := mitteilung.le ⟨jahr + 1, 6, 30⟩

/-- Grenzfälle: Gleich viel getätigt wie berücksichtigt: keine Pflicht; ein Cent weniger: Pflicht; mit Jahresausgleich: keine Pflicht;
    30. Juni ja, 1. Juli nein; nach 1993 nicht anwendbar. -/
theorem abs65_beispiele :
    mitteilungspflichtig 1000 1000 false = false ∧ mitteilungspflichtig 1000 999 false = true ∧
    mitteilungspflichtig 1000 999 true = false ∧ mitteilungspflichtig 1000 2000 false = false ∧
    mitteilungRechtzeitig ⟨1993, 6, 30⟩ 1992 = true ∧ mitteilungRechtzeitig ⟨1993, 7, 1⟩ 1992 = false ∧
    paragraph65Anwendbar 1993 = true ∧ paragraph65Anwendbar 1994 = false ∧
    paragraph65Anwendbar 1989 = true ∧ paragraph65Anwendbar 1988 = false ∧
    widerrufAufMitteilung true = true ∧ widerrufAufMitteilung false = false := by
  decide

/-- § 63 Abs 3 in der Fassung des BGBl. I Nr. 129/2026 (in Kraft ab 1. Jänner 2027, § 124b Z 511): Für
    Kalenderjahre ab 2027 genügen auch Pflegemehraufwendungen nach § 34 Abs 6 dritter und fünfter Teilstrich, die
    nicht bereits nach Abs 1 berücksichtigt werden (`pflegemehraufwendungen`). Sie zählen wie Katastrophenschäden
    ohne Mindestbetrag; Frist und Glaubhaftmachung wie bisher.
    @key p63/abs3/strich2 -/
def bescheidAbs3MitPflege (a : Antrag3) (pflegemehraufwendungen : Bool) : Abs3Ergebnis :=
  bescheidAbs3 (if 2027 ≤ a.kalenderjahr ∧ pflegemehraufwendungen then { a with katastrophenschaeden := true } else a)

theorem pflege_beispiele :
    bescheidAbs3MitPflege ⟨2027, ⟨2027, 3, 1⟩, 0, false, .ja⟩ true = .zuErlassen ∧
    bescheidAbs3MitPflege ⟨2027, ⟨2027, 3, 1⟩, 0, false, .ja⟩ false = .nichtGeregelt ∧
    bescheidAbs3MitPflege ⟨2026, ⟨2026, 3, 1⟩, 0, false, .ja⟩ true = .nichtGeregelt := by decide

/-- Vor 2027 ändert der Pflegemehraufwand nichts. -/
theorem pflege_vor_2027_unerheblich (a : Antrag3) (h : a.kalenderjahr < 2027) (p : Bool) :
    bescheidAbs3MitPflege a p = bescheidAbs3 a := by
  unfold bescheidAbs3MitPflege
  rw [ite_eq_right (by omega)]

end AustrianLawLean.EStG.Freibetragsbescheid
