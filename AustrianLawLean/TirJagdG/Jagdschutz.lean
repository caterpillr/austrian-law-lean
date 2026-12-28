import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Jagdgesetz 2004: Jagdschutzorgane (§§ 31 bis 35 und 33a TJG 2004)

Fassung: RIS, Landesrecht Tirol, Gesetzesnummer 10000088, Abruf 28. Dezember 2026. Dokumentnummern: § 31 (`LTI40052253`),
§ 32 (`LTI40050103`), § 33 (`LTI40049076`), § 33a (`LTI40051032`), § 34 (`LTI40052254`), § 35 (`LTI40051034`).

Zitate (wörtlich):
* **§ 31 Abs 2 Satz 1:** „Für Jagdgebiete über 2000 Hektar, die wenigstens zu 1500 Hektar aus Waldungen bestehen, und für alle
  Jagdgebiete über 3000 Hektar ist ein Berufsjäger zu bestellen.“
* **§ 32 Abs 2 lit. a und b:** „die sich in den letzten drei Jahren einer schwerwiegenden Übertretung oder wiederholter
  Übertretungen jagdrechtlicher Vorschriften schuldig gemacht haben,“ und „denen gegenüber in den letzten drei Jahren eine
  Auflösung des Jagdpachtvertrages nach § 20 ausgesprochen wurde oder“
* **§ 32 Abs 3 Satz 2:** „Wurde diese Ausbildung oder Prüfung mehr als drei Jahre vor der Bestellung absolviert bzw. abgelegt, so
  gilt die Person nur dann als fachlich geeignet, wenn sie innerhalb dieses Zeitraums an einer Fortbildungsveranstaltung nach
  § 33a oder einer nach § 33a Abs. 3 anerkannten Veranstaltung teilgenommen hat.“
* **§ 33 Abs 11:** „dürfen höchstens zweimal wiederholt werden.“
* **§ 33a Abs 2:** „ist verpflichtet, innerhalb von drei Jahren an einer Fortbildungsveranstaltung im Ausmaß von zumindest sechs
  Stunden teilzunehmen.“
* **§ 34 Abs 2 Satz 1:** „Eine Person darf gleichzeitig höchstens zwei Bestellungen zum Jagdschutzorgan innehaben.“
* **§ 35 Abs 2 lit. c:** „Katzen, die in einer Entfernung von mehr als 1.000 Metern vom nächstgelegenen bewohnten Haus oder
  wildernd angetroffen werden, zu töten,“
* **§ 35 Abs 2 lit. c (Satz 2):** „Haushunde sowie Gebrauchshunde, wie etwa Jagd-, Such-, Blinden-, Polizei- und Hirtenhunde,
  dürfen nicht getötet werden, wenn sie als solche erkennbar sind, in dem ihnen zukommenden Dienst verwendet werden und sich nur
  vorübergehend der Einwirkung ihres Herrn entzogen haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die §§ 31 und 34 in der gelesenen Fassung gelten seit 10. Mai 2025, § 35 und § 33a seit 20. August 2024, § 32 seit 1. Jänner
2024, § 33 seit 1. April 2023. Die Funktionen mit einem Tag als Eingabe geben vor dem Beginn der Fassung ihres Paragraphen `none`; `verlaesslich` und
`befugnisNachLitC` haben keinen Stichtag. Nach § 69 Abs 8 gelten
die vor LGBl. Nr. 55/2024 bestellten Organe als nach der neuen Fassung bestellt.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (VwGH, je Bestimmung): § 31 dreizehn Rechtssätze, § 32 acht, § 33 einer, § 33a keiner, § 34
zehn, § 35 siebzehn.

* VwGH 12. September 2025, Ra 2024/03/0089, ECLI:AT:VWGH:2025:RA2024030089.L02: Die Pflicht zum Berufsjäger gilt für das ganze
  Jagdgebiet, auch bei Verpachtung in Teilen; Jagdaufseher genügen dafür nicht. `berufsjaegerPflicht` nimmt darum die Fläche des
  ganzen Jagdgebiets.
* VwGH 27. Februar 2008, 2007/03/0228, ECLI:AT:VWGH:2008:2007030228.X01: Über 3 000 Hektar ist bei nicht bloß geringer
  Einstandsmöglichkeit der Waldanteil ohne Belang; befreit wird nur in begründeten Ausnahmefällen (Parameter `abgesehen`).
* VwGH 16. Jänner 2018, Ro 2017/03/0017, ECLI:AT:VWGH:2018:RO2017030017.J04 und J05 (zur früheren Fassung mit Bestätigung
  durch die Behörde): Die Aufzählung des § 32 Abs 2 ist nicht abschließend. Ein Regelfall ist eine unwiderlegliche Vermutung:
  Die Person gilt als nicht verlässlich, auch wenn die Versagung wegen Unverhältnismäßigkeit unterbleibt (§ 34 Abs 1).
  `verlaesslich` gibt darum an, ob die Verlässlichkeit der Bestellung nicht entgegensteht; ohne Regelfall entscheidet die übrige
  Verlässlichkeit.
