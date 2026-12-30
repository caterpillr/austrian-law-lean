import AustrianLawLean.EStG.Gewinnermittlung
import AustrianLawLean.UStG.Kleinunternehmer

/-!
# Pauschalierung: Basispauschalierung und Kleinunternehmerpauschalierung (§ 17 EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 17 (`NOR40282695`);
§ 10 (`NOR40279887`) steht im Modul `EStG.Gewinnermittlung`.
Zitate ohne Änderungsvermerk wurden am 4. Dezember 2026 gelesen, damals: § 17 `NOR40279889`.

Zitate:
* **§ 17 Abs 1 EStG** (gekürzt): „Bei den Einkünften aus einer Tätigkeit im Sinne des § 22 oder des
  § 23 können die Betriebsausgaben im Rahmen der Gewinnermittlung gemäß § 4 Abs. 3 mit einem
  Durchschnittssatz ermittelt werden. Der Durchschnittssatz beträgt – bei freiberuflichen oder
  gewerblichen Einkünften aus einer kaufmännischen oder technischen Beratung, einer Tätigkeit im Sinne
  des § 22 Z 2 sowie aus einer schriftstellerischen, vortragenden, wissenschaftlichen, unterrichtenden
  oder erzieherischen Tätigkeit 6%, ab der Veranlagung 2026 höchstens jedoch 25 200 €, – sonst ab der
  Veranlagung 2026 15%, höchstens jedoch 63 000 €, der Umsätze im Sinne des § 125 Abs. 1 der
  Bundesabgabenordnung. Daneben dürfen nur folgende Ausgaben als Betriebsausgaben abgesetzt werden:
  Ausgaben für den Eingang an Waren, Rohstoffen, Halberzeugnissen, Hilfsstoffen und Zutaten, […] sowie
  Ausgaben für Löhne (einschließlich Lohnnebenkosten) und für Fremdlöhne, soweit diese unmittelbar in
  Leistungen eingehen, die den Betriebsgegenstand des Unternehmens bilden, weiters Beiträge im Sinne
  des § 4 Abs. 4 Z 1, […]“
* **§ 17 Abs 2 EStG:** „Die Anwendung des Durchschnittssatzes gemäß Abs. 1 setzt voraus, daß 1. keine
  Buchführungspflicht besteht und auch nicht freiwillig Bücher geführt werden, die eine
  Gewinnermittlung nach § 4 Abs. 1 ermöglichen und 2. die Umsätze im Sinne des § 125 Abs. 1 der
  Bundesabgabenordnung des vorangegangenen Wirtschaftsjahres ab der Veranlagung 2026 nicht mehr als
  420 000 Euro betragen.“
* **§ 17 Abs 3 EStG:** „[…] so ist eine erneute Ermittlung der Betriebsausgaben mittels des
  Durchschnittssatzes gemäß Abs. 1 frühestens nach Ablauf von fünf Wirtschaftsjahren zulässig.“
* **§ 17 Abs 3a Z 1 EStG:** „Die pauschale Gewinnermittlung betrifft Einkünfte gemäß § 22 oder § 23
  mit Ausnahme von Einkünften aus einer Tätigkeit eines Gesellschafters gemäß § 22 Z 2 zweiter
  Teilstrich, als Aufsichtsratsmitglied oder als Stiftungsvorstand.“
* **§ 17 Abs 3a Z 2 EStG** (gekürzt): „Die Pauschalierung kann angewendet werden, wenn die
  Umsatzsteuerbefreiung gemäß § 6 Abs. 1 Z 27 UStG 1994 für Kleinunternehmer auf sämtliche Umsätze des
  Veranlagungsjahres anwendbar ist oder nur deswegen nicht anwendbar ist, weil – auch Umsätze erzielt
  wurden, die zu Einkünften führen, die gemäß Z 1 von der Pauschalierung nicht betroffen sind, oder –
  auf die Anwendung der Umsatzsteuerbefreiung gemäß § 6 Abs. 3 UStG 1994 verzichtet wurde.“
