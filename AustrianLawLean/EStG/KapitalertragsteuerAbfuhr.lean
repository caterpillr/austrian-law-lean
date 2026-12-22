import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.Abzugsteuer

/-!
# Abfuhr der Kapitalertragsteuer: Fristen, Anmeldung, Bescheinigung und Steuerreporting (§ 96 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 96 (`NOR40254918`).

Ergänzt `EStG.Kapitalertraege` (Kapitalertragsteuer auf Ausschüttungen, §§ 27, 27a, 93 bis 95, 97), `EStG.KryptoAbzug` (Einbehaltung bei Kryptowährungen) und `EStG.Verlustausgleich`
(Verlustausgleich des Abzugsverpflichteten nach § 93 Abs 6 und 7). Hier steht, wann und wie der Abzugsverpflichtete die einbehaltene Steuer abführt (Abs 1 und 2),
anmeldet (Abs 3), dem Empfänger bescheinigt (Abs 4) und auf Verlangen ein Steuerreporting erteilt (Abs 5). Die Fristen stehen als Termine: die Rechenregel der
Abführung ist der Termin, nicht die Höhe der Steuer.

Zitate:
* **§ 96 EStG 1988:**
  * § 96 Abs 1 Satz 1: „Die Kapitalertragsteuer ist innerhalb folgender Zeiträume abzuführen:“
  * § 96 Abs 1 Z 1 lit a: „Bei Einkünften aus der Überlassung von Kapital gemäß § 27 Abs. 2 Z 1 und § 27 Abs. 5 Z 7, deren Schuldner Abzugsverpflichteter (§ 95 Abs. 2 Z 1 lit. a) ist, hat der Abzugsverpflichtete die einbehaltenen Steuerbeträge unter der Bezeichnung … Kapitalertragsteuer … binnen einer Woche nach dem Zufließen der Kapitalerträge abzuführen, und zwar auch dann, wenn der Gläubiger die Einforderung des Kapitalertrages (zum Beispiel die Einlösung der Gewinnanteilscheine) unterlässt.“
  * § 96 Abs 1 Z 1 lit b Satz 1: „Bei Zinsen aus Geldeinlagen bei Kreditinstituten und aus sonstigen Geldforderungen gegenüber Kreditinstituten im Sinne des § 27a Abs. 1 Z 1 hat der Abzugsverpflichtete am 15. Dezember jeden Jahres eine Vorauszahlung zu entrichten.“
  * § 96 Abs 1 Z 1 lit b Satz 2: „Der Berechnung der Vorauszahlung sind folgende Werte zugrunde zu legen:“
  * § 96 Abs 1 Z 1 lit b Strich 1: „Der Bestand an laufend verzinsten Geldeinlagen und sonstigen Geldforderungen zum letzten vorangegangenen Jahresabschluss.“
  * § 96 Abs 1 Z 1 lit b Strich 2: „Das bis 1. Dezember des laufenden Kalenderjahres ermittelte jeweilige arithmetische Mittel der den laufend verzinsten Einlagen und sonstigen Geldforderungen zuzuordnenden Zinssätze des laufenden Kalenderjahres.“
  * § 96 Abs 1 Z 1 lit b Strich 3 Satz 1: „Der bis 30. Oktober des laufenden Jahres angefallene Zinsaufwand für nicht laufend verzinste Geldeinlagen und sonstige Geldforderungen.“
  * § 96 Abs 1 Z 1 lit b Strich 3 Satz 2: „Dieser Zinsaufwand ist um 15% zu erhöhen.“
  * § 96 Abs 1 Z 1 lit b Schlussteil Satz 1: „Die Vorauszahlung beträgt 90% der aus diesen Werten errechneten Jahressteuer.“
  * § 96 Abs 1 Z 1 lit b Schlussteil Satz 2: „Die restliche Kapitalertragsteuer ist am 30. September des Folgejahres zu entrichten.“
  * § 96 Abs 1 Z 1 lit c: „Bei Zinsen, die der beschränkten Einkommensteuerpflicht gemäß § 98 Abs. 1 Z 5 lit. b unterliegen, hat der Abzugsverpflichtete die in einem Kalenderjahr einbehaltenen Steuerbeträge spätestens am 15. Februar des Folgejahres zu entrichten.“
  * § 96 Abs 1 Z 1 lit d: „Bei allen anderen kapitalertragsteuerpflichtigen Einkünften aus der Überlassung von Kapital hat der Abzugsverpflichtete die in einem Kalendermonat einbehaltenen Steuerbeträge unter der Bezeichnung … Kapitalertragsteuer … spätestens am 15. Tag nach Ablauf des folgenden Kalendermonates abzuführen.“
  * § 96 Abs 1 Z 2: „Bei Einkünften aus realisierten Wertsteigerungen von Kapitalvermögen und bei Einkünften aus Derivaten hat der Abzugsverpflichtete die unter Berücksichtigung des Verlustausgleichs gemäß § 93 Abs. 6 einbehaltenen Steuerbeträge unter der Bezeichnung … Kapitalertragsteuer … spätestens am 15. Tag nach Ablauf des folgenden Kalendermonats abzuführen.“
  * § 96 Abs 1 Z 3: „Bei Einkünften aus Kryptowährungen hat der Abzugsverpflichtete die unter Berücksichtigung des Verlustausgleichs gemäß § 93 Abs. 7 einbehaltenen Steuerbeträge unter der Bezeichnung … Kapitalertragsteuer … spätestens bis zum 15. Februar des Folgejahres abzuführen.“
  * § 96 Abs 2: „Die Kapitalertragsteuer ist an das für die Erhebung der Einkommen- oder Körperschaftsteuer des Abzugsverpflichteten zuständige Finanzamt abzuführen.“
  * § 96 Abs 3 Satz 1: „Der Abzugsverpflichtete hat innerhalb der im Abs. 1 festgesetzten Frist dem Finanzamt eine Anmeldung elektronisch zu übermitteln.“
  * § 96 Abs 3 Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Übermittlung mit Verordnung festzulegen.“
  * § 96 Abs 3 Satz 3: „In der Verordnung kann vorgesehen werden, dass sich der Abgabenschuldner einer bestimmten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 96 Abs 3 Satz 4: „Die Anmeldung ist innerhalb der im Abs. 1 angeführten Fristen auch dann einzureichen, wenn ein Steuerabzug nicht vorzunehmen ist.“
  * § 96 Abs 3 Satz 5: „In diesem Fall ist das Unterbleiben des Steuerabzugs zu begründen.“
  * § 96 Abs 4 Satz 1: „Der Abzugsverpflichtete hat dem Empfänger der Kapitalerträge eine Bescheinigung über die Höhe der Einkünfte und des Steuerbetrages, über den Zahlungstag, über die Zeit, für welche die Einkünfte gezahlt worden sind, und über das Finanzamt, an das der Steuerbetrag abgeführt worden ist, zu erteilen.“
  * § 96 Abs 4 Satz 2: „Die Höhe der Einkünfte gemäß § 98 Abs. 1 Z 5 lit. b und der darauf entfallende Steuerbetrag sind gesondert auszuweisen.“
  * § 96 Abs 4 Satz 3: „Die Verpflichtung des Abzugsverpflichteten entfällt, wenn die Kapitalerträge für seine Rechnung durch ein Kreditinstitut gezahlt werden und wenn über die Zahlung eine der Bescheinigung gleichartige Bestätigung erteilt wird.“
  * § 96 Abs 5 Satz 1: „Der Abzugsverpflichtete hat dem Empfänger der Kapitalerträge auf dessen Verlangen eine Steuerbescheinigung (Steuerreporting) zu erteilen.“
  * § 96 Abs 5 Satz 2: „Diese hat die für den Steuerpflichtigen relevanten Daten über die ihn betreffenden Geschäftsfälle und das für ihn verwaltete Kapitalvermögen eines Kalenderjahres zu enthalten.“
  * § 96 Abs 5 Satz 3: „Dies betrifft insbesondere“
  * § 96 Abs 5 Strich 1: „die Höhe der positiven und negativen Einkünfte, untergliedert nach § 27 Abs. 2, Abs. 3, Abs. 4 und Abs. 4a;“
  * § 96 Abs 5 Strich 2: „die Höhe der Ausschüttungen und ausschüttungsgleichen Erträge gemäß § 186 des Investmentfondsgesetzes 2011 und § 40 des Immobilien-Investmentfondsgesetzes;“
  * § 96 Abs 5 Strich 3: „die Höhe der insgesamt im Rahmen des Verlustausgleichs gemäß § 93 Abs. 6 und 7 berücksichtigten negativen Einkünfte;“
  * § 96 Abs 5 Strich 4: „die Höhe der für den Verlustausgleich im Rahmen der Veranlagung zur Verfügung stehenden Verluste;“
  * § 96 Abs 5 Strich 5: „die einbehaltene und gutgeschriebene Kapitalertragsteuer;“
  * § 96 Abs 5 Strich 6: „die berücksichtigten ausländischen Quellensteuern;“
  * § 96 Abs 5 Strich 7: „die Anwendung von § 93 Abs. 4 sowie“
  * § 96 Abs 5 Strich 8: „allfällige Änderungen der Depotinhaberschaft.“
  * § 96 Abs 5 Schlussteil: „Der Bundesminister für Finanzen wird ermächtigt, die Art der Übermittlung, die Spezifikationen (Form, Struktur und Inhalt) und Merkmale zur Überprüfung der Echtheit der Steuerbescheinigung im Wege einer Verordnung näher zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 96 (1 Treffer). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0076083** (`ECLI:AT:OGH0002:1996:RS0076083`, 12Os52/95; 13Os40/18h (13Os56/18m); 2018-05-09), gelesen: »Völlig verfehlt ist die Heranziehung der Bestimmung des § 33 Abs 3 lit a FinStrG in Ansehung der Kapitalertragsteuer, weil deren Verkürzung als Abgabe, die selbst zu berechnen ist, dann bewirkt ist, wenn diese (ganz oder teilweise) nicht entrichtet (abgeführt) wurde (§ 33 Abs 3 lit b FinStrG).«
  Der Rechtssatz betrifft das Finanzstrafrecht (Verkürzung der Kapitalertragsteuer als selbst zu berechnende Abgabe), nicht die Fristen des § 96; er bestätigt nur, dass die
  Nichtabfuhr die Abgabe verkürzt. Das Finanzstrafrecht ist nicht Teil dieses Moduls (`FinStrG`); eine Regel daraus ist nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* Abs 1 Z 1 lit d: „spätestens am 15. Tag nach Ablauf des folgenden Kalendermonates“. Gemeint ist der 15. des übernächsten Monats (Einbehaltung im Jänner: 15. März; Ablauf des Februars,
  dann 15 Tage). Das ist einen Monat später als im Parallelfall des § 101 Abs 1 (der 15. Tag nach Ablauf des Kalendermonats, Einbehaltung im Jänner: 15. Februar); der Satz
  `lit_d_einen_monat_nach_101` hält den Unterschied fest.
