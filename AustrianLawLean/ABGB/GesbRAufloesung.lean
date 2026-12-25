import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.OGAufloesung

/-!
# Gesellschaft bürgerlichen Rechts: Auflösung, Kündigung, Ausschluss, Fortsetzung (§§ 1208 bis 1216 ABGB ohne § 1212)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`):
§ 1208 (`NOR40165254`, „Auflösungsgründe“, unter der Überschrift „6. Abschnitt Auflösung“), § 1209 (`NOR40181494`, „Kündigung durch einen Gesellschafter“),
§ 1211 (`NOR40165257`, „Gesellschaft auf Lebenszeit, Befristung“), § 1213 (`NOR40165259`, „Ausschluss statt Auflösung“), § 1214 (`NOR40233201`, „Fortsetzungsbeschluss“),
§ 1215 (`NOR40165261`, „Übergang des Gesellschaftsvermögens“), § 1216 (`NOR40165262`, „Bekanntgabe der Auflösung der Außengesellschaft“). § 1210 („Auflösung durch gerichtliche Entscheidung“, `NOR40165256`)
hat denselben Wortlaut wie § 133 UGB; das Modul rechnet ihn mit den Funktionen aus `UGB.OGAufloesung` (für den Vereinsausschluss siehe `VerG.Mitgliedschaft`). Zur Liquidation (§§ 1216a bis 1216e) siehe `ABGB.GesbRLiquidation`, zur Abfindung des Ausgeschiedenen `ABGB.GesbRNachfolge`,
zur Innengesellschaft `ABGB.Gesellschaft`.