* **§ 17 Abs 3a Z 3 lit a und b EStG** (gekürzt): „Gewinn ist der Unterschiedsbetrag zwischen den
  Betriebseinnahmen (ohne Umsatzsteuer) und den gemäß Z 4 pauschal ermittelten Betriebsausgaben. […]
  a) Neben den pauschalen Betriebsausgaben sind Beiträge gemäß § 4 Abs. 4 Z 1, […] zu berücksichtigen;
  […] b) Weitere Betriebsausgaben und Entnahmen sind nicht zu berücksichtigen.“
* **§ 17 Abs 3a Z 4 EStG:** „Die pauschalen Betriebsausgaben betragen 45% der Betriebseinnahmen gemäß
  Z 3, höchstens aber 24 750 Euro. Abweichend davon betragen die pauschalen Betriebsausgaben bei einem
  Dienstleistungsbetrieb 20% der Betriebseinnahmen gemäß Z 3, höchstens aber 11 000 Euro.“
* **§ 17 Abs 3a Z 5 Satz 2 EStG:** „Bei einem Betrieb, der nicht ausschließlich Dienstleistungen
  erbringt, ist für die Anwendung des Pauschalsatzes die Tätigkeit maßgeblich, aus der die höheren
  Betriebseinnahmen stammen.“