* Abs 1 Z 1 lit b nennt drei Werte (Bestand, durchschnittlicher Zinssatz, Zinsaufwand), sagt aber nicht, wie sie zur „Jahressteuer“ verknüpft werden. Das Modell liest: Zinsen =
  Bestand mal durchschnittlicher Zinssatz plus um 15 % erhöhter Zinsaufwand; Steuer = 25 % davon (besonderer Steuersatz nach § 27a Abs 1 Z 1, im Modul `EStG.Kapitalertraege` zitiert).
  Das ist eine Lesart (`jahressteuerSchaetzung`), nicht der Wortlaut.
* Abs 1 Z 3: Der „15. Februar des Folgejahres“ bezieht sich auf das Jahr der Einbehaltung; der Text sagt nur „des Folgejahres“.
* Die Termine sind die Kalendertage des Textes, hier ohne Verschiebung gerechnet; nach § 210 Abs 3 BAO gilt bei Fälligkeit an einem Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember der nächste andere Tag.

## Befunde

* **Die Kapitalertragsteuer aus Derivaten und Wertsteigerungen (Z 2) ist einen Monat später fällig als die nach § 101 Abs 1 (`lit_d_einen_monat_nach_101`):** Einbehaltung im Jänner 2027, Abfuhr bis 15. März 2027.
* **Die Vorauszahlung bei Zinsen von Kreditinstituten beträgt 90 % der Jahressteuer; der Rest ist am 30. September des Folgejahres fällig (`vorauszahlung_und_rest`):** Vorauszahlung und Rest ergeben zusammen höchstens die Jahressteuer (Rundung der Vorauszahlung nach unten, Annahme).
* **Eine Anmeldung ist auch ohne Steuerabzug einzureichen, dann mit Begründung (`anmeldung_ohne_abzug_braucht_begruendung`).**
* **Die Bescheinigungspflicht entfällt nur, wenn zwei Voraussetzungen zugleich vorliegen (`bescheinigung_entfaellt_nur_beides`).**