Zitate:
* **§ 1208 ABGB:** „Die Gesellschaft wird aufgelöst: 1. durch den Ablauf der Zeit, für die sie eingegangen ist; 2. durch Beschluss der Gesellschafter; 3. durch die rechtskräftige Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters, durch die Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren oder durch die rechtskräftige Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens; 4. durch Kündigung oder durch gerichtliche Entscheidung; 5. durch den Tod eines Gesellschafters, sofern sich aus dem Gesellschaftsvertrag nichts anderes ergibt.“
* **§ 1209 ABGB:** „(1) Die Kündigung der Gesellschaft durch einen Gesellschafter kann, wenn die Gesellschaft für unbestimmte Zeit eingegangen ist, nur für den Schluss eines Geschäftsjahres erfolgen; sie muss mindestens sechs Monate vor diesem Zeitpunkt stattfinden. (2) Eine Vereinbarung, durch die das Kündigungsrecht ausgeschlossen oder in anderer Weise als durch angemessene Verlängerung der Kündigungsfrist erschwert wird, ist nichtig. Dies gilt nicht für Innengesellschaften (§ 1176 Abs. 1).“
* **§ 1210 ABGB:** „(1) Aufgrund der Klage eines Gesellschafters kann die Auflösung der Gesellschaft vor dem Ablauf der für ihre Dauer bestimmten Zeit oder bei einer für unbestimmte Zeit eingegangenen Gesellschaft ohne Kündigung durch gerichtliche Entscheidung ausgesprochen werden, wenn ein wichtiger Grund vorliegt. (2) Ein solcher Grund ist insbesondere vorhanden, wenn ein anderer Gesellschafter eine ihm nach dem Gesellschaftsvertrag obliegende wesentliche Verpflichtung vorsätzlich oder aus grober Fahrlässigkeit verletzt oder wenn die Erfüllung einer solchen Verpflichtung unmöglich wird. (3) Eine Vereinbarung, durch die das Recht des Gesellschafters, die Auflösung der Gesellschaft zu verlangen, ausgeschlossen oder diesen Vorschriften zuwider beschränkt wird, ist nichtig.“
* **§ 1211 ABGB:** „Eine Gesellschaft, die für die Lebenszeit eines Gesellschafters eingegangen ist oder nach dem Ablauf der für ihre Dauer bestimmten Zeit stillschweigend fortgesetzt wird, steht im Sinn der §§ 1209 und 1210 einer für unbestimmte Zeit eingegangen Gesellschaft gleich.“
* **§ 1213 ABGB:** „(1) Tritt in der Person eines Gesellschafters ein Umstand ein, der nach § 1210 für jeden der übrigen Gesellschafter das Recht begründet, die Auflösung der Gesellschaft zu verlangen, so kann vom Gericht aufgrund einer Klage aller übrigen Gesellschafter anstatt der Auflösung der Ausschluss dieses Gesellschafters aus der Gesellschaft ausgesprochen werden. Der Ausschließungsklage steht nicht entgegen, dass nach dem Ausschluss nur ein Gesellschafter verbleibt. (2) Für die Auseinandersetzung zwischen den verbleibenden Gesellschaftern und dem ausgeschlossenen Gesellschafter ist die Vermögenslage der Gesellschaft in dem Zeitpunkt maßgeblich, in dem die Klage auf Ausschließung erhoben wird.“
* **§ 1214 ABGB:** „(1) Die Gesellschafter können bei Auflösung der Gesellschaft deren Fortsetzung beschließen. In den Fällen des § 1208 Z 3, 4 oder 5, der Kündigung der Gesellschaft nach § 339 Abs. 1 EO und der Auflösung der Gesellschaft durch das Gericht (§ 1210 Abs. 1) steht dieses Recht den übrigen Gesellschaftern zu. In diesen Fällen scheidet der Gesellschafter, in dessen Person der Auflösungsgrund eingetreten ist, infolge des Fortsetzungsbeschlusses aus der Gesellschaft aus. (2) Im Fall der Kündigung nach § 339 Abs. 1 EO scheidet der betreffende Gesellschafter mit dem Ende des Geschäftsjahres aus der Gesellschaft aus; in den übrigen Fällen mit dem Wirksamwerden des Beschlusses. (3) Im Fall der Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters ist Abs. 1 mit der Maßgabe anzuwenden, dass eine Erklärung gegenüber dem Masseverwalter zu erfolgen hat und der Schuldner mit dem Zeitpunkt der Konkurseröffnung als aus der Gesellschaft ausgeschieden gilt.“
* **§ 1215 ABGB:** „(1) Verbleibt nur noch ein Gesellschafter, so erlischt die Gesellschaft ohne Liquidation. Das Gesellschaftsvermögen geht im Weg der Gesamtrechtsnachfolge auf diesen über. Bücherliche Rechte sind nach den dafür geltenden Vorschriften zu übertragen. (2) Der ausscheidende Gesellschafter ist gemäß §§ 1203 und 1204 abzufinden.“
* **§ 1216 ABGB:** „Die Auflösung einer Außengesellschaft ist, soweit möglich, den Vertragspartnern, Gläubigern und Schuldnern mitzuteilen sowie auf verkehrsübliche Weise bekannt zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 1208 (2 Treffer, beide gelesen), § 1209 (0 Treffer), § 1211 (4 Treffer, alle gelesen), § 1213 (3 Treffer, alle gelesen), § 1214 (0 Treffer),
§ 1215 (39 Treffer, die ersten zehn gelesen), § 1216 (0 Treffer). Nicht abgefragt: die übrigen 29 Treffer zu § 1215, VwGH und VfGH.
* **Zur früheren Fassung des § 1215:** **OGH RS0114988** (`ECLI:AT:OGH0002:2001:RS0114988`, Norm im RIS als „ABGB §1215 aF“ geführt): »Die Wirkungen des Ausscheidens eines Gesellschafters – anders als die der Auflösung der Gesellschaft bürgerlichen Rechts – sind im Gesetz nicht geregelt.
  Die Auflösung einer Gesellschaft bürgerlichen Rechts führt, da eine Liquidation nicht vorgesehen ist, zunächst lediglich zu einer automatischen Umwandlung in eine Rechtsgemeinschaft im Sinne des 16. Hauptstücks des ABGB […]« Das beschreibt die alte Fassung; die heutigen
  §§ 1203, 1215 und 1216a bis 1216e regeln Ausscheiden und Liquidation ausdrücklich. Ebenso **RS0022091** (`ECLI:AT:OGH0002:1950:RS0022091`): »Es gibt keine Liquidation«; **RS0025942** (`ECLI:AT:OGH0002:1953:RS0025942`, § 1213 alt): Bei der Zweimanngesellschaft bedinge die
  Ausschließung die Auflösung ohne Liquidationsgesellschaft. Diese Rechtssätze stehen im RIS unter den Zählungen der früheren Fassung und werden nicht als Beleg für den heutigen Wortlaut verwendet; für § 1188 nennt OGH RS0131121 (`ECLI:AT:OGH0002:2016:RS0131121`) den 1. 1. 2015 als Zeitpunkt der neuen Fassung.
* **Keine Übernahme:** RS0022188 (Erben und Legatare nach § 139 HGB), **RS0026095** (`ECLI:AT:OGH0002:1961:RS0026095`: ein auf Lebenszeit und auch für die Erben geschlossener Gesellschaftsvertrag könne nicht einseitig willkürlich aufgekündigt werden), RS0026159, RS0025594, RS0025979, RS0022414,
  RS0025952 und die übrigen Rechtssätze zu § 1215 (Rückforderung nach Lebensgemeinschaft, Teilung, Gestaltungsrecht des Ausschlusses RS0022170, Bestandrechte, quoad sortem und quoad usum) betreffen die frühere Fassung oder andere Gegenstände.

## Befunde