* Dieselbe Entscheidung, ECLI:AT:VWGH:2018:RO2017030017.J06: Der Zeitraum von drei Jahren ist im Zeitpunkt der Entscheidung zu
  messen, auch der des Verwaltungsgerichts. `tag` in `regelfallUnzuverlaessig` ist dieser Entscheidungstag.

## Befunde

* **Berufsjäger: über 2 000 Hektar mit mindestens 1 500 Hektar Wald oder über 3 000 Hektar (`berufsjaeger_grenzen`).** Die
  Behörde kann davon absehen.
* **Eine alte Prüfung trägt nur mit Fortbildung innerhalb der drei Jahre (`fach_grenze`).**
* **Eine Katze darf ab mehr als 1 000 Metern vom nächsten bewohnten Haus getötet werden, sonst nur wildernd (`katze_grenze`).**

## Annahmen

Die Befugnisse nach § 35 setzen voraus, dass das Organ in Ausübung seines Dienstes handelt; das ist keine Eingabe. Ein `false`
heißt nur ‚nicht nach § 35 erlaubt‘; Notwehr (§ 3 StGB) und Anhalterechte nach anderen Gesetzen bleiben unberührt.

## Nicht geprüft

Die Funktionen zu den Befugnissen (Anhalten, Abnahme, Untersuchung, Festnahme, Waffengebrauch) prüfen nur die Merkmale des Jagdgesetzes. Ob der
Eingriff zum Zweck der Maßnahme außer Verhältnis steht (ein Freiheitsentzug darf das nach Art 1 Abs 3 PersFrG nicht), das Hausrecht und die
Schonung der Person (§ 35 Abs 3) sind keine Eingaben: `true` heißt nur, dass die Merkmale vorliegen. Die österreichische Staatsbürgerschaft nach
§ 32 Abs 1 lit a steht nur in der Eingabe `voraussetzungenP32`; ob sie Staatsangehörigen anderer EU-Staaten entgegengehalten werden darf
(Art 45 und 49 AEUV, Ausnahme für die öffentliche Verwaltung), ist nicht entschieden und gehört dort als `offen` hinein.

## Nicht modelliert

* § 33 Abs 10 (Teilprüfung in einem Gegenstand und deren Frist).
* Verlässlichkeit nach § 32 Abs 1 lit. d über die gesetzlichen Regelfälle hinaus und die Eignung: Wertungen.
* § 32 Abs 1 lit. a bis c, f und g (Staatsbürgerschaft, Alter, Jagdkarte, Nähe, Zeit) aus § 34 die Frist
  von vier Wochen (Abs 1).
* § 33 außer den Zulassungsvoraussetzungen und der Wiederholung (Prüfungskommission, Prüfungsgegenstände, Gebühren).
* § 33a Abs 3 und 5 (Anerkennung, Verordnung), § 34 Abs 3, 4, 7 und 8 (Angelobung, Ausweis).
* § 35 Abs 3 (Übergabe, Freilassung und Belehrung Festgenommener) und Abs 4 (kein Schadenersatz).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 10000088/p31/abs1/satz2-4: Aufforderung zum Vorschlag (angemessene Frist) und gemeinsames Organ: Verfahren; Satz 1 in `bestellungZuErteilen`.
* @nicht-modelliert 10000088/p31/abs2/satz2: Zusätzliche Jagdschutzorgane bei entsprechend größerem Ausmaß: Ermessen ohne genannte Zahl.
* @nicht-modelliert 10000088/p31/abs3/satz2: Feststellungsbescheid und Zustellung an die Landarbeiterkammer: Verfahren.
* @nicht-modelliert 10000088/p31/abs3/satz3: Beschwerderecht der Landarbeiterkammer: Verfahren.
* @nicht-modelliert 10000088/p32/abs1: Voraussetzungen lit. a bis c, f und g nicht gerechnet; lit. d in `verlaesslich`, lit. e in `fachlichGeeignet`.
* @nicht-modelliert 10000088/p33/abs1: Ausbildungslehrgänge des Jägerverbandes: Organisation.
* @nicht-modelliert 10000088/p33/abs1a: Ersatz des Lehrganges bei außergewöhnlichen Umständen: Beschluss und Genehmigung.
* @nicht-modelliert 10000088/p33/abs2: Prüfungskommission.
* @nicht-modelliert 10000088/p33/abs3: Mitglieder der Prüfungskommission.
* @nicht-modelliert 10000088/p33/abs4: Ende und Widerruf des Kommissionsamtes.
* @nicht-modelliert 10000088/p33/abs7: Zuständigkeit für die Zulassung zur Prüfung.
* @nicht-modelliert 10000088/p33/abs8: Teile der Prüfung (Prüfungsordnung).
* @nicht-modelliert 10000088/p33/abs9: Beurteilungsstufen der Prüfung.
* @nicht-modelliert 10000088/p33/abs10: Teilprüfung bis zum folgenden Kalenderjahr: nicht gerechnet, siehe „Nicht modelliert“.
* @nicht-modelliert 10000088/p33/abs12: Verordnungsermächtigung.
* @nicht-modelliert 10000088/p33/abs13: Entschädigung und Prüfungsgebühr, deren Höhe die Verordnung bestimmt.
* @nicht-modelliert 10000088/p33/abs14: Verordnungsermächtigung zum Ersatz der Prüfung.
* @nicht-modelliert 10000088/p33/abs15: Ergänzungsprüfung nach einer Verordnung nach Abs. 14.
* @nicht-modelliert 10000088/p33a/abs1: Veranstaltungen des Jägerverbandes und Teilnahmeberechtigung: Organisation.
* @nicht-modelliert 10000088/p33a/abs2/satz3: Formlose Bestätigung der Teilnahme durch den Jägerverband.
* @nicht-modelliert 10000088/p33a/abs2/satz4: Vorlage oder Übermittlung der Bestätigung an die Behörde, ohne Frist.
* @nicht-modelliert 10000088/p33a/abs2/lita: Vorlage einer schriftlichen Bestätigung.
* @nicht-modelliert 10000088/p33a/abs2/litb: Übermittlung einer elektronischen Bestätigung.
* @nicht-modelliert 10000088/p33a/abs3: Anerkennung anderer Veranstaltungen nach Gleichwertigkeit.
* @nicht-modelliert 10000088/p33a/abs5: Verordnungsermächtigung.
* @nicht-modelliert 10000088/p34/abs1/satz1: Die Frist von vier Wochen ab Einlangen des Vorschlags wird nicht gerechnet; die Voraussetzungen
  stehen in `bestellungZuErteilen`.
