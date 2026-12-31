import AustrianLawLean.GSpG.Abgabenschuld

/-!
# Wettgebühr und Gebühr für Glücksverträge (§ 33 Tarifpost 17 GebG 1957)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Gebührengesetz 1957, Gesetzesnummer 10003882: § 33 TP 17 (`NOR40273691`, gilt bis 31. Dezember 2027; ab 1. Jänner 2028 `NOR40273692`, mit `--datum 2028-01-01`
abgefragt; bis 31. März 2025 `NOR40254883` mit 2 vH), § 16 Abs 5 und § 28 Abs 3 (`NOR40124242` und `NOR40130701`), § 9 Abs 2 (`NOR40218848`), § 37 Abs 51 und 53 (`NOR40282516`), UStG 1994 § 6 (`NOR40273856`), BAO § 204
(`NOR40246305`), GSpG § 2 Abs 2 (siehe `GSpG.Begriffe`).

Zitate:
* **§ 33 TP 17 Abs 1 GebG:** „Glücksverträge, wodurch die Hoffnung eines noch ungewissen Vorteiles versprochen und angenommen wird: 1. Im Inland abgeschlossene Wetten, die nicht dem GSpG unterliegen, wenn zumindest eine der am Rechtsgeschäft
  mitwirkenden Personen Unternehmer im Sinne des § 2 Abs. 2 GSpG ist, vom Wetteinsatz und, wenn die Wetteinsätze verschieden sind, vom höheren Wetteinsatz 5 vH; 2. Hoffnungskäufe beweglicher Sachen, vom Kaufpreise 2 vH; 3. Leibrentenverträge,
  die nicht von Versicherungsanstalten abgeschlossen werden, wenn gegen die Leibrente bewegliche Sachen überlassen werden, vom Werte der Leibrente, mindestens aber vom Werte der Sachen 2 vH;“ (bis 31. März 2025 Z 1 „2 vH“, `NOR40254883`)
* **§ 33 TP 17 Abs 2 GebG:** „Eine Wette gilt auch dann als im Inland abgeschlossen, wenn sie vom Inland in das Ausland vermittelt (§ 28 Abs. 3) wird oder wenn die Teilnahme an dem Rechtsgeschäft Wette vom Inland aus erfolgt.“
* **§ 33 TP 17 Abs 3 GebG:** „Die Wettgebühr nach Abs. 1 Z 1 ist, auch wenn eine Urkunde nicht errichtet wird, ohne amtliche Bemessung unmittelbar zu entrichten. Die Gebühr ist am 20. des dem Entstehen der Gebührenschuld folgenden
  Kalendermonats fällig. Bis zu diesem Zeitpunkt hat der gemäß § 28 Abs. 3 zur Gebührenentrichtung Verpflichtete eine Abrechnung unter Verwendung des amtlichen Vordrucks beim Finanzamt Österreich vorzulegen; dies gilt als Gebührenanzeige.
  Die Abrechnung ist elektronisch zu übermitteln, sofern dies dem Verpflichteten auf Grund der technischen Voraussetzungen zumutbar ist.“ Ab 1. Jänner 2028 (`NOR40273692`): „Bis zu diesem Zeitpunkt hat der gemäß § 28 Abs. 3 zur
  Gebührenentrichtung Verpflichtete eine Abrechnung dem Finanzamt Österreich elektronisch zu übermitteln; dies gilt als Gebührenanzeige.“
* **§ 33 TP 17 Abs 4 GebG:** „Nicht gebührenpflichtig nach Abs. 1 sind 1. Treffer der von inländischen Gebietskörperschaften begebenen Anleihen, die mit einer Verlosung verbunden sind, 2. Differenzgeschäfte.“
* **§ 16 Abs 5 GebG:** „Die Gebührenschuld entsteht bei Wetten im Sinne des § 33 TP 17 Abs. 1 Z 1 mit der Bezahlung des Wetteinsatzes.“
* **§ 28 Abs 3 GebG:** „Zur Entrichtung der Gebühr bei Wetten im Sinne des § 33 TP 17 Abs. 1 Z 1 sind die Personen, die gewerbsmäßig Wetten abschließen oder vermitteln, zur ungeteilten Hand verpflichtet. Die Gebühr ist von diesen Personen
  unmittelbar zu entrichten. Als Vermittlung im Sinne dieser Bestimmung gilt jedenfalls die Annahme und die Weiterleitung von Wetteinsätzen sowie die Mitwirkung am Zustandekommen der Wette auf andere Art und Weise.“
* **§ 9 Abs 2 GebG:** „Das Finanzamt Österreich kann […] bei den anderen Gebühren, mit Ausnahme der Wettgebühren nach § 33 TP 17 Abs. 1 Z 1, eine Erhöhung bis zum Ausmaß der verkürzten (gesetzmäßigen) Gebühr erheben.“
* **§ 37 Abs 51 GebG:** „§ 33 TP 17 Abs. 1 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 7/2025 tritt mit 1. April 2025 in Kraft und ist auf Sachverhalte anzuwenden, für die die Gebührenschuld nach dem 31. März 2025 entsteht.“
* **§ 37 Abs 53 Z 5 GebG:** „§ 3 Abs. 4 und 4a, § 31 Abs. 1, § 33 Tarifpost 5 Abs. 5 Z 3 und Tarifpost 17 Abs. 3 sowie § 34 Abs. 1, jeweils in der Fassung des genannten Bundesgesetzes, treten mit 1. Jänner 2028 in Kraft. Der Bundesminister
  für Finanzen wird ermächtigt, durch Verordnung das Inkrafttreten dieser Bestimmungen bis 1. Jänner 2029 zu verschieben, wenn die notwendigen technischen Voraussetzungen für die Vollziehung dieser Bestimmungen noch nicht gegeben sind.“