**Annahmen:**
* Beträge in Cent, Zinssätze in Hundertstel Prozent (Basispunkten). Die Vorauszahlung und die Jahressteuer rundet das Modell auf ganze Cent ab; der Text sagt dazu nichts.
* Die Ertragsart (lit a bis d, Z 2, Z 3) ist Eingabe; wann ein Schuldner „Abzugsverpflichteter (§ 95 Abs. 2 Z 1 lit. a)“ ist, steht in § 95 (im Modul `EStG.Kapitalertraege` nur zum Teil), und das Verhältnis der lit a, b und d bei Überschneidung sagt der Text nicht.
* Fristen rechnet das Modell mit `Datum.plusTage` und `Datum.plusMonate`; eine Woche sind sieben Tage (Fristbeginn am Tag des Zufließens, Ende am Tag derselben Benennung; so § 108 Abs 2 BAO, hier nicht gelesen).

## Mutationstest

`tools/mutiere.py`, Stand 15. Dezember 2026 (nach der Korrekturrunde): 111 Mutanten, 104 gültig, 104 getötet, 0 überlebt (7 ungültig). Sätze ohne brechenden Mutanten und Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p96/abs2: Zuständigkeit: Abfuhr an das Finanzamt, das für die Erhebung der Einkommen- oder Körperschaftsteuer des Abzugsverpflichteten zuständig ist; Zuständigkeitsverweis ohne Zahl, Frist oder Ausnahme
* @nicht-modelliert p96/abs3/satz2: Verordnungsermächtigung für Inhalt und Verfahren der elektronischen Übermittlung
* @nicht-modelliert p96/abs3/satz3: Ermächtigung, in der Verordnung eine Übermittlungsstelle vorzuschreiben
* @nicht-modelliert p96/abs5/s1: Verordnungsermächtigung für Art, Spezifikationen und Echtheitsmerkmale der Steuerbescheinigung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 96 EStG 1988, OGH RS0076083 | `abfuhr_termine`, `lit_d_einen_monat_nach_101`, `vorauszahlung_und_rest`

