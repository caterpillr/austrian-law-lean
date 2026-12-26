import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zahlungskonto mit grundlegenden Funktionen („Basiskonto“) (§§ 23 bis 27, 32 VZKG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Gesetzesnummer `20009550`, Kurzbezeichnung
VZKG). § 2 (`NOR40200918`), § 23 (`NOR40266413`), § 24 (`NOR40189950`), § 25 (`NOR40181601`),
§ 26 (`NOR40181602`), § 27 (`NOR40200922`), § 32 (`NOR40200923`); KSchG § 1 (`NOR12041200`) für
§ 27 Abs 2 Z 7. Eine künftige Fassung gibt es nicht (Abfrage mit `--datum 2028-01-01` liefert für
§ 26 und § 32 dieselben Dokumentnummern). § 26 hat in allen Fassungen seit dem Inkrafttreten (Abfragen
mit `--datum 2019-06-01`, `2025-06-01`, `2026-12-09`) denselben Wortlaut; die Valorisierung steht
unverändert im Gesetz (`NOR40181602`). Verordnung nach § 26 Abs 2: BGBl. II Nr. 255/2016 (Festlegung von Gruppen sozial oder wirtschaftlich besonders schutzbedürftiger Verbraucher; eine amtliche Abkürzung führt das RIS nicht),
Gesetzesnummer `20009635` (Kopf `NOR40186754`, § 1 `NOR40186751`, § 2 `NOR40186752`, § 3 `NOR40186753`).

Zitate:
* **§ 23 Abs 1 VZKG:** „Jeder Verbraucher mit rechtmäßigem Aufenthalt in der Europäischen Union hat
  unabhängig von seinem Wohnort das Recht, ein Zahlungskonto mit grundlegenden Funktionen bei einem in
  Österreich ansässigen Kreditinstitut zu eröffnen und zu nutzen.“
* **§ 23 Abs 2 VZKG:** „Dieses Recht steht auch einem Verbraucher ohne festen Wohnsitz, einem
  Asylwerber im Sinne des § 2 Abs. 1 Z 14 des Asylgesetzes 2005 – AsylG 2005, BGBl. I Nr. 100/2005,
  sowie einem Verbraucher ohne Aufenthaltsrecht zu, der aus rechtlichen oder tatsächlichen Gründen
  nicht abschiebbar ist.“
* **§ 23 Abs 4 VZKG:** „[…] darf den Antrag eines gemäß Abs. 1 oder 2 berechtigten Verbrauchers auf
  Eröffnung eines Zahlungskontos mit grundlegenden Funktionen nur dann ablehnen, wenn einer der in
  § 24 Abs. 1 angeführten Gründe vorliegt.“
* **§ 23 Abs 5 VZKG:** „Ein Kreditinstitut, das die in Abs. 4 angeführten Voraussetzungen erfüllt, hat
  unverzüglich und spätestens zehn Geschäftstage, nachdem der vollständige Antrag des Verbrauchers
  eingegangen ist, das Zahlungskonto mit grundlegenden Funktionen zu eröffnen oder den Antrag
  abzulehnen.“
* **§ 24 Abs 1 VZKG:** „Das Kreditinstitut kann den Antrag auf ein Zahlungskonto mit grundlegenden
  Funktionen ablehnen, wenn 1. der Verbraucher bereits Inhaber eines Zahlungskontos bei einem in
  Österreich ansässigen Kreditinstitut ist und er die in § 25 Abs. 1 genannten Dienste nutzen kann, es
  sei denn, der Verbraucher erklärt, dass er von der Kündigung dieses Kontos benachrichtigt wurde; 2.
  gegen den Verbraucher wegen einer strafbaren vorsätzlichen Handlung zum Nachteil des Kreditinstituts
  oder eines seiner Mitarbeiter ein Strafverfahren anhängig ist, in dem Anklage gemäß § 210 Abs. 1
  Strafprozessordnung 1975 – StPO, BGBl. Nr. 631/1975, erhoben wurde, oder der Verbraucher wegen einer
  solchen Tat verurteilt worden ist und die Verurteilung noch nicht getilgt ist.“
* **§ 25 Abs 5 VZKG:** „Das Kreditinstitut darf dem Verbraucher auf einem Zahlungskonto mit
  grundlegenden Funktionen nur dann und nur insoweit eine Überziehungs- oder
  Überschreitungsmöglichkeit bereitstellen, als die vom Verbraucher nach § 26 geschuldeten Entgelte
  nicht durch ein bestehendes Kontoguthaben abgedeckt werden können.“
* **§ 26 Abs 1 VZKG:** „Bei einem Zahlungskonto mit grundlegenden Funktionen darf das Entgelt, das mit
  dem Verbraucher für die in § 25 Abs. 1 genannten Dienste vereinbart wird, pro Jahr 80 Euro nicht
  überschreiten.“
* **§ 26 Abs 2 VZKG:** „[…] hat der Bundesminister für Arbeit, Soziales und Konsumentenschutz nach
  Anhörung der Bundesarbeitskammer und der Wirtschaftskammer Österreich durch Verordnung Gruppen von
  Verbrauchern festzulegen, bei denen die nach Abs. 1 maßgebliche Entgeltobergrenze für die Dauer ihrer
  besonderen Schutzbedürftigkeit 40 statt 80 Euro beträgt.“
* **§ 26 Abs 3 VZKG:** „Die in Abs. 1 und 2 angeführten Beträge ändern sich erstmals mit 1. Jänner
  2019 und dann im Abstand von zwei Jahren in dem Ausmaß, in dem sich die von der Bundesanstalt
  Statistik Österreich für den Monat August des vorangegangenen Kalenderjahres verlautbarte Indexzahl
  des Verbraucherpreisindex 2015 oder des an seine Stelle tretenden Index gegenüber der für August 2016
  verlautbarten Indexzahl geändert hat. Die neuen Beträge sind kaufmännisch auf ganze Cent zu runden und
  vom Bundesminister für Arbeit, Soziales und Konsumentenschutz im Bundesgesetzblatt kundzumachen.“
* **§ 1 der Verordnung BGBl. II Nr. 255/2016, Einleitung:** „Folgende Verbraucher sind sozial oder
  wirtschaftlich besonders bedürftig im Sinne des § 26 Abs. 2 VZKG:“ (Z 1 bis 13: Bezieher von
  Mindestsicherung, Ausgleichszulage, Arbeitslosengeld oder Notstandshilfe bis zum Richtsatz, Schuldenregulierung,
  Studienbeihilfe, Lehrlinge, Rundfunkgebührenbefreite, Fernsprechentgeltzuschuss, Obdachlose, Asylwerber,
  Geduldete, entsprechende Personen in anderen Mitgliedstaaten.)