* **§ 6 Abs 1 Z 9 lit d sublit aa UStG 1994:** „d) aa) die mit Wetten gemäß § 33 TP 17 Abs. 1 Z 1 GebG 1957 und mit Ausspielungen gemäß § 2 Abs. 1 GSpG, ausgenommen Ausspielungen mit Glücksspielautomaten (§ 2 Abs. 3 GSpG) und mit Video Lotterie
  Terminals, unmittelbar verbundenen Umsätze“ (Steuerbefreiung).
* **§ 204 Abs 1 BAO:** „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten Abgabenbeträge ist auf volle Cent abzurunden oder aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Ziffern wurden zum 1. Jänner 2011 neu gefasst (BGBl. I Nr. 54/2010; RIS, Fassungen vom 31. Dezember 2010 und 1. Jänner 2011): Die Wetten stehen seither in Z 1. Davor waren es Z 1 (Wetten, soweit nicht Z 6 oder Z 8 anzuwenden ist), Z 6 (im Inland abgeschlossene Sportwetten) und, als etwas anderes, Z 7 (Glücksspiele und sonstige Veranstaltungen, bei denen Gewinste durch Verlosung zukommen sollen, das Vorbild des § 58 GSpG); die Leibrente war Z 4. Die Rechtssätze der Rechtsprechung nennen noch diese früheren Ziffern; Z 7 ist dort nicht die Wette.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** GebR 2025 Rz 1492 (BMF-Findok, Fassung 2 ab 17. 4. 2025, GZ 2025-0.288.445; Abschnitt 27.7.2.2, Kapitelfassung ab 1. 4. 2025; abgerufen am 14. 12. 2026; Register-Id `bmf-findok/gebr-2025/rz-1492`; Quelle: Bundesministerium für Finanzen, Findok): „Der Gebührensatz für die verschiedenen Rechtsgeschäfte gemäß § 33 TP 17 Abs. 1 Z 1 und Z 2 GebG beträgt einheitlich 2% von der Bemessungsgrundlage. Die Bemessungsgrundlage ist: bei der Wette gemäß § 33 TP 17 Abs. 1 Z 1 GebG der Wetteinsatz und, wenn die Wetteinsätze verschieden sind, vom höheren Wetteinsatz; beim Hoffnungskauf der für den Erwerb der beweglichen Sachen vereinbarte Kaufpreis.“ Verhältnis zum modellierten Gesetz (§ 33 TP 17 Abs 1 Z 1 und 2 GebG 1957, `NOR40273691`): **deckt** die Bemessungsgrundlage (höherer Wetteinsatz bzw. Kaufpreis) und den Satz für Hoffnungskäufe, **weicht ab** jedoch beim Gebührensatz für Wetten nach Z 1, da Rz 1492 trotz Kapitelfassung ab 1. 4. 2025 noch 2 % statt der durch BGBl. I Nr. 7/2025 ab 1. April 2025 geltenden 5 vH nennt.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GebG 1957 §33 TP17" --gericht Vwgh --anzahl 20 --text` (7. Dezember 2026, 73 Treffer, 20 gelesen).
* **VwGH Ro 2019/16/0017 (11. 3. 2022), `ECLI:AT:VWGH:2022:RO2019160017.J01`:** »Die Frage, ob eine Wette im Inland abgeschlossen wurde oder ob dem gleichkommend (§ 33 TP 17 Abs. 2 GebG) an einer Wette vom Inland aus teilgenommen wurde, ist ein als Ergebnis der Beweiswürdigung festzustellender Sachverhalt«; als Indiz dienen die Registrierung mit inländischer Wohnanschrift und die inländische IP-Adresse (die Beweiswürdigung ist Eingabe, `Wette.teilnahmeVomInland`). `.J02`: Abs 2 (Entscheidungstext `ECLI:AT:VWGH:2022:RO2019160017.J00`) »unterschiedslos Online-Wetten in- und ausländischer Anbieter«. `.J03` (`ECLI:AT:VWGH:2022:RO2019160017.J00`): »eine Kumulierung der Wettgebühren gemäß § 33 TP 17 Abs. 1 Z 1 und Abs. 2 leg. cit. mit der Umsatzsteuer ausscheidet« (wegen
  § 6 Abs 1 Z 9 lit d sublit aa UStG). (Im RIS-Link sind die J-Nummern teils um eins verschoben; die ECLI ist wie im Rechtssatz gedruckt verwendet.)
* **VwGH Ro 2018/17/0005 (6. 7. 2020), `ECLI:AT:VWGH:2020:RO2018170005.J01`:** Bei der Wette wie bei der elektronischen Lotterie führt der Abschluss nur dann zur Besteuerung, wenn die Teilnahme „vom Inland aus“ erfolgt; die Teilnahme
  lässt sich nur anhand von Indizien beurteilen.
* **VwGH Ro 2022/16/0002 (17. 6. 2024), `ECLI:AT:VWGH:2024:RO2022160002.J01` bis `.J03`** (zu § 28 Abs 3 GebG und § 59 GSpG): Der Begriff der „Vermittlung“ ist demonstrativ umschrieben; Vermittler ist, wer Wettkunden zuführt und zum Abschluss bewegt; die Weiterleitung nach Vertragsabschluss ohne Hinwirken auf den Abschluss, etwa durch ein Kreditinstitut, ist keine Vermittlung, „mag“ sie auch „vom reinen Gesetzeswortlaut erfasst sein“. Siehe `GSpG.Abgabenschuld` und Spannung 1.
* **VwGH Ro 2015/16/0019 (2. 7. 2015), `ECLI:AT:VWGH:2015:RO2015160019.J02`:** »Wetten unterliegen dem Gebührengesetz, wenn diese nicht dem Glücksspielgesetz unterliegen.« Eine dem GebG unterliegende Sportwette ist nach dem Rechtssatz eine Wette auf den Ausgang sportlicher Wettkämpfe, die unabhängig von den Partnern des Wettvertrages stattfinden und im Zeitpunkt des Vertragsabschlusses bekannt sind. Dazu VwGH 2013/16/0239 (16. 10. 2014), `ECLI:AT:VWGH:2014:2013160239.X01` (zur früheren Fassung, Z 6 und Z 7): Bei einer Sportwette hängt die Entscheidung über das Spielergebnis »nicht vorwiegend vom Zufall ab«. Das stützt die Lesart in Spannung 2 (`Wette.unterliegtGSpG`); eine Entscheidung zu Mischformen ist nicht gelesen.
* **VwGH Ro 2024/16/0022 (30. 1. 2025), `ECLI:AT:VWGH:2025:RO2024160022.J04`** (Leibrente, damals Z 4): »Für die Anwendung des § 33 TP 17 Abs. 1 Z 4 GebG ist es dem Grunde nach ausreichend (und erforderlich), wenn ein Geschäft abgeschlossen worden ist, das
  dem Typus des Leibrentenvertrages nach § 1284 ABGB entspricht.« (Die Rechenregel der Z 3 ist im Modell `leibrenteGebuehr`; den Vertragstypus prüft das Modell nicht.)