* **§ 1210: Die Auflösungsklage steht dem Gesellschafter vor Ablauf der Dauer oder bei unbestimmter Zeit zu, wenn ein wichtiger Grund vorliegt; der Ausschluss der Klage ist nichtig (`aufloesungsklage_bei_grober_verletzung`, `leichte_fahrlaessigkeit_oder_sonstiger_grund`, `aufloesungsklage_nach_zeitablauf_offen`, `ausschlussklausel_nichtig_gesbr`).**
* **§ 1208: Die Gesellschaft wird aufgelöst durch die aufgezählten Gründe; bei Tod nur, wenn der Vertrag nichts anderes bestimmt. Für die anderen Gründe sagt der Wortlaut bei abweichendem Vertrag nichts, das Modell lässt es offen
  (`tod_ohne_abrede_aufloesung`, `tod_mit_abrede_keine_aufloesung`, `andere_gruende_ohne_abrede`, `andere_gruende_mit_abrede_offen`, `aufloesung_beispiele`).**
* **§ 1209 Abs 1: Die Kündigung gilt nur zum Schluss eines Geschäftsjahres und muss mindestens sechs Monate vorher erfolgen (`kuendigung_rechtzeitig_grenze`, `kuendigung_zu_spaet`, `kuendigung_schaltjahr_ende`).**
* **§ 1209 Abs 2: Ausschluss oder sonstige Erschwerung der Kündigung ist nichtig, eine angemessene Verlängerung der Frist nicht; bei Innengesellschaften gilt die Nichtigkeit nicht
  (`ausschluss_nichtig`, `sonstige_erschwerung_nichtig`, `innengesellschaft_nie_nichtig`, `unangemessene_verlaengerung_nichtig`, `angemessene_verlaengerung_nicht_nichtig`).**
* **§ 1211: Lebenszeit und stillschweigende Fortsetzung stehen der unbestimmten Zeit gleich (`gleich_unbestimmt`, `bestimmte_dauer_kein_kuendigungsrecht`).**
* **§ 1213: Ausschluss statt Auflösung nur auf Klage aller übrigen bei einem Grund nach § 1210; ein einziger Verbleibender hindert nicht; maßgeblich ist die Klageerhebung (`ausschluss_ohne_klage_nein`,
  `ausschluss_unabhaengig_von_verbleibenden`, `stichtag_klageerhebung`).**
* **§ 1214 Abs 2 und 3: Der Zeitpunkt des Ausscheidens hängt vom Anlass ab: Geschäftsjahresende, Konkurseröffnung oder Wirksamwerden des Beschlusses (`ausscheiden_pfaendungskuendigung`, `ausscheiden_konkurs`, `ausscheiden_beschluss`).**
* **§ 1215 Abs 1: Bleibt nur ein Gesellschafter, erlischt die Gesellschaft ohne Liquidation, bei zwei oder mehr nicht (`erlischt_nur_bei_einem_verbleibenden`).**
* **§ 1216: Die Auflösung einer Außengesellschaft ist, soweit möglich, bekanntzugeben, die der Innengesellschaft nicht (`bekanntgabe_nur_aussengesellschaft`).**

**Annahmen:** (1) Die Aufzählung des § 1208 wird als Aufzählung der Auflösungsgründe geführt; die Kündigung der Gesellschaft nach § 339 Abs 1 EO (Pfändungskündigung) steht in § 1214 und § 1216a Abs 2 als Auflösungsanlass und wird als eigener Grund geführt. (2) Die Kündigungsfrist des § 1209 Abs 1 wird rückwärts vom Geschäftsjahresende gerechnet
(sechs Monate vor dem Ende, am gleichnamigen Tag; fehlt der Tag im früheren Monat, am Monatsletzten); der Zugang am letzten Tag genügt. Der Fristablauf an einem Samstag, Sonntag oder Feiertag ist nicht modelliert (§ 902 ABGB, siehe `Grundlagen.Fristende`). (3) Ob eine Verlängerung der Kündigungsfrist „angemessen“ ist und ob ein Grund
nach § 1210 vorliegt, sind Wertungen (`ja`, `nein`, `offen`).

Abfrage am 25. 12. 2026 zu § 1210: `ris.py judikatur "ABGB § 1210"`, 43 Treffer, die ersten 20 gelistet; Rechtssatztexte nicht gelesen, keine übernommen.

## Nicht modelliert

* **Wortlautfragen ohne Rechtssatz zum heutigen Text:**
  * § 1208 sagt nur bei Z 5 (Tod), dass sich aus dem Gesellschaftsvertrag anderes ergeben kann. Ob die Gründe Z 1 bis 4 vertraglich abgeändert werden können, folgt weder aus § 1208 noch aus § 1181 (der nur die Vorschriften des 2. Abschnitts betrifft); das Modell lässt es offen.
  * § 1209 Abs 1 sagt nicht, was gilt, wenn die Kündigung nicht mindestens sechs Monate vor dem Geschäftsjahresende zugeht (Wirkung zum nächsten Termin oder Unwirksamkeit); das Modell beantwortet nur, ob sie zum genannten Schluss wirkt.
  * § 1209 Abs 1 spricht von einer Gesellschaft „für unbestimmte Zeit“; § 1211 gleicht Lebenszeit und stillschweigende Fortsetzung an. Das Kündigungsrecht bei bestimmter Dauer regelt § 1209 nicht (vorzeitige Auflösung: § 1210, `aufloesungsklage`).
  * § 1214 Abs 2 sagt für die „übrigen Fälle“ das Wirksamwerden des Beschlusses, Abs 3 für den Konkurs die Konkurseröffnung (mit der Maßgabe); das Modell rechnet den Konkurs nach Abs 3 als Sonderregel.
  * § 1215 Abs 1 sagt nicht, was bei null Verbleibenden gilt; das Modell antwortet dann nur, dass die Vorschrift nicht greift.