* **§ 27 Abs 2 VZKG:** „Das Kreditinstitut darf einen Rahmenvertrag über ein Zahlungskonto mit
  grundlegenden Funktionen nur dann einseitig kündigen, wenn mindestens eine der folgenden Bedingungen
  erfüllt ist: 1. der Verbraucher hat das Zahlungskonto absichtlich für nicht rechtmäßige Zwecke
  genutzt; 2. über das Zahlungskonto wurde in mehr als 24 aufeinanderfolgenden Monaten kein
  Zahlungsvorgang abgewickelt; 3. der Verbraucher hat unrichtige Angaben gemacht, um das Zahlungskonto
  mit grundlegenden Funktionen eröffnen zu können, wobei ihm dieses Recht bei Vorlage der richtigen
  Angaben verwehrt worden wäre; 4. der Verbraucher hat in der Europäischen Union keinen rechtmäßigen
  Aufenthalt mehr; 5. der Verbraucher hat in der Folge bei einem in Österreich ansässigen
  Kreditinstitut ein zweites Zahlungskonto eröffnet, das ihm die Nutzung der in § 25 Abs. 1 genannten
  Dienste ermöglicht; 6. gegen den Verbraucher wird wegen einer strafbaren vorsätzlichen Handlung zum
  Nachteil des Kreditinstituts oder eines seiner Mitarbeiter Anklage gemäß § 210 Abs. 1 StPO erhoben;
  7. der Verbraucher hat das Zahlungskonto wiederholt für die Zwecke einer unternehmerischen Tätigkeit
  im Sinne des § 1 Abs. 1 Z 1 und Abs. 2 des Konsumentenschutzgesetzes – KSchG, BGBl. 140/1979,
  genutzt; 8. der Verbraucher hat eine Änderung des Rahmenvertrags abgelehnt, die das Kreditinstitut
  allen Inhabern der bei ihm geführten Zahlungskonten mit grundlegenden Funktionen wirksam angeboten
  hat.“
* **§ 27 Abs 3 VZKG:** „Im Fall einer Kündigung aus den in Abs. 2 Z 2, 4, 5, 6, 7 und 8 genannten
  Gründen muss das Kreditinstitut den Verbraucher mindestens zwei Monate vor dem Wirksamwerden der
  Kündigung schriftlich und unentgeltlich über die Gründe und die Rechtfertigung der Kündigung
  unterrichten, es sei denn, eine solche Mitteilung würde der nationalen Sicherheit oder der
  öffentlichen Ordnung zuwiderlaufen. Kündigt das Kreditinstitut den Vertrag gemäß Absatz 2 Z 1 oder 3,
  ist die Kündigung sofort wirksam.“
* **§ 32 Abs 2 VZKG** (Auszug): „[…] 1. einen Verbraucher entgegen § 22 beim Zugang zu einem
  Zahlungskonto mit grundlegenden Funktionen aus einem der in § 22 aufgezählten Gründen diskriminiert;
  2. einem Verbraucher entgegen § 23 Abs. 1, 2, 4 und 5 die Eröffnung oder Nutzung eines
  Zahlungskontos mit grundlegenden Funktionen ohne Vorliegen eines in § 24 Abs. 1 angeführten Grundes
  verweigert […]; 3. einem Verbraucher im Zusammenhang mit einem Zahlungskonto mit grundlegenden
  Funktionen höhere Entgelte verrechnet, als sie nach § 26 Abs. 1 und den vom Bundesminister für
  Arbeit, Soziales und Konsumentenschutz gemäß § 26 Abs. 2 und 3 Z 2 erlassenen Verordnungen zulässig
  sind; 4. einen Rahmenvertrag über den Zugang zu einem Zahlungskonto mit grundlegenden Funktionen
  kündigt, ohne dass einer der in § 27 Abs. 2 genannten Gründe vorliegt; 5. dem Verbraucher nach der
  Ablehnung eines Antrags auf ein Zahlungskonto mit grundlegenden Funktionen nicht die nach § 24 Abs. 3
  vorgesehenen Informationen oder nach der Kündigung eines Rahmenvertrags mit grundlegenden Funktionen
  nicht die nach den § 27 Abs. 4 vorgesehenen Informationen erteilt; 6. Verbrauchern nicht die nach
  § 28 Abs. 1 bis 3 vorgeschriebenen Informationen über Zahlungskonten mit grundlegenden Funktionen zur
  Verfügung stellt, oder 7. die durch Verordnung gemäß § 29 Abs. 8 festgelegten Daten nicht meldet […]
  begeht eine Verwaltungsübertretung und ist von der FMA in den Fällen nach den Z 1, 2 und 4 mit einer
  Geldstrafe von bis zu 30 000 Euro, im Fall der Z 3 mit einer Geldstrafe von bis zu 10 000 Euro und in
  den Fällen nach den Z 5 bis 7 mit einer Geldstrafe von bis zu 5 000 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VZKG §23" --gericht Justiz` (OGH): ein Rechtssatz, **RS0132480**
(9 Ob 76/18v, 24. 1. 2019, ECLI:AT:OGH0002:2019:RS0132480, Normen VZKG § 23, § 24). Im Wortlaut: »[…]
ein Kreditinstitut den Antrag auf ein Zahlungskonto mit grundlegenden Funktionen („Basiskonto“) nicht
ablehnen darf, wenn der Verbraucher bei seinem bestehenden Konto nicht sämtliche im § 25 Abs 1 VZKG
genannten Dienste nutzen kann. Eine Nutzungsmöglichkeit besteht etwa dann nicht, wenn das Konto wegen
einer Insolvenzeröffnung, wegen Pfändung eines Gläubigers oder aufgrund kontokorrentmäßiger
Verrechnung oder Aufrechnung durch das kontoführende Kreditinstitut blockiert ist […]«. Das
bestätigt den Wortlaut von § 24 Abs 1 Z 1 („und er die in § 25 Abs. 1 genannten Dienste nutzen
kann“) und nennt Beispiele für fehlende Nutzbarkeit; das Modell setzt die Nutzbarkeit als Parameter
(`Lage.kontoErlaubtAlleDienste`). Zu § 27 liefert die Abfrage (`VZKG §27`, Justiz) keinen Treffer.