## Spannungen

### Weiterleitung von Wetteinsätzen: „jedenfalls“ Vermittlung nach dem Wortlaut, nicht nach dem VwGH
**Art:** Höchstgericht

**Wortlaut:** § 28 Abs 3 GebG: „Als Vermittlung im Sinne dieser Bestimmung gilt jedenfalls die Annahme und die Weiterleitung von Wetteinsätzen sowie die Mitwirkung am Zustandekommen der Wette auf andere Art und Weise.“ (`NOR40130701`)

**Rechtsprechung:** VwGH Ro 2022/16/0002 (17. 6. 2024), `ECLI:AT:VWGH:2024:RO2022160002.J03`: Wer nach dem Vertragsabschluss bloß weiterleitet, ohne auf den Abschluss hinzuwirken (Kreditinstitut), ist kein Vermittler, auch wenn die Weiterleitung vom
reinen Gesetzeswortlaut erfasst ist.

**Modell:** folgt der Rechtsprechung (`schuldnerWette` mit `GSpG.Abgabenschuld.istVermittler`); der Wortlaut bleibt als `GSpG.Abgabenschuld.vermittlungWortlaut` daneben (`kreditinstitut_zahlt_nicht`).

### „Nicht dem GSpG unterliegen“: Wann ist eine Wette Glücksspiel im Sinn des GSpG?
**Art:** Ergänzung

**Wortlaut:** § 33 TP 17 Abs 1 Z 1: „Im Inland abgeschlossene Wetten, die nicht dem GSpG unterliegen“ (`NOR40273691`). Das Gesetz sagt nicht, nach welchen Merkmalen eine Wette dem GSpG unterliegt.

**Rechtsprechung:** VwGH Ro 2015/16/0019 (2. 7. 2015), `ECLI:AT:VWGH:2015:RO2015160019.J02`: Wetten unterliegen dem GebG, wenn sie nicht dem GSpG unterliegen; die Sportwette ist keine Glücksspielwette (so auch 2013/16/0239, `.X01`, zur früheren Fassung). Wie eine Mischform zu behandeln ist, sagen diese Rechtssätze nicht.

**Modell:** Die Rechtssätze ergänzen den Wortlaut für die Sportwette (keine Glücksspielwette); für die übrigen Wetten ist die Zuordnung eine Lesart des Modells. Eine Wette unterliegt dem GSpG, wenn das zugrunde liegende Spiel nach § 1 Abs 1 und 2 ein Glücksspiel ist (`GSpG.Begriffe.Spiel.istGluecksspiel`). Das ist eine Lesart, die zu den beiden Rechtssätzen passt; die Abgrenzung bei Mischformen und die Landeswettgesetze sind nicht
ausgewertet.

## Befunde

* **Der Satz steigt am 1. April 2025 von 2 auf 5 vH (`satz_nie_gesenkt`, `satz_beispiele`):** Maßgeblich ist, wann die Gebührenschuld entsteht, das ist die Bezahlung des Wetteinsatzes (§ 16 Abs 5, § 37 Abs 51). Für 100 Euro Einsatz sind es bei Zahlung im März 2025 2 Euro, im April 2025
  5 Euro. Die Gebühren für Hoffnungskäufe und Leibrenten bleiben bei 2 vH.
* **Gebühr trifft die Wette nur, wenn drei Dinge zusammenkommen (`sportwette_beispiel`):** Sie ist im Inland abgeschlossen (oder gilt nach Abs 2 so), sie unterliegt nicht dem GSpG, und mindestens ein Mitwirkender ist Unternehmer im Sinn des § 2 Abs 2 GSpG. Fehlt eines, ist
  das kein Tatbestand (`keinTatbestand`), das ist etwas anderes als „nicht gebührenpflichtig“ nach Abs 4 und als „Gebühr null“.
