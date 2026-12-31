import AustrianLawLean.UGB.Rechnungslegung

/-!
# Einnahmen-Ausgaben-Rechnung und Grundfreibetrag (§ 4 Abs 3, § 10, § 41 EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 4 (`NOR40282693`),
§ 10 (`NOR40279887`), § 41 (`NOR40274881`); BAO § 124 (`NOR40173915`) steht im Modul
`UGB.Rechnungslegung`. Ab 1. Jänner 2027 gelten § 10 in der Fassung `NOR40279899` (BGBl. I Nr. 62/2026) und § 41 in der
Fassung `NOR40282688`: Der hier verwendete Wortlaut (§ 10 Abs 1, § 41 Abs 1 Z 1) ist unverändert; geändert sind in § 10
Abs 5 Z 2 und 3 Wohnbauanleihen zu Wertpapieren gemäß Abs 3 Z 2 und in § 41 Abs 1 Z 12 lit f (aufgehoben) und m (neu),
beides nicht modelliert.
Zitate ohne Änderungsvermerk wurden am 4. Dezember 2026 gelesen, damals: § 4 `NOR40279886`, § 41 `NOR40280878`.

Zitate:
* **§ 4 Abs 3 Satz 1 bis 3 EStG:** „Der Überschuß der Betriebseinnahmen über die Betriebsausgaben
  darf dann als Gewinn angesetzt werden, wenn keine gesetzliche Verpflichtung zur Buchführung besteht
  und Bücher auch nicht freiwillig geführt werden. Durchlaufende Posten, das sind Beträge, die im
  Namen und für Rechnung eines anderen vereinnahmt und verausgabt werden, scheiden dabei aus. Der
  Steuerpflichtige darf selbst entscheiden, ob er die für Lieferungen und sonstige Leistungen
  geschuldeten Umsatzsteuerbeträge und die abziehbaren Vorsteuerbeträge als durchlaufende Posten
  behandelt.“
* **§ 10 Abs 1 Z 2 und 3 EStG** (gekürzt): „Der Gewinnfreibetrag beträgt: – Für die ersten 33 000 Euro der
  Bemessungsgrundlage 15 %, […] insgesamt somit höchstens 46 400 Euro im Veranlagungsjahr. 3. Bis zu
  einer Bemessungsgrundlage von 33 000 Euro, höchstens daher mit 4 950 Euro, steht der
  Gewinnfreibetrag dem Steuerpflichtigen für jedes Veranlagungsjahr einmal ohne
  Investitionserfordernis zu (Grundfreibetrag).“
* **§ 41 Abs 1 Z 1 EStG:** „Sind im Einkommen lohnsteuerpflichtige Einkünfte enthalten, so ist der
  Steuerpflichtige zu veranlagen, wenn 1. er andere Einkünfte bezogen hat, deren Gesamtbetrag 730
  Euro übersteigt,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** EStR 2000 Rz 684 und 3711 (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitte 4.4.5, Kapitelfassung ab 5. 6. 2013, und 9.1.1.3, Kapitelfassung ab 13. 3. 2024; abgerufen am 14. 12. 2026; Register-Ids `bmf-findok/estr-2000/rz-684` und `bmf-findok/estr-2000/rz-3711`; Quelle: Bundesministerium für Finanzen, Findok):
* **EStR 2000 Rz 684:** „Durchlaufende Posten sind ertragsteuerlich unbeachtlich. Beispiele: Gerichtsgebühren, Stempelkosten, Vollzugskosten oder Fremdgelder eines Rechtsanwalts, auch dann wenn sie nicht gesondert verwahrt werden, Einnahmen eines Hausverwalters für den Hauseigentümer.“ Verhältnis zum modellierten Gesetz (§ 4 Abs 3 Satz 2 EStG 1988, `NOR40279886`): **deckt** das Ausscheiden durchlaufender Posten und **ergänzt** den Gesetzeswortlaut um Fallgruppen aus der Praxis.
* **EStR 2000 Rz 3711:** „Tätigt der Steuerpflichtige keine Investitionen, steht ihm jedenfalls ein Grundfreibetrag in Höhe von 15% (vor 1.1.2022 beginnende Wirtschaftsjahre: 13%) des Gewinnes, höchstens aber in Höhe von 15% (vor 1.1.2022 beginnende Wirtschaftsjahre: 13%) von 33.000 Euro (vor 1.1.2024 beginnende Wirtschaftsjahre: 30.000 Euro) zu. Der Grundfreibetrag kann daher höchstens 4.950 Euro (vor 1.1.2024 beginnende Wirtschaftsjahre: 4.500 Euro; vor 1.1.2022 beginnende Wirtschaftsjahre: 3.900 Euro) betragen.“ Und: „Der Grundfreibetrag steht dem Steuerpflichtigen pro Veranlagungsjahr nur einmal zu.“ Verhältnis zum modellierten Gesetz (§ 10 Abs 1 Z 2 und 3 EStG 1988, `NOR40279887`): **deckt** Satz (15 %), Bemessungsgrundlage (33 000 Euro) und Höchstbetrag (4 950 Euro) und **ergänzt** Regeln für mehrere Betriebe und Rumpfwirtschaftsjahre (im Modell nicht abgebildet).

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §4 Abs3" --gericht Vwgh` (127 Treffer, 10 gelesen).
* **VwGH Ra 2024/13/0035** (Rechtssatz, 28. August 2026): „Im Rahmen der Gewinnermittlung nach § 4
  Abs. 3 EStG 1988 ist die Rückzahlung von Einnahmen erst im Zeitpunkt des Abflusses als
  Betriebsausgabe zu berücksichtigen.“ Das Modell kennt nur Zufluss und Abfluss im Veranlagungsjahr
  (keine Rückzahlungen).
