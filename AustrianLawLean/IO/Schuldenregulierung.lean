import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.IO.SanierungsplanAntrag
import AustrianLawLean.IO.SanierungsplanBestaetigung
import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Der Zahlungsplan: Antrag, Inhalt, Bestätigung, Nichtigkeit (§§ 193 bis 196 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 193 (`NOR40194014`), § 194 (`NOR40236981`), § 195 (`NOR40118016`), § 196 (`NOR40118519`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Bezirksgericht und Anwendungsbereich (§§ 181, 182) in `IO.Insolvenzgericht`, Antrag auf einen Sanierungsplan (§ 140) in `IO.SanierungsplanAntrag` (`beantragen`), Abstimmung (§§ 143, 147, 148) in `IO.Sanierung` (`abstimmung`), Versagung (§ 153) in `IO.SanierungsplanBestaetigung` (`zuVersagen`), Gleichbehandlung (§§ 149 bis 151) in `IO.SanierungsplanInhalt`, freie Verfügung nach der Aufhebung (§ 59) in `IO.AufhebungWirkungen`, Abschöpfungsverfahren (§ 200) in `IO.Abschoepfung`, nicht angemeldete Forderungen und Änderung des Plans (§§ 197, 198) in `IO.ZahlungsplanAenderung`.

* **§ 193 Abs 1:** Der Schuldner kann den Zahlungsplan „zugleich mit dem Antrag auf Eröffnung des Insolvenzverfahrens oder danach bis zur Aufhebung des Insolvenzverfahrens“ beantragen. Soweit nichts anderes angeordnet ist, gelten „die Bestimmungen über den Sanierungsplan“.
* **§ 193 Abs 2:** Abgestimmt werden darf „nicht vor Verwertung des Vermögens des Schuldners“. Die Gegenstände nach § 250 Abs 1 Z 2 EO sind erst danach zu verwerten, wenn der Plan scheitert.
* **§ 194 Abs 1:** Angeboten werden muss „mindestens eine Quote“, die der „Einkommenslage in den folgenden drei Jahren entspricht“. „Die Zahlungsfrist darf sieben Jahre nicht übersteigen.“ Wer kein oder „nur geringfügig“ mehr als das Existenzminimum verdient, „braucht“ „keine Zahlungen anzubieten“.
* **§ 194 Abs 2:** Vier Gründe machen den Antrag unzulässig: Flucht, fehlendes Vermögensverzeichnis, verbotener Inhalt, ein Abschöpfungsverfahren „vor weniger als zehn Jahren“.
* **§ 195:** In drei Fällen „ist“ „die Bestätigung zu versagen“, wie in § 153.
* **§ 196:** Mit der „Rechtskraft der Bestätigung“ ist das Verfahren aufgehoben. Zahlt der Schuldner die Masseforderungen nicht in der Frist des Gerichts, die „drei Jahre nicht übersteigen darf“, und auch nicht in einer „mindestens vierwöchigen Nachfrist“, „so ist der Zahlungsplan nichtig“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 193 2/20, § 194 2/12, § 195 0/5, § 196 0/5; VwGH IO/KO: § 193 4/3, § 196 2/2, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 47/02y, 8 Ob 25/11a, 8 Ob 23/16i, 8 Ob 72/19z, 8 Ob 78/21k, OLG Wien 6 R 103/25y.

* **OGH 8 Ob 23/16i, RS0130880** (2016), **RS0116855** (zur KO, 2002): Ob der Plan zulässig ist, prüft das Gericht von sich aus nur am Anfang. Danach muss ein Gläubiger den Fehler in der Tagsatzung mit Gründen rügen. Sonst ist er »saniert« und kein Grund mehr, die Bestätigung zu versagen.
* **OGH RS0114816** (zur KO, 2001): »Allfällige Mängel des Zahlungsplans werden durch die rechtskräftige Bestätigung geheilt.«
* **OGH 8 Ob 25/11a, RS0126627** (zur KO, 2011): Die Gründe in den §§ 194 und 195 sind abschließend. Dass der Schuldner voraussichtlich nicht zahlen kann, ist keiner; weitere Gründe lassen sich auch nicht vereinbaren.
* **OGH RS0115315, RS0115316** (zur KO, 2001): Eine Quote unter der Einkommenslage macht den Antrag unzulässig. **RS0108376** (zur KO, 1997): Ist die Mindestquote geboten, prüft das Gericht nicht weiter, ob das Angebot angemessen ist. **8 Ob 47/02y** (zur KO, 2002): Eine Einmalzahlung, die ein Dritter finanziert, ist zulässig. Sie zählt nicht zum pfändbaren Einkommen, mit ihr »darf aber die so ermittelte Mindestquote« erfüllt werden.
* **OGH RS0112390** (zur KO, 1999): Der Erlös aus der Verwertung und die pfändbaren Bezüge bis zur Annahme gehen zusätzlich an die Gläubiger. **RS0112391** (zur KO): Die Jahre der Einkommenslage zählen »ab Annahme des Zahlungsplanes«.
* **OGH 8 Ob 72/19z, RS0120895** (2019): Lässt sich Vermögen »objektiv« nicht verwerten, etwa wegen eines Belastungs- und Veräußerungsverbots, darf trotzdem abgestimmt werden. Bei der Quote zählt es nur, soweit es die Leistungsfähigkeit des Schuldners erhöht.
* **OLG Wien 6 R 103/25y** (2025): Der Schuldner hatte Konten verschwiegen und Ladungen nicht befolgt; deshalb war die Verwertung nicht abzuschließen. Der Antrag wurde zurückgewiesen, auch weil das Vermögensverzeichnis nicht bei Gericht unterschrieben und das Einkommen zu niedrig angesetzt war. Es zählt das Einkommen, das er erzielen kann.
* **OGH 8 Ob 78/21k** (2021): Der Plan ist nach § 196 Abs 2 von Gesetzes wegen nichtig. Das Gericht stellt es mit Beschluss fest und macht ihn öffentlich bekannt.
* **OGH RS0133728** (2021), **RS0120437** (zur KO, 2005): Auch die §§ 158 und 161 gelten für den Zahlungsplan: Er kann wegen betrügerischer Krida oder eines falschen Vermögensverzeichnisses später wegfallen (siehe `IO.SanierungsplanNichtigkeit`).
* **OGH RS0126288** (zur KO, 2010): Kommt der Schuldner nicht zur Tagsatzung und gilt der Antrag als zurückgezogen, kann er einen neuen Plan vorlegen.

**Materialien** (Auslegungshilfe): ErläutRV 950 BlgNR XXVII. GP: Die Frist für die Einkommenslage soll ‚nur eine grobe Vorprüfung des Gerichts ermöglichen‘; ob der Plan angemessen ist, entscheiden die Gläubiger. ErläutRV 1588 BlgNR XXV. GP: Geringfügigkeit ist ‚nach den Umständen des Einzelfalls zu berücksichtigen‘; 10 und 20 Euro ‚Anhaltspunkte bieten könnten‘. ErläutRV 1218 BlgNR XVIII. GP: Für den Zahlungsplan gibt es keine Versagung nach Ermessen, der Erlös muss bei der Abstimmung noch nicht verteilt sein, und die Frist für die Masseforderungen richtet sich danach, wie lange der Bezug noch abgetreten oder verpfändet ist.

## Befunde

* **Zuerst verkaufen, dann abstimmen** (`io_zahlungsplan_verwertung`): beim Zahlungsplan bleibt nur, was sich nicht verwerten lässt oder noch nicht zu verwerten ist.
* **Drei Jahre Einkommen, sieben Jahre Zeit** (`io_zahlungsplan_mindestens`, `io_zahlungsplan_frist`): Bemessen wird nach drei Jahren, gezahlt werden darf in sieben.
* **Zehn Jahre Pause** (`io_zahlungsplan_sperre`): gerechnet nach Tagen, nicht nach Kalenderjahren. Endete das alte Verfahren ohne Restschuldbefreiung, weil die frühere Quote von 10 % nicht erreicht war, gibt es keine Pause.
* **Die zweite Abstimmung gibt es nur auf Verlangen** (`weg_abschoepfung_nur_bei_ablehnung`): Verlangt sie der Schuldner nicht bis zum Schluss der Tagsatzung, ist der Plan gescheitert.
* **Schweigen heilt** (`io_zahlungsplan_ruege`, `weg_abschoepfung_nur_bei_ablehnung`): Rügt niemand rechtzeitig, wird auch ein unzulässiger Plan bestätigt.
* **Nicht erfüllbar ist kein Hindernis** (`io_zahlungsplan_kein_grund`).
* **Ohne Belehrung keine Nichtigkeit** (`io_zahlungsplan_nichtig`): Die Aufforderung muss die Folge nennen und vier Wochen Zeit lassen.

## Auslegung

* **Einkommenslage in Euro:** Das Modell zählt die pfändbaren Beträge der 36 Monate zusammen, mit Sonderzahlungen. § 194 Abs 1 spricht nur von einer Quote, die der Einkommenslage „entspricht“; die Rechnung ist eine Anwendung.
* **Beginn der Zahlungsfrist:** § 194 Abs 1 nennt ihn nicht. Das Modell zählt wie bei der Einkommenslage (RS0112391) und beim Sanierungsplan (§ 141 Abs 1) ab der Annahme. Fällt das Ende der sieben Jahre auf einen freien Tag, ist nicht entschieden, ob die letzte Rate noch am nächsten Werktag liegen darf: § 903 ABGB verschiebt Fristen für eine Zahlung, hier geht es um eine Höchstdauer. Bis zu diesem Werktag antwortet das Modell `offen`.
* **Früheres Abschöpfungsverfahren:** Nach § 279 Abs 2 zählt es nur, wenn „eine Restschuldbefreiung erteilt oder ein Abschöpfungsverfahren vorzeitig eingestellt wurde“. Läuft es noch, ist die Antwort `offen`.
* **Fristen des Gerichts** (§ 196 Abs 2): Für die Frist und die Nachfrist gilt § 126 ZPO (mit § 252): Endet sie an einem Samstag, Sonntag, Feiertag oder Karfreitag, kann noch am nächsten Werktag gezahlt werden. Die drei Jahre, die das Gericht nicht überschreiten darf, verschieben sich nicht.
* **Zehn Jahre:** Gezählt wird bis zur Entscheidung oder bis zum Antrag; das Gesetz sagt es nicht. Liegt das Ende dazwischen, ist die Antwort `offen`. Genau zehn Jahre sind nicht mehr „weniger als zehn“.
* **Rüge nach der Abstimmung:** Über eine begründete Rüge, die noch in der Tagsatzung, aber nach der Abstimmung kommt, war in 8 Ob 23/16i nicht zu entscheiden: Dort fehlte die Begründung. Das Modell antwortet `offen`.
* **Bedingungen im Plan:** 8 Ob 25/11a ist zur KO ergangen und verbietet sie. § 152a Abs 1 Z 3 lässt sie beim Sanierungsplan jetzt zu; ob das über § 193 Abs 1 auch hier gilt, ist nicht entschieden, das Modell antwortet `offen`.
* **Keine zweite Abstimmung verlangt:** Dann bleibt es dabei, dass eine Mehrheit fehlt; das Modell behandelt den Plan wie abgelehnt.
* **Unzulässig und abgelehnt:** Nach § 200 Abs 1 muss der abgelehnte Plan „zulässig gewesen“ sein. Ob ein nicht gerügter Fehler dabei schadet, sagt das Modell nicht (`offen`).
* **Aufforderung vor dem Ende der Frist:** Eine Nachfrist setzt voraus, dass die Frist vorbei ist. Ob eine frühere Aufforderung mit genug Zeit danach trotzdem genügt, ist nicht entschieden, also `offen`.

## Spannungen

### „Ist zu versagen“, aber nur auf Rüge
**Art:** Einschränkung

**Wortlaut:** § 195 (`NOR40118016`): „Dem Zahlungsplan ist die Bestätigung zu versagen, wenn“ ein „Grund vorliegt, aus dem der Antrag auf Annahme des Zahlungsplans unzulässig ist“.

**Rechtsprechung:** OGH RS0130880: »Nach Abschluss des Vorprüfungsverfahrens besteht keine amtswegige Überprüfungsmöglichkeit mehr«.

**Modell:** `ruege` folgt dem OGH; `weg` versagt nur, wenn der Grund noch zählt (`io_zahlungsplan_ruege`).

### Abstimmen ohne Verwertung
**Art:** Einschränkung

**Wortlaut:** § 193 Abs 2 (`NOR40194014`): „darf nicht vor Verwertung des Vermögens des Schuldners stattfinden“.

**Rechtsprechung:** OGH RS0120895: Ist »objektiv keine Vermögensverwertung möglich«, ist die Bestimmung »teleologisch dahin zu reduzieren, dass ein Zahlungsplan auch ohne vorherige Vermögensverwertung zulässig ist«.

**Modell:** `tagsatzung` lässt unverwertbares Vermögen nicht schaden (`io_zahlungsplan_verwertung`).

### Keine Zahlungen anbieten oder keinen Plan
**Art:** Materialien

**Wortlaut:** § 194 Abs 1 (`NOR40236981`): „so braucht er keine Zahlungen anzubieten“.

**Materialien:** ErläutRV 1588 BlgNR XXV. GP: ‚Um auch diesen Schuldnern eine Restschuldbefreiung zu ermöglichen, brauchen sie einen Zahlungsplan nicht anzubieten.‘ ErläutRV 950 BlgNR XXVII. GP widerspricht dem: Der Vorrang des Zahlungsplans gelte ‚ausnahmslos‘.

**Modell:** `Angebot.genuegt` folgt dem Wortlaut: Ein Plan ohne Zahlungen genügt dann (`io_zahlungsplan_mindestens`). Ob der Schuldner auch ganz ohne Plan ins Abschöpfungsverfahren kommt, gehört zu § 200.

## Zeitlicher Bereich

* § 194: Kam der Antrag auf Annahme nach dem 16. Juli 2021 an, zählen drei Jahre Einkommen, sonst fünf (§ 283 Abs 4, `NOR40237003`; davor `NOR40194015`, `NOR40118517`). `einkommensMonate` kennt den Stichtag. Der Satz über das geringfügige Einkommen gilt erst für Anträge auf Annahme, die nach dem 31. Oktober 2017 ankamen (§ 279 Abs 2, `NOR40214130`); die Funktionen setzen ihn voraus.
* § 193 gilt so für Anträge nach dem 31. Oktober 2017 (§ 279 Abs 2), §§ 195 und 196 seit 1. Juli 2010.

## Nicht modelliert

* Zurückziehen des Antrags und Ausbleiben des Schuldners (§ 145), Verzug mit den Raten (§ 156a, siehe `IO.SanierungsplanVerzug`), Anmerkung in der Insolvenzdatei (§ 196 Abs 1 Satz 2), Verbindung mit der Verteilungstagsatzung (§ 193 Abs 2 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 193, 194, 195, 196 IO (Zahlungsplan: Antrag, Mindestquote, Unzulässigkeit, Bestätigung, Nichtigkeit), OGH 8 Ob 23/16i, 8 Ob 25/11a, 8 Ob 47/02y, 8 Ob 72/19z, 8 Ob 78/21k | `io_zahlungsplan_antrag`, `io_zahlungsplan_verwertung`, `io_zahlungsplan_mindestens`, `io_zahlungsplan_geld`, `io_zahlungsplan_frist`, `io_zahlungsplan_sperre`, `zahlungsplan_zulaessig`, `io_zahlungsplan_kein_grund`, `io_zahlungsplan_ruege`, `annahme_braucht_beide_mehrheiten`, `weg_abschoepfung_nur_bei_ablehnung`, `io_zahlungsplan_aufgehoben`, `io_zahlungsplan_nichtig`

namespace AustrianLawLean.IO.Schuldenregulierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Sanierung (Glaeubiger Abstimmung abstimmung)
open AustrianLawLean.IO.SanierungsplanBestaetigung (Mangel zuVersagen)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Antrag und Tagsatzung (§ 193) -/

/-- § 193 Abs 1 mit § 140 Abs 1: Der Schuldner kann den Zahlungsplan schon mit dem Eröffnungsantrag beantragen und dann bis zur Aufhebung. Ein Gläubiger kann es nicht.
    * @key p193/abs1/satz1
    * @key p193/abs1/satz2 -/
theorem io_zahlungsplan_antrag :
    let b := SanierungsplanAntrag.beantragen
    b none ⟨2027, 1, 4⟩ .schuldner = .besteht ∧ b (some ⟨2027, 9, 1⟩) ⟨2027, 8, 31⟩ .schuldner = .besteht ∧ b (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ .schuldner = .ausgeschlossen ∧ b none ⟨2027, 1, 4⟩ .andere = .ausgeschlossen := by
  decide

/-- Wie es um einen Teil des Vermögens steht. -/
inductive Vermoegen where
  /-- Verkauft oder sonst zu Geld gemacht; verteilt muss es noch nicht sein. -/
  | verwertet
  /-- Es lässt sich noch verwerten. -/
  | verwertbar
  /-- Der Schuldner verheimlicht es oder verhindert die Verwertung. -/
  | verhindert
  /-- Es lässt sich objektiv nicht verwerten, etwa wegen eines Belastungs- und Veräußerungsverbots. -/
  | unverwertbar
  /-- Ein Gegenstand nach § 250 Abs 1 Z 2 EO; er kommt erst dran, wenn der Plan scheitert. -/
  | zurueckgestellt
  deriving DecidableEq, Repr

/-- § 193 Abs 2 mit 8 Ob 72/19z und OLG Wien 6 R 103/25y: Darf über den Plan schon abgestimmt werden?
    * @key p193/abs2/satz1
    * @key p193/abs2/satz2
    * @nicht-modelliert p193/abs2/satz3: Verbindung mit der Verteilungstagsatzung. -/
def tagsatzung (vermoegen : List Vermoegen) : Ausgang :=
  if vermoegen.any (fun v => v = .verwertbar || v = .verhindert) then .ausgeschlossen else .besteht

/-- Ein Auto, das noch zu verkaufen ist, hält die Abstimmung auf, ein unverkäufliches Haus nicht. -/
theorem io_zahlungsplan_verwertung :
    tagsatzung [] = .besteht ∧ tagsatzung [.verwertet, .unverwertbar, .zurueckgestellt] = .besteht ∧ tagsatzung [.verwertet, .verwertbar] = .ausgeschlossen ∧ tagsatzung [.verhindert] = .ausgeschlossen := by
  decide

/-! ## Was der Schuldner anbieten muss (§ 194 Abs 1) -/

/-- § 194 Abs 1 Satz 1 mit § 283 Abs 4: Wie viele Monate Einkommen zählen? `eingelangt`: Tag, an dem der Antrag auf Annahme bei Gericht eingelangt ist. -/
def einkommensMonate (eingelangt : Datum) : Nat := if Datum.lt eingelangt ⟨2021, 7, 17⟩ then 60 else 36

/-- § 194 Abs 1 Satz 1: Die pfändbaren Beträge dieser Monate, in Cent. `monatlich`: pfändbarer Betrag im Monat. `sonderJaehrlich`: was von den Sonderzahlungen im Jahr dazukommt. Es zählt, was der Schuldner voraussichtlich verdient und verdienen könnte (OLG Wien 6 R 103/25y). -/
def mindestbetrag (eingelangt : Datum) (monatlich sonderJaehrlich : Nat) : Nat := einkommensMonate eingelangt * monatlich + einkommensMonate eingelangt / 12 * sonderJaehrlich

/-- Was der Schuldner anbietet. -/
structure Angebot where
  /-- Summe der angebotenen Zahlungen an alle Insolvenzgläubiger, in Cent. -/
  zahlungen : Nat
  /-- Was der Einkommenslage entspricht, siehe `mindestbetrag`. -/
  mindestens : Nat
  /-- Das Einkommen übersteigt das Existenzminimum nur geringfügig. 10 und 20 Euro im Monat sind nach den Materialien Anhaltspunkte. -/
  geringfuegig : Wertung
  deriving DecidableEq, Repr

/-- § 194 Abs 1 Satz 1 und 3 mit RS0108376: Genügt das Angebot? Ob es sonst angemessen ist, prüft das Gericht nicht.
    * @key p194/abs1/satz1
    * @key p194/abs1/satz3 -/
def Angebot.genuegt (a : Angebot) : Wertung := (Wertung.ofBool (a.mindestens ≤ a.zahlungen)).oder a.geringfuegig

/-- 100 Euro pfändbar im Monat, 50 Euro mehr im Jahr aus Sonderzahlungen: 3.750 Euro, nach altem Recht 6.250 Euro. Wer nichts Pfändbares verdient, kann null anbieten. -/
theorem io_zahlungsplan_mindestens :
    mindestbetrag ⟨2021, 7, 17⟩ 10000 5000 = 375000 ∧ mindestbetrag ⟨2021, 7, 16⟩ 10000 5000 = 625000 ∧ (⟨375000, 375000, .nein⟩ : Angebot).genuegt = .ja ∧ (⟨374999, 375000, .nein⟩ : Angebot).genuegt = .nein ∧ (⟨0, mindestbetrag ⟨2027, 1, 4⟩ 0 0, .nein⟩ : Angebot).genuegt = .ja ∧ (⟨0, 36000, .ja⟩ : Angebot).genuegt = .ja ∧ (⟨0, 36000, .offen⟩ : Angebot).genuegt = .offen := by
  decide

/-- Geld oder Vermögen neben dem künftigen Einkommen. -/
inductive Geldquelle where
  /-- Erlös aus der Verwertung. -/
  | erloes
  /-- Pfändbare Bezüge, die bis zur Annahme des Plans angefallen sind. -/
  | bezuegeBisAnnahme
  /-- Eine Einmalzahlung, die jemand anderer finanziert. -/
  | vonDritten
  /-- Unverwertbares Vermögen, das beim Schuldner bleibt. `erhoehtLeistung`: Es erhöht seine Leistungsfähigkeit, etwa durch Mieteinnahmen. -/
  | unverwertbar (erhoehtLeistung : Wertung)
  deriving DecidableEq, Repr

/-- RS0112390, 8 Ob 47/02y und 8 Ob 72/19z: Muss das Angebot deshalb höher sein? -/
def erhoehtMindestquote : Geldquelle → Wertung
  | .erloes | .bezuegeBisAnnahme | .vonDritten => .nein
  | .unverwertbar erhoehtLeistung => erhoehtLeistung

/-- Erlös und Bezüge bis zur Annahme bekommen die Gläubiger ohnehin, neben der Quote. -/
theorem io_zahlungsplan_geld : erhoehtMindestquote .erloes = .nein ∧ erhoehtMindestquote .bezuegeBisAnnahme = .nein ∧ erhoehtMindestquote .vonDritten = .nein ∧ erhoehtMindestquote (.unverwertbar .ja) = .ja ∧ erhoehtMindestquote (.unverwertbar .nein) = .nein := by
  decide

/-- § 194 Abs 1 Satz 2: Liegt die letzte Zahlung in den sieben Jahren ab der Annahme? Ob ein freier Tag am Ende die Höchstdauer verlängert, ist nicht geklärt.
    * @key p194/abs1/satz2 -/
def inSiebenJahren (annahme letzteZahlung : Datum) : Wertung := inFristVerschiebungOffen (argKalender .offen) (annahme.plusJahre 7) letzteZahlung

/-- Angenommen am 10. März 2027: Der 10. März 2034 ist ein Freitag. Angenommen am 11. März 2027: Der 11. März 2034 ist ein Samstag; ob die letzte Rate noch am Montag liegen darf, ist offen. -/
theorem io_zahlungsplan_frist :
    inSiebenJahren ⟨2027, 3, 10⟩ ⟨2034, 3, 10⟩ = .ja ∧ inSiebenJahren ⟨2027, 3, 10⟩ ⟨2034, 3, 11⟩ = .nein ∧ inSiebenJahren ⟨2027, 3, 11⟩ ⟨2034, 3, 11⟩ = .ja ∧ inSiebenJahren ⟨2027, 3, 11⟩ ⟨2034, 3, 13⟩ = .offen ∧ inSiebenJahren ⟨2027, 3, 11⟩ ⟨2034, 3, 14⟩ = .nein := by
  decide +kernel

/-! ## Unzulässige Anträge (§ 194 Abs 2) -/

/-- Wie ein früheres Abschöpfungsverfahren ausging. -/
inductive FrueheresEnde where
  /-- Mit einer Restschuldbefreiung. -/
  | restschuldbefreiung
  /-- Es wurde vorzeitig eingestellt. -/
  | eingestellt
  /-- Es lief bis zum Ende, brachte aber keine Restschuldbefreiung, etwa weil die frühere Quote von 10 % nicht erreicht war. -/
  | ohneBefreiung
  /-- Es läuft noch. -/
  | laeuft
  deriving DecidableEq, Repr

/-- § 279 Abs 2 Satz 2: Zählt das frühere Verfahren für die zehn Jahre? -/
def FrueheresEnde.zaehlt : FrueheresEnde → Wertung
  | .restschuldbefreiung | .eingestellt => .ja
  | .ohneBefreiung => .nein
  | .laeuft => .offen

/-- § 194 Abs 2 Z 4 mit § 279 Abs 2: Wurde „vor weniger als zehn Jahren“ ein Abschöpfungsverfahren eingeleitet, das zählt? `frueher`: Tag der Einleitung und Ausgang. Gerechnet bis zum Antrag und bis zur Entscheidung; gehen die Antworten auseinander, ist es offen, ebenso bei einer Entscheidung vor dem Antrag.
    * @key p194/abs2/z4 -/
def inZehnJahren (frueher : Option (Datum × FrueheresEnde)) (antrag entscheidung : Datum) : Wertung :=
  match frueher with
  | none => .nein
  | some (e, ausgang) =>
    let bis := e.plusJahre 10
    ausgang.zaehlt.und (if Datum.lt entscheidung antrag then .offen else if Datum.lt entscheidung bis then .ja else if Datum.lt antrag bis then .offen else .nein)

/-- Eingeleitet am 1. März 2017: Bei einer Entscheidung am 28. Februar 2027 ist es zu früh, bei einem Antrag ab 1. März 2027 steht nichts im Weg. Endete das alte Verfahren ohne Restschuldbefreiung und ohne Einstellung, gibt es keine Sperre. -/
theorem io_zahlungsplan_sperre :
    let s := inZehnJahren (some (⟨2017, 3, 1⟩, .restschuldbefreiung))
    let a := fun e => inZehnJahren (some (⟨2017, 3, 1⟩, e)) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩
    s ⟨2027, 1, 4⟩ ⟨2027, 2, 28⟩ = .ja ∧ s ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ = .offen ∧ s ⟨2027, 2, 28⟩ ⟨2027, 4, 1⟩ = .offen ∧ s ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .nein ∧ s ⟨2027, 2, 2⟩ ⟨2027, 2, 1⟩ = .offen ∧ s ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧
    a .eingestellt = .ja ∧ a .ohneBefreiung = .nein ∧ a .laeuft = .offen ∧ inZehnJahren none ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .nein := by
  decide

/-- Der Antrag auf Annahme eines Zahlungsplans. -/
structure Antrag where
  /-- Z 1: Der Schuldner ist flüchtig. -/
  fluechtig : Bool
  /-- Z 2: Er hat das Vermögensverzeichnis trotz Auftrag nicht vorgelegt oder nicht vor Gericht unterschrieben. -/
  verzeichnisFehlt : Bool
  /-- Z 3: Der Inhalt verstößt gegen die §§ 149 bis 151 oder gegen anderes zwingendes Recht als § 194 Abs 1. -/
  verbotenerInhalt : Wertung
  /-- Z 3 mit Abs 1: Das Angebot entspricht der Einkommenslage, siehe `Angebot.genuegt`. -/
  quoteGenuegt : Wertung
  /-- Z 3 mit Abs 1: Die letzte Zahlung liegt in den sieben Jahren, siehe `inSiebenJahren`. -/
  fristEingehalten : Wertung
  /-- Z 4: siehe `inZehnJahren`. -/
  abschoepfungZuNahe : Wertung
  deriving DecidableEq, Repr

/-- Ein Antrag, gegen den nichts spricht. -/
def unbedenklich : Antrag := ⟨false, false, .nein, .ja, .ja, .nein⟩

/-- § 194 Abs 2 mit RS0115316: Ist der Antrag unzulässig?
    * @key p194/abs2/satz1
    * @key p194/abs2/z1
    * @key p194/abs2/z2
    * @key p194/abs2/z3 -/
def Antrag.unzulaessig (a : Antrag) : Wertung :=
  (Wertung.ofBool (a.fluechtig || a.verzeichnisFehlt)).oder (a.verbotenerInhalt.oder (a.quoteGenuegt.nicht.oder (a.fristEingehalten.nicht.oder a.abschoepfungZuNahe)))

/-- Jeder Grund für sich genügt. -/
theorem zahlungsplan_zulaessig :
    unbedenklich.unzulaessig = .nein ∧ ({ unbedenklich with fluechtig := true }).unzulaessig = .ja ∧ ({ unbedenklich with verzeichnisFehlt := true }).unzulaessig = .ja ∧ ({ unbedenklich with verbotenerInhalt := .ja }).unzulaessig = .ja ∧ ({ unbedenklich with quoteGenuegt := .nein }).unzulaessig = .ja ∧ ({ unbedenklich with fristEingehalten := .nein }).unzulaessig = .ja ∧ ({ unbedenklich with abschoepfungZuNahe := .ja }).unzulaessig = .ja ∧ ({ unbedenklich with quoteGenuegt := .offen }).unzulaessig = .offen ∧ ({ unbedenklich with quoteGenuegt := .offen, fluechtig := true }).unzulaessig = .ja := by
  decide

/-- Was Gläubiger sonst gegen einen Plan vorbringen. -/
inductive Bedenken where
  /-- Der Schuldner wird die Raten voraussichtlich nicht aufbringen. -/
  | nichtErfuellbar
  /-- Die Quote ist zu niedrig, obwohl sie der Einkommenslage entspricht. -/
  | zuWenig
  /-- Eine im Plan vereinbarte Bedingung für die Bestätigung ist nicht erfüllt. -/
  | bedingungNichtErfuellt
  deriving DecidableEq, Repr

/-- 8 Ob 25/11a, RS0126627, RS0108376 (alle zur KO): Hindert das die Bestätigung? -/
def Bedenken.hindert : Bedenken → Wertung
  | .nichtErfuellbar | .zuWenig => .nein
  | .bedingungNichtErfuellt => .offen

/-- Solche Bedenken können die Gläubiger mit ihrer Stimme ausdrücken. -/
theorem io_zahlungsplan_kein_grund : Bedenken.nichtErfuellbar.hindert = .nein ∧ Bedenken.zuWenig.hindert = .nein ∧ Bedenken.bedingungNichtErfuellt.hindert = .offen := by
  decide

/-! ## Bestätigen oder versagen (§ 195) -/

/-- Wann ein Unzulässigkeitsgrund zur Sprache kommt. -/
inductive Zeitpunkt where
  /-- Bei der Vorprüfung durch das Gericht. -/
  | vorpruefung
  /-- Ein Gläubiger rügt ihn in der Tagsatzung vor der Abstimmung. -/
  | vorAbstimmung
  /-- Ein Gläubiger rügt ihn in der Tagsatzung nach der Abstimmung. -/
  | nachAbstimmung
  /-- Ein Gläubiger rügt ihn erst im Rekurs, oder niemand rügt ihn. -/
  | spaeter
  deriving DecidableEq, Repr

/-- 8 Ob 23/16i: Zählt der Grund noch? `begruendet`: Der Gläubiger sagt, warum der Plan gegen das Gesetz verstößt. -/
def ruege (z : Zeitpunkt) (begruendet : Bool) : Wertung :=
  match z with
  | .vorpruefung => .ja
  | .vorAbstimmung => Wertung.ofBool begruendet
  | .nachAbstimmung => if begruendet then .offen else .nein
  | .spaeter => .nein

/-- „Nicht zulässig“ zu rufen genügt nicht, man muss sagen, warum, und das rechtzeitig. -/
theorem io_zahlungsplan_ruege :
    ruege .vorpruefung false = .ja ∧ ruege .vorAbstimmung true = .ja ∧ ruege .vorAbstimmung false = .nein ∧ ruege .nachAbstimmung true = .offen ∧ ruege .nachAbstimmung false = .nein ∧ ruege .spaeter true = .nein := by
  decide

/-- Wie es nach der Tagsatzung weitergeht. -/
inductive Weg where
  /-- Das Gericht bestätigt den Plan. -/
  | zahlungsplanBestaetigen
  /-- Es versagt die Bestätigung oder weist den Antrag zurück; ins Abschöpfungsverfahren führt das nicht. -/
  | unzulaessig
  /-- Nur eine Mehrheit ist erreicht, und der Schuldner hat rechtzeitig eine zweite Abstimmung verlangt: Es gibt eine neue Tagsatzung (§ 147 Abs 2). -/
  | neuerlicheTagsatzung
  /-- Der zulässige Plan ist gescheitert: Hat der Schuldner es beantragt, entscheidet das Gericht über das Abschöpfungsverfahren (§ 200 Abs 1). -/
  | abschoepfungPruefen
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 195 mit § 147 und § 200 Abs 1: Was folgt aus der Tagsatzung? `zaehltNoch`: Der Unzulässigkeitsgrund kann noch wahrgenommen werden, siehe `ruege`. `sonderabsprache`: Die Annahme kam durch eine Begünstigung zustande, die gegen § 150a verstößt. `begehrt`: Der Schuldner hat bis zum Schluss der Tagsatzung eine neuerliche Abstimmung verlangt; das zählt nur, wenn genau eine Mehrheit erreicht ist.
    * @key p195/t1
    * @key p195/z1
    * @key p195/z2
    * @key p195/z3 -/
def weg (a : Antrag) (zaehltNoch : Wertung) (maengel : List Mangel) (sonderabsprache begehrt : Wertung) (abst : Abstimmung) : Weg :=
  let gescheitert : Weg := if a.unzulaessig = .nein then .abschoepfungPruefen else .offen
  match zuVersagen (a.unzulaessig.und zaehltNoch) maengel .nein, abst with
  | .ja, _ => .unzulaessig
  | .offen, _ => .offen
  | .nein, .neuerlicheTagsatzungBegehrbar => match begehrt with
    | .ja => .neuerlicheTagsatzung
    | .nein => gescheitert
    | .offen => .offen
  | .nein, .abgelehnt => gescheitert
  | .nein, .angenommen => match sonderabsprache with
    | .nein => .zahlungsplanBestaetigen
    | .ja => gescheitert
    | .offen => .offen

/-- § 147 Abs 1 mit § 193 Abs 1: Drei von fünf Gläubigern mit 600 von 1.000 Euro stimmen zu: angenommen. Mit 400 Euro oder mit nur zwei Köpfen reicht es nicht, genau die Hälfte auch nicht. Die Zustimmung eines nahen Angehörigen zählt nicht. -/
theorem annahme_braucht_beide_mehrheiten :
    let ja := fun euro => (⟨euro * 100, true, true, false⟩ : Glaeubiger)
    let nein := fun euro => (⟨euro * 100, true, false, false⟩ : Glaeubiger)
    abstimmung [ja 200, ja 200, ja 200, nein 200, nein 200] = .angenommen ∧ abstimmung [ja 100, ja 100, ja 200, nein 300, nein 300] = .neuerlicheTagsatzungBegehrbar ∧ abstimmung [ja 300, ja 300, nein 100, nein 100, nein 200] = .neuerlicheTagsatzungBegehrbar ∧ abstimmung [ja 500, nein 500] = .abgelehnt ∧ abstimmung [⟨50000, true, true, true⟩, ja 100, nein 100] = .abgelehnt := by
  decide

/-- Nur wenn ein zulässiger Plan scheitert, geht es zum Abschöpfungsverfahren. Das ist auch so, wenn nur eine Mehrheit fehlt und der Schuldner keine zweite Abstimmung verlangt. Ein unzulässiger Plan, den niemand rügt, wird bestätigt. -/
theorem weg_abschoepfung_nur_bei_ablehnung :
    let gut := unbedenklich
    let schlecht := { unbedenklich with quoteGenuegt := .nein }
    let fehler : Mangel := ⟨.nein, .ja⟩
    weg gut .nein [] .nein .nein .angenommen = .zahlungsplanBestaetigen ∧ weg gut .nein [] .nein .nein .abgelehnt = .abschoepfungPruefen ∧ weg gut .nein [] .nein .ja .neuerlicheTagsatzungBegehrbar = .neuerlicheTagsatzung ∧ weg gut .nein [] .nein .nein .neuerlicheTagsatzungBegehrbar = .abschoepfungPruefen ∧ weg gut .nein [] .nein .offen .neuerlicheTagsatzungBegehrbar = .offen ∧ weg schlecht .nein [] .nein .nein .neuerlicheTagsatzungBegehrbar = .offen ∧ weg gut .nein [] .nein .ja .abgelehnt = .abschoepfungPruefen ∧ weg gut .nein [] .ja .nein .angenommen = .abschoepfungPruefen ∧ weg gut .nein [] .offen .nein .angenommen = .offen ∧
    weg schlecht .ja [] .nein .nein .angenommen = .unzulaessig ∧ weg schlecht .ja [] .nein .nein .abgelehnt = .unzulaessig ∧ weg schlecht .nein [] .nein .nein .angenommen = .zahlungsplanBestaetigen ∧ weg schlecht .nein [] .nein .nein .abgelehnt = .offen ∧ weg schlecht .nein [] .ja .nein .angenommen = .offen ∧ weg schlecht .offen [] .nein .nein .angenommen = .offen ∧ weg gut .nein [fehler] .nein .nein .angenommen = .unzulaessig ∧ weg gut .nein [⟨.ja, .ja⟩] .nein .nein .angenommen = .zahlungsplanBestaetigen := by
  decide

/-! ## Aufhebung und Nichtigkeit (§ 196) -/

/-- § 196 Abs 1 mit § 59: Bestätigung rechtskräftig am 15. Juli 2027. Ab diesem Tag verfügt der Schuldner wieder frei, auch wenn Masseforderungen noch offen sind.
    * @key p196/abs1/satz1
    * @nicht-modelliert p196/abs1/satz2: Anmerkung in der Insolvenzdatei. -/
theorem io_zahlungsplan_aufgehoben : AufhebungWirkungen.verfuegung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 14⟩ false = .nochNicht ∧ AufhebungWirkungen.verfuegung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 15⟩ false = .frei := by
  decide

/-- § 196 Abs 2 Satz 1: Darf das Gericht diese Frist für die Masseforderungen setzen? `beginn`: Tag, von dem an sie läuft. -/
def fristErlaubt (beginn bis : Datum) : Bool := Datum.le bis (beginn.plusJahre 3)

/-- Offene Masseforderungen nach einem Zahlungsplan. -/
structure Masseschuld where
  /-- Letzter Tag der Frist, die das Gericht gesetzt hat. -/
  fristBis : Datum
  /-- Tag, an dem die Aufforderung zugeht. -/
  aufforderung : Datum
  /-- Letzter Tag der Nachfrist, die sie setzt. -/
  nachfristBis : Datum
  /-- Sie sagt, dass der Zahlungsplan sonst nichtig ist. -/
  hinweis : Bool
  /-- Tag, an dem alles bezahlt war. -/
  gezahlt : Option Datum
  deriving DecidableEq, Repr

/-- § 196 Abs 2 mit 8 Ob 78/21k: Ist der Plan an diesem Tag nichtig? Frist und Nachfrist setzt das Gericht, darum gilt § 126 ZPO.
    * @key p196/abs2/satz1
    * @key p196/abs2/satz2
    * @key p196/abs2/satz3 -/
def nichtig (m : Masseschuld) (heute : Datum) : Wertung :=
  let nach := fun (ende tag : Datum) => Wertung.ofBool (tagesfristEnde (argKalender .offen) ende.toTag 0 < tag.toTag)
  let nichtGezahlt : Wertung := match m.gezahlt with
    | none => .ja
    | some tag => nach m.nachfristBis tag
  (Wertung.ofBool (m.hinweis && Datum.le (m.aufforderung.plusTage 28) m.nachfristBis)).und (((nach m.fristBis m.aufforderung).oder .offen).und ((nach m.nachfristBis heute).und nichtGezahlt))

/-- Frist bis 1. Juni 2029, Aufforderung am 4. Juni, Nachfrist bis 2. Juli 2029. Wer erst am 3. Juli zahlt, zahlt zu spät. Endet die Nachfrist am Karfreitag, 30. März 2029, reicht der Dienstag nach Ostern. -/
theorem io_zahlungsplan_nichtig :
    let m : Masseschuld := ⟨⟨2029, 6, 1⟩, ⟨2029, 6, 4⟩, ⟨2029, 7, 2⟩, true, none⟩
    nichtig m ⟨2029, 7, 2⟩ = .nein ∧ nichtig m ⟨2029, 7, 3⟩ = .ja ∧ nichtig { m with hinweis := false } ⟨2029, 7, 3⟩ = .nein ∧ nichtig { m with nachfristBis := ⟨2029, 7, 1⟩ } ⟨2029, 7, 9⟩ = .nein ∧ nichtig { m with gezahlt := some ⟨2029, 7, 2⟩ } ⟨2029, 7, 9⟩ = .nein ∧ nichtig { m with gezahlt := some ⟨2029, 7, 3⟩ } ⟨2029, 7, 9⟩ = .ja ∧ nichtig { m with aufforderung := ⟨2029, 6, 1⟩ } ⟨2029, 7, 9⟩ = .offen ∧
    (let o : Masseschuld := ⟨⟨2029, 2, 1⟩, ⟨2029, 2, 5⟩, ⟨2029, 3, 30⟩, true, none⟩
     nichtig o ⟨2029, 4, 3⟩ = .nein ∧ nichtig o ⟨2029, 4, 4⟩ = .ja) ∧
    fristErlaubt ⟨2027, 7, 15⟩ ⟨2030, 7, 15⟩ = true ∧ fristErlaubt ⟨2027, 7, 15⟩ ⟨2030, 7, 16⟩ = false := by
  decide +kernel

end AustrianLawLean.IO.Schuldenregulierung