* **Online-Wetten ausländischer Anbieter zahlen wie inländische (`teilnahme_vom_inland_genuegt`):** Es genügt die Teilnahme vom Inland aus (Abs 2), der Sitz des Anbieters ist ohne Belang (VwGH Ro 2019/16/0017).
* **Bemessen wird vom höheren der beiden Wetteinsätze (`hoeherer_einsatz`):** Bei verschiedenen Einsätzen zählt der höhere, nicht die Summe; die Gebühr ist symmetrisch in beiden Einsätzen.
* **Die Gebühr wird aus der Summe des Abrechnungszeitraums gerundet, nicht je Wette (`runden_summe_nicht_teile`):** Drei Wetten mit je 10 Cent Einsatz haben je 0,5 Cent Gebühr; je Wette gerundet wären es 3 Cent, aus der Summe 1,5 Cent, gerundet 2 Cent (§ 204 Abs 1 BAO „Summe der […] Abgabenbeträge“, Abs 2 sinngemäß für selbstberechnete Abgaben).
* **Der Spieler zahlt die Wettgebühr nie selbst (`wettkunde_zahlt_nie`):** Schuldner sind die gewerbsmäßig Abschließenden und die Vermittler zur ungeteilten Hand; ein Kreditinstitut, das nur weiterleitet, nicht (`kreditinstitut_zahlt_nicht`).
* **Keine Umsatzsteuer neben der Wettgebühr (`keine_kumulierung`):** Die mit der Wette verbundenen Umsätze sind nach § 6 Abs 1 Z 9 lit d sublit aa UStG befreit (VwGH Ro 2019/16/0017); das Modell sagt das nur für die gebührenpflichtige Wette (`some false`), für alle anderen Ausgänge `none` (nicht geprüft).
* **Wettgebühr und Glücksspielabgabe treffen dieselbe Wette nie (`wettgebuehr_nie_neben_gluecksspielabgabe`, `sportwette_gluecksspielwette`):** Wo die Wettgebühr anfällt, ist die Wette nach der Lesart (Spannung 2) kein Glücksspiel und damit nicht Gegenstand der Glücksspielabgabe; eine Glücksspielwette mit Unternehmer, Einsatz und Gewinn ist eine Ausspielung und zahlt die Glücksspielabgabe, keine Wettgebühr. Die Aussage hängt an der Lesart.
* **Keine Gebührenerhöhung (`erhoehung_nicht_bei_wettgebuehr`):** Die Gebührenerhöhung des § 9 Abs 2 trifft Wettgebühren nach Z 1 nicht.
* **Fälligkeit am 20. des Folgemonats (`faelligkeit_wette`):** wie bei der Glücksspielabgabe (`GSpG.Abgabenschuld.faelligMonat`); ab 2028 ist nur die Form der Abrechnung elektronisch (`abrechnung_ab_2028`), die Verordnung nach § 37 Abs 53 Z 5 kann den Beginn bis 1. Jänner 2029 verschieben.
* **Leibrente und Hoffnungskauf:** 2 vH, bei der Leibrente vom höheren Betrag aus Wert der Rente und Wert der Sachen (`leibrente_mindestens_sachen`).

**Annahmen:** (1) Die Beweiswürdigung zum Inland (Abs 2) ist Eingabe. (2) Die Unternehmereigenschaft im Sinn des § 2 Abs 2 GSpG wird am Anbieter der Wette geprüft; weitere Mitwirkende sind nicht modelliert. (3) Der Monat der Bezahlung des Wetteinsatzes ist der Monat der
Entstehung (§ 16 Abs 5); mehrere Zahlungen für eine Wette sind nicht modelliert. (4) Gerundet wird der Abgabenbetrag je Abrechnungszeitraum (Summe, nicht Teile), nach der Lesart: § 204 BAO gilt für die selbstberechnete Wettgebühr. (5) Hoffnungskauf und Leibrente werden
nur bemessen; die Entstehung der Gebührenschuld bei Urkunden (§ 16 Abs 1) und die Bewertung sind nicht modelliert.

## Nicht modelliert