* **VwGH Ra 2024/15/0013** (Rechtssatz, 29. Jänner 2025, Stammrechtssatz): „Betriebseinnahme aber ist
  ein solcher Geldeingang, der dem Steuerpflichtigen im Rahmen seines Betriebes zufließt und durch
  den Betrieb (eine betriebliche Leistung) veranlaßt ist“. Das Modell nimmt die Einnahmen als gegeben.
* **VwGH Ro 2026/15/0016** (Rechtssätze, 11. November 2026, ECLI:AT:VWGH:2026:RO2026150016.J01 bis .J04 und .J08; Norm § 4 Abs 2 und 2 Z 2, Körperschaftsteuer-Gruppe): J02 (`ECLI:AT:VWGH:2026:RO2026150016.J00`): »Kann ein Fehler nur auf Grund der bereits
  eingetretenen Verjährung nicht mehr steuerwirksam berichtigt werden, so kann gemäß § 4 Abs. 2 Z 2 EStG
  1988 zur Erreichung des richtigen Totalgewinnes von Amts wegen oder auf Antrag eine Fehlerberichtigung
  durch Ansatz von Zu- oder Abschlägen vorgenommen werden.« Das betrifft die Bilanzberichtigung nach § 4
  Abs 2 (Steuerbilanz, Fehlerjahr, Zu- und Abschläge), nicht die Einnahmen-Ausgaben-Rechnung nach Abs 3;
  das Modell hat dafür keinen Baustein (siehe „Nicht modelliert“).

## Befunde

* **Wer nicht buchführungspflichtig ist, darf die Einnahmen-Ausgaben-Rechnung wählen
  (`einnahmen_ausgaben_zulaessig`):** Sie steht nur offen, wenn weder Buchführungspflicht (nach UGB
  oder BAO) besteht noch freiwillig Bücher geführt werden; ein Einzelunternehmer mit 800 000 Euro
  Umsatz in einem einzigen Jahr bleibt in der Einnahmen-Ausgaben-Rechnung (`ein_jahr_noch_frei`,
  Verbindung zu `UGB.Rechnungslegung.ein_jahr_ueber_schwelle_kein_pflicht`).
* **Umsatzsteuer durchlaufend oder nicht: gleicher Gewinn
  (`ust_durchlaufend_gleich_gewinn`),** wenn die Zahllast im selben Jahr bezahlt wird; sonst nur
  eine zeitliche Verschiebung.
* **Grundfreibetrag (`grundfreibetrag_hoechstens`):** höchstens 4 950 Euro, nie mehr als der Gewinn,
  nie bei Verlust; 15 % bis 33 000 Euro Gewinn (`grundfreibetrag_15_prozent`) und darüber konstant.
* **Veranlagung (`veranlagung_grenze`):** Wer neben dem Gehalt andere Einkünfte hat, die 730 Euro
  übersteigen, wird veranlagt; genau 730 Euro nicht.

## Nicht modelliert

* Die Bilanzberichtigung nach § 4 Abs 2 (Fehlerjahr, Zu- und Abschläge bei Verjährung, Gruppenfeststellung) und
  die Gewinnermittlung im Einzelnen (§ 19 Zufluss und Abfluss, Absetzung für Abnutzung, Anlagenkartei
  § 7 Abs 3, Wareneingangsbuch), Betriebsausgaben-Verbote (§ 20) und Sonderfälle in § 4 Abs 3 (Grundstücke,
  Edelmetalle, Abs 3a).