* @nicht-modelliert 10000088/p34/abs3: Angelobung, Abzeichen und Ausweis.
* @nicht-modelliert 10000088/p34/abs4: Tragen des Abzeichens und Vorweisen des Ausweises.
* @nicht-modelliert 10000088/p34/abs5: Sinngemäße Geltung für den selbst bestellten Jagdausübungsberechtigten: Die Funktionen unterscheiden nicht, wer bestellt ist.
* @nicht-modelliert 10000088/p34/abs7: Rückstellung von Abzeichen und Ausweis.
* @nicht-modelliert 10000088/p34/abs8: Verordnungsermächtigung.
* @nicht-modelliert 10000088/p35/abs3: Übergabe, Freilassung und Belehrung Festgenommener: nicht gerechnet.
* @nicht-modelliert 10000088/p35/abs4: Kein Schadenersatz für rechtmäßig getötete Tiere und Verständigung der Eigentümer: nicht gerechnet.
-/

-- Modultabelle: §§ 31 bis 35 und 33a TJG 2004 | `berufsjaeger_grenzen`, `katze_grenze`

namespace AustrianLawLean.TirJagdG.Jagdschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung der §§ 31 und 34. -/
def giltAb2025 : Datum := ⟨2025, 5, 10⟩

/-- Beginn der Fassung der §§ 33a und 35. -/
def giltAbAugust2024 : Datum := ⟨2024, 8, 20⟩

/-- Beginn der Fassung des § 32. -/
def giltAb2024 : Datum := ⟨2024, 1, 1⟩

/-- Beginn der Fassung des § 33. -/
def giltAb2023 : Datum := ⟨2023, 4, 1⟩

/-- § 31 Abs 2 und 3: Ist für ein Jagdgebiet ein Berufsjäger zu bestellen? Über 3 000 Hektar immer; über 2 000 Hektar, wenn
    wenigstens 1 500 Hektar Wald sind. Mehr Wald als Fläche ist eine unmögliche Eingabe (`none`). `abgesehen`: die Bezirksverwaltungsbehörde hat nach Abs 3 mit Feststellungsbescheid
    abgesehen (ihr Ermessen). Die Teilverpachtung oder teilweise Selbstbewirtschaftung ändert nichts (Abs 2 letzter Satz).
    @key 10000088/p31/abs2/satz1
    @key 10000088/p31/abs2/satz3
    @key 10000088/p31/abs3/satz1 -/