* **§ 17 Abs 3a Z 9 EStG:** „Wird von der Ermittlung des Gewinnes gemäß Z 1 bis Z 8 freiwillig auf
  eine andere Form der Gewinnermittlung übergegangen, ist eine erneute Ermittlung des Gewinnes gemäß
  Z 1 bis Z 8 frühestens nach Ablauf von drei Wirtschaftsjahren zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** EStR 2000 Rz 4102 und 4139k (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitte 11.1.1 und 11.2.3.2, Kapitelfassung ab 21. 4. 2026; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/estr-2000/rz-4102` und `bmf-findok/estr-2000/rz-4139k`; Quelle: Bundesministerium für Finanzen, Findok):
* **EStR 2000 Rz 4102:** „Die Umsatzgrenze bezieht sich auf den Vorjahresumsatz des betreffenden Betriebes. Dieser Vorjahresumsatz darf nicht mehr als 420.000 Euro (bis 2024 220.000 Euro, im Jahr 2025 320.000 Euro) betragen.“ Verhältnis zum modellierten Gesetz (§ 17 Abs 2 Z 2 EStG 1988, `NOR40279889`): **deckt** die ab der Veranlagung 2026 geltende Umsatzgrenze von 420 000 Euro und **ergänzt** die Aufschlüsselung des maßgeblichen Umsatzes nach § 125 BAO (im Modell Eingabe).
* **EStR 2000 Rz 4139k:** „Für Veranlagungsjahre ab 2025 gilt: Die pauschalen Betriebsausgaben betragen 45% der Betriebseinnahmen ohne Umsatzsteuer, höchstens aber 24.750 Euro. Abweichend davon betragen die pauschalen Betriebsausgaben bei einem Dienstleistungsbetrieb (Rz 4139l) 20% der Betriebseinnahmen, höchstens aber 11.000 Euro. Die Höchstbeträge beziehen sich auf den jeweiligen Betrieb.“ Und: „Für Veranlagungsjahre ab 2025 ergibt sich der Grenzbetrag aus der Anwendung des Pauschalsatzes auf die Kleinunternehmergrenze von 55.000 Euro.“ Verhältnis zum modellierten Gesetz (§ 17 Abs 3a Z 4 EStG 1988, `NOR40279889`): **deckt** Pauschalsätze und Höchstbeträge samt ihrer Herleitung aus 55 000 Euro (`deckel_bei_kleinunternehmergrenze`) und **ergänzt** die betriebsbezogene Zuordnung bei mehreren Betrieben.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §17" --gericht Vwgh` (70 Treffer, 10 gelesen).
* **VwGH Ra 2025/15/0103** (Rechtssatz, 3. Juni 2026, Stammrechtssatz): »Führt ein Steuerpflichtiger mehrere Betriebe, kann er für jeden Betrieb gesondert entscheiden, ob er eine Pauschalierung in Anspruch nimmt«. Das Modell betrachtet nur einen Betrieb.
* Die übrigen Treffer betreffen § 17 Abs 6 (Werbungskostenpauschalen) und ältere Fassungen.

## Befunde

* **Der Deckel greift nie bei der Kleinunternehmergrenze (`deckel_bei_kleinunternehmergrenze`):**
  45 % von 55 000 Euro sind genau 24 750 Euro und 20 % genau 11 000 Euro. Wer die
  Kleinunternehmergrenze einhält, kommt also nie an die Höchstbeträge; sie wirken erst darüber
  (etwa 60 500 Euro in der Toleranz, `deckel_wirkt_darueber`). Ebenso die Basispauschalierung: 6 % von
  420 000 Euro sind genau 25 200 Euro, 15 % genau 63 000 Euro (`deckel_bei_basispauschale`).
* **Pauschalierung bringt den niedrigeren Gewinn genau dann, wenn die tatsächlichen Ausgaben nicht
  über der Pauschale liegen (`pauschal_gdw`):** Bei der Kleinunternehmerpauschalierung gelten nur der
  Pauschalbetrag und die Sozialversicherungsbeiträge, nicht die tatsächlichen Ausgaben. Liegen diese
  über der Pauschale, ist die Einnahmen-Ausgaben-Rechnung steuerlich günstiger (niedrigerer Gewinn),
  sonst die Pauschalierung (`beispiel_pauschale_vs_tatsaechlich`).
* **Mehr Einnahmen, nie weniger Gewinn (`gewinn_monoton`).**
* **Kleinunternehmerpauschalierung kommt mit Umsatzsteuerbefreiung oder Verzicht
  (`moeglich_befreit`, `moeglich_verzicht`):** Wer die Grenze um mehr als 10 % überschreitet, kann sie für
  dieses Jahr nicht mehr anwenden (`unmoeglich_ab_ueberschreiten`).
* **Gleichstand im Mischbetrieb (Offenes Recht Befund 21):** Maßgeblich ist die Tätigkeit mit den höheren Betriebseinnahmen; sind sie gleich, sagt das Gesetz nichts, und `massgeblich` liefert kein Ergebnis. Die beiden möglichen Antworten stehen als `massgeblichBeiGleichstand` nebeneinander (`mischbetrieb_lesarten_weichen_ab_gdw`). **EStR 2000 Rz 4139l** (Register-Id `bmf-findok/estr-2000/rz-4139l`) wiederholt nur die Regel („die Tätigkeit maßgebend, aus der die höheren Betriebseinnahmen stammen“). VwGH: Rechtssätze zu § 17 mit den Suchworten höheren Betriebseinnahmen, keine Treffer (28. Dezember 2026).

## Nicht modelliert

* Die Basispauschalierung nur für ein Jahr (Veranlagung 2026 ff), die Pauschalierungsverordnungen
  (§ 17 Abs 4 ff, etwa Gaststätten und Lebensmitteleinzelhandel), die Abgrenzung des Dienstleistungsbetriebs
  durch Verordnung (Z 5 Satz 1; Parameter `Betriebsart`), Mitunternehmerschaften (Z 7), Entnahmen von
  Anlagevermögen (Z 6), die Befreiung von Wareneingangsbuch und Anlagenkartei (Z 8).
* Der Wechsel zurück: Die Sperrfristen nach Abs 3 (fünf) und Abs 3a Z 9 (drei Wirtschaftsjahre) sind
  nur als Zahl `sperrfrist` mit einer Prüffunktion modelliert, nicht das Wirtschaftsjahr selbst.
* Der Betrag der Umsätze „im Sinne des § 125 Abs. 1 der Bundesabgabenordnung“ ist Eingabe.

**Änderung BGBl. I Nr. 129/2026** (§ 17 Abs 1 letzter Satz, `NOR40282695`, in Kraft seit 29. Dezember 2026, ohne eigene Übergangsbestimmung): „Gesondert zu berücksichtigen sind Betriebsausgaben aus Buchwertabgängen, die im Zusammenhang stehen mit Einkünften aus realisierten Wertsteigerungen (bzw. der Entnahme) von Kapitalvermögen im Sinne des § 27 Abs. 3, von Derivaten im Sinne des § 27 Abs. 4 oder Kryptowährungen im Sinne des § 27 Abs. 4a sowie Einkünften aus der Veräußerung (bzw. der Entnahme) von Grundstücken im Sinne des § 30.“ Modelliert in `basisGewinnImJahr`: ab der Veranlagung 2027 abziehbar, 2026 offen; vor 2026 gibt die Funktion nichts an, weil die damals geltenden Sätze (§ 124b Z 474: 2025 13,5 %, höchstens 43 200 Euro) nicht modelliert sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 Abs 1 bis 3a EStG | `deckel_bei_kleinunternehmergrenze`, `pauschal_gdw`, `gewinn_monoton`, `sperrfristen`

namespace AustrianLawLean.EStG.Pauschalierung

open AustrianLawLean.UStG

/-- Art des Betriebs für die Kleinunternehmerpauschalierung (§ 17 Abs 3a Z 4 und 5). -/
inductive Betriebsart where
  /-- Dienstleistungsbetrieb: 20 % der Betriebseinnahmen, höchstens 11 000 Euro. -/
  | dienstleistung
  /-- Alle anderen Betriebe: 45 %, höchstens 24 750 Euro. -/
  | andere
  deriving DecidableEq, Repr

/-- § 17 Abs 3a Z 5 Satz 2: Bei gemischten Betrieben zählt die Tätigkeit mit den höheren
    Betriebseinnahmen. Bei Gleichstand regelt das Gesetz nichts: `none`. -/
def massgeblich (dienstleistungCent andereCent : Nat) : Option Betriebsart :=
  if andereCent < dienstleistungCent then some .dienstleistung
  else if dienstleistungCent < andereCent then some .andere
  else none

/-- § 17 Abs 3a Z 4: Prozentsatz und Höchstbetrag in Cent. -/
def kuSatz : Betriebsart → Nat × Nat
  | .dienstleistung => (20, 1100000)
  | .andere => (45, 2475000)

/-- § 17 Abs 3a Z 4: pauschale Betriebsausgaben in Cent bei Betriebseinnahmen `e` (ohne
    Umsatzsteuer). -/
def kuPauschaleCent (b : Betriebsart) (e : Nat) : Nat := min (e * (kuSatz b).1 / 100) (kuSatz b).2

/-- § 17 Abs 3a Z 3: Gewinn in Cent: Betriebseinnahmen minus pauschale Betriebsausgaben minus die
    Beiträge nach § 4 Abs 4 Z 1 (Sozialversicherung), die zusätzlich abgesetzt werden. -/
def kuGewinn (b : Betriebsart) (e svBeitraege : Nat) : Int :=
  (e : Int) - (kuPauschaleCent b e : Int) - (svBeitraege : Int)

/-- § 17 Abs 3a Z 1 und 2: Die Kleinunternehmerpauschalierung ist anwendbar, wenn die Einkünfte unter
    § 22 oder § 23 fallen, keine Buchführung besteht und die Umsatzsteuerbefreiung für sämtliche
    Umsätze des Jahres anwendbar ist oder nur deswegen nicht anwendbar ist, weil auf sie verzichtet
    wurde (`.steuerpflichtigWegenVerzicht` steht nur für Fälle, in denen die Umsatzgrenzen sonst
    erfüllt wären). Nicht modelliert: Z 1 nimmt Gesellschafter nach § 22 Z 2 zweiter Teilstrich,
    Aufsichtsratsmitglieder und Stiftungsvorstände aus; Z 2 erster Spiegelstrich (die Befreiung ist nur
    deshalb nicht anwendbar, weil auch Umsätze aus nicht pauschalierbaren Einkünften erzielt wurden)
    und Satz 2 (eine andere Befreiung ohne Vorsteuerabzug geht vor). Das Modell kann die Pauschalierung
    daher in diesen Fällen zu Unrecht verneinen (Z 2) bzw. bejahen (Z 1). -/
def kuMoeglich (einkunftsart2223 keineBuchfuehrung : Bool) (l : Kleinunternehmer.Lage) : Bool :=
  einkunftsart2223 && keineBuchfuehrung &&
    (l == .befreit || l == .befreitBisJahresende || l == .steuerpflichtigWegenVerzicht)

/-- Art der Tätigkeit für die Basispauschalierung (§ 17 Abs 1). -/
inductive Taetigkeit where
  /-- Beratung, § 22 Z 2, schriftstellerische, vortragende, wissenschaftliche, unterrichtende oder
      erzieherische Tätigkeit: 6 %, höchstens 25 200 Euro. -/
  | beratungUndAehnliche
  /-- Sonst: 15 %, höchstens 63 000 Euro. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 17 Abs 1: Prozentsatz und Höchstbetrag in Cent ab der Veranlagung 2026. -/
def basisSatz : Taetigkeit → Nat × Nat
  | .beratungUndAehnliche => (6, 2520000)
  | .sonstige => (15, 6300000)

/-- § 17 Abs 1: Betriebsausgabenpauschale in Cent bei Umsätzen `u` (im Sinn des § 125 Abs 1 BAO). -/
def basisPauschaleCent (t : Taetigkeit) (u : Nat) : Nat := min (u * (basisSatz t).1 / 100) (basisSatz t).2

/-- § 17 Abs 1: Gewinn in Cent: Umsätze minus Pauschale minus die daneben abziehbaren Ausgaben
    (Wareneingang, Löhne, Beiträge nach § 4 Abs 4 Z 1). -/
def basisGewinn (t : Taetigkeit) (u zusaetzlich : Nat) : Int :=
  (u : Int) - (basisPauschaleCent t u : Int) - (zusaetzlich : Int)

/-- § 17 Abs 2: Voraussetzungen für die Basispauschalierung: keine Buchführung und Vorjahresumsatz
    höchstens 420 000 Euro (42 000 000 Cent). -/
def basisMoeglich (keineBuchfuehrung : Bool) (vorjahresumsatzCent : Nat) : Bool :=
  keineBuchfuehrung && decide (vorjahresumsatzCent ≤ 42000000)

/-- Sperrfrist nach einem Wechsel: Basispauschalierung fünf Wirtschaftsjahre (Abs 3),
    Kleinunternehmerpauschalierung drei (Abs 3a Z 9): „frühestens nach Ablauf von fünf (drei)
    Wirtschaftsjahren“. `jahre` sind die seither abgelaufenen Wirtschaftsjahre; sind es mindestens
    `sperrfrist`, ist die erneute Anwendung zulässig (nicht erst bei mehr). -/
def wiederEintritt (sperrfrist jahre : Nat) : Bool := decide (sperrfrist ≤ jahre)

/-- Bei Umsätzen bis zur Kleinunternehmergrenze (55 000 Euro) greift der Höchstbetrag nie: die
    Pauschale ist genau der Prozentsatz. -/
theorem deckel_bei_kleinunternehmergrenze (b : Betriebsart) (e : Nat) (h : e ≤ Kleinunternehmer.grenzeCent) :
    kuPauschaleCent b e = e * (kuSatz b).1 / 100 := by
  unfold Kleinunternehmer.grenzeCent at h
  cases b <;> simp [kuPauschaleCent, kuSatz] <;> omega

/-- Und bei 55 000 Euro Umsatz erreicht die Pauschale den Höchstbetrag genau. -/
theorem deckel_genau_an_der_grenze :
    kuPauschaleCent .andere Kleinunternehmer.grenzeCent = 2475000 ∧
    kuPauschaleCent .dienstleistung Kleinunternehmer.grenzeCent = 1100000 := by decide

/-- Über der Grenze wirkt der Deckel: bei 60 500 Euro (Toleranz) wären es 45 % von 60 500 Euro, also
    27 225 Euro, aber nur 24 750 Euro zählen. -/
theorem deckel_wirkt_darueber :
    kuPauschaleCent .andere 6050000 = 2475000 ∧ kuPauschaleCent .dienstleistung 6050000 = 1100000 := by
  decide

/-- Bei Umsätzen bis 420 000 Euro greift der Höchstbetrag der Basispauschalierung nie. -/
theorem deckel_bei_basispauschale (t : Taetigkeit) (u : Nat) (h : u ≤ 42000000) :
    basisPauschaleCent t u = u * (basisSatz t).1 / 100 := by
  cases t <;> simp [basisPauschaleCent, basisSatz] <;> omega

/-- Mehr Betriebseinnahmen, nie weniger Gewinn (bei gleichen Sozialversicherungsbeiträgen). -/
theorem gewinn_monoton (b : Betriebsart) {e1 e2 : Nat} (sv : Nat) (h : e1 ≤ e2) :
    kuGewinn b e1 sv ≤ kuGewinn b e2 sv := by
  cases b <;> simp [kuGewinn, kuPauschaleCent, kuSatz] <;> omega

/-- Der Gewinn nach der Pauschale ist nicht höher als nach der Einnahmen-Ausgaben-Rechnung genau dann,
    wenn die tatsächlichen Ausgaben nicht über der Pauschale liegen. Beide Wege setzen die
    Sozialversicherungsbeiträge ab (bei den tatsächlichen Ausgaben sind sie darin nicht enthalten). -/
theorem pauschal_gdw (b : Betriebsart) (e tatsaechlich sv : Nat) :
    kuGewinn b e sv ≤ Gewinnermittlung.gewinn e tatsaechlich - (sv : Int) ↔ tatsaechlich ≤ kuPauschaleCent b e := by
  unfold kuGewinn Gewinnermittlung.gewinn; omega

/-- Dienstleistung, 40 000 Euro Einnahmen: 20 % = 8 000 Euro Pauschale, Gewinn 32 000 Euro; mit 5 000
    Euro Sozialversicherung 27 000 Euro. Anderer Betrieb: 45 % = 18 000 Euro, Gewinn 22 000 Euro. -/
theorem beispiel_pauschale :
    kuPauschaleCent .dienstleistung 4000000 = 800000 ∧
    kuGewinn .dienstleistung 4000000 500000 = 2700000 ∧
    kuPauschaleCent .andere 4000000 = 1800000 ∧ kuGewinn .andere 4000000 0 = 2200000 := by decide

/-- Bei 9 000 Euro tatsächlichen Ausgaben (über der Pauschale von 8 000 Euro eines
    Dienstleistungsbetriebs bei 40 000 Euro Einnahmen) ergibt die Einnahmen-Ausgaben-Rechnung 31 000
    Euro Gewinn, die Pauschale 32 000 Euro: die Pauschale ist hier nicht günstiger. Bei 5 000 Euro
    tatsächlichen Ausgaben wäre sie es. -/
theorem beispiel_pauschale_vs_tatsaechlich :
    Gewinnermittlung.gewinn 4000000 900000 = 3100000 ∧ kuGewinn .dienstleistung 4000000 0 = 3200000 ∧
    ¬ (kuGewinn .dienstleistung 4000000 0 ≤ Gewinnermittlung.gewinn 4000000 900000 - (0 : Nat)) ∧
    kuGewinn .dienstleistung 4000000 0 ≤ Gewinnermittlung.gewinn 4000000 500000 - (0 : Nat) := by decide

/-- Pauschalierung mit befreiter Umsatzsteuer, mit Verzicht, ohne Buchführung-Voraussetzung. -/
theorem moeglich_befreit :
    kuMoeglich true true .befreit = true ∧ kuMoeglich true true .befreitBisJahresende = true ∧
    kuMoeglich false true .befreit = false ∧ kuMoeglich true false .befreit = false := by decide

theorem moeglich_verzicht :
    kuMoeglich true true .steuerpflichtigWegenVerzicht = true := by decide

/-- Wer die Kleinunternehmergrenze um mehr als 10 % überschreitet, kann die Pauschale in diesem Jahr
    nicht anwenden (die Umsatzsteuerbefreiung gilt dann nicht für sämtliche Umsätze). -/
theorem unmoeglich_ab_ueberschreiten :
    kuMoeglich true true .steuerpflichtigAbUeberschreiten = false ∧
    kuMoeglich true true .steuerpflichtigWegenVorjahr = false := by decide

/-- Der Verzicht auf die Umsatzsteuerbefreiung öffnet die Pauschalierung nur, wenn die Befreiung „nur
    deswegen“ nicht anwendbar ist (§ 17 Abs 3a Z 2): 200 000 Euro Vorjahresumsatz und 300 000 Euro im
    laufenden Jahr schließen sie auch mit Verzicht aus; bei 40 000 Euro Umsatz mit Verzicht geht sie. -/
theorem verzicht_ohne_umsatzgrenzen_keine_pauschale :
    kuMoeglich true true (Kleinunternehmer.lage true true 20000000 30000000) = false ∧
    kuMoeglich true true (Kleinunternehmer.lage true true 0 30000000) = false ∧
    kuMoeglich true true (Kleinunternehmer.lage true true 3800000 4000000) = true := by decide

/-- Gemischter Betrieb: 30 000 Euro Dienstleistung, 10 000 Euro Handel: Dienstleistungsbetrieb;
    bei Gleichstand regelt das Gesetz nichts. -/
theorem gemischter_betrieb :
    massgeblich 3000000 1000000 = some .dienstleistung ∧ massgeblich 1000000 3000000 = some .andere ∧
    massgeblich 1000000 1000000 = none := by decide

/-- Basispauschalierung: Beratung 100 000 Euro Umsatz: 6 % = 6 000 Euro; sonst 15 % = 15 000 Euro; bei
    500 000 Euro Umsatz ist der Vorjahresumsatz zu hoch, und bei 420 000 Euro Beratung ist der Deckel
    25 200 Euro genau erreicht. -/
theorem beispiel_basis :
    basisPauschaleCent .beratungUndAehnliche 10000000 = 600000 ∧
    basisPauschaleCent .sonstige 10000000 = 1500000 ∧
    basisPauschaleCent .beratungUndAehnliche 42000000 = 2520000 ∧
    basisPauschaleCent .beratungUndAehnliche 60000000 = 2520000 ∧
    basisGewinn .beratungUndAehnliche 10000000 1000000 = 8400000 ∧
    basisMoeglich true 42000000 = true ∧ basisMoeglich true 42000001 = false ∧
    basisMoeglich false 100 = false := by decide

/-- Sperrfristen: Nach Wechsel Basispauschalierung erst nach Ablauf von fünf Wirtschaftsjahren wieder
    (nach vier noch nicht, nach fünf ja), die Kleinunternehmerpauschalierung nach drei (nach zwei
    noch nicht, nach drei ja). -/
theorem sperrfristen :
    wiederEintritt 5 4 = false ∧ wiederEintritt 5 5 = true ∧ wiederEintritt 5 6 = true ∧
    wiederEintritt 3 2 = false ∧ wiederEintritt 3 3 = true ∧ wiederEintritt 3 4 = true := by decide

/-- Wer die Sperrfrist abgewartet hat, bleibt zulässig: Mehr abgelaufene Jahre machen den Wiedereintritt
    nie unzulässig. -/
theorem wiederEintritt_monoton {s j k : Nat} (h : j ≤ k) (hj : wiederEintritt s j = true) :
    wiederEintritt s k = true := by
  simp only [wiederEintritt, decide_eq_true_eq] at *
  omega

/-! ## Gleichstand im Mischbetrieb (§ 17 Abs 3a Z 5 Satz 2) -/

/-- Zwei Lesarten für gleich hohe Betriebseinnahmen aus beiden Tätigkeiten: Lesart A (`false`) bleibt beim
    Grundsatz von 45 %, Lesart B (`true`) wendet den Dienstleistungssatz an. Sonst entscheiden die höheren Einnahmen. -/
def massgeblichBeiGleichstand (gleichstandIstDienstleistung : Bool) (dienstleistungCent andereCent : Nat) : Betriebsart :=
  if andereCent < dienstleistungCent then .dienstleistung
  else if dienstleistungCent < andereCent then .andere
  else if gleichstandIstDienstleistung then .dienstleistung else .andere

/-- Die Lesarten weichen genau beim Gleichstand ab. -/
theorem mischbetrieb_lesarten_weichen_ab_gdw (d a : Nat) :
    massgeblichBeiGleichstand false d a ≠ massgeblichBeiGleichstand true d a ↔ d = a := by
  unfold massgeblichBeiGleichstand
  by_cases h1 : a < d
  · simp [h1]; omega
  · by_cases h2 : d < a
    · simp [h1, h2]; omega
    · simp [h1, h2]; omega

/-- `massgeblich` antwortet genau dort, wo beide Lesarten übereinstimmen, und dann mit ihrem Wert. -/
theorem massgeblich_gdw_lesarten (d a : Nat) (b : Betriebsart) :
    massgeblich d a = some b ↔ massgeblichBeiGleichstand false d a = b ∧ massgeblichBeiGleichstand true d a = b := by
  unfold massgeblich massgeblichBeiGleichstand
  by_cases h1 : a < d
  · simp [h1]
  · by_cases h2 : d < a
    · simp [h1, h2]
    · cases b <;> simp [h1, h2]

/-- Je 20 000 Euro Einnahmen aus Dienstleistungen und Handel: Pauschale 18 000 Euro (45 %) oder 8 000 Euro (20 %). -/
theorem mischbetrieb_fall :
    kuPauschaleCent (massgeblichBeiGleichstand false 2000000 2000000) 4000000 = 1800000 ∧
    kuPauschaleCent (massgeblichBeiGleichstand true 2000000 2000000) 4000000 = 800000 := by
  decide

/-! ## Buchwertabgänge (§ 17 Abs 1 letzter Satz, BGBl. I Nr. 129/2026) -/

/-- § 17 Abs 1 letzter Satz (BGBl. I Nr. 129/2026, in Kraft seit 29. Dezember 2026, ohne eigene Übergangsbestimmung):
    „Gesondert zu berücksichtigen sind Betriebsausgaben aus Buchwertabgängen“, die mit Einkünften aus realisierten
    Wertsteigerungen (oder der Entnahme) von Kapitalvermögen, aus Derivaten, Kryptowährungen oder Grundstücken
    zusammenhängen. Gewinn in Cent: Gewinn der Basispauschalierung minus `buchwertabgaengeCent` (nur diese Art,
    vom Aufrufer genannt). Ab der Veranlagung 2027 abziehbar; 2026 ist offen, ob der Satz schon gilt, deshalb dann
    `none` bei Buchwertabgängen. Vor der Veranlagung 2026 immer `none`: die Sätze ab 2026 (6 % und 15 %) gelten dort
    nicht (§ 124b Z 474: 2025 im zweiten Fall 13,5 %, höchstens 43 200 Euro), die alten sind nicht modelliert.
    Stelle: § 17 Abs 1 letzter Satz. -/
def basisGewinnImJahr (jahr : Nat) (t : Taetigkeit) (u zusaetzlich buchwertabgaengeCent : Nat) : Option Int :=
  if 2027 ≤ jahr ∨ (jahr = 2026 ∧ buchwertabgaengeCent = 0) then some (basisGewinn t u zusaetzlich - (buchwertabgaengeCent : Int))
  else none

theorem buchwertabgang_beispiele :
    basisGewinnImJahr 2027 .sonstige 10000000 0 2000000 = some 6500000 ∧
    basisGewinnImJahr 2026 .sonstige 10000000 0 2000000 = none ∧
    basisGewinnImJahr 2026 .sonstige 10000000 0 0 = some 8500000 ∧
    basisGewinnImJahr 2027 .beratungUndAehnliche 10000000 1000000 500000 = some 7900000 ∧
    basisGewinnImJahr 2025 .sonstige 10000000 0 0 = none ∧
    basisGewinnImJahr 2025 .sonstige 10000000 0 2000000 = none := by decide

end AustrianLawLean.EStG.Pauschalierung