* Die Gebührenpflicht von Rechtsgeschäften mit Urkunde (Urkundenprinzip, § 15 und § 16 Abs 1), die Bewertung (Bewertungsgesetz), Verjährung und Fälligkeitsverschiebung, die Haftung für die Wettgebühr über § 28 hinaus.
* Wetten, die dem GSpG unterliegen (Glücksspielabgabe, Modul `GSpG.Gluecksspielabgabe`), Landesabgaben auf Wetten und Wettterminals (Modul `GSpG.Landesabgaben`), Vergnügungssteuer, die Einkommensteuer der Wettenden, Unionsrecht.
* Der Typus des Leibrentenvertrags (§ 1284 ABGB), Wetten mit Beteiligung von Versicherungsanstalten, Differenzgeschäfte und Anleihen als Tatbestand (nur als Eingabe, Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 TP 17 GebG 1957 (Wettgebühr 5 vH, Hoffnungskauf, Leibrente), §§ 9, 16, 28, 37 GebG, § 6 UStG, § 204 BAO, VwGH Ro 2019/16/0017, Ro 2022/16/0002, Ro 2018/17/0005, Ro 2024/16/0022 | `satz_nie_gesenkt`, `sportwette_beispiel`, `teilnahme_vom_inland_genuegt`, `hoeherer_einsatz`, `runden_summe_nicht_teile`, `wettkunde_zahlt_nie`, `keine_kumulierung`, `faelligkeit_wette`, `abrechnung_ab_2028`, `leibrente_mindestens_sachen`, `gebuehr_monoton_einsatz`, `wettgebuehr_nie_neben_gluecksspielabgabe`

namespace AustrianLawLean.GebG.Wettgebuehr

open AustrianLawLean.GSpG.Begriffe
open AustrianLawLean.GSpG.Gluecksspielabgabe
open AustrianLawLean.GSpG.Abgabenschuld

/-! ## Satz -/

/-- § 33 TP 17 Abs 1 Z 1 in Promille: 20 (2 vH) für Gebührenschuld bis 31. März 2025, 50 (5 vH) für Gebührenschuld ab 1. April 2025 (§ 37 Abs 51). Die Gebührenschuld entsteht mit der Bezahlung des Wetteinsatzes (§ 16 Abs 5); `zahlungsMonat` ist der Monat der Zahlung. -/
def satzWette (zahlungsMonat : Monat) : Nat := if zahlungsMonat < 202504 then 20 else 50

/-- Befund: Der Satz sinkt mit der Zeit nie. -/
theorem satz_nie_gesenkt (m m' : Nat) (h : m ≤ m') : satzWette m ≤ satzWette m' := by
  unfold satzWette
  by_cases h1 : m < 202504 <;> by_cases h2 : m' < 202504 <;> simp [h1, h2] <;> omega

/-- Beispiel: 100 Euro Einsatz: Zahlung im März 2025 2 Euro, im April 2025 5 Euro; die Grenze liegt zwischen März und April 2025. -/
theorem satz_beispiele :
    satzWette (monat 2025 3) = 20 ∧ satzWette (monat 2025 4) = 50 ∧ satzWette (monat 2024 12) = 20 ∧ satzWette (monat 2026 12) = 50 ∧
    rundeKaufm (10000 * satzWette (monat 2025 3)) 1000 = 200 ∧ rundeKaufm (10000 * satzWette (monat 2025 4)) 1000 = 500 := by
  decide

/-! ## Tatbestand (Abs 1 Z 1, Abs 2, Abs 4) -/

/-- Eine Wette. Der Wetteinsatz der Teilnehmerin steht im Spiel (`Spiel.einsatzCent`), der der Gegenseite in `gegeneinsatzCent`. -/
structure Wette where
  /-- Das Spiel mit Anbieter, Zufallsanteil und Einsatz der Teilnehmerin (§ 1, § 2 GSpG). -/
  spiel : Spiel
  /-- Der Wetteinsatz der Gegenseite in Cent (Abs 1 Z 1: wenn die Wetteinsätze verschieden sind, zählt der höhere). -/
  gegeneinsatzCent : Nat
  /-- Die Wette ist im Inland abgeschlossen. -/
  abschlussImInland : Bool
  /-- Abs 2: Die Wette wird vom Inland in das Ausland vermittelt. -/
  vermitteltInsAusland : Bool
  /-- Abs 2: Die Teilnahme an der Wette erfolgt vom Inland aus (Beweiswürdigung, VwGH Ro 2019/16/0017). -/
  teilnahmeVomInland : Bool
  /-- Abs 4 Z 1: Treffer einer von einer inländischen Gebietskörperschaft begebenen Anleihe mit Verlosung. -/
  anleiheTreffer : Bool
  /-- Abs 4 Z 2: Differenzgeschäft. -/
  differenzgeschaeft : Bool
  deriving DecidableEq, Repr

/-- Abs 1 Z 1 und Abs 2: im Inland abgeschlossen, oder als abgeschlossen geltend (Vermittlung ins Ausland, Teilnahme vom Inland aus). -/
def Wette.imInland (w : Wette) : Bool := w.abschlussImInland || w.vermitteltInsAusland || w.teilnahmeVomInland

/-- Lesart (Spannung 2): Eine Wette unterliegt dem GSpG, wenn das Spiel ein Glücksspiel nach § 1 Abs 1 und 2 ist. -/
def Wette.unterliegtGSpG (w : Wette) : Bool := w.spiel.istGluecksspiel

/-- Abs 1 Z 1: Mindestens eine mitwirkende Person ist Unternehmer im Sinn des § 2 Abs 2 GSpG (am Anbieter geprüft, Annahme 2). -/
def Wette.unternehmerMitwirkt (w : Wette) : Bool := w.spiel.anbieter.istUnternehmer

/-- Der Wetteinsatz, der bemessen wird: der höhere der beiden (Abs 1 Z 1). -/
def Wette.hoehererEinsatz (w : Wette) : Nat := max w.spiel.einsatzCent w.gegeneinsatzCent

/-- Warum eine Wette keinen Gebührentatbestand erfüllt. -/
inductive Grund where
  /-- Weder im Inland abgeschlossen noch als im Inland abgeschlossen geltend (Abs 2). -/
  | nichtImInland
  /-- Die Wette unterliegt dem GSpG (Lesart). -/
  | unterliegtGSpG
  /-- Kein Mitwirkender ist Unternehmer im Sinn des § 2 Abs 2 GSpG. -/
  | keinUnternehmer
  deriving DecidableEq, Repr

/-- Die Fälle des Abs 4, in denen die Wette nicht gebührenpflichtig ist. -/
inductive Ausnahme4 where
  /-- Abs 4 Z 1: Treffer von Anleihen inländischer Gebietskörperschaften mit Verlosung. -/
  | anleiheTreffer
  /-- Abs 4 Z 2: Differenzgeschäfte. -/
  | differenzgeschaeft
  deriving DecidableEq, Repr

/-- Der Ausgang für eine einzelne Wette: kein Tatbestand, nicht gebührenpflichtig nach Abs 4 oder Gebühr im Satz des Monats der Bezahlung (noch nicht gerundet: Zähler in Promille mal Cent, siehe `monatsgebuehr`). -/
inductive Ausgang where
  /-- Kein Gebührentatbestand nach Abs 1 Z 1 und Abs 2. -/
  | keinTatbestand (grund : Grund)
  /-- Nach Abs 4 nicht gebührenpflichtig. -/
  | nichtGebuehrenpflichtig (grund : Ausnahme4)
  /-- Gebührenpflichtig; der Zähler ist der höhere Einsatz mal Satz in Promille. -/
  | gebuehrenpflichtig (zaehler : Nat)
  deriving DecidableEq, Repr

/-- Der Ausgang für eine Wette (Abs 1 Z 1, Abs 2, Abs 4). Die Reihenfolge der Prüfung: Inland (Abs 2), dann GSpG, dann Unternehmer, dann Abs 4. -/
def ausgang (zahlungsMonat : Monat) (w : Wette) : Ausgang :=
  if !w.imInland then .keinTatbestand .nichtImInland
  else if w.unterliegtGSpG then .keinTatbestand .unterliegtGSpG
  else if !w.unternehmerMitwirkt then .keinTatbestand .keinUnternehmer
  else if w.anleiheTreffer then .nichtGebuehrenpflichtig .anleiheTreffer
  else if w.differenzgeschaeft then .nichtGebuehrenpflichtig .differenzgeschaeft
  else .gebuehrenpflichtig (w.hoehererEinsatz * satzWette zahlungsMonat)

/-- Der Zähler der Gebühr (höherer Einsatz mal Promille), 0 wo keine Gebühr anfällt. -/
def Ausgang.zaehler : Ausgang → Nat
  | .gebuehrenpflichtig z => z
  | _ => 0

/-- § 204 BAO: Die Wettgebühr des Abrechnungszeitraums, auf volle Cent gerundet aus der Summe der Zähler, nicht je Wette. -/
def monatsgebuehr (zahlungsMonat : Monat) (wetten : List Wette) : Nat :=
  rundeKaufm ((wetten.map (fun w => (ausgang zahlungsMonat w).zaehler)).foldl (· + ·) 0) 1000

/-- Eine Sportwette beim Wettbüro: kein Zufallsspiel im Sinn des § 1, Anbieter ist Unternehmer, 100 Euro Einsatz, im Inland abgeschlossen. -/
def sportwette : Wette :=
  { spiel := { spielAm := ⟨2025, 5, 1⟩, zufallVorwiegend := false, anbieter := { selbststaendigNachhaltig := true }, einsatzCent := 10000, gewinnInAussicht := true },
    gegeneinsatzCent := 20000, abschlussImInland := true, vermitteltInsAusland := false, teilnahmeVomInland := false,
    anleiheTreffer := false, differenzgeschaeft := false }

/-- Befund: Die Sportwette ist gebührenpflichtig; nach dem höheren Einsatz (200 Euro) 5 vH gleich 10 Euro bei Zahlung im Mai 2025; im März 2025 2 vH gleich 4 Euro. Fehlt eine Voraussetzung, ist es kein Tatbestand: nicht im Inland, dem GSpG unterliegend (Glücksspiel), kein Unternehmer; Abs 4 gibt nicht gebührenpflichtig. -/
theorem sportwette_beispiel :
    monatsgebuehr (monat 2025 5) [sportwette] = 1000 ∧ monatsgebuehr (monat 2025 3) [sportwette] = 400 ∧
    ausgang (monat 2025 5) { sportwette with abschlussImInland := false } = .keinTatbestand .nichtImInland ∧
    ausgang (monat 2025 5) { sportwette with spiel := { sportwette.spiel with zufallVorwiegend := true } } = .keinTatbestand .unterliegtGSpG ∧
    ausgang (monat 2025 5) { sportwette with spiel := { sportwette.spiel with anbieter := {} } } = .keinTatbestand .keinUnternehmer ∧
    ausgang (monat 2025 5) { sportwette with anleiheTreffer := true } = .nichtGebuehrenpflichtig .anleiheTreffer ∧
    ausgang (monat 2025 5) { sportwette with differenzgeschaeft := true } = .nichtGebuehrenpflichtig .differenzgeschaeft := by
  decide

/-- Befund (VwGH Ro 2019/16/0017): Es genügt die Teilnahme vom Inland aus; ob die Wette im Inland abgeschlossen wurde und wo der Anbieter sitzt, ändert nichts: Eine Online-Wette gilt als im Inland abgeschlossen. -/
theorem teilnahme_vom_inland_genuegt (w : Wette) (h : w.teilnahmeVomInland = true) : w.imInland = true := by
  simp [Wette.imInland, h]

/-- Beispiel (Nicht-Leerheit): Eine Online-Wette, die nicht im Inland abgeschlossen ist, aber vom Inland aus gespielt wird, ist gebührenpflichtig (Zahlung im Juni 2025: 5 vH von 100 Euro Einsatz, Gegeneinsatz 100 Euro gleich 5 Euro). -/
theorem online_wette_beispiel :
    monatsgebuehr (monat 2025 6) [{ sportwette with abschlussImInland := false, teilnahmeVomInland := true, gegeneinsatzCent := 10000 }] = 500 := by
  decide

/-- Befund: Die Gebühr ist symmetrisch in den beiden Einsätzen: es zählt der höhere, nicht die Summe. -/
theorem hoeherer_einsatz (w : Wette) (a b : Nat) :
    ({ w with spiel := { w.spiel with einsatzCent := a }, gegeneinsatzCent := b } : Wette).hoehererEinsatz =
      ({ w with spiel := { w.spiel with einsatzCent := b }, gegeneinsatzCent := a } : Wette).hoehererEinsatz := by
  simp [Wette.hoehererEinsatz, Nat.max_comm]

/-- Hilfssatz: Der Zähler einer Wette (höherer Einsatz mal Satz) sinkt nicht, wenn der Einsatz der Teilnehmerin steigt; ob die Wette gebührenpflichtig ist, hängt vom Einsatz nicht ab
    (`Spiel.istGluecksspiel` und die übrigen Voraussetzungen kennen den Einsatz nicht). -/
theorem zaehler_monoton (m : Monat) (w : Wette) (a b : Nat) (h : a ≤ b) :
    (ausgang m { w with spiel := { w.spiel with einsatzCent := a } }).zaehler ≤
    (ausgang m { w with spiel := { w.spiel with einsatzCent := b } }).zaehler := by
  unfold ausgang
  simp only [Wette.imInland, Wette.unterliegtGSpG, Wette.unternehmerMitwirkt, Wette.hoehererEinsatz, Spiel.istGluecksspiel]
  have h1 : max a w.gegeneinsatzCent * satzWette m ≤ max b w.gegeneinsatzCent * satzWette m :=
    Nat.mul_le_mul_right (satzWette m) (by omega)
  by_cases c1 : (!(w.abschlussImInland || w.vermitteltInsAusland || w.teilnahmeVomInland)) = true
  · simp [c1, Ausgang.zaehler]
  · by_cases c2 : (w.spiel.zufallVorwiegend || w.spiel.benannt) = true
    · simp [c1, c2, Ausgang.zaehler]
    · by_cases c3 : (!w.spiel.anbieter.istUnternehmer) = true
      · simp [c1, c2, c3, Ausgang.zaehler]
      · by_cases c4 : w.anleiheTreffer = true
        · simp [c1, c2, c3, c4, Ausgang.zaehler]
        · by_cases c5 : w.differenzgeschaeft = true
          · simp [c1, c2, c3, c4, c5, Ausgang.zaehler]
          · simp [c1, c2, c3, c4, c5, Ausgang.zaehler]
            exact h1

/-- Befund: Ein höherer Wetteinsatz senkt die Gebühr nie (Monotonie im Einsatz der Teilnehmerin, bei sonst gleicher Wette, einschließlich des Gegeneinsatzes: die Gebühr wächst schwach, bei kleinem Einsatz
    bestimmt der höhere Gegeneinsatz sie allein). -/
theorem gebuehr_monoton_einsatz (m : Monat) (w : Wette) (a b : Nat) (h : a ≤ b) :
    monatsgebuehr m [{ w with spiel := { w.spiel with einsatzCent := a } }] ≤
    monatsgebuehr m [{ w with spiel := { w.spiel with einsatzCent := b } }] := by
  unfold monatsgebuehr rundeKaufm
  simp only [List.map, List.foldl, Nat.zero_add]
  exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left 2 (zaehler_monoton m w a b h)) _)