* Wer den Fortsetzungsbeschluss fassen darf (§ 1214 Abs 1: bei Auflösung nach § 1208 Z 3, 4, 5, Kündigung nach § 339 Abs 1 EO und gerichtlicher Auflösung die übrigen Gesellschafter) und die Erklärung gegenüber dem Masseverwalter (§ 1214 Abs 3 Halbsatz 1) sind nicht modelliert; modelliert ist nur der Zeitpunkt des Ausscheidens.
* Das Verfahren der gerichtlichen Auflösung und des Ausschlusses, der sonstige wichtige Grund nach § 1210 im Einzelnen, die Bekanntmachung „auf verkehrsübliche Weise“ im Einzelnen, die Abfindung (§§ 1203, 1215 Abs 2; siehe `ABGB.GesbRNachfolge`), die Eigenverwaltung im Konkurs.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1208, 1209, 1210, 1211, 1213 bis 1216 ABGB | `aufloesungsklage_bei_grober_verletzung`, `tod_ohne_abrede_aufloesung`, `kuendigung_rechtzeitig_grenze`, `innengesellschaft_nie_nichtig`, `ausschluss_unabhaengig_von_verbleibenden`, `erlischt_nur_bei_einem_verbleibenden`

namespace AustrianLawLean.ABGB.GesbRAufloesung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Auflösungsklage (§ 1210) -/

/-- § 1210 Abs 1 und 2: Voraussetzungen der gerichtlichen Auflösung. `zeitAbgelaufen`: die bestimmte Dauer ist schon
    abgelaufen und die Gesellschaft nicht stillschweigend fortgesetzt (dann sagt Abs 1 nichts, die Auflösung folgt aus
    § 1208 Z 1). Der wichtige Grund und die Klage sind dieselben wie bei der offenen Gesellschaft (§ 133 UGB).
    * @key 10001622/p1210/abs1
    * @key 10001622/p1210/abs2 -/
def aufloesungsklage (k : UGB.OGAufloesung.Klaeger) (zeitAbgelaufen : Bool) (p : UGB.OGAufloesung.Pflichtverstoss)
    (sonstigerGrund : Wertung) : Wertung :=
  if zeitAbgelaufen then .offen
  else UGB.OGAufloesung.klageVoraussetzungen k (UGB.OGAufloesung.wichtigerGrund p sonstigerGrund)

/-- **Befund (§ 1210 Abs 2):** Grob fahrlässige Verletzung einer wesentlichen Verpflichtung berechtigt zur Klage. -/
theorem aufloesungsklage_bei_grober_verletzung :
    aufloesungsklage .gesellschafter false ⟨.ja, false, true, false⟩ .nein = .ja := by decide

/-- **Befund (§ 1210 Abs 2):** Leichte Fahrlässigkeit genügt nicht; ein sonstiger wichtiger Grund schon. -/
theorem leichte_fahrlaessigkeit_oder_sonstiger_grund :
    aufloesungsklage .gesellschafter false ⟨.ja, false, false, false⟩ .nein = .nein ∧
    aufloesungsklage .gesellschafter false ⟨.ja, false, false, false⟩ .ja = .ja := by decide

/-- **Befund (§ 1210 Abs 1):** Ist die bestimmte Zeit abgelaufen, sagt Abs 1 nichts. -/
theorem aufloesungsklage_nach_zeitablauf_offen :
    aufloesungsklage .gesellschafter true ⟨.ja, true, false, false⟩ .nein = .offen := by decide

/-- **Befund (§ 1210 Abs 3):** Der Ausschluss des Klagerechts ist auch in der GesbR nichtig (gleicher Wortlaut wie § 133 Abs 3 UGB).
    * @key 10001622/p1210/abs3 -/
theorem ausschlussklausel_nichtig_gesbr : UGB.OGAufloesung.abredeNichtig .ausschluss = .ja := by decide

/-! ## Auflösungsgründe (§ 1208) -/