def berufsjaegerPflicht (hektar wald : Nat) (abgesehen : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb2025 || decide (hektar < wald) then none
  else some (!abgesehen && (decide (3000 < hektar) || (decide (2000 < hektar) && decide (1500 ≤ wald))))

/-- Die Tatsachen nach § 32 Abs 2: Zeitpunkte der schwerwiegenden bzw. wiederholten jagdrechtlichen Übertretung und der
    Auflösung des Pachtvertrages, und die gerichtliche Verurteilung nach lit c, die weder getilgt noch nur beschränkt
    auskunftspflichtig ist. -/
structure Unzuverlaessigkeit where
  uebertretung : Option Datum
  pachtaufloesung : Option Datum
  verurteilungOhneTilgung : Bool
  deriving Repr

/-- § 32 Abs 2: Liegt ein Regelfall mangelnder Verlässlichkeit vor, gemessen am Tag `tag` (dem Tag der Entscheidung; ein
    späteres Ereignis zählt nicht)? **Lesart:** „in den letzten drei
    Jahren“ reicht bis zum dritten Jahrestag des Ereignisses.
    @key 10000088/p32/abs2 -/
def regelfallUnzuverlaessig (u : Unzuverlaessigkeit) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb2024 then none
  else
    let juenger := fun d : Option Datum => match d with
      | none => false
      | some d => Datum.le d tag && Datum.le tag (Datum.plusJahre d 3)
    some (juenger u.uebertretung || juenger u.pachtaufloesung || u.verurteilungOhneTilgung)

/-- § 34 Abs 1 lit a: Ein Regelfall nach § 32 Abs 2 schadet nicht, wenn die Annahme mangelnder Verlässlichkeit nach Art und Schwere
    außer Verhältnis stünde (`ausserVerhaeltnis`, eine Wertung). Ohne Regelfall entscheidet die übrige Verlässlichkeit
    (`sonstVerlaesslich`).
    @key 10000088/p34/abs1/lita -/
def verlaesslich (regelfall : Bool) (ausserVerhaeltnis sonstVerlaesslich : Wertung) : Wertung :=
  Wertung.und (if regelfall then ausserVerhaeltnis else .ja) sonstVerlaesslich

/-- § 31 Abs 1 Satz 1 und § 34 Abs 1 lit a bis c: Ist die Person zu bestellen? Nur eine vom Jagdausübungsberechtigten
    vorgeschlagene Person (`vorgeschlagen`) mit deren Zustimmung (`zustimmt`). Alle weiteren Voraussetzungen müssen vorliegen: jene nach
    § 32 Abs 1 (`voraussetzungenP32`), kein Widerspruch zu Abs 2 (`keinWiderspruchAbs2`) und, nur bei einem gemeinsamen Organ
    nach § 31 Abs 1 vierter Satz (`gemeinsam = some w`), der hinreichende Schutz der Jagd (`w`). Die Frist von vier Wochen ist
    nicht gerechnet. `nein` heißt nur: keine Pflicht zur Bestellung nach diesen Bestimmungen.
    @key 10000088/p31/abs1
    @key 10000088/p34/abs1/litb
    @key 10000088/p34/abs1/litc -/
def bestellungZuErteilen (vorgeschlagen zustimmt : Bool) (voraussetzungenP32 keinWiderspruchAbs2 : Wertung) (gemeinsam : Option Wertung) :
    Wertung :=
  if vorgeschlagen && zustimmt then Wertung.und (Wertung.und voraussetzungenP32 keinWiderspruchAbs2) (gemeinsam.getD .ja) else .nein

/-- Ein Widerspruch zu Abs 2 schließt die Bestellung aus; beim gemeinsamen Organ kommt der Schutz der Jagd dazu. -/
example : bestellungZuErteilen true true .ja .nein none = .nein ∧ bestellungZuErteilen true true .ja .ja (some .offen) = .offen ∧
    bestellungZuErteilen true true .ja .ja none = .ja := by decide

/-- Ohne Vorschlag oder ohne Zustimmung der Person gibt es keine Bestellung, auch wenn sonst alles passt. -/
example : bestellungZuErteilen false true .ja .ja none = .nein ∧ bestellungZuErteilen true false .ja .ja none = .nein := by decide

/-- § 32 Abs 3: Ist die Person fachlich geeignet? `pruefung` ist der Tag der Prüfung oder anerkannten Ausbildung, `fortbildung`
    der Tag einer Fortbildungsveranstaltung nach § 33a. **Lesart:** „mehr als drei Jahre vor der Bestellung“ ist erst nach dem
    dritten Jahrestag erfüllt. „innerhalb dieses Zeitraums“ lässt zwei Lesarten zu: die letzten drei Jahre vor der Bestellung
    oder die ganze Zeit seit der Prüfung. Liegt die Fortbildung zwischen Prüfung und Bestellung, aber vor mehr als drei Jahren,
    ist das Ergebnis deshalb offen.
    @key 10000088/p32/abs3 -/
def fachlichGeeignet (pruefung : Option Datum) (fortbildung : Option Datum) (bestellung : Datum) : Option Wertung :=
  if Datum.lt bestellung giltAb2024 then none
  else some (match pruefung with
    | none => .nein
    | some p =>
      if Datum.lt bestellung p then .nein
      else if Datum.le bestellung (Datum.plusJahre p 3) then .ja
      else match fortbildung with
        | none => .nein
        | some f =>
          if Datum.lt bestellung f || Datum.lt f p then .nein
          else if Datum.le bestellung (Datum.plusJahre f 3) then .ja else .offen)

/-- § 34 Abs 2: Darf die Person eine weitere Bestellung annehmen? `true` heißt nur, dass die Höchstzahl nicht entgegensteht; die
    übrigen Voraussetzungen (§§ 32, 34 Abs 1) sind nicht geprüft. `bisher` zählt ihre Bestellungen (ein gemeinsames Organ
    mehrerer Jagdgebiete zählt als eine). Die Behörde kann von der Grenze absehen (`abgesehen`, Wertung der Behörde).
    @key 10000088/p34/abs2 -/
def weitereBestellungZulaessig (bisher : Nat) (abgesehen : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb2025 then none else some (decide (bisher < 2) || abgesehen)

/-- § 33a Abs 2 und 4: Ist die Fortbildungspflicht am Tag `tag` verletzt? Zumindest sechs Stunden innerhalb von drei Jahren.
    `fristBeginn`: Tag, ab dem die drei Jahre laufen (**Lesart:** die Bestellung, danach die letzte erfüllte Frist; der Text
    nennt den Beginn nicht). `stunden`: seither besucht. `verlaengertBis`: Ende einer Verlängerung nach Abs 4. Erst nach Ablauf
    der Frist (Jahrestag bzw. Verlängerung) ist sie verletzt. Wer eine Verlängerung hat, muss außerdem an der nächsten
    Veranstaltung teilnehmen (Abs 4 Satz 2): `naechsteVersaeumt` (nur mit Verlängerung von Bedeutung) sagt, ob diese schon
    vorbei ist und versäumt wurde. `none` vor dem 20. August 2024.
    @key 10000088/p33a/abs2/satz1
    @key 10000088/p33a/abs2/satz2
    @key 10000088/p33a/abs4 -/
def fortbildungVerletzt (stunden : Nat) (fristBeginn : Datum) (verlaengertBis : Option Datum) (naechsteVersaeumt : Bool)
    (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAbAugust2024 then none
  else
    let abgelaufen := Datum.lt (Datum.plusJahre fristBeginn 3) tag &&
      (match verlaengertBis with
       | none => true
       | some v => Datum.lt v tag)
    some ((verlaengertBis.isSome && naechsteVersaeumt) || (decide (stunden < 6) && abgelaufen))

/-- § 33 Abs 5: Zulassung zur Jagdaufseherprüfung: gültige Tiroler Jagdkarte, in den fünf vorausgegangenen Jagdjahren eine
    Jagdkarte, ein Lehrgang, mindestens 250 Stunden Revierpraxis, Erste Hilfe.
    @key 10000088/p33/abs5 -/
def aufseherZulassung (gueltigeKarte jagdjahreImBesitz lehrgang : Bool) (praxisStunden : Nat) (ersteHilfe : Bool) (tag : Datum) :
    Option Bool :=
  if Datum.lt tag giltAb2023 then none
  else some (gueltigeKarte && jagdjahreImBesitz && lehrgang && decide (250 ≤ praxisStunden) && ersteHilfe)

/-- § 33 Abs 6: Zulassung zur Berufsjägerprüfung: 18 Jahre, gültige Jagdkarte, Berufsjägerlehre, Waldaufseher-Ausbildung,
    Lehrgang, Erste Hilfe.
    @key 10000088/p33/abs6 -/
def berufsjaegerZulassung (alter : Nat) (karte lehre waldaufseherKenntnisse lehrgang ersteHilfe : Bool) (tag : Datum) :
    Option Bool :=
  if Datum.lt tag giltAb2023 then none
  else some (decide (18 ≤ alter) && karte && lehre && waldaufseherKenntnisse && lehrgang && ersteHilfe)

/-- § 33 Abs 11: Sowohl ein Prüfungsgegenstand als auch die ganze Prüfung höchstens zweimal wiederholen. `antritte` sind die
    bisherigen Antritte (der erste ist keine Wiederholung; ohne Antritt gibt es keine).
    @key 10000088/p33/abs11 -/
def wiederholungZulaessig (antritte : Nat) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAb2023 then none else some (decide (1 ≤ antritte) && decide (antritte ≤ 2))

/-- Was ein Jagdschutzorgan antrifft (§ 35 Abs 2 lit c). `erkennbarerDiensthund`: als Haus- oder Gebrauchshund erkennbar, in
    Dienst verwendet und nur vorübergehend der Einwirkung entzogen. -/
inductive Tier where
  | hund (wildernd ausserEinwirkung gefahrFuerWild erkennbarerDiensthund : Bool)
  | katze (meterZumHaus : Nat) (wildernd : Bool)
  deriving Repr

/-- § 35 Abs 2 lit c: Darf das Organ das Tier töten? Hunde: wildernd, oder außer der Einwirkung und offensichtlich eine Gefahr
    für das Wild; der erkennbare Diensthund nie. Katzen: mehr als 1 000 Meter vom nächsten bewohnten Haus oder wildernd.
    **Lesart:** Der Schutz des Satz 2 gilt für jeden Hund, auf den seine Merkmale zutreffen, auch für einen wildernden.
    **Annahme:** Handelnde Person ist ein nach § 31 Abs 1 und 2 mit § 34 Abs 1 bestelltes Jagdschutzorgan (für andere § 35 Abs 5).
    @key 10000088/p35/abs2/satz1
    @key 10000088/p35/abs2/litc -/
def toetenZulaessig (t : Tier) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAbAugust2024 then none
  else some (match t with
    | .hund wildernd ausser gefahr dienst => (wildernd || (ausser && gefahr)) && !dienst
    | .katze m wildernd => decide (1000 < m) || wildernd)

/-- § 35 Abs 2 lit b: Darf das Organ auf frischer Tat Betretene festnehmen? Einer der drei Gründe: unbekannt, ohne Ausweis und
    nicht sofort feststellbar; Fluchtgefahr; Fortsetzung trotz Abmahnung. Ohne Betreten auf frischer Tat nie. Verhältnismäßigkeit
    und Schonung sind nicht geprüft.
    @key 10000088/p35/abs2/litb -/
def festnahmeZulaessig (aufFrischerTat unbekanntOhneAusweisNichtFeststellbar fluchtgefahr setztFort : Bool) (tag : Datum) :
    Option Bool :=
  if Datum.lt tag giltAbAugust2024 then none
  else some (aufFrischerTat && (unbekanntOhneAusweisNichtFeststellbar || fluchtgefahr || setztFort))

/-- § 35 Abs 1: Waffengebrauch nur gegen einen gegenwärtigen oder unmittelbar drohenden rechtswidrigen Angriff auf ein Leben
    und nur so weit notwendig. Verhältnismäßigkeit nicht geprüft.
    @key 10000088/p35/abs1 -/
def waffengebrauchZulaessig (angriffAufLeben rechtswidrig gegenwaertigOderDrohend notwendig : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAbAugust2024 then none else some (angriffAufLeben && rechtswidrig && gegenwaertigOderDrohend && notwendig)

/-- § 35 Abs 2 lit a: Darf das Organ eine Person anhalten (auch als Fahrzeuglenker), zum Nachweis der Identität auffordern und der
    Bezirksverwaltungsbehörde anzeigen? Wenn es sie bei einer jagdrechtlichen Verwaltungsübertretung auf frischer Tat betritt, sie im
    Verdacht einer solchen steht oder sie Gegenstände besitzt, die offensichtlich davon herrühren. `none` vor dem 20. August 2024.
    Verhältnismäßigkeit nicht geprüft.
    @key 10000088/p35/abs2/lita -/
def anhaltenZulaessig (aufFrischerTat verdacht besitzHerruehrend : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAbAugust2024 then none else some (aufFrischerTat || verdacht || besitzHerruehrend)

/-- § 35 Abs 2 lit a: Darf das Organ eine Sache vorläufig abnehmen? Nur den genannten Personen (`anhaltenZulaessig`) und nur Wild,
    Abwurfstangen, Waffen, Fanggeräte und Hunde (`genannteSache`), gegen Übernahmsbescheinigung. Verhältnismäßigkeit nicht geprüft.
    @key 10000088/p35/abs2/lita -/
def abnahmeZulaessig (aufFrischerTat verdacht besitzHerruehrend genannteSache : Bool) (tag : Datum) : Option Bool :=
  (anhaltenZulaessig aufFrischerTat verdacht besitzHerruehrend tag).map (· && genannteSache)

/-- § 35 Abs 2 lit a: Darf das Organ mitgeführte Fahrzeuge und Behältnisse wie Rucksäcke untersuchen? Von Personen, gegen die sich der
    Verdacht einer jagdrechtlichen Verwaltungsübertretung richtet. **Lesart:** Wer auf frischer Tat betreten wird, steht auch unter diesem
    Verdacht. Der bloße Besitz herrührender Gegenstände nennt der Satz hier nicht. Verhältnismäßigkeit nicht geprüft.
    @key 10000088/p35/abs2/lita -/
def untersuchungZulaessig (aufFrischerTat verdacht : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag giltAbAugust2024 then none else some (aufFrischerTat || verdacht)

/-- § 34 Abs 6: Ist die Bestellung zu widerrufen? Wenn nachträglich ein Umstand bekannt wird oder eintritt, der sie ausgeschlossen
    hätte (lit a), das Organ den Jagdschutz zurücklegt (lit b), der Berechtigte an seiner Stelle ein neues Organ vorschlägt und dessen
    Bestellung nach Anhören im Interesse des Jagdschutzes erforderlich scheint (lit c), das Organ nach Ende der Pacht nicht neuerlich
    vorgeschlagen wird (lit d) oder es seiner Fortbildungsverpflichtung nach § 33a nicht nachkommt (lit e, `fortbildungVerletzt`).
    `none` vor dem 10. Mai 2025.
    @key 10000088/p34/abs6 -/
def widerrufZwingend (ausschlussgrundNachtraeglich : Wertung) (zurueckgelegt neuerVorschlag : Bool)
    (neuesOrganErforderlich : Wertung) (nachPachtEndeNichtVorgeschlagen fortbildungNichtErfuellt : Bool) (tag : Datum) :
    Option Wertung :=
  if Datum.lt tag giltAb2025 then none
  else some (Wertung.oder ausschlussgrundNachtraeglich
    (Wertung.oder (.ofBool (zurueckgelegt || nachPachtEndeNichtVorgeschlagen || fortbildungNichtErfuellt))
      (Wertung.und (.ofBool neuerVorschlag) neuesOrganErforderlich)))

/-- § 35 Abs 5: Wer darf außer den Organen wildernde Hunde und Katzen töten? Die Jagdausübungsberechtigten und mit ihrer
    schriftlichen Zustimmung Jagdgäste mit einer für das ganze Jagdjahr gültigen Jagderlaubnis.
    @key 10000088/p35/abs5 -/
def befugnisNachLitC (jagdausuebungsberechtigt jagdgast schriftlicheZustimmung ganzjahresErlaubnis : Bool) : Bool :=
  jagdausuebungsberechtigt || (jagdgast && schriftlicheZustimmung && ganzjahresErlaubnis)

/-! ## Sätze -/

/-- 2 000 Hektar mit viel Wald genügen nicht, 2 001 mit 1 500 Hektar Wald schon, 1 499 Hektar Wald nicht; über 3 000 ohne
    Wald genügt. -/
theorem berufsjaeger_grenzen :
    berufsjaegerPflicht 2000 2000 false ⟨2026, 1, 1⟩ = some false ∧
    berufsjaegerPflicht 2001 1500 false ⟨2026, 1, 1⟩ = some true ∧
    berufsjaegerPflicht 2001 1499 false ⟨2026, 1, 1⟩ = some false ∧
    berufsjaegerPflicht 3000 0 false ⟨2026, 1, 1⟩ = some false ∧
    berufsjaegerPflicht 3001 0 false ⟨2026, 1, 1⟩ = some true ∧
    berufsjaegerPflicht 3001 0 true ⟨2026, 1, 1⟩ = some false ∧
    berufsjaegerPflicht 3001 0 false ⟨2025, 5, 9⟩ = none ∧
    berufsjaegerPflicht 2001 5000 false ⟨2026, 1, 1⟩ = none := by decide +kernel

/-- Am dritten Jahrestag zählt die Übertretung noch, am Tag danach nicht; eine Verurteilung zählt ohne Fristende. -/
theorem unzuverlaessig_grenze :
    regelfallUnzuverlaessig ⟨some ⟨2023, 6, 1⟩, none, false⟩ ⟨2026, 6, 1⟩ = some true ∧
    regelfallUnzuverlaessig ⟨some ⟨2023, 6, 1⟩, none, false⟩ ⟨2026, 6, 2⟩ = some false ∧
    regelfallUnzuverlaessig ⟨none, some ⟨2023, 6, 1⟩, false⟩ ⟨2026, 6, 1⟩ = some true ∧
    regelfallUnzuverlaessig ⟨none, none, true⟩ ⟨2036, 6, 1⟩ = some true := by decide +kernel

/-- Die Verhältnismäßigkeit kann den Regelfall aufheben, ersetzt aber die übrige Verlässlichkeit nicht. -/
theorem verlaesslich_faelle :
    verlaesslich true .ja .ja = .ja ∧ verlaesslich true .offen .ja = .offen ∧ verlaesslich true .nein .ja = .nein ∧
    verlaesslich true .ja .nein = .nein ∧ verlaesslich false .nein .ja = .ja := by decide

/-- Bis zum dritten Jahrestag genügt die Prüfung allein; danach braucht es eine Fortbildung. Eine ältere als drei Jahre
    lässt die Frage offen. -/
theorem fach_grenze :
    fachlichGeeignet (some ⟨2022, 3, 1⟩) none ⟨2025, 3, 1⟩ = some .ja ∧
    fachlichGeeignet (some ⟨2022, 3, 1⟩) none ⟨2025, 3, 2⟩ = some .nein ∧
    fachlichGeeignet (some ⟨2015, 1, 1⟩) (some ⟨2023, 6, 1⟩) ⟨2026, 6, 1⟩ = some .ja ∧
    fachlichGeeignet (some ⟨2015, 1, 1⟩) (some ⟨2023, 6, 1⟩) ⟨2026, 6, 2⟩ = some .offen ∧
    fachlichGeeignet (some ⟨2015, 1, 1⟩) (some ⟨2014, 6, 1⟩) ⟨2026, 6, 1⟩ = some .nein ∧
    fachlichGeeignet none (some ⟨2025, 1, 1⟩) ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

/-- Mehr als 1 000 Meter, nicht schon 1 000; wildernd auch beim Haus. -/
theorem katze_grenze :
    toetenZulaessig (.katze 1000 false) ⟨2026, 1, 1⟩ = some false ∧ toetenZulaessig (.katze 1001 false) ⟨2026, 1, 1⟩ = some true ∧
    toetenZulaessig (.katze 10 true) ⟨2026, 1, 1⟩ = some true := by decide +kernel

/-- Widerrufen werden muss aus jedem der fünf Gründe; der neue Vorschlag allein genügt nicht. -/
theorem widerruf_gruende_tir_jagd :
    widerrufZwingend .ja false false .nein false false ⟨2026, 1, 1⟩ = some .ja ∧
    widerrufZwingend .nein true false .nein false false ⟨2026, 1, 1⟩ = some .ja ∧
    widerrufZwingend .nein false true .ja false false ⟨2026, 1, 1⟩ = some .ja ∧
    widerrufZwingend .nein false true .nein false false ⟨2026, 1, 1⟩ = some .nein ∧
    widerrufZwingend .nein false true .offen false false ⟨2026, 1, 1⟩ = some .offen ∧
    widerrufZwingend .nein false false .ja false false ⟨2026, 1, 1⟩ = some .nein ∧
    widerrufZwingend .nein false false .nein true false ⟨2026, 1, 1⟩ = some .ja ∧
    widerrufZwingend .nein false false .nein false true ⟨2026, 1, 1⟩ = some .ja ∧
    widerrufZwingend .offen false false .nein false false ⟨2026, 1, 1⟩ = some .offen ∧
    widerrufZwingend .ja true true .ja true true ⟨2025, 5, 9⟩ = none := by decide +kernel

/-- Anhalten aus jedem der drei Anlässe; abnehmen nur die genannten Sachen; untersuchen nicht schon wegen bloßen Besitzes. -/
theorem befugnisse_lit_a :
    anhaltenZulaessig true false false ⟨2026, 1, 1⟩ = some true ∧ anhaltenZulaessig false true false ⟨2026, 1, 1⟩ = some true ∧
    anhaltenZulaessig false false true ⟨2026, 1, 1⟩ = some true ∧ anhaltenZulaessig false false false ⟨2026, 1, 1⟩ = some false ∧
    abnahmeZulaessig false false true true ⟨2026, 1, 1⟩ = some true ∧ abnahmeZulaessig true true true false ⟨2026, 1, 1⟩ = some false ∧
    abnahmeZulaessig false false false true ⟨2026, 1, 1⟩ = some false ∧ untersuchungZulaessig false true ⟨2026, 1, 1⟩ = some true ∧
    untersuchungZulaessig true false ⟨2026, 1, 1⟩ = some true ∧ untersuchungZulaessig false false ⟨2026, 1, 1⟩ = some false ∧
    anhaltenZulaessig true true true ⟨2024, 8, 19⟩ = none ∧ untersuchungZulaessig true true ⟨2024, 8, 19⟩ = none := by decide +kernel

/-- Erster Tag der jeweiligen Fassung. -/
example : anhaltenZulaessig true false false ⟨2024, 8, 20⟩ = some true ∧ untersuchungZulaessig true false ⟨2024, 8, 20⟩ = some true ∧
    widerrufZwingend .ja false false .nein false false ⟨2025, 5, 10⟩ = some .ja := by decide +kernel

/-- Der erkennbare Diensthund darf nie getötet werden. -/
theorem diensthund_nie (w a g : Bool) (tag : Datum) (h : Datum.lt tag giltAbAugust2024 = false) :
    toetenZulaessig (.hund w a g true) tag = some false := by
  simp [toetenZulaessig, h]

/-- Ein Hund, der nur außer der Einwirkung ist, ohne Gefahr für das Wild, darf nicht getötet werden. -/
theorem hund_ohne_gefahr :
    toetenZulaessig (.hund false true false false) ⟨2026, 1, 1⟩ = some false ∧
    toetenZulaessig (.hund false true true false) ⟨2026, 1, 1⟩ = some true ∧
    toetenZulaessig (.hund true false false false) ⟨2026, 1, 1⟩ = some true := by decide +kernel

example : weitereBestellungZulaessig 1 false ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : weitereBestellungZulaessig 2 false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : weitereBestellungZulaessig 2 true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : fortbildungVerletzt 5 ⟨2022, 9, 1⟩ none false ⟨2025, 9, 1⟩ = some false ∧
    fortbildungVerletzt 5 ⟨2022, 9, 1⟩ none false ⟨2025, 9, 2⟩ = some true ∧
    fortbildungVerletzt 6 ⟨2022, 9, 1⟩ none false ⟨2026, 1, 1⟩ = some false ∧
    fortbildungVerletzt 0 ⟨2022, 9, 1⟩ (some ⟨2026, 6, 30⟩) false ⟨2026, 6, 30⟩ = some false ∧
    fortbildungVerletzt 0 ⟨2022, 9, 1⟩ (some ⟨2026, 6, 30⟩) false ⟨2026, 7, 1⟩ = some true ∧
    fortbildungVerletzt 0 ⟨2022, 9, 1⟩ (some ⟨2026, 6, 30⟩) true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : regelfallUnzuverlaessig ⟨some ⟨2026, 7, 1⟩, none, false⟩ ⟨2026, 6, 1⟩ = some false := by decide +kernel
example : aufseherZulassung true true true 250 true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : aufseherZulassung true true true 249 true ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : berufsjaegerZulassung 18 true true true true true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : berufsjaegerZulassung 17 true true true true true ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : wiederholungZulaessig 0 ⟨2026, 1, 1⟩ = some false ∧ wiederholungZulaessig 1 ⟨2026, 1, 1⟩ = some true ∧
    wiederholungZulaessig 2 ⟨2026, 1, 1⟩ = some true ∧ wiederholungZulaessig 3 ⟨2026, 1, 1⟩ = some false := by
  decide +kernel
example : festnahmeZulaessig false true true true ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : festnahmeZulaessig true false false false ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : festnahmeZulaessig true false true false ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : waffengebrauchZulaessig true true true true ⟨2026, 1, 1⟩ = some true := by decide +kernel
example : waffengebrauchZulaessig false true true true ⟨2026, 1, 1⟩ = some false := by decide +kernel
example : befugnisNachLitC false true true false = false ∧ befugnisNachLitC false true true true = true ∧
    befugnisNachLitC true false false false = true := by decide

end AustrianLawLean.TirJagdG.Jagdschutz