namespace AustrianLawLean.EStG.KapitalertragsteuerAbfuhr

open AustrianLawLean.Grundlagen (Datum)

/-! ## Abs 1: Fristen -/

/-- Die Ertragsarten, für die § 96 Abs 1 eigene Fristen nennt. -/
inductive Ertragsart where
  /-- Z 1 lit a: Einkünfte aus der Überlassung von Kapital (§ 27 Abs 2 Z 1, § 27 Abs 5 Z 7), deren Schuldner Abzugsverpflichteter ist. -/
  | ueberlassungSchuldnerAbzugsverpflichteter
  /-- Z 1 lit b: Zinsen aus Geldeinlagen und sonstigen Geldforderungen bei Kreditinstituten (§ 27a Abs 1 Z 1). -/
  | zinsenKreditinstitut
  /-- Z 1 lit c: Zinsen, die der beschränkten Einkommensteuerpflicht nach § 98 Abs 1 Z 5 lit b unterliegen. -/
  | zinsenBeschraenkt
  /-- Z 1 lit d: alle anderen kapitalertragsteuerpflichtigen Einkünfte aus der Überlassung von Kapital. -/
  | uebrigeUeberlassung
  /-- Z 2: realisierte Wertsteigerungen von Kapitalvermögen und Derivate. -/
  | wertsteigerungDerivate
  /-- Z 3: Kryptowährungen. -/
  | krypto
  deriving DecidableEq, Repr

/-- § 96 Abs 1: der Termin der Abfuhr. Für lit a ist `datum` der Tag des Zufließens (eine Woche danach), für lit c und Z 3 ein Tag im Kalenderjahr der Einbehaltung (15. Februar des Folgejahres),
    für lit d und Z 2 ein Tag im Kalendermonat der Einbehaltung (15. Tag nach Ablauf des folgenden Kalendermonates, also der 15. des übernächsten Monats). Für lit b gibt es zwei Termine
    (`vorauszahlungTermin`, `restzahlungTermin`): dort `none`.
    @key p96/abs1/satz1
    @key p96/abs1/z1/lita
    @key p96/abs1/z1/litc
    @key p96/abs1/z1/litd
    @key p96/abs1/z2
    @key p96/abs1/z3 -/
def abfuhrTermin : Ertragsart → Datum → Option Datum
  | .ueberlassungSchuldnerAbzugsverpflichteter, d => some (d.plusTage 7)
  | .zinsenKreditinstitut, _ => none
  | .zinsenBeschraenkt, d => some ⟨d.jahr + 1, 2, 15⟩
  | .uebrigeUeberlassung, d => some (Datum.plusMonate ⟨d.jahr, d.monat, 15⟩ 2)
  | .wertsteigerungDerivate, d => some (Datum.plusMonate ⟨d.jahr, d.monat, 15⟩ 2)
  | .krypto, d => some ⟨d.jahr + 1, 2, 15⟩