/-- Befund (Verhältnis zur Glücksspielabgabe): Wo die Wettgebühr anfällt, ist die Wette nach der Lesart des Modells kein Glücksspiel, also keine Ausspielung und kein Gegenstand der Glücksspielabgabe
    (`GSpG.Gluecksspielabgabe.gegenstand`); beide Abgaben treffen dieselbe Wette nie. (Folge der Lesart in Spannung 2, nicht des Gesetzestextes allein.) -/
theorem wettgebuehr_nie_neben_gluecksspielabgabe (m : Monat) (w : Wette) (z : Nat) (hz : ausgang m w = .gebuehrenpflichtig z) :
    gegenstand w.spiel.einordnung = .keineAusspielung := by
  unfold ausgang at hz
  simp only [Wette.imInland, Wette.unterliegtGSpG] at hz
  by_cases c1 : (!(w.abschlussImInland || w.vermitteltInsAusland || w.teilnahmeVomInland)) = true
  · simp [c1] at hz
  · by_cases c2 : w.spiel.istGluecksspiel = true
    · simp [c1, c2] at hz
    · have hg : w.spiel.istGluecksspiel = false := by simpa using c2
      unfold Spiel.einordnung
      simp [hg, gegenstand]

/-- Beispiel (Nicht-Leerheit): Die Sportwette ist gebührenpflichtig und kein Gegenstand der Glücksspielabgabe; eine Glücksspielwette mit Unternehmer, Einsatz und Gewinn ist eine Ausspielung (Glücksspielabgabe)
    und nicht gebührenpflichtig. -/