* Der investitionsbedingte Gewinnfreibetrag über 33 000 Euro (§ 10 Abs 1 Z 4 ff) und die Beträge über 33 000
  Euro (13 %, 7 %, 4,5 %). Bei der Pauschalierung nach § 17 steht ohnehin nur der Grundfreibetrag zu
  (§ 10 Abs 1 Z 6).
* Beiträge zur gewerblichen Sozialversicherung (GSVG): sind Betriebsausgaben, ihre Höhe ist ein
  Parameter. Veranlagungsfreibeträge, Zuschläge, Freibeträge wegen Behinderung usw.

**Änderung BGBl. I Nr. 129/2026** (§ 4 Abs 11 Z 2, `NOR40282693`, seit 29. Dezember 2026): Zuwendungen vergleichbarer ausländischer Stiftungen stehen jenen von Privatstiftungen gleich; die lit b (Zuwendung von Betrieben) entfällt. Nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 3, § 10 Abs 1, § 41 Abs 1 Z 1 EStG | `grundfreibetrag_hoechstens`, `ust_durchlaufend_gleich_gewinn`, `veranlagung_grenze`

namespace AustrianLawLean.EStG.Gewinnermittlung

open AustrianLawLean.UGB

/-- § 4 Abs 3 Satz 1: Die Einnahmen-Ausgaben-Rechnung ist zulässig, wenn keine gesetzliche
    Verpflichtung zur Buchführung besteht und Bücher auch nicht freiwillig geführt werden. -/
def einnahmenAusgabenZulaessig (buchfuehrungspflicht freiwilligeBuecher : Bool) : Bool :=
  !buchfuehrungspflicht && !freiwilligeBuecher

/-- Verbindung zu § 189 UGB und § 124 BAO: Wer nach dem UGB rechnungslegungspflichtig ist, muss auch
    steuerlich Bücher führen. Hier ohne die Buchführungspflicht nach § 125 BAO für land- und
    forstwirtschaftliche Betriebe. -/
def zulaessigFuer (art : Rechnungslegung.Art) (pflichtZ3 freiwilligeBuecher : Bool) : Bool :=
  einnahmenAusgabenZulaessig (Rechnungslegung.rechnungslegungspflichtig art pflichtZ3) freiwilligeBuecher

/-- Gewinn nach § 4 Abs 3 in Cent: Betriebseinnahmen minus Betriebsausgaben, wenn die Umsatzsteuer
    durchlaufender Posten ist (Einnahmen und Ausgaben ohne Umsatzsteuer). Ein Verlust ist negativ. -/
def gewinn (einnahmenCent ausgabenCent : Nat) : Int := (einnahmenCent : Int) - (ausgabenCent : Int)

/-- Gewinn, wenn die Umsatzsteuer nicht als durchlaufender Posten behandelt wird: Die Einnahmen
    enthalten die vereinnahmte Umsatzsteuer (`ust`), die Ausgaben die gezahlte Vorsteuer (`vor`), und
    die an das Finanzamt gezahlte Umsatzsteuer (`zahlung`) ist eine Betriebsausgabe. -/
def gewinnOhneDurchlauf (einnahmenCent ausgabenCent ust vor zahlung : Nat) : Int :=
  ((einnahmenCent + ust : Nat) : Int) - ((ausgabenCent + vor + zahlung : Nat) : Int)

/-- Wird die Zahllast (Umsatzsteuer minus Vorsteuer) im selben Jahr bezahlt, ist der Gewinn gleich, ob
    die Umsatzsteuer durchlaufender Posten ist oder nicht. -/
theorem ust_durchlaufend_gleich_gewinn (e a ust vor : Nat) (h : vor ≤ ust) :
    gewinnOhneDurchlauf e a ust vor (ust - vor) = gewinn e a := by
  unfold gewinnOhneDurchlauf gewinn; omega

/-- § 10 Abs 1 Z 3: Grundfreibetrag in Cent: 15 % der Bemessungsgrundlage (des Gewinns), bis höchstens
    33 000 Euro, also höchstens 4 950 Euro. Bei Verlust null. -/
def grundfreibetragCent (gewinnCent : Int) : Nat :=
  if gewinnCent ≤ 0 then 0 else min (gewinnCent.toNat * 15 / 100) 495000

/-- Der Grundfreibetrag beträgt höchstens 4 950 Euro und nie mehr als der Gewinn. -/
theorem grundfreibetrag_hoechstens (g : Int) :
    grundfreibetragCent g ≤ 495000 ∧ (grundfreibetragCent g : Int) ≤ max g 0 := by
  unfold grundfreibetragCent; split <;> omega