/-- **Satz (Grenzfälle der Fristen):** lit a: Zufließen am 10. März 2027, Abfuhr bis 17. März 2027 (eine Woche); lit c: Einbehaltung irgendwann 2026, Abfuhr bis 15. Februar 2027;
    lit d: Einbehaltung im Jänner 2027, Abfuhr bis 15. März 2027; im November 2026 bis 15. Jänner 2027 und im Dezember 2026 bis 15. Februar 2027; Z 2 wie lit d; Z 3: 15. Februar des Folgejahres;
    lit b: kein einzelner Termin. -/
theorem abfuhr_termine :
    abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter ⟨2027, 3, 10⟩ = some ⟨2027, 3, 17⟩ ∧
    abfuhrTermin .ueberlassungSchuldnerAbzugsverpflichteter ⟨2027, 3, 28⟩ = some ⟨2027, 4, 4⟩ ∧
    abfuhrTermin .zinsenBeschraenkt ⟨2026, 6, 30⟩ = some ⟨2027, 2, 15⟩ ∧
    abfuhrTermin .uebrigeUeberlassung ⟨2027, 1, 20⟩ = some ⟨2027, 3, 15⟩ ∧
    abfuhrTermin .uebrigeUeberlassung ⟨2026, 11, 3⟩ = some ⟨2027, 1, 15⟩ ∧
    abfuhrTermin .uebrigeUeberlassung ⟨2026, 12, 31⟩ = some ⟨2027, 2, 15⟩ ∧
    abfuhrTermin .wertsteigerungDerivate ⟨2027, 5, 31⟩ = some ⟨2027, 7, 15⟩ ∧
    abfuhrTermin .krypto ⟨2026, 12, 31⟩ = some ⟨2027, 2, 15⟩ ∧
    abfuhrTermin .zinsenKreditinstitut ⟨2026, 12, 15⟩ = none := by decide +kernel

/-- **Satz (lit d ist einen Monat später als § 101 Abs 1):** Für die Einbehaltung im Jänner 2027 nennt `Abzugsteuer.abfuhrMonat` (§ 101 Abs 1, 15. Tag nach Ablauf des Kalendermonats) den Februar 2027,
    § 96 Abs 1 Z 1 lit d den März 2027; für Dezember 2026 den Jänner und den Februar 2027. -/
theorem lit_d_einen_monat_nach_101 :
    AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat 2027 1 = (2027, 2) ∧ abfuhrTermin .uebrigeUeberlassung ⟨2027, 1, 20⟩ = some ⟨2027, 3, 15⟩ ∧
    AustrianLawLean.EStG.Abzugsteuer.abfuhrMonat 2026 12 = (2027, 1) ∧ abfuhrTermin .uebrigeUeberlassung ⟨2026, 12, 20⟩ = some ⟨2027, 2, 15⟩ := by decide +kernel

/-- § 96 Abs 1 Z 1 lit b Satz 1: Bei Zinsen aus Geldeinlagen bei Kreditinstituten ist am 15. Dezember jeden Jahres eine Vorauszahlung zu entrichten.
    @key p96/abs1/z1/litb/satz1 -/
def vorauszahlungTermin (jahr : Nat) : Datum := ⟨jahr, 12, 15⟩

/-- § 96 Abs 1 Z 1 lit b Schlussteil Satz 2: Die restliche Kapitalertragsteuer ist am 30. September des Folgejahres zu entrichten.
    @key p96/abs1/z1/litb/s1/satz2 -/
def restzahlungTermin (jahr : Nat) : Datum := ⟨jahr + 1, 9, 30⟩

/-- Die drei Werte, die der Berechnung der Vorauszahlung zugrunde liegen (§ 96 Abs 1 Z 1 lit b Satz 2). -/
inductive Wert where
  /-- Strich 1: der Bestand an laufend verzinsten Geldeinlagen und Geldforderungen zum letzten vorangegangenen Jahresabschluss. -/
  | bestand
  /-- Strich 2: das arithmetische Mittel der Zinssätze des laufenden Kalenderjahres, ermittelt bis 1. Dezember. -/
  | zinssatz
  /-- Strich 3: der bis 30. Oktober des laufenden Jahres angefallene Zinsaufwand für nicht laufend verzinste Einlagen. -/
  | zinsaufwand
  deriving DecidableEq, Repr

/-- Stichtag des Werts im Kalenderjahr `jahr`: der Zinssatz bis 1. Dezember, der Zinsaufwand bis 30. Oktober; für den Bestand nennt der Text keinen Tag (Jahresabschluss), also `none`.
    @key p96/abs1/z1/litb/satz2
    @key p96/abs1/z1/litb/strich1
    @key p96/abs1/z1/litb/strich2 -/