theorem sportwette_gluecksspielwette :
    gegenstand sportwette.spiel.einordnung = .keineAusspielung ∧
    gegenstand { sportwette.spiel with zufallVorwiegend := true }.einordnung = .ausspielung ∧
    ausgang (monat 2025 5) { sportwette with spiel := { sportwette.spiel with zufallVorwiegend := true } } = .keinTatbestand .unterliegtGSpG := by
  decide

/-- Befund (§ 204 Abs 1 BAO „Summe“): Drei Wetten mit je 10 Cent Einsatz haben je 0,5 Cent Gebühr; je Wette gerundet wären es 3 Cent, aus der Summe nach § 204 BAO gerundet 2 Cent. -/
theorem runden_summe_nicht_teile :
    let w : Wette := { sportwette with spiel := { sportwette.spiel with einsatzCent := 10 }, gegeneinsatzCent := 10 }
    monatsgebuehr (monat 2025 5) [w, w, w] = 2 ∧ 3 * monatsgebuehr (monat 2025 5) [w] = 3 := by
  decide

/-! ## Schuldner (§ 28 Abs 3) und Umsatzsteuer -/

/-- Die Beteiligten an einer Wette im Hinblick auf die Gebührenschuld (§ 28 Abs 3 GebG). -/
inductive WettRolle where
  /-- Wer die Wette abschließt, als Wettkunde. -/
  | wettkunde
  /-- Wer gewerbsmäßig Wetten abschließt (Buchmacher, Wettbüro). -/
  | gewerbsmaessigAbschliessend
  /-- Wer vermittelt, mit der Handlung nach `GSpG.Abgabenschuld.Handlung`; `gewerbsmaessig` heißt, dass er es gewerbsmäßig tut. -/
  | vermittler (gewerbsmaessig : Bool) (h : Handlung)
  deriving DecidableEq, Repr

/-- § 28 Abs 3: Schuldner der Wettgebühr sind die gewerbsmäßig Wetten Abschließenden und Vermittelnden zur ungeteilten Hand; Vermittler nach der Rechtsprechung (`istVermittler`, VwGH Ro 2022/16/0002). -/
def schuldnerWette : WettRolle → Bool
  | .wettkunde => false
  | .gewerbsmaessigAbschliessend => true
  | .vermittler g h => g && istVermittler h

/-- Befund: Der Wettkunde zahlt die Wettgebühr nie selbst. -/
theorem wettkunde_zahlt_nie : schuldnerWette .wettkunde = false := by
  decide

/-- Befund (VwGH Ro 2022/16/0002): Ein Kreditinstitut, das nur Beträge weiterleitet, schuldet die Wettgebühr nicht, nach dem Wortlaut allein wäre es Vermittler; der echte Vermittler schuldet sie, der nicht gewerbsmäßige nicht. -/
theorem kreditinstitut_zahlt_nicht :
    schuldnerWette (.vermittler true kreditinstitut) = false ∧ vermittlungWortlaut kreditinstitut = true ∧
    schuldnerWette (.vermittler true vermittlerImSinn) = true ∧ schuldnerWette (.vermittler false vermittlerImSinn) = false ∧
    schuldnerWette .gewerbsmaessigAbschliessend = true := by
  decide