/-- Bis 33 000 Euro Gewinn sind es genau 15 %; darüber bleibt es bei 4 950 Euro. -/
theorem grundfreibetrag_15_prozent (g : Nat) (h : g ≤ 3300000) :
    grundfreibetragCent (g : Int) = g * 15 / 100 := by
  unfold grundfreibetragCent
  split <;> omega

theorem grundfreibetrag_deckel (g : Nat) (h : 3300000 ≤ g) : grundfreibetragCent (g : Int) = 495000 := by
  unfold grundfreibetragCent
  split <;> omega

/-- Mehr Gewinn ergibt nie weniger Grundfreibetrag. -/
theorem grundfreibetrag_monoton {g h : Int} (hgh : g ≤ h) : grundfreibetragCent g ≤ grundfreibetragCent h := by
  unfold grundfreibetragCent
  split <;> split <;> omega

/-- Gewinn nach Grundfreibetrag in Cent. -/
def gewinnNachGrundfreibetrag (gewinnCent : Int) : Int := gewinnCent - (grundfreibetragCent gewinnCent : Int)

/-- § 41 Abs 1 Z 1: Veranlagung, wenn die anderen Einkünfte 730 Euro (73 000 Cent) übersteigen. -/
def veranlagungspflichtig (andereEinkuenfteCent : Int) : Bool := decide (73000 < andereEinkuenfteCent)

/-- Genau 730 Euro: keine Veranlagungspflicht; ein Cent mehr: Veranlagung. -/
theorem veranlagung_grenze :
    veranlagungspflichtig 73000 = false ∧ veranlagungspflichtig 73001 = true ∧
    veranlagungspflichtig (-500) = false := by decide

/-- Einzelunternehmer mit 800 000 Euro Umsatz in nur einem Geschäftsjahr (vor 2027): ohne freiwillige Bücher darf
    er die Einnahmen-Ausgaben-Rechnung wählen; mit freiwilligen Büchern nicht; eine GmbH nie. -/
theorem einnahmen_ausgaben_zulaessig :
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.einJahr 2).map (zulaessigFuer .sonstigerUnternehmer · false) = some true ∧
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.einJahr 2).map (zulaessigFuer .sonstigerUnternehmer · true) = some false ∧
    zulaessigFuer .kapitalgesellschaft false false = false := by decide

/-- Nach zwei Jahren über 700 000 Euro (Jahre 1 und 2, Geschäftsjahre vor 2027) ist die Einnahmen-Ausgaben-Rechnung im
    Pufferjahr 3 noch zulässig, ab dem zweitfolgenden Jahr 4 nicht mehr (§ 189 Abs 2 Z 1 UGB). -/
theorem zwei_jahre_nicht_mehr :
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.zweiJahre 3).map (zulaessigFuer .sonstigerUnternehmer · false) = some true ∧
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.zweiJahre 4).map (zulaessigFuer .sonstigerUnternehmer · false) = some false := by
  decide

/-- Alias für die Aussage im Befund. -/
theorem ein_jahr_noch_frei :
    (Rechnungslegung.pflicht ⟨2026, 1, 1⟩ Rechnungslegung.einJahr 2).map (zulaessigFuer .sonstigerUnternehmer · false) = some true := by
  decide

/-- Beispiel Gewinn: 40 000 Euro Einnahmen, 9 000 Euro Ausgaben: 31 000 Euro; der Grundfreibetrag ist
    15 % davon bis 33 000 Euro, also 4 650 Euro. -/
theorem beispiel_gewinn :
    gewinn 4000000 900000 = 3100000 ∧ grundfreibetragCent 3100000 = 465000 ∧
    gewinnNachGrundfreibetrag 3100000 = 2635000 ∧
    gewinn 100000 300000 = -200000 ∧ grundfreibetragCent (gewinn 100000 300000) = 0 := by decide

/-- Umsatzsteuer als Durchlaufposten oder nicht: 60 000 Euro Einnahmen und 20 000 Euro Ausgaben (ohne
    Umsatzsteuer) ergeben 40 000 Euro Gewinn; mit 12 000 Euro vereinnahmter Umsatzsteuer und 2 000 Euro
    Vorsteuer bleibt es bei 40 000 Euro, wenn die Zahllast von 10 000 Euro im selben Jahr bezahlt wird,
    sonst sind es 50 000 Euro (nur zeitliche Verschiebung). -/
theorem beispiel_ust :
    gewinn 6000000 2000000 = 4000000 ∧
    gewinnOhneDurchlauf 6000000 2000000 1200000 200000 1000000 = 4000000 ∧
    gewinnOhneDurchlauf 6000000 2000000 1200000 200000 0 = 5000000 := by decide

end AustrianLawLean.EStG.Gewinnermittlung