def stichtag (jahr : Nat) : Wert → Option Datum
  | .bestand => none
  | .zinssatz => some ⟨jahr, 12, 1⟩
  | .zinsaufwand => some ⟨jahr, 10, 30⟩

/-- Lesart zu § 96 Abs 1 Z 1 lit b Strich 3 Satz 1 und 2: Der Zinsaufwand ist um 15 % zu erhöhen (`aufwand * 115 / 100`, abgerundet). -/
def erhoehterZinsaufwand (zinsaufwand : Nat) : Nat := zinsaufwand * 115 / 100

/-- Lesart: die Jahressteuer aus den drei Werten: Zinsen aus dem Bestand (Bestand mal Zinssatz in Basispunkten) plus erhöhter Zinsaufwand, davon 25 % (besonderer Steuersatz, § 27a Abs 1 Z 1);
    alles abgerundet auf Cent. Der Wortlaut sagt nicht, wie die Werte zu verknüpfen sind (siehe Wortlautfragen).
    @key p96/abs1/z1/litb/strich3/satz1
    @key p96/abs1/z1/litb/strich3/satz2 -/
def jahressteuerSchaetzung (bestand zinssatzBp zinsaufwand : Nat) : Nat :=
  (bestand * zinssatzBp / 10000 + erhoehterZinsaufwand zinsaufwand) * 25 / 100

/-- § 96 Abs 1 Z 1 lit b Schlussteil Satz 1: Die Vorauszahlung beträgt 90 % der aus diesen Werten errechneten Jahressteuer (auf Cent abgerundet, Annahme).
    @key p96/abs1/z1/litb/s1/satz1 -/
def vorauszahlung (jahressteuer : Nat) : Nat := jahressteuer * 90 / 100

/-- **Satz (Vorauszahlung und Rest, nur Gesetzeswerte):** Die Vorauszahlung beträgt 90 % der Jahressteuer (787,50 Euro: 708,75 Euro), ist nie mehr als die Jahressteuer; die Termine sind der 15. Dezember und der 30. September des Folgejahres; die Stichtage der drei Werte: Bestand keiner, Zinssatz 1. Dezember, Zinsaufwand 30. Oktober. -/
theorem vorauszahlung_und_rest :
    vorauszahlung 78750 = 70875 ∧
    (∀ s : Nat, vorauszahlung s ≤ s) ∧ vorauszahlungTermin 2026 = ⟨2026, 12, 15⟩ ∧ restzahlungTermin 2026 = ⟨2027, 9, 30⟩ ∧
    stichtag 2026 .bestand = none ∧ stichtag 2026 .zinssatz = some ⟨2026, 12, 1⟩ ∧ stichtag 2026 .zinsaufwand = some ⟨2026, 10, 30⟩ := by
  refine ⟨by decide, ?_, rfl, rfl, rfl, rfl, rfl⟩
  intro s
  unfold vorauszahlung
  omega

/-- **Satz (Beispiel zur Lesart der Jahressteuer, kein Gesetzeswert):** Nach der Lesart `jahressteuerSchaetzung` (nicht dem Wortlaut) ergibt ein Bestand von 100 000 Euro bei 2 % und ein Zinsaufwand von 1 000 Euro: Zinsen 2 000 Euro plus 1 150 Euro, Jahressteuer 787,50 Euro (25 % ist der Satz des § 27a, nicht des § 96). -/
theorem jahressteuer_lesart_beispiel : jahressteuerSchaetzung 10000000 200 100000 = 78750 := by decide

/-- Beispiel: Ein um 15 % erhöhter Zinsaufwand von 1 000 Euro sind 1 150 Euro. -/
theorem zinsaufwand_aufschlag : erhoehterZinsaufwand 100000 = 115000 ∧ erhoehterZinsaufwand 0 = 0 := by decide

/-! ## Abs 3: Anmeldung -/

/-- Mängel einer Anmeldung nach § 96 Abs 3. -/
inductive Mangel where
  /-- Nicht elektronisch übermittelt (Satz 1). -/
  | nichtElektronisch
  /-- Nicht innerhalb der Frist des Abs 1 eingereicht (Satz 1). -/
  | verspaetet
  /-- Kein Steuerabzug vorgenommen, aber das Unterbleiben nicht begründet (Satz 4 und 5). -/
  | begruendungFehlt
  deriving DecidableEq, Repr