/-- Ob auf die Wette Umsatzsteuer anfällt: bei gebührenpflichtiger Wette nie (`some false`), die damit unmittelbar verbundenen Umsätze sind nach § 6 Abs 1 Z 9 lit d sublit aa UStG befreit.
    Für Wetten ohne Gebührentatbestand und für die nicht gebührenpflichtigen nach Abs 4 sagt das Modell nichts (`none`): die Befreiung nennt Wetten „gemäß § 33 TP 17 Abs. 1 Z 1“, und ob eine
    Wette außerhalb davon befreit ist, prüft das Modell nicht. -/
def umsatzsteuerAufWette (a : Ausgang) : Option Bool :=
  match a with
  | .gebuehrenpflichtig _ => some false
  | _ => none

/-- Befund (VwGH Ro 2019/16/0017): Die Wettgebühr wird nicht mit der Umsatzsteuer kumuliert; für gebührenpflichtige Wetten gibt es keine Umsatzsteuer (`some false`). (Definitionssatz, ausgewiesen: wertet die Definition aus; die Quelle der Aussage ist § 6 Abs 1 Z 9 lit d sublit aa UStG.) -/
theorem keine_kumulierung (zahlungsMonat : Monat) (w : Wette) :
    (∃ z, ausgang zahlungsMonat w = .gebuehrenpflichtig z) → umsatzsteuerAufWette (ausgang zahlungsMonat w) = some false := by
  intro h
  obtain ⟨z, hz⟩ := h
  simp [hz, umsatzsteuerAufWette]

/-- § 9 Abs 2: Eine Gebührenerhöhung ist bei Wettgebühren nach TP 17 Abs 1 Z 1 ausgeschlossen (`wettgebuehrZ1`), sonst (andere Gebühren) möglich. -/
def erhoehungMoeglich (wettgebuehrZ1 : Bool) : Bool := !wettgebuehrZ1

/-- Befund: Die Gebührenerhöhung trifft die Wettgebühr nicht, andere Gebühren ja. -/
theorem erhoehung_nicht_bei_wettgebuehr :
    erhoehungMoeglich true = false ∧ erhoehungMoeglich false = true := by
  decide

/-! ## Fälligkeit und Abrechnung -/

/-- § 33 TP 17 Abs 3: fällig am 20. des der Entstehung (Bezahlung des Wetteinsatzes) folgenden Kalendermonats. -/
theorem faelligkeit_wette :
    faelligMonat (monat 2026 5) = monat 2026 6 ∧ faelligMonat (monat 2026 12) = monat 2027 1 := by
  decide

/-- Die Form der Abrechnung (Abs 3): bis Ende 2027 der amtliche Vordruck (elektronisch, wenn zumutbar), ab dem Inkrafttreten der Neufassung nur elektronisch. -/
inductive Abrechnung where
  /-- Amtlicher Vordruck, elektronisch zu übermitteln, sofern zumutbar. -/
  | vordruckElektronischWennZumutbar
  /-- Nur elektronisch (Fassung ab 1. Jänner 2028). -/
  | nurElektronisch
  deriving DecidableEq, Repr

/-- § 37 Abs 53 Z 5: Die Neufassung gilt ab dem Monat `inkrafttreten` (vorgesehen 202801, durch Verordnung bis 202901 verschiebbar); `m` ist der Monat der Abrechnung. -/
def abrechnungsform (inkrafttreten m : Monat) : Abrechnung :=
  if m < inkrafttreten then .vordruckElektronischWennZumutbar else .nurElektronisch

/-- Beispiel: Ab 1. Jänner 2028 nur elektronisch, vorher der Vordruck; bei Verschiebung auf 1. Jänner 2029 bleibt es im Jahr 2028 beim Vordruck. -/
theorem abrechnung_ab_2028 :
    abrechnungsform (monat 2028 1) (monat 2027 12) = .vordruckElektronischWennZumutbar ∧
    abrechnungsform (monat 2028 1) (monat 2028 1) = .nurElektronisch ∧
    abrechnungsform (monat 2029 1) (monat 2028 6) = .vordruckElektronischWennZumutbar := by
  decide

/-! ## Hoffnungskauf und Leibrente (Abs 1 Z 2 und 3) -/

/-- § 33 TP 17 Abs 1 Z 2: Gebühr für Hoffnungskäufe beweglicher Sachen, 2 vH vom Kaufpreis (Cent), auf volle Cent gerundet. -/
def hoffnungskaufGebuehr (kaufpreisCent : Nat) : Nat := rundeKaufm (kaufpreisCent * 20) 1000

/-- § 33 TP 17 Abs 1 Z 3: Gebühr für Leibrentenverträge, 2 vH vom Wert der Leibrente, mindestens aber vom Wert der Sachen (Cent), auf volle Cent gerundet. -/
def leibrenteGebuehr (wertRenteCent wertSachenCent : Nat) : Nat := rundeKaufm (max wertRenteCent wertSachenCent * 20) 1000

/-- Befund: Bei der Leibrente zählt mindestens der Wert der Sachen: Die Gebühr liegt nie unter der 2-vH-Gebühr vom Wert der Sachen. -/
theorem leibrente_mindestens_sachen (r s : Nat) : hoffnungskaufGebuehr s ≤ leibrenteGebuehr r s := by
  unfold hoffnungskaufGebuehr leibrenteGebuehr rundeKaufm
  apply Nat.div_le_div_right
  have h1 : s ≤ max r s := by omega
  have := Nat.mul_le_mul_right 20 h1
  omega

/-- Beispiel (Nicht-Leerheit): Hoffnungskauf um 5 000 Euro 100 Euro Gebühr; Leibrente mit Wert 60 000 Euro bei Sachen von 40 000 Euro 1 200 Euro, bei Sachen von 80 000 Euro 1 600 Euro. -/
theorem hoffnungskauf_leibrente_beispiel :
    hoffnungskaufGebuehr 500000 = 10000 ∧ leibrenteGebuehr 6000000 4000000 = 120000 ∧ leibrenteGebuehr 6000000 8000000 = 160000 := by
  decide

end AustrianLawLean.GebG.Wettgebuehr