Zum Umfang der Obergrenzen: **RS0132481** (OGH 9 Ob 76/18v, 24. 1. 2019, ECLI:AT:OGH0002:2019:RS0132481):
RS0132481 »Die in § 26 Abs 1 und 2 VZKG festgelegten Obergrenzen sind grundsätzlich für alle Entgelte maßgeblich, die unter den weiten Entgeltbegriff des § 2 Z 15 VZKG fallen.« Die Beträge decken also nicht nur die Dienste des § 25 Abs 1 ab, sondern auch die Nebenpflichten nach dem ZaDiG 2018; der Jahresbetrag, den `entgeltZulaessig` prüft, ist entsprechend zu verstehen.

Zu § 26 (Issue #57, teilweise): OGH 9 Ob 76/18v, 24. 1. 2019 (`JJT_20190124_OGH0002_0090OB00076_18V0000_000`)
und OLG Wien 129 R 21/18h, 19. 4. 2018 (`JJT_20180419_OLG0009_12900R00021_18H0000_000`, Rechtssatz
`JJR_20180419_OLG0009_12900R00021_18H0000_001`) behandeln Basiskonto-Klauseln gegen die Obergrenze des § 26 Abs 1. Der OGH rechnet mit dem im Vertrag vereinbarten »jährliches Pauschalentgelt von 80 EUR«
(Sachverhalt aus 2018, also vor der ersten Änderung nach Abs 3 mit 1. 1. 2019); einen valorisierten
Betrag nennt keine Entscheidung. Volltextsuche in `Justiz`, `Vfgh`, `Vwgh`, `Lvwg` (Suchworte ‚Basiskonto‘,
‚VZKG 26‘, ‚Zahlungskonto grundlegenden Funktionen Entgelt‘) und `Bvwg` (Treffer ohne Bezug zu § 26 Abs 3):
kein Betrag nach Abs 3.

## Befunde

* **Gesperrtes Altkonto ist kein Ablehnungsgrund (`gesperrtes_konto_kein_ablehnungsgrund`):** Wer
  ein Konto hat, das die Dienste des § 25 Abs 1 nicht ermöglicht (RS0132480: etwa wegen Pfändung oder
  Insolvenz), darf nicht nach § 24 Abs 1 Z 1 abgelehnt werden; ohne anderen Grund muss das Kreditinstitut
  eröffnen (`ohne_ablehnungsgrund_muss_eroeffnet_werden`).
* **Entgeltgrenze (`schutzbeduerftig_nie_teurer`):** Für schutzbedürftige Verbraucher ist die Grenze nie
  höher als für andere (Voraussetzung: die Grenze für Schutzbedürftige liegt nicht über der allgemeinen,
  im Gesetz 40 gegen 80 Euro). Zulässig ist im Modell ein Jahresentgelt bis zur Grenze, bei der Grenze
  selbst noch (`entgelt_an_der_grenze_zulaessig`).
* **Kündigung (`sofort_nur_bei_z1_z3`):** Sofort wirksam ist die Kündigung nur aus § 27 Abs 2 Z 1 oder
  Z 3; jede andere zulässige Kündigung braucht zwei Monate Vorlauf; ohne Grund gibt es keine Kündigung
  (`ohne_grund_keine_kuendigung`).

**Annahmen:** Fristen in Geschäftstagen und Monaten sind ganze Zahlen; die Zahl der Geschäftstage
liefert der Aufrufer. „Mehr als 24 aufeinanderfolgende Monate“ (§ 27 Abs 2 Z 2) rechnet `zahlungsvorgangGrund` aus Daten; die
Spanne zwischen den beiden Zählweisen ist offen. Die Beträge sind Parameter (`Obergrenzen`); die Vorgabe `gesetzlich` enthält
**nur die Beträge des Gesetzestextes (80 und 40 Euro)**.

**Issue #57, teilweise (Stand 9. 12. 2026): Valorisierung nach § 26 Abs 3.** Der Wortlaut von § 26 Abs 3 ist
in allen Fassungen gleich und nicht an eine Verordnung geknüpft: Die Beträge „ändern sich erstmals mit 1.
Jänner 2019 und dann im Abstand von zwei Jahren“ nach dem VPI 2015 (August des Vorjahres gegenüber August 2016),
„kaufmännisch auf ganze Cent zu runden“ und „vom Bundesminister […] im Bundesgesetzblatt kundzumachen“.
Die Erläuterungen zur Regierungsvorlage (1059 BlgNR XXV. GP, Zu § 26 Abs 3,
https://www.parlament.gv.at/dokument/XXV/I/1059/fnameorig_517408.html) begründen den VPI 2015 und sagen: ‚Die gemäß Abs. 3
geänderten Obergrenzen sind nicht nur für ab dem Zeitpunkt der Änderung neu abgeschlossene Rahmenverträge […]
relevant‘; sie sprechen von einer ‚Änderung‘ der Obergrenzen, nicht von einer Verordnung. Eine Kundmachung der neuen Beträge ist im
Bundesgesetzblatt nicht auffindbar: Abfragen der Applikation `BgblAuth` (Suchworte ‚VZKG‘,
‚Verbraucherzahlungskontogesetz‘, ‚Entgeltobergrenze‘, ‚Basiskonto‘, ‚Zahlungskonto grundlegenden‘,
‚schutzbedürftige Verbraucher Zahlungskonto‘) liefern zu § 26 nur BGBl. I Nr. 35/2016 (Stammfassung), BGBl. I
Nr. 72/2018 (Aufhebung des § 4a durch den VfGH), BGBl. II Nr. 60/2018 (Verbraucherzahlungskonto-Diensteverordnung),
BGBl. II Nr. 255/2016 (Verordnung nach § 26 Abs 2) und Gesetze, die das VZKG nur am Rande ändern oder nennen (Bundesfinanzgesetze,
ZaDiG 2018, FM-GwG, Sanktionengesetz 2024, VKrG 2026); keine Kundmachung der Beträge nach Abs 3. Ob die Änderung
kraft Gesetzes eintritt oder erst mit der Kundmachung, ist ohne Rechtsprechung nicht entschieden; das Modell
setzt in diesem Modul daher **keine** Beträge an. `valorisiere` bildet nur die Rechenregel des Abs 3 ab (Indexzahlen als
Parameter). Die Beträge, die Finanzmarktaufsicht (83,45 Euro) und Sozialministerium (83,45 und 41,73 Euro) nennen, und die
Rechnung aus den veröffentlichten Indexzahlen stehen getrennt in `VZKG/Valorisierung.lean` (Stand 23. 12. 2026);
welche Beträge gelten, bleibt offen.

**Verordnung nach § 26 Abs 2 (Korrektur):** Sie liegt vor, nämlich BGBl. II Nr. 255/2016 (in Kraft seit
18. 9. 2016, bis 9. 12. 2026 unverändert). `Schutzgruppen.schutzbeduerftig` bildet ihre 13 Gruppen als Bool-Parameter ab; die
Voraussetzungen der einzelnen Gruppen (etwa Richtsatz nach § 293 ASVG) prüft das Modell nicht.

## Nicht modelliert

* Die Voraussetzungen der Gruppen in § 1 der Verordnung (BGBl. II Nr. 255/2016; Höhe der Pension oder Lehrlingsentschädigung gegenüber dem
  Richtsatz, Dauer des Schuldenregulierungsverfahrens usw.), Rückwirkung der Grenzen auf bestehende Verträge
  (Erläuterungen zu § 26 Abs 3: Anpassung nur nach ZaDiG und Zivilrecht).
* § 22 (Nichtdiskriminierung), § 23 Abs 3 (kein Kopplungszwang), Abs 6 und 7 (Identitätsnachweis,
  Geldwäsche- und Sanktionspflichten), § 24 Abs 2 und 3 (ehrenwörtliche Erklärung, Begründung der
  Ablehnung und Rechtsbehelfe), § 25 Abs 1 bis 4 und 6 (Leistungsumfang, Kreditkarten-Ausnahme).
* Der Begriff „Verbraucher“ nach § 2 Z 1 VZKG („jede natürliche Person, die zu Zwecken handelt, die
  nicht ihrer gewerblichen oder beruflichen Tätigkeit zugerechnet werden können“) und „rechtmäßiger
  Aufenthalt“ nach § 2 Z 2 sind Bool-Parameter; der Verbraucherbegriff des KSchG ist ein anderer und
  wird nur für § 27 Abs 2 Z 7 verwendet, wo das Gesetz selbst auf KSchG § 1 verweist.
* § 27 Abs 1 (Rahmenvertrag nach ZaDiG 2018), Abs 3 Halbsatz „es sei denn“ (nationale Sicherheit),
  Abs 4 (Hinweis auf FMA-Beschwerde), § 28 bis § 31 (Information, FMA), Zahlungskonto-Pfändungsschutz
  nach EO (keine Verbindung im Modell), Abwägung bei mehreren gleichzeitigen Kündigungsgründen (das
  Modell nimmt den angegebenen Grund), „wiederholt“ in § 27 Abs 2 Z 7 (hier: mindestens zweimal, eine
  Annahme), Verwaltungsstrafverfahren, Verjährung (§ 32 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 27, 32 VZKG, OGH RS0132480 | `gesperrtes_konto_kein_ablehnungsgrund`, `ohne_ablehnungsgrund_muss_eroeffnet_werden`, `schutzbeduerftig_nie_teurer`, `sofort_nur_bei_z1_z3`

namespace AustrianLawLean.VZKG.Basiskonto

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer hat das Recht, und wann darf abgelehnt werden (§§ 23, 24) -/

/-- Die antragstellende Person mit den Merkmalen der § 2 Z 1 und 2, § 23 Abs 1 und 2 VZKG. -/
structure Antragsteller where
  /-- § 2 Z 1: natürliche Person, die nicht zu Zwecken ihrer gewerblichen oder beruflichen Tätigkeit
      handelt. -/
  verbraucher : Bool := true
  /-- § 23 Abs 1, § 2 Z 2: rechtmäßiger Aufenthalt in der Europäischen Union. -/
  rechtmaessigerAufenthaltEU : Bool := true
  /-- § 23 Abs 2: Verbraucher ohne festen Wohnsitz. -/
  ohneFestenWohnsitz : Bool := false
  /-- § 23 Abs 2: Asylwerber im Sinne des § 2 Abs 1 Z 14 AsylG 2005. -/
  asylwerber : Bool := false
  /-- § 23 Abs 2: ohne Aufenthaltsrecht, aber aus rechtlichen oder tatsächlichen Gründen nicht
      abschiebbar. -/
  nichtAbschiebbar : Bool := false
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 2: Der Verbraucher hat das Recht, wenn er rechtmäßig in der EU aufhältig ist, oder
    er ohne festen Wohnsitz, Asylwerber oder nicht abschiebbar ist. Der Wohnort spielt keine Rolle. -/
def berechtigt (a : Antragsteller) : Bool :=
  a.verbraucher &&
    (a.rechtmaessigerAufenthaltEU || a.ohneFestenWohnsitz || a.asylwerber || a.nichtAbschiebbar)

/-- Die Lage, auf die § 24 Abs 1 abstellt. -/
structure Lage where
  /-- § 24 Abs 1 Z 1: Inhaber eines Zahlungskontos bei einem in Österreich ansässigen Kreditinstitut. -/
  bestehendesKonto : Bool := false
  /-- § 24 Abs 1 Z 1: Er kann auf diesem Konto die in § 25 Abs 1 genannten Dienste nutzen (nicht, wenn
      es etwa durch Pfändung oder Insolvenz blockiert ist, RS0132480). -/
  kontoErlaubtAlleDienste : Bool := true
  /-- § 24 Abs 1 Z 1 Halbsatz 2: Der Verbraucher erklärt, von der Kündigung des Kontos benachrichtigt
      worden zu sein. -/
  kuendigungBenachrichtigt : Bool := false
  /-- § 24 Abs 1 Z 2: Anklage nach § 210 Abs 1 StPO oder nicht getilgte Verurteilung wegen einer
      vorsätzlichen Tat zum Nachteil des Kreditinstituts oder eines Mitarbeiters. -/
  strafverfahrenOderVerurteilung : Bool := false
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 1: bestehendes Konto mit allen Diensten, es sei denn, die Kündigung wurde
    mitgeteilt. -/
def grundZ1 (l : Lage) : Bool :=
  l.bestehendesKonto && l.kontoErlaubtAlleDienste && !l.kuendigungBenachrichtigt

/-- § 24 Abs 1 Z 2: Anklage oder nicht getilgte Verurteilung. -/
def grundZ2 (l : Lage) : Bool := l.strafverfahrenOderVerurteilung

/-- § 24 Abs 1: Es liegt einer der beiden Ablehnungsgründe vor. -/
def ablehnungsgrund (l : Lage) : Bool := grundZ1 l || grundZ2 l

/-- Ergebnis der Prüfung des Antrags. `keinRechtNachModell` heißt nur, dass § 23 Abs 1 und 2 nicht
    erfüllt sind, nicht, dass das Konto verweigert werden darf. -/
inductive Ergebnis where
  /-- § 23 Abs 4: Kein Ablehnungsgrund, das Kreditinstitut muss eröffnen. -/
  | mussEroeffnen
  /-- § 24 Abs 1: Ein Ablehnungsgrund liegt vor, das Kreditinstitut darf ablehnen. -/
  | darfAblehnen
  /-- § 23 Abs 1 und 2 sind nicht erfüllt: Dieses Recht besteht nicht, das Modell sagt nichts
      weiter. -/
  | keinRechtNachModell
  deriving DecidableEq, Repr

/-- § 23 Abs 1, 2 und 4 mit § 24 Abs 1: Zuerst das Recht, dann die Ablehnungsgründe. -/
def ergebnis (a : Antragsteller) (l : Lage) : Ergebnis :=
  if berechtigt a then (if ablehnungsgrund l then .darfAblehnen else .mussEroeffnen)
  else .keinRechtNachModell

/-- § 23 Abs 5: Entscheidung (Eröffnung oder Ablehnung) spätestens zehn Geschäftstage nach Eingang des
    vollständigen Antrags. „Unverzüglich“ ist nicht modelliert. -/
def entscheidungRechtzeitig (geschaeftstage : Nat) : Bool := decide (geschaeftstage ≤ 10)

/-- Beispiele: Alle drei Ausgänge werden erreicht. -/
example :
    ergebnis {} {} = .mussEroeffnen ∧
    ergebnis {} { bestehendesKonto := true } = .darfAblehnen ∧
    ergebnis { rechtmaessigerAufenthaltEU := false } {} = .keinRechtNachModell ∧
    ergebnis { rechtmaessigerAufenthaltEU := false, asylwerber := true } {} = .mussEroeffnen ∧
    ergebnis {} { strafverfahrenOderVerurteilung := true } = .darfAblehnen := by
  decide

/-- Beispiel: Wer sein Altkonto kündigen sieht und das erklärt, kann nicht nach Z 1 abgelehnt werden. -/
example : grundZ1 { bestehendesKonto := true, kuendigungBenachrichtigt := true } = false ∧
    grundZ1 { bestehendesKonto := true } = true := by decide

/-- Befund (RS0132480, bestätigt § 24 Abs 1 Z 1): Ein Konto, das die Dienste des § 25 Abs 1 nicht
    ermöglicht (etwa wegen Pfändung durch einen Gläubiger oder Insolvenzeröffnung), ist kein
    Ablehnungsgrund. -/
theorem gesperrtes_konto_kein_ablehnungsgrund (l : Lage) (h : l.kontoErlaubtAlleDienste = false) :
    grundZ1 l = false := by
  simp [grundZ1, h]

/-- Befund (§ 23 Abs 4): Wer berechtigt ist und bei dem kein Ablehnungsgrund vorliegt, bekommt das
    Konto: Ablehnen ist dann nicht erlaubt. -/
theorem ohne_ablehnungsgrund_muss_eroeffnet_werden (a : Antragsteller) (l : Lage)
    (hb : berechtigt a = true) (hg : ablehnungsgrund l = false) :
    ergebnis a l = .mussEroeffnen := by
  simp [ergebnis, hb, hg]

/-- Befund (§ 23 Abs 4): Darf das Kreditinstitut ablehnen, liegt Z 1 oder Z 2 vor. -/
theorem darf_ablehnen_nur_mit_grund (a : Antragsteller) (l : Lage)
    (h : ergebnis a l = .darfAblehnen) : grundZ1 l = true ∨ grundZ2 l = true := by
  unfold ergebnis at h
  by_cases hb : berechtigt a = true
  · by_cases hg : ablehnungsgrund l = true
    · unfold ablehnungsgrund at hg
      simpa using hg
    · simp [hb, hg] at h
  · simp [hb] at h

/-- Frist des § 23 Abs 5: Wer rechtzeitig ist, ist es bei weniger Geschäftstagen erst recht. -/
theorem rechtzeitig_monoton (n m : Nat) (h : entscheidungRechtzeitig n = true) (hm : m ≤ n) :
    entscheidungRechtzeitig m = true := by
  simp only [entscheidungRechtzeitig, decide_eq_true_eq] at h ⊢
  omega

example : entscheidungRechtzeitig 10 = true ∧ entscheidungRechtzeitig 11 = false := by decide

/-! ## Entgelte (§ 26) und Überziehung (§ 25 Abs 5) -/

/-- Jahresobergrenzen des § 26 in Cent. -/
structure Obergrenzen where
  /-- § 26 Abs 1 (Gesetzestext: 80 Euro). -/
  normalCent : Nat
  /-- § 26 Abs 2 (Gesetzestext: 40 Euro) für Gruppen schutzbedürftiger Verbraucher. -/
  schutzbeduerftigCent : Nat
  deriving DecidableEq, Repr

/-- Die Beträge des Gesetzestextes (§ 26 Abs 1 und 2): 8000 und 4000 Cent. Eine Valorisierung nach
    § 26 Abs 3 ist hier nicht berücksichtigt (siehe Dateikopf); dafür gibt es `Obergrenzen`. -/
def gesetzlich : Obergrenzen := { normalCent := 8000, schutzbeduerftigCent := 4000 }

/-- § 26 Abs 1 und 2: Die für den Verbraucher geltende Jahresobergrenze. -/
def grenze (g : Obergrenzen) (schutzbeduerftig : Bool) : Nat :=
  if schutzbeduerftig then g.schutzbeduerftigCent else g.normalCent

/-- § 26 Abs 1 und 2: Das vereinbarte Jahresentgelt für die Dienste des § 25 Abs 1 überschreitet die
    Grenze nicht. -/
def entgeltZulaessig (g : Obergrenzen) (schutzbeduerftig : Bool) (jahresentgeltCent : Nat) : Bool :=
  decide (jahresentgeltCent ≤ grenze g schutzbeduerftig)

/-- § 25 Abs 5: Höchstbetrag einer Überziehungs- oder Überschreitungsmöglichkeit: nur soweit die
    geschuldeten Entgelte nicht durch Guthaben gedeckt sind. -/
def hoechstUeberziehungCent (geschuldeteEntgelteCent guthabenCent : Nat) : Nat :=
  geschuldeteEntgelteCent - guthabenCent

/-- Beispiele: 79,99, 80 und 80,01 Euro nach dem Gesetzestext, für Schutzbedürftige 40 Euro. -/
example :
    entgeltZulaessig gesetzlich false 7999 = true ∧
    entgeltZulaessig gesetzlich false 8000 = true ∧
    entgeltZulaessig gesetzlich false 8001 = false ∧
    entgeltZulaessig gesetzlich true 4000 = true ∧
    entgeltZulaessig gesetzlich true 4001 = false := by
  decide

/-- Befund: Mit den Beträgen des Gesetzestextes ist die Obergrenze für Schutzbedürftige die Hälfte. -/
theorem gesetzlich_schutzbeduerftig_haelfte :
    2 * gesetzlich.schutzbeduerftigCent = gesetzlich.normalCent := by decide

/-- § 26 Abs 3 Satz 2: Der neue Betrag ist der alte Betrag mal Indexzahl des Augusts des Vorjahres durch
    Indexzahl August 2016 („in dem Ausmaß, in dem sich die […] Indexzahl […] geändert hat“), kaufmännisch
    auf ganze Cent gerundet (Halbe nach oben). Die Indexzahlen sind Parameter; veröffentlichte Werte setzt
    `VZKG/Valorisierung.lean` ein (Issue #57). `indexAlt = 0` ergibt 0 und ist
    nicht sinnvoll. -/
def valorisiere (betragCent indexNeu indexAlt : Nat) : Nat :=
  (betragCent * indexNeu * 2 + indexAlt) / (2 * indexAlt)

/-- § 26 Abs 3: Die Beträge beider Absätze ändern sich im selben Verhältnis. -/
def valorisiert (g : Obergrenzen) (indexNeu indexAlt : Nat) : Obergrenzen :=
  { normalCent := valorisiere g.normalCent indexNeu indexAlt
    schutzbeduerftigCent := valorisiere g.schutzbeduerftigCent indexNeu indexAlt }

/-- Beispiel mit erfundenen Indexzahlen (nicht der VPI): 104 gegen 100 ergibt 83,20 und 41,60 Euro, gleiche
    Indexzahlen lassen 80 und 40 Euro. Rundung an der Grenze: 101 Cent mal 3/2 sind 151,5, also 152; 100 Cent
    mal 3/2 sind genau 150; 101 Cent mal 149/100 sind 150,49, also 150. -/
example :
    valorisiert gesetzlich 104 100 = { normalCent := 8320, schutzbeduerftigCent := 4160 } ∧
    valorisiert gesetzlich 100 100 = gesetzlich ∧
    valorisiere 101 3 2 = 152 ∧ valorisiere 100 3 2 = 150 ∧ valorisiere 101 149 100 = 150 := by
  decide

/-- Befund (§ 26 Abs 3): Bleibt der Index gegenüber August 2016 gleich (und ist er nicht 0), ändert sich
    kein Betrag. -/
theorem valorisiere_gleich (b a : Nat) (h : 0 < a) : valorisiere b a a = b := by
  unfold valorisiere
  apply Nat.div_eq_of_lt_le
  · calc b * (2 * a) = b * a * 2 := by rw [Nat.mul_comm 2 a, Nat.mul_assoc]
      _ ≤ b * a * 2 + a := Nat.le_add_right _ _
  · calc b * a * 2 + a < b * a * 2 + 2 * a := by omega
      _ = (b + 1) * (2 * a) := by
        rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm 2 a, ← Nat.mul_assoc, Nat.mul_comm b a, Nat.mul_assoc]

/-- § 1 Z 1 bis 13 der Verordnung BGBl. II Nr. 255/2016: die Gruppen besonders schutzbedürftiger Verbraucher nach
    § 26 Abs 2 VZKG. Jedes Feld heißt, dass der Verbraucher zu dieser Gruppe gehört (die Voraussetzungen
    der Gruppe stellt der Aufrufer fest). -/
structure Schutzgruppen where
  /-- Z 1: Leistung nach den Sozialhilfe- oder Mindestsicherungsgesetzen der Länder. -/
  mindestsicherung : Bool := false
  /-- Z 2: Pension mit Anspruch auf Ausgleichszulage (§ 292 ASVG). -/
  ausgleichszulage : Bool := false
  /-- Z 3: Pension höchstens in Höhe des Richtsatzes (§ 293 ASVG). -/
  pensionBisRichtsatz : Bool := false
  /-- Z 4: Arbeitslosengeld oder Notstandshilfe höchstens in Höhe des Richtsatzes. -/
  arbeitslosBisRichtsatz : Bool := false
  /-- Z 5: Schuldenregulierungsverfahren eröffnet, bis zum Ende der Zahlungsfrist oder des
      Abschöpfungsverfahrens. -/
  schuldenregulierung : Bool := false
  /-- Z 6: Studierende mit Studienbeihilfe nach dem StudFG. -/
  studienbeihilfe : Bool := false
  /-- Z 7: Lehrlinge mit Lehrlingsentschädigung höchstens in Höhe des Richtsatzes. -/
  lehrling : Bool := false
  /-- Z 8: von der Rundfunkgebühr befreit (§ 3 Abs 5 RGG). -/
  rundfunkbefreit : Bool := false
  /-- Z 9: Zuschussleistung zum Fernsprechentgelt (FeZG). -/
  fernsprechzuschuss : Bool := false
  /-- Z 10: obdachlos im Sinne des § 1 Abs 9 MeldeG. -/
  obdachlos : Bool := false
  /-- Z 11: Asylwerber im Sinne des § 2 Abs 1 Z 14 AsylG 2005. -/
  asylwerber : Bool := false
  /-- Z 12: Fremde, deren Aufenthalt nach § 46a FPG geduldet ist. -/
  geduldet : Bool := false
  /-- Z 13: entsprechender Status oder entsprechende Leistung in einem anderen Mitgliedstaat. -/
  andererMitgliedstaat : Bool := false
  deriving DecidableEq, Repr

/-- § 1 der Verordnung BGBl. II Nr. 255/2016: Der Verbraucher gehört zu mindestens einer der 13 Gruppen. Das Ergebnis `false` heißt nur,
    dass keine Gruppe angegeben ist; die Grenze ist dann die allgemeine nach § 26 Abs 1. -/
def Schutzgruppen.schutzbeduerftig (s : Schutzgruppen) : Bool :=
  s.mindestsicherung || s.ausgleichszulage || s.pensionBisRichtsatz || s.arbeitslosBisRichtsatz ||
    s.schuldenregulierung || s.studienbeihilfe || s.lehrling || s.rundfunkbefreit ||
    s.fernsprechzuschuss || s.obdachlos || s.asylwerber || s.geduldet || s.andererMitgliedstaat

/-- Beispiel: Eine Person mit Ausgleichszulage hat die Grenze für Schutzbedürftige (4000 Cent), eine ohne
    Gruppe die allgemeine (8000 Cent), jeweils nach den Beträgen des Gesetzestextes. -/
example :
    grenze gesetzlich ({ ausgleichszulage := true } : Schutzgruppen).schutzbeduerftig = 4000 ∧
    grenze gesetzlich ({} : Schutzgruppen).schutzbeduerftig = 8000 := by
  decide

/-- Befund: Ist die Grenze für Schutzbedürftige nicht höher als die allgemeine (im Gesetz: 40 gegen
    80 Euro), dann ist ein für Schutzbedürftige zulässiges Entgelt auch für alle anderen zulässig. -/
theorem schutzbeduerftig_nie_teurer (g : Obergrenzen) (h : g.schutzbeduerftigCent ≤ g.normalCent)
    (e : Nat) (hz : entgeltZulaessig g true e = true) : entgeltZulaessig g false e = true := by
  simp only [entgeltZulaessig, grenze, decide_eq_true_eq, ite_true, Bool.false_eq_true,
    ite_false] at hz ⊢
  omega

/-- Befund: Ein Entgelt genau an der Grenze ist noch zulässig (§ 26 Abs 1: „nicht überschreiten“). -/
theorem entgelt_an_der_grenze_zulaessig (g : Obergrenzen) (s : Bool) :
    entgeltZulaessig g s (grenze g s) = true := by
  simp [entgeltZulaessig]

/-- Befund (§ 25 Abs 5): Deckt das Guthaben die Entgelte, ist keine Überziehung zulässig. -/
theorem keine_ueberziehung_bei_deckung (e g : Nat) (h : e ≤ g) : hoechstUeberziehungCent e g = 0 := by
  simp only [hoechstUeberziehungCent]
  omega

example : hoechstUeberziehungCent 5000 2000 = 3000 ∧ hoechstUeberziehungCent 5000 9000 = 0 := by
  decide

/-! ## Kündigung durch das Kreditinstitut (§ 27) -/

/-- Die Kündigungsgründe des § 27 Abs 2 in der Reihenfolge des Gesetzes. -/
inductive Grund where
  /-- Z 1: absichtlich für nicht rechtmäßige Zwecke genutzt. -/
  | rechtswidrigeNutzung
  /-- Z 2: in mehr als 24 aufeinanderfolgenden Monaten kein Zahlungsvorgang. -/
  | keinZahlungsvorgang
  /-- Z 3: unrichtige Angaben, bei richtigen Angaben wäre das Recht verwehrt worden. -/
  | unrichtigeAngaben
  /-- Z 4: in der Europäischen Union kein rechtmäßiger Aufenthalt mehr. -/
  | keinAufenthaltMehr
  /-- Z 5: zweites Konto bei einem österreichischen Kreditinstitut mit allen Diensten. -/
  | zweitesKonto
  /-- Z 6: Anklage nach § 210 Abs 1 StPO wegen vorsätzlicher Tat zum Nachteil des Kreditinstituts. -/
  | anklage
  /-- Z 7: wiederholt für unternehmerische Tätigkeit genutzt. -/
  | unternehmerischeNutzung
  /-- Z 8: eine allen Inhabern angebotene Änderung des Rahmenvertrags abgelehnt. -/
  | aenderungAbgelehnt
  deriving DecidableEq, Repr

/-- § 27 Abs 2 Z 2: „mehr als 24 aufeinanderfolgenden Monaten“ ohne Zahlungsvorgang, gerechnet vom letzten Zahlungsvorgang
    `letzterVorgang` bis zum Tag der Kündigung. Der Satz sagt nicht, ob Kalendermonate oder Monatsfristen ab dem Tag des
    letzten Vorgangs gemeint sind: `nein` bis zum Ablauf des 24. Monatstags, `ja`, sobald 25 volle Kalendermonate nach dem
    Monat des letzten Vorgangs vorbei sind (dann nach beiden Lesarten), dazwischen `offen`. Ein Zeitraum: ein freier Tag
    verschiebt nichts. -/
def zahlungsvorgangGrund (letzterVorgang kuendigung : Datum) : Wertung :=
  if Datum.le kuendigung (Datum.plusMonate letzterVorgang 24) then .nein
  else if Datum.le (Datum.plusMonate ⟨letzterVorgang.jahr, letzterVorgang.monat, 1⟩ 26) kuendigung then .ja
  else .offen

/-- § 27 Abs 2 Z 2: Grenztage. Letzter Vorgang am 15. 3. 2027: am 15. 3. 2029 noch nicht „mehr als 24“ Monate, vom 16. 3.
    bis 30. 4. 2029 offen, ab dem 1. 5. 2029 (ein Feiertag; er verschiebt nichts) ja. -/
theorem zahlungsvorgang_grenzen :
    zahlungsvorgangGrund ⟨2027, 3, 15⟩ ⟨2029, 3, 15⟩ = .nein ∧ zahlungsvorgangGrund ⟨2027, 3, 15⟩ ⟨2029, 3, 16⟩ = .offen ∧
    zahlungsvorgangGrund ⟨2027, 3, 15⟩ ⟨2029, 4, 30⟩ = .offen ∧ zahlungsvorgangGrund ⟨2027, 3, 15⟩ ⟨2029, 5, 1⟩ = .ja := by
  decide +kernel

/-- § 27 Abs 2 Z 7 mit KSchG § 1: Jedes Geschäft, das über das Konto läuft, wird als Geschäft einer
    `Partei` (der Kontoinhaber) beschrieben; unternehmerisch ist es, wenn die Partei dabei nach KSchG § 1
    Unternehmer ist. Gezählt werden die unternehmerischen Nutzungen. -/
def unternehmerischeNutzungen (nutzungen : List KSchG.Geltungsbereich.Partei) : Nat :=
  (nutzungen.filter KSchG.Geltungsbereich.istUnternehmer).length

/-- § 27 Abs 2 Z 7: „wiederholt“, im Modell mindestens zweimal (Annahme). -/
def wiederholtUnternehmerisch (nutzungen : List KSchG.Geltungsbereich.Partei) : Bool :=
  decide (2 ≤ unternehmerischeNutzungen nutzungen)

/-- § 27 Abs 3: Vorlauf in Monaten. Aus Z 1 und Z 3 ist die Kündigung sofort wirksam (0 Monate), aus
    allen übrigen Gründen mindestens zwei Monate nach der Unterrichtung. -/
def Grund.vorlaufMonate : Grund → Nat
  | .rechtswidrigeNutzung => 0
  | .unrichtigeAngaben => 0
  | _ => 2

/-- § 27 Abs 2 und 3: Frühester Zeitpunkt (Monat), zu dem die Kündigung wirksam wird, wenn sie im
    Monat `zugang` ausgesprochen wird. `none` heißt: Es liegt kein Kündigungsgrund vor, die Kündigung
    ist nicht zulässig. -/
def wirksamAb (grund : Option Grund) (zugang : Nat) : Option Nat :=
  grund.map fun g => zugang + g.vorlaufMonate

/-- Beispiele: Alle Ausgänge: ohne Grund keine Kündigung, aus Z 1 sofort, aus Z 2 nach zwei Monaten. -/
example :
    wirksamAb none 5 = none ∧
    wirksamAb (some .rechtswidrigeNutzung) 5 = some 5 ∧
    wirksamAb (some .keinZahlungsvorgang) 5 = some 7 := by
  decide

/-- Beispiel: Zwei Geschäfte als Unternehmer sind „wiederholt“, eines nicht. -/
example :
    wiederholtUnternehmerisch
      [{ dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true },
       { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }] = true ∧
    wiederholtUnternehmerisch
      [{ dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }, {}] = false := by
  decide

/-- Befund (§ 27 Abs 3): Sofort wirksam ist die Kündigung nur aus Z 1 und Z 3. -/
theorem sofort_nur_bei_z1_z3 (g : Grund) :
    g.vorlaufMonate = 0 ↔ (g = .rechtswidrigeNutzung ∨ g = .unrichtigeAngaben) := by
  cases g <;> simp [Grund.vorlaufMonate]

/-- Befund (§ 27 Abs 3): Es gibt nur zwei Vorläufe, sofort oder zwei Monate. -/
theorem vorlauf_null_oder_zwei (g : Grund) : g.vorlaufMonate = 0 ∨ g.vorlaufMonate = 2 := by
  cases g <;> simp [Grund.vorlaufMonate]

/-- Befund (§ 27 Abs 2): Ohne Kündigungsgrund gibt es keinen Zeitpunkt, zu dem die Kündigung wirksam
    wird. -/
theorem ohne_grund_keine_kuendigung (zugang : Nat) : wirksamAb none zugang = none := rfl

/-- Befund: Eine zulässige Kündigung wird nie vor dem Zugang wirksam. -/
theorem wirksam_nie_vor_zugang (g : Grund) (zugang : Nat) :
    ∃ t, wirksamAb (some g) zugang = some t ∧ zugang ≤ t := by
  refine ⟨zugang + g.vorlaufMonate, rfl, ?_⟩
  omega

/-! ## Strafrahmen (§ 32 Abs 2) -/

/-- Die Verstöße von Kreditinstituten nach § 32 Abs 2 Z 1 bis 7 VZKG. -/
inductive Verstoss where
  /-- Z 1: Diskriminierung beim Zugang (§ 22). -/
  | diskriminierung
  /-- Z 2: Eröffnung oder Nutzung ohne Ablehnungsgrund verweigert oder Zugang vom Erwerb zusätzlicher
      Dienste abhängig gemacht (§ 23). -/
  | verweigerung
  /-- Z 3: höhere Entgelte als nach § 26 zulässig. -/
  | ueberhoehtesEntgelt
  /-- Z 4: Kündigung ohne Grund nach § 27 Abs 2. -/
  | kuendigungOhneGrund
  /-- Z 5: Informationen nach Ablehnung (§ 24 Abs 3) oder Kündigung (§ 27 Abs 4) nicht erteilt. -/
  | informationNachAblehnungOderKuendigung
  /-- Z 6: Informationen nach § 28 Abs 1 bis 3 nicht zur Verfügung gestellt. -/
  | informationNachParagraph28
  /-- Z 7: Meldungen nach der Verordnung gemäß § 29 Abs 8 unterlassen. -/
  | meldung
  deriving DecidableEq, Repr

/-- § 32 Abs 2: Höchststrafe der FMA in Cent (30 000, 10 000 oder 5 000 Euro). -/
def Verstoss.hoechststrafeCent : Verstoss → Nat
  | .diskriminierung => 3000000
  | .verweigerung => 3000000
  | .kuendigungOhneGrund => 3000000
  | .ueberhoehtesEntgelt => 1000000
  | .informationNachAblehnungOderKuendigung => 500000
  | .informationNachParagraph28 => 500000
  | .meldung => 500000

/-- Befund: Die schwersten Verstöße (Diskriminierung, Verweigerung, Kündigung ohne Grund) haben dieselbe
    Höchststrafe; das überhöhte Entgelt höchstens ein Drittel davon. -/
theorem entgeltverstoss_milder_als_verweigerung :
    Verstoss.ueberhoehtesEntgelt.hoechststrafeCent < Verstoss.verweigerung.hoechststrafeCent ∧
    3 * Verstoss.ueberhoehtesEntgelt.hoechststrafeCent = Verstoss.verweigerung.hoechststrafeCent := by
  decide

/-- Befund: Keine Strafe übersteigt 30 000 Euro. -/
theorem strafe_hoechstens_30000 (v : Verstoss) : v.hoechststrafeCent ≤ 3000000 := by
  cases v <;> simp [Verstoss.hoechststrafeCent]

end AustrianLawLean.VZKG.Basiskonto