/-- § 96 Abs 3: Der Abzugsverpflichtete hat innerhalb der Frist des Abs 1 eine Anmeldung elektronisch zu übermitteln; die Anmeldung ist auch dann einzureichen, wenn ein Steuerabzug nicht
    vorzunehmen ist, und das Unterbleiben ist zu begründen. Das Ergebnis sind die Mängel (leer: ordnungsgemäß).
    @key p96/abs3/satz1
    @key p96/abs3/satz4
    @key p96/abs3/satz5 -/
def anmeldungMaengel (elektronisch : Bool) (eingereicht frist : Datum) (steuerabzugVorzunehmen begruendet : Bool) : List Mangel :=
  (if elektronisch then [] else [.nichtElektronisch]) ++
  (if eingereicht.le frist then [] else [.verspaetet]) ++
  (if steuerabzugVorzunehmen || begruendet then [] else [.begruendungFehlt])

/-- **Satz (Anmeldung ohne Abzug braucht Begründung):** Ohne Steuerabzug und ohne Begründung fehlt die Begründung; mit Begründung ist die Anmeldung in Ordnung; am letzten Tag der Frist ist
    sie noch rechtzeitig, einen Tag danach verspätet; nicht elektronisch ist ein Mangel. -/
theorem anmeldung_ohne_abzug_braucht_begruendung :
    anmeldungMaengel true ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ false false = [.begruendungFehlt] ∧
    anmeldungMaengel true ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ false true = [] ∧
    anmeldungMaengel true ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ true false = [] ∧
    anmeldungMaengel true ⟨2027, 3, 16⟩ ⟨2027, 3, 15⟩ true false = [.verspaetet] ∧
    anmeldungMaengel false ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ true false = [.nichtElektronisch] ∧
    anmeldungMaengel false ⟨2027, 3, 16⟩ ⟨2027, 3, 15⟩ false false = [.nichtElektronisch, .verspaetet, .begruendungFehlt] := by decide +kernel

/-! ## Abs 4: Bescheinigung -/

/-- Was die Bescheinigung nach Abs 4 Satz 1 enthalten muss. -/
inductive Bescheinigungsangabe where
  /-- Die Höhe der Einkünfte. -/
  | hoeheEinkuenfte
  /-- Die Höhe des Steuerbetrages. -/
  | steuerbetrag
  /-- Der Zahlungstag. -/
  | zahlungstag
  /-- Die Zeit, für welche die Einkünfte gezahlt worden sind. -/
  | zeitraum
  /-- Das Finanzamt, an das der Steuerbetrag abgeführt worden ist. -/
  | finanzamt
  deriving DecidableEq, Repr

/-- § 96 Abs 4 Satz 1: die Angaben der Bescheinigung.
    @key p96/abs4/satz1 -/
def bescheinigungsangaben : List Bescheinigungsangabe := [.hoeheEinkuenfte, .steuerbetrag, .zahlungstag, .zeitraum, .finanzamt]

/-- § 96 Abs 4 Satz 2: Die Höhe der Einkünfte nach § 98 Abs 1 Z 5 lit b (beschränkt steuerpflichtige Zinsen) und der darauf entfallende Steuerbetrag sind gesondert auszuweisen.
    @key p96/abs4/satz2 -/
def gesondertAusweisen (ertrag : Ertragsart) : Bool := ertrag = .zinsenBeschraenkt

/-- § 96 Abs 4 Satz 3: Die Verpflichtung des Abzugsverpflichteten zur Bescheinigung entfällt, wenn die Kapitalerträge für seine Rechnung durch ein Kreditinstitut gezahlt werden **und** über die
    Zahlung eine gleichartige Bestätigung erteilt wird; das Ergebnis ist, ob die Verpflichtung besteht.
    @key p96/abs4/satz3 -/
def bescheinigungspflicht (durchKreditinstitutGezahlt gleichartigeBestaetigung : Bool) : Bool :=
  !(durchKreditinstitutGezahlt && gleichartigeBestaetigung)

/-- **Satz (nur beides zusammen):** Die Bescheinigungspflicht entfällt nur, wenn ein Kreditinstitut für Rechnung des Abzugsverpflichteten zahlt und eine gleichartige Bestätigung erteilt wird;
    die Angaben der Bescheinigung sind fünf; gesondert ausgewiesen werden nur die beschränkt steuerpflichtigen Zinsen. -/
theorem bescheinigung_entfaellt_nur_beides :
    bescheinigungspflicht true true = false ∧ bescheinigungspflicht true false = true ∧
    bescheinigungspflicht false true = true ∧ bescheinigungspflicht false false = true ∧
    bescheinigungsangaben.length = 5 ∧ gesondertAusweisen .zinsenBeschraenkt = true ∧
    gesondertAusweisen .uebrigeUeberlassung = false := by decide