/-- Anlässe der Auflösung (§ 1208 Z 1 bis 5; die Pfändungskündigung nach § 339 Abs 1 EO nach §§ 1214, 1216a Abs 2). -/
inductive Aufloesungsgrund where
  /-- Z 1: Ablauf der Zeit, für die die Gesellschaft eingegangen ist. -/
  | zeitablauf
  /-- Z 2: Beschluss der Gesellschafter. -/
  | beschluss
  /-- Z 3: Rechtskräftige Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters. -/
  | konkursEroeffnung
  /-- Z 3: Abänderung der Bezeichnung Sanierungsverfahren in Konkursverfahren. -/
  | sanierungInKonkurs
  /-- Z 3: Rechtskräftige Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens. -/
  | nichteroeffnungMangelsVermoegen
  /-- Z 4: Kündigung. -/
  | kuendigung
  /-- Z 4: Gerichtliche Entscheidung. -/
  | gerichtlicheEntscheidung
  /-- Z 5: Tod eines Gesellschafters. -/
  | tod
  /-- Kündigung der Gesellschaft nach § 339 Abs 1 EO (nicht in § 1208 aufgezählt, aber in §§ 1214, 1216a Abs 2 als Auflösungsanlass vorausgesetzt). -/
  | pfaendungskuendigung
  deriving DecidableEq, Repr

/-- § 1208: Führt der Anlass zur Auflösung? `vertragBestimmtAnderes`: Der Gesellschaftsvertrag bestimmt für den Anlass etwas anderes. Beim Tod gilt die Auflösung nur, „sofern sich aus dem Gesellschaftsvertrag nichts anderes ergibt“ (Z 5);
bei den übrigen Anlässen sagt der Wortlaut zur Wirkung eines abweichenden Vertrages nichts (offen).
    * @key 10001622/p1208/t1/satz1
    * @key 10001622/p1208/z1-5 -/
def fuehrtZurAufloesung (g : Aufloesungsgrund) (vertragBestimmtAnderes : Bool) : Wertung :=
  match g, vertragBestimmtAnderes with
  | .tod, true => .nein
  | .tod, false => .ja
  | _, true => .offen
  | _, false => .ja

/-- **Befund (§ 1208 Z 5):** Ohne abweichende Bestimmung im Gesellschaftsvertrag löst der Tod eines Gesellschafters die Gesellschaft auf. -/
theorem tod_ohne_abrede_aufloesung : fuehrtZurAufloesung .tod false = .ja := rfl

/-- **Befund (§ 1208 Z 5):** Bestimmt der Gesellschaftsvertrag anderes, löst der Tod die Gesellschaft nicht auf. -/
theorem tod_mit_abrede_keine_aufloesung : fuehrtZurAufloesung .tod true = .nein := rfl

/-- **Befund (§ 1208 Z 1 bis 4):** Ohne abweichende Bestimmung führt jeder andere Anlass zur Auflösung. -/
theorem andere_gruende_ohne_abrede (g : Aufloesungsgrund) (h : g ≠ .tod) : fuehrtZurAufloesung g false = .ja := by
  cases g <;> simp_all [fuehrtZurAufloesung]

/-- **Befund (§ 1208 Z 1 bis 4):** Bei abweichender Vertragsbestimmung sagt der Wortlaut zu den anderen Anlässen nichts; das Ergebnis bleibt offen. -/
theorem andere_gruende_mit_abrede_offen (g : Aufloesungsgrund) (h : g ≠ .tod) : fuehrtZurAufloesung g true = .offen := by
  cases g <;> simp_all [fuehrtZurAufloesung]

/-- Beispiele (beide Richtungen): Konkurseröffnung ohne Abrede: Auflösung; mit Abrede: offen; Tod mit Abrede: keine Auflösung. -/
theorem aufloesung_beispiele :
    fuehrtZurAufloesung .konkursEroeffnung false = .ja ∧ fuehrtZurAufloesung .konkursEroeffnung true = .offen ∧
    fuehrtZurAufloesung .tod true = .nein ∧ fuehrtZurAufloesung .zeitablauf false = .ja := by
  decide

/-! ## Kündigung durch einen Gesellschafter (§ 1209) -/