/-! ## Abs 5: Steuerreporting -/

/-- Die Angaben des Steuerreportings nach Abs 5 Satz 3, Strich 1 bis 8. -/
inductive Reportingangabe where
  /-- Strich 1: positive und negative Einkünfte, untergliedert nach § 27 Abs 2, 3, 4 und 4a. -/
  | einkuenfte
  /-- Strich 2: Ausschüttungen und ausschüttungsgleiche Erträge (§ 186 InvFG 2011, § 40 ImmoInvFG). -/
  | ausschuettungen
  /-- Strich 3: die im Verlustausgleich nach § 93 Abs 6 und 7 berücksichtigten negativen Einkünfte. -/
  | verlustausgleichBeruecksichtigt
  /-- Strich 4: die für den Verlustausgleich bei der Veranlagung zur Verfügung stehenden Verluste. -/
  | verlusteFuerVeranlagung
  /-- Strich 5: die einbehaltene und gutgeschriebene Kapitalertragsteuer. -/
  | einbehalteneKest
  /-- Strich 6: die berücksichtigten ausländischen Quellensteuern. -/
  | quellensteuern
  /-- Strich 7: die Anwendung von § 93 Abs 4. -/
  | anwendungAbs4
  /-- Strich 8: Änderungen der Depotinhaberschaft. -/
  | depotinhaberschaft
  deriving DecidableEq, Repr

/-- § 96 Abs 5 Satz 2 und 3: die „insbesondere“ genannten Angaben der Steuerbescheinigung eines Kalenderjahres.
    @key p96/abs5/satz2
    @key p96/abs5/satz3
    @key p96/abs5/strich1
    @key p96/abs5/strich2
    @key p96/abs5/strich3
    @key p96/abs5/strich4
    @key p96/abs5/strich5
    @key p96/abs5/strich6
    @key p96/abs5/strich7
    @key p96/abs5/strich8 -/
def reportingangaben : List Reportingangabe :=
  [.einkuenfte, .ausschuettungen, .verlustausgleichBeruecksichtigt, .verlusteFuerVeranlagung, .einbehalteneKest, .quellensteuern, .anwendungAbs4, .depotinhaberschaft]

/-- § 96 Abs 5 Satz 1: Der Abzugsverpflichtete hat dem Empfänger der Kapitalerträge auf dessen Verlangen eine Steuerbescheinigung zu erteilen. Ohne Verlangen sagt der Text nichts (`none`).
    @key p96/abs5/satz1 -/
def steuerreportingPflicht (verlangt : Bool) : Option Bool := if verlangt then some true else none

/-- **Satz (nur auf Verlangen geregelt):** Die Pflicht besteht auf Verlangen; ohne Verlangen ist nichts geregelt, die Pflicht also nicht verneint; acht „insbesondere“ genannte Angaben. -/
theorem steuerreporting_auf_verlangen :
    steuerreportingPflicht true = some true ∧ steuerreportingPflicht false = none ∧ reportingangaben.length = 8 := by decide

/-- **Satz (vollständige Aufzählungen):** Die Steuerbescheinigung hat fünf, das Steuerreporting acht Angaben, jede genau einmal. -/
theorem angaben_vollstaendig :
    bescheinigungsangaben.length = 5 ∧ Bescheinigungsangabe.hoeheEinkuenfte ∈ bescheinigungsangaben ∧
    Bescheinigungsangabe.steuerbetrag ∈ bescheinigungsangaben ∧ Bescheinigungsangabe.zahlungstag ∈ bescheinigungsangaben ∧
    Bescheinigungsangabe.zeitraum ∈ bescheinigungsangaben ∧ Bescheinigungsangabe.finanzamt ∈ bescheinigungsangaben ∧
    reportingangaben.length = 8 ∧ Reportingangabe.einkuenfte ∈ reportingangaben ∧ Reportingangabe.ausschuettungen ∈ reportingangaben ∧
    Reportingangabe.verlustausgleichBeruecksichtigt ∈ reportingangaben ∧ Reportingangabe.verlusteFuerVeranlagung ∈ reportingangaben ∧
    Reportingangabe.einbehalteneKest ∈ reportingangaben ∧ Reportingangabe.quellensteuern ∈ reportingangaben ∧
    Reportingangabe.anwendungAbs4 ∈ reportingangaben ∧ Reportingangabe.depotinhaberschaft ∈ reportingangaben := by decide

end AustrianLawLean.EStG.KapitalertragsteuerAbfuhr