/-- Das Datum `n` Monate vor `d` mit Klemmregel: fehlt der Tag im Zielmonat, der letzte Tag dieses Monats (Spiegelbild zu `Datum.plusMonate`). -/
def minusMonate (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- § 1209 Abs 1: Die Kündigung durch einen Gesellschafter kann bei einer Gesellschaft für unbestimmte Zeit nur für den Schluss eines Geschäftsjahres erfolgen und muss mindestens sechs Monate vor diesem Zeitpunkt stattfinden. Ergebnis: Geht die Kündigung
(`zugang`) rechtzeitig für das Geschäftsjahresende (`geschaeftsjahresende`) zu? Der Zugang am letzten Tag genügt (Annahme 2).
    * @key 10001622/p1209/abs1 -/
def kuendigungRechtzeitig (zugang geschaeftsjahresende : Datum) : Bool :=
  Datum.le zugang (minusMonate geschaeftsjahresende 6)

/-- **Befund (§ 1209 Abs 1):** Für ein Geschäftsjahresende am 31. 12. 2027 genügt der Zugang am 30. 6. 2027, nicht der am 1. 7. 2027. -/
theorem kuendigung_rechtzeitig_grenze :
    kuendigungRechtzeitig ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = true ∧ kuendigungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 12, 31⟩ = false := by
  decide +kernel

/-- **Befund (§ 1209 Abs 1):** Für ein Geschäftsjahresende am 30. 6. 2027 genügt der Zugang am 30. 12. 2026, nicht der am 31. 12. 2026 (der Tag fehlt im früheren Monat nicht, aber das Ende liegt einen Tag früher). -/
theorem kuendigung_zu_spaet :
    kuendigungRechtzeitig ⟨2026, 12, 30⟩ ⟨2027, 6, 30⟩ = true ∧ kuendigungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = false := by
  decide +kernel

/-- **Befund (§ 1209 Abs 1):** Endet das Geschäftsjahr am 28. 2. 2027 (kein Schaltjahr), muss die Kündigung bis zum 28. 8. 2026 zugehen; am 29. 8. ist es zu spät. Bei einem Ende am 29. 2. 2028 (Schaltjahr) bis zum 29. 8. 2027. -/
theorem kuendigung_schaltjahr_ende :
    kuendigungRechtzeitig ⟨2026, 8, 28⟩ ⟨2027, 2, 28⟩ = true ∧ kuendigungRechtzeitig ⟨2026, 8, 29⟩ ⟨2027, 2, 28⟩ = false ∧
    kuendigungRechtzeitig ⟨2027, 8, 29⟩ ⟨2028, 2, 29⟩ = true ∧ kuendigungRechtzeitig ⟨2027, 8, 30⟩ ⟨2028, 2, 29⟩ = false := by
  decide +kernel

/-- Art einer Vereinbarung über die Kündigung (§ 1209 Abs 2). -/
inductive Abrede where
  /-- Das Kündigungsrecht wird ausgeschlossen. -/
  | ausschluss
  /-- Das Kündigungsrecht wird in anderer Weise erschwert (nicht durch Verlängerung der Frist). -/
  | sonstigeErschwerung
  /-- Die Kündigungsfrist wird verlängert. -/
  | fristverlaengerung
  deriving DecidableEq, Repr

/-- § 1209 Abs 2: Eine Vereinbarung, durch die das Kündigungsrecht ausgeschlossen oder in anderer Weise als durch angemessene Verlängerung der Kündigungsfrist erschwert wird, ist nichtig; das gilt nicht für Innengesellschaften.
Ergebnis: Ist die Vereinbarung nach dieser Vorschrift nichtig? (`nein` bei Innengesellschaften heißt nur: nicht nach § 1209 Abs 2.)
    * @key 10001622/p1209/abs2/satz1
    * @key 10001622/p1209/abs2/satz2 -/
def nichtigNachAbs2 (innengesellschaft : Bool) (a : Abrede) (verlaengerungAngemessen : Wertung) : Wertung :=
  if innengesellschaft then .nein
  else match a with
    | .ausschluss => .ja
    | .sonstigeErschwerung => .ja
    | .fristverlaengerung => verlaengerungAngemessen.nicht

/-- **Befund (§ 1209 Abs 2):** Der Ausschluss des Kündigungsrechts ist bei einer Außengesellschaft nichtig, gleich wie die Verlängerung zu werten ist. -/
theorem ausschluss_nichtig (w : Wertung) : nichtigNachAbs2 false .ausschluss w = .ja := rfl

/-- **Befund (§ 1209 Abs 2):** Jede sonstige Erschwerung des Kündigungsrechts ist bei einer Außengesellschaft nichtig. -/
theorem sonstige_erschwerung_nichtig (w : Wertung) : nichtigNachAbs2 false .sonstigeErschwerung w = .ja := rfl

/-- **Befund (§ 1209 Abs 2 Satz 2):** Bei einer Innengesellschaft ist keine der Abreden nach Abs 2 nichtig. -/
theorem innengesellschaft_nie_nichtig (a : Abrede) (w : Wertung) : nichtigNachAbs2 true a w = .nein := rfl

/-- **Befund (§ 1209 Abs 2):** Eine unangemessene Verlängerung der Frist ist eine Erschwerung in anderer Weise und nichtig. -/
theorem unangemessene_verlaengerung_nichtig : nichtigNachAbs2 false .fristverlaengerung .nein = .ja := by decide

/-- **Befund (§ 1209 Abs 2):** Eine angemessene Verlängerung der Frist ist nicht nichtig; ist die Angemessenheit offen, bleibt es offen. -/
theorem angemessene_verlaengerung_nicht_nichtig :
    nichtigNachAbs2 false .fristverlaengerung .ja = .nein ∧ nichtigNachAbs2 false .fristverlaengerung .offen = .offen := by decide

/-! ## Dauer (§ 1211) -/

/-- Dauer der Gesellschaft (§§ 1209, 1211). -/
inductive Dauer where
  /-- Für eine bestimmte Zeit eingegangen (noch nicht abgelaufen). -/
  | bestimmt
  /-- Für unbestimmte Zeit eingegangen. -/
  | unbestimmt
  /-- Für die Lebenszeit eines Gesellschafters eingegangen. -/
  | lebenszeit
  /-- Nach Ablauf der bestimmten Zeit stillschweigend fortgesetzt. -/
  | stillschweigendFortgesetzt
  deriving DecidableEq, Repr

/-- § 1211: Eine Gesellschaft auf Lebenszeit oder stillschweigend nach Zeitablauf fortgesetzt steht im Sinn der §§ 1209 und 1210 einer für unbestimmte Zeit eingegangenen gleich.
    * @key 10001622/p1211/t1 -/
def gleichUnbestimmt : Dauer → Bool
  | .bestimmt => false
  | .unbestimmt => true
  | .lebenszeit => true
  | .stillschweigendFortgesetzt => true

/-- Gibt § 1209 Abs 1 bei dieser Dauer ein Kündigungsrecht? `false` heißt nur: § 1209 gibt keines (vorzeitige Auflösung bei bestimmter Dauer: § 1210). -/
def kuendigungsrechtNach1209 (d : Dauer) : Bool := gleichUnbestimmt d

/-- **Befund (§ 1211):** Lebenszeit und stillschweigende Fortsetzung stehen der unbestimmten Zeit gleich. -/
theorem gleich_unbestimmt :
    gleichUnbestimmt .lebenszeit = true ∧ gleichUnbestimmt .stillschweigendFortgesetzt = true ∧ gleichUnbestimmt .unbestimmt = true := by decide

/-- **Befund (§ 1211, § 1209):** Bei bestimmter Dauer gibt § 1209 kein Kündigungsrecht. -/
theorem bestimmte_dauer_kein_kuendigungsrecht : kuendigungsrechtNach1209 .bestimmt = false := rfl

/-! ## Ausschluss, Fortsetzung, Erlöschen (§§ 1213 bis 1216) -/

/-- § 1213 Abs 1: Tritt in der Person eines Gesellschafters ein Umstand ein, der nach § 1210 für jeden der übrigen das Recht begründet, die Auflösung zu verlangen, kann das Gericht auf Klage aller übrigen statt der Auflösung den Ausschluss aussprechen.
Der Klage steht nicht entgegen, dass nur ein Gesellschafter verbleibt. Ergebnis: Ist der Ausschluss nach diesen Voraussetzungen möglich?
    * @key 10001622/p1213/abs1/satz1
    * @nicht-modelliert 10001622/p1213/abs1/satz2: Die Zahl der Verbleibenden ist kein Hindernis; sie ändert nichts an der Rechnung. -/
def ausschlussMoeglich (klageAllerUebrigen : Bool) (grundNach1210 : Wertung) (_verbleibende : Nat) : Wertung :=
  (ofBool klageAllerUebrigen).und grundNach1210

/-- § 1213 Abs 2: Für die Auseinandersetzung ist die Vermögenslage in dem Zeitpunkt maßgeblich, in dem die Ausschließungsklage erhoben wird.
    * @nicht-modelliert 10001622/p1213/abs2: Stichtagsanordnung; der Tag ist die Eingabe selbst, eine Rechnung gibt es nicht. -/
def auseinandersetzungsstichtag (klageErhobenAm : Datum) : Datum := klageErhobenAm

/-- **Befund (§ 1213 Abs 1):** Ohne Klage aller übrigen Gesellschafter ist der Ausschluss nach diesen Voraussetzungen nicht möglich. -/
theorem ausschluss_ohne_klage_nein (g : Wertung) (n : Nat) : ausschlussMoeglich false g n = .nein := by
  cases g <;> rfl

/-- **Befund (§ 1213 Abs 1 Satz 2):** Die Zahl der Verbleibenden ändert nichts, auch nicht, wenn nur einer verbleibt. -/
theorem ausschluss_unabhaengig_von_verbleibenden (k : Bool) (g : Wertung) (n m : Nat) :
    ausschlussMoeglich k g n = ausschlussMoeglich k g m := rfl

/-- **Befund (§ 1213 Abs 2):** Maßgeblich ist der Tag der Klageerhebung. -/
theorem stichtag_klageerhebung (d : Datum) : auseinandersetzungsstichtag d = d := rfl

/-- Beispiele: Klage aller und Grund: möglich, auch bei einem einzigen Verbleibenden; Grund offen: offen. -/
theorem ausschluss_beispiele :
    ausschlussMoeglich true .ja 1 = .ja ∧ ausschlussMoeglich true .offen 2 = .offen ∧ ausschlussMoeglich true .nein 3 = .nein := by decide

/-- Anlass des Ausscheidens infolge des Fortsetzungsbeschlusses (§ 1214). -/
inductive Fortsetzungsanlass where
  /-- Kündigung der Gesellschaft nach § 339 Abs 1 EO (Abs 2: Ende des Geschäftsjahres). -/
  | pfaendungskuendigung
  /-- Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters (Abs 3: Zeitpunkt der Konkurseröffnung). -/
  | konkurs
  /-- Die übrigen Fälle des Abs 1 (Abs 2: Wirksamwerden des Beschlusses). -/
  | uebrige
  deriving DecidableEq, Repr

/-- § 1214 Abs 2 und 3: Zeitpunkt, zu dem der Gesellschafter infolge des Fortsetzungsbeschlusses ausscheidet.
    * @key 10001622/p1214/abs1/satz3
    * @key 10001622/p1214/abs2
    * @key 10001622/p1214/abs3
    * @nicht-modelliert 10001622/p1214/abs1/satz1: Beschlusskompetenz; keine Rechnung.
    * @nicht-modelliert 10001622/p1214/abs1/satz2: Wem das Fortsetzungsrecht zusteht. -/
def ausscheidenszeitpunkt (a : Fortsetzungsanlass) (geschaeftsjahresende beschlussWirksam konkurseroeffnung : Datum) : Datum :=
  match a with
  | .pfaendungskuendigung => geschaeftsjahresende
  | .konkurs => konkurseroeffnung
  | .uebrige => beschlussWirksam

/-- **Befund (§ 1214 Abs 2):** Bei der Pfändungskündigung scheidet der Gesellschafter mit dem Ende des Geschäftsjahres aus. -/
theorem ausscheiden_pfaendungskuendigung (g b k : Datum) : ausscheidenszeitpunkt .pfaendungskuendigung g b k = g := rfl

/-- **Befund (§ 1214 Abs 3):** Beim Konkurs scheidet der Schuldner mit dem Zeitpunkt der Konkurseröffnung aus, nicht erst mit dem Beschluss. -/
theorem ausscheiden_konkurs (g b k : Datum) : ausscheidenszeitpunkt .konkurs g b k = k := rfl

/-- **Befund (§ 1214 Abs 2):** In den übrigen Fällen scheidet er mit dem Wirksamwerden des Beschlusses aus. -/
theorem ausscheiden_beschluss (g b k : Datum) : ausscheidenszeitpunkt .uebrige g b k = b := rfl

/-- § 1215 Abs 1: Verbleibt nur noch ein Gesellschafter, erlischt die Gesellschaft ohne Liquidation und das Vermögen geht im Weg der Gesamtrechtsnachfolge auf ihn über. `false` heißt nur: § 1215 Abs 1 greift nicht.
    * @key 10001622/p1215/abs1/satz1
    * @nicht-modelliert 10001622/p1215/abs1/satz2: Gesamtrechtsnachfolge als Rechtsfolge.
    * @nicht-modelliert 10001622/p1215/abs1/satz3: Übertragung bücherlicher Rechte.
    * @nicht-modelliert 10001622/p1215/abs2: Abfindung, siehe `ABGB.GesbRNachfolge`. -/
def erlischtOhneLiquidation (verbleibende : Nat) : Bool := verbleibende == 1

/-- **Befund (§ 1215 Abs 1):** Genau bei einem Verbleibenden erlischt die Gesellschaft ohne Liquidation. -/
theorem erlischt_nur_bei_einem_verbleibenden (n : Nat) : erlischtOhneLiquidation n = true ↔ n = 1 := by
  simp [erlischtOhneLiquidation]

/-- § 1216: Die Auflösung einer Außengesellschaft ist, soweit möglich, den Vertragspartnern, Gläubigern und Schuldnern mitzuteilen und auf verkehrsübliche Weise bekannt zu machen. `moeglich`: Ob Mitteilung und Bekanntmachung möglich sind (Wertung). Ergebnis: Besteht diese Pflicht?
    * @key 10001622/p1216/t1 -/
def bekanntgabePflicht (aussengesellschaft : Bool) (moeglich : Wertung) : Wertung :=
  if aussengesellschaft then moeglich else .nein

/-- **Befund (§ 1216):** Die Bekanntgabepflicht besteht nur bei der Außengesellschaft und nur, soweit die Mitteilung möglich ist. -/
theorem bekanntgabe_nur_aussengesellschaft :
    bekanntgabePflicht true .ja = .ja ∧ bekanntgabePflicht true .nein = .nein ∧ bekanntgabePflicht true .offen = .offen ∧
    bekanntgabePflicht false .ja = .nein ∧ bekanntgabePflicht false .offen = .nein := by decide

end AustrianLawLean.ABGB.GesbRAufloesung
