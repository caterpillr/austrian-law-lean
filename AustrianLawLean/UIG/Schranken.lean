import AustrianLawLean.UIG.Begriff
import AustrianLawLean.DSG.Grundrecht

/-!
# Kerndaten (§ 4 Abs 2), Mitteilungsschranken und Ablehnungsgründe (§§ 6, 7 UIG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. UIG § 4 (`NOR40062555`), § 6 (`NOR40209172`),
§ 7 (`NOR40062558`); DSG Art 1 § 1 (`NOR40139563`).

Zitate:
* **§ 4 Abs 2 UIG:** „Dem freien Zugang unterliegen jedenfalls Informationen über 1. den Zustand von
  Umweltbestandteilen wie Wasser, Luft und Atmosphäre, Boden, die Artenvielfalt und ihre Bestandteile
  einschließlich genetisch veränderter Organismen und natürliche Lebensräume, sowie die
  Wechselwirkungen zwischen diesen Bestandteilen; 2. die Lärmbelastung oder Belastung durch Strahlen
  einschließlich der durch radioaktiven Abfall verursachten; 3. Emissionen gemäß § 2 Z 2 in die
  Umwelt in zeitlich aggregierter oder statistisch dargestellter Form; 4. eine Überschreitung von
  Emissionsgrenzwerten; 5. den Verbrauch der natürlichen Ressourcen Wasser, Luft oder Boden in
  aggregierter oder statistisch dargestellter Form.“
* **§ 6 Abs 1 UIG:** „Die Mitteilung von Umweltinformationen darf unterbleiben, wenn 1. sich das
  Informationsbegehren auf die Übermittlung interner Mitteilungen bezieht; 2. das Informationsbegehren
  offenbar missbräuchlich gestellt wurde; 3. das Informationsbegehren zu allgemein geblieben ist; 4.
  das Informationsbegehren Material, das gerade vervollständigt wird, noch nicht abgeschlossene
  Schriftstücke oder noch nicht aufbereitete Daten betrifft.“
* **§ 6 Abs 2 UIG:** „Andere als die in § 4 Abs. 2 genannten Umweltinformationen sind unbeschadet der
  Mitteilungsschranken des Abs. 1 mitzuteilen, sofern ihre Bekanntgabe keine negativen Auswirkungen
  hätte auf: 1. internationale Beziehungen, die Aufrechterhaltung der öffentlichen Sicherheit oder die
  umfassende Landesverteidigung; 2. den Schutz von Umweltbereichen, auf die sich die Informationen
  beziehen; 3. die Vertraulichkeit personenbezogener Daten, sofern ein schutzwürdiges Interesse an der
  Geheimhaltung im Sinne der Verordnung (EU) 2016/679 […] sowie des Datenschutzgesetzes, BGBl. I Nr.
  165/1999 idF BGBl. I Nr. 24/2018, besteht; 4. Geschäfts- oder Betriebsgeheimnisse, sofern diese
  durch innerstaatliches oder gemeinschaftliches Recht geschützt sind, um berechtigte wirtschaftliche
  Interessen, einschließlich des öffentlichen Interesses an der Wahrung der Geheimhaltung von
  statistischen Daten und des Steuergeheimnisses, zu schützen; 5. Rechte an geistigem Eigentum; 6.
  die Vertraulichkeit der Beratungen von informationspflichtigen Stellen, sofern eine derartige
  Vertraulichkeit gesetzlich vorgesehen ist; 7. laufende Gerichtsverfahren, die Möglichkeit einer
  Person, ein faires Verfahren zu erhalten, oder die Möglichkeiten einer Behörde, Untersuchungen
  strafrechtlicher oder disziplinarrechtlicher Art durchzuführen.“
* **§ 6 Abs 3 UIG:** „Das Interesse einer Partei an der Geheimhaltung von Geschäfts- und
  Betriebsgeheimnissen ist nur schutzwürdig, wenn durch die Veröffentlichung von Umweltinformationen
  ein Geschäfts- und Betriebsgeheimnis unmittelbar oder mittelbar durch die Möglichkeit von
  Rückschlüssen offengelegt werden kann und dadurch ein nicht nur geringfügiger wirtschaftlicher
  Nachteil des Inhabers des Geschäfts- und Betriebsgeheimnisses eintreten kann. Besteht dieser
  wirtschaftliche Nachteil bloß auf Grund einer Minderung des Ansehens der Partei in der
  Öffentlichkeit infolge des Bekanntwerdens umweltbelastender Tätigkeiten, so besteht kein
  schutzwürdiges Interesse an der Geheimhaltung.“
* **§ 6 Abs 4 UIG:** „Die in Abs. 1 und 2 genannten Mitteilungsschranken und Ablehnungsgründe sind eng
  auszulegen, wobei im Einzelfall das öffentliche Interesse an der Bekanntgabe der
  Umweltinformationen zu berücksichtigen ist. In jedem Einzelfall ist das öffentliche Interesse an
  der Bekanntgabe gegen das Interesse an der Verweigerung der Bekanntgabe abzuwägen. Öffentliches
  Interesse an der Bekanntgabe kann insbesondere im Schutz folgender Rechtsgüter liegen: 1. Schutz der
  Gesundheit; 2. Schutz vor nachhaltigen oder schwerwiegenden Umweltbelastungen; oder 3. Schutz der
  Rechte und Freiheiten anderer.“
* **§ 7 Abs 1 UIG:** „Besteht Grund zu der Annahme, daß durch die Mitteilung der begehrten Information
  ein schutzwürdiges Geschäfts- und Betriebsgeheimnis im Sinne des § 6 Abs. 2 Z 4 berührt sein könnte,
  haben die informationspflichtigen Stellen den/die Inhaber/in des Geschäfts- und
  Betriebsgeheimnisses vom Informationsbegehren zu verständigen und aufzufordern, innerhalb von zwei
  Wochen bekanntzugeben, ob Tatsachen, die der begehrten Mitteilung unterliegen können, geheimgehalten
  werden sollen. In diesem Fall hat der/die Inhaber/in des möglichen Geschäfts- und
  Betriebsgeheimnisses das Interesse an der Geheimhaltung zu begründen.“
* **§ 7 Abs 2 UIG:** „Hat sich der/die Betroffene gegen eine Mitteilung ausgesprochen und werden die
  begehrten Informationen nach Prüfung der Begründung des Geheimhaltungsinteresses und Vornahme der
  Interessensabwägung gemäß § 6 Abs. 2, 3 und 4 mitgeteilt, so ist der/die Betroffene von der
  Mitteilung an den/die Informationssuchende/n schriftlich zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UIG §6" --gericht Vwgh` (25 Treffer, alle gelesen).
* **VwGH Ra 2023/03/0110** (ECLI:AT:VWGH:2024:RA2023030110.L06): Die Mitteilungsschranken des § 6
  Abs 1 UIG gelten für sämtliche Umweltinformationen; die Ablehnungsgründe des § 6 Abs 2 UIG greifen
  hingegen ausschließlich für solche Umweltinformationen, die nicht bereits in § 4 Abs 2 UIG genannt
  sind (`kerndaten_verdraengen_abs2`, `abs1_gilt_auch_fuer_kerndaten`).
* **VwGH Ra 2023/03/0110** (ECLI:AT:VWGH:2024:RA2023030110.L08), Rechtssatz: Dass die
  begehrten Umweltinformationen im Zivilprozess nicht im Wege der §§ 303 ff ZPO erlangt werden können,
  begründet allein noch keine negative Auswirkung auf ein faires Verfahren nach § 6 Abs. 2 Z 7 UIG
  (`zpo_unerlangbarkeit_allein_kein_z7_grund`).
* **VwGH Ro 2023/02/0016** (ECLI:AT:VWGH:2025:RO2023020016.J06), Rechtssatz: Wirtschaftliche Ziele
  der Informationssuchenden oder erfolglose Versuche einer Akteneinsicht begründen für sich allein noch
  keine offenbare Missbräuchlichkeit im Sinn des § 6 Abs. 1 Z 2 UIG
  (`wirtschaftliche_ziele_allein_nicht_missbraeuchlich`).
* **VwGH Ra 2022/04/0089** (ECLI:AT:VWGH:2024:RA2022040089.L09), Stammrechtssatz (aus 2014/02/0006, zum
  AuskunftspflichtG): Betrifft ein Ersuchen Tatsachen, die dem Auskunftswerber ohnehin aus eigener Wahrnehmung
  bekannt sind, ist es als missbräuchlich anzusehen. Der Rechtssatz ist bei § 6 Abs 1 Z 2 UIG
  verzeichnet; das Modell hat dafür keinen eigenen Parameter, wer das annimmt, setzt `offenbarMissbraeuchlich`.
* **VwGH Ra 2020/07/0065** (ECLI:AT:VWGH:2021:RA2020070065.L03 und .L04), Rechtssätze: Die Einschränkung
  „in zeitlich aggregierter oder statistisch dargestellter Form“ in § 4 Abs 2 Z 3 UIG ist wegen
  Art 4 Abs 2 UAbs 2 letzter Satz RL 2003/4/EG unanwendbar; Informationen über Emissionen in die Umwelt
  unterliegen daher dem freien Zugang, und Geschäfts- oder Betriebsgeheimnisse dürfen ihnen nicht entgegengehalten
  werden (siehe Spannungen).
* **VwGH 2010/03/0035** (ECLI:AT:VWGH:2012:2010030035.X05), Rechtssatz: Eine Ablehnung wegen „zu allgemein
  geblieben“ (§ 6 Abs 1 Z 3 UIG) ist nur nach einem vorherigen Verbesserungsauftrag zulässig (`zuAllgemein`;
  im Modell geht `UIG.Zugang.entscheide` dem voraus: `praezisierungAuftragen`).

## Spannungen

### Informationen über Emissionen sind auch ohne Aggregierung frei zugänglich
**Art:** Unionsrecht

**Wortlaut:** § 4 Abs 2 Z 3 „Emissionen gemäß § 2 Z 2 in die Umwelt in zeitlich aggregierter oder statistisch dargestellter Form“ (`NOR40062555`)

**Rechtsprechung:** VwGH Ra 2020/07/0065 (6. 7. 2021), `ECLI:AT:VWGH:2021:RA2020070065.L03`: Die nationalen Behörden und Gerichte sind verpflichtet, die Einschränkung „in zeitlich aggregierter oder statistisch dargestellter Form“ „unangewendet zu lassen“; Informationen über Emissionen in die Umwelt unterliegen daher „dem freien Zugang“.

**Modell:** folgt der Rechtsprechung: Die Kategorie `KernKategorie.emissionen` hat keine Aggregierungsbedingung (`kerndaten_verdraengen_abs2` gilt für sie wie für jede Kerngruppe). Nach dem Wortlaut allein fielen nur aggregierte oder statistisch dargestellte Emissionsinformationen darunter, einzelne Messwerte unter § 6 Abs 2 Z 4.

## Befunde

* **Kerndaten brechen die Ablehnungsgründe des § 6 Abs 2 (`kerndaten_verdraengen_abs2`):** Informationen über
  den Zustand von Umweltbestandteilen, Lärm/Strahlen, Emissionen (nach VwGH Ra 2020/07/0065 auch nicht
  aggregiert, siehe Spannungen), Grenzwertüberschreitungen und aggregierten Ressourcenverbrauch (§ 4 Abs 2)
  können nicht auf die Gründe des § 6 Abs 2 gestützt verweigert werden: Geschäfts- und Betriebsgeheimnisse
  (Z 4), geistiges Eigentum (Z 5), laufende Gerichtsverfahren (Z 7), Vertraulichkeit personenbezogener Daten
  (Z 3) und die übrigen. § 6 Abs 1 und die Abwägung nach Abs 4 bleiben. Ob das Datenschutzrecht (DSGVO,
  § 1 DSG) bei personenbezogenen Kerndaten unabhängig von § 6 Abs 2 Z 3 Grenzen setzt, ist nicht modelliert.
  Im IFG gibt es diesen Vorrang nicht: Dort wägt § 6 Abs 1 IFG bei jeder Information ab (`IFG.Geheimhaltung`).
* **§ 6 Abs 1 gilt auch bei Kerndaten (`abs1_gilt_auch_fuer_kerndaten`):** Interne Mitteilungen,
  offenbarer Missbrauch, zu allgemeine Begehren und unfertiges Material (§ 6 Abs 1) dürfen auch bei
  Informationen nach § 4 Abs 2 zur Unterlassung führen (VwGH Ra 2023/03/0110 L06), vorbehaltlich
  der Abwägung nach Abs 4.
* **Ansehensschaden schützt Betriebsgeheimnisse nie (`ansehensminderung_kein_geheimnis`):** Droht ein
  wirtschaftlicher Nachteil bloß wegen öffentlicher Kritik an umweltbelastenden Tätigkeiten, besteht
  nach § 6 Abs 3 Satz 2 kein schutzwürdiges Geheimhaltungsinteresse.
* **Zwei Wochen Äußerungsfrist für Betroffene (`geschaeftsgeheimnis_anhoerung_grenze`):** Der Inhaber
  eines möglichen Betriebsgeheimnisses soll sich binnen zwei Wochen äußern (§ 7 Abs 1). Das Modell liest das
  als 14 Tage (Lesart: das Gesetz sagt nicht, wie die Wochenfrist gerechnet wird; die Verschiebung nach § 33
  Abs 2 AVG ist nicht eingerechnet).

**Sätze, die nur eine Definition entfalten:** `wirtschaftliche_ziele_allein_nicht_missbraeuchlich` und
`zpo_unerlangbarkeit_allein_kein_z7_grund` zeigen nur, dass `Abs1.erfuellt` und `Abs2.grundVorhanden` die Felder
`nurWirtschaftlicheZieleOderAkteneinsicht` und `nurZpoUnerlangbar` nicht lesen; die Rechtssätze selbst
(Ro 2023/02/0016, Ra 2023/03/0110 L08) sind der Grund dafür, nicht das Ergebnis eines Beweises.
`ansehensminderung_kein_geheimnis`, `abs1_gilt_auch_fuer_kerndaten` und `oeffentliches_interesse_bricht_schranke`
entfalten `schutzwuerdig` und `pruefeSchranken`; `kerndaten_verdraengen_abs2` ebenso, trägt aber als Aussage die
Rangfolge, die der Rechtssatz (L06) vorgibt.

**Annahmen:** (1) Ob ein Ablehnungsgrund nach Abs 1 oder Abs 2 Z 1, 2, 5, 6, 7 negative Auswirkungen
hat und wie die Interessenabwägung des Abs 4 im Einzelfall ausgeht, sind Parameter. (2) Das Modell
betrachtet die ungeteilte Information; eine teilweise Aussonderung geheimer Teile ist unter „Nicht
modelliert“ ausgewiesen (§ 5 Abs 3 UIG verlangt die Mitteilung „unter Bedachtnahme auf“ die Schranken; ob
daraus eine Pflicht zur Teilmitteilung folgt, ist nicht geprüft). (3) Die Äußerungsfrist des § 7 Abs 1 wird
als 14 Tage gelesen (siehe oben, Lesart).

## Nicht modelliert

* Teilweise Mitteilung abtrennbarer nicht geheimer Bestandteile und Pflichten zur teilweisen
  Aussonderung.
* In-camera-Prüfung, konkrete Maßstäbe der Abwägung nach § 6 Abs 4 sowie strafrechtliche und
  disziplinarrechtliche Folgen außerhalb des UIG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UIG.Schranken

open AustrianLawLean.DSG

/-- Die fünf Kerngruppen des § 4 Abs 2 UIG, für die die Ablehnungsgründe des § 6 Abs 2 nicht gelten. -/
inductive KernKategorie where
  /-- § 4 Abs 2 Z 1: Zustand von Umweltbestandteilen (§ 2 Z 1). -/
  | zustandBestandteile
  /-- § 4 Abs 2 Z 2: Lärm- oder Strahlenbelastung. -/
  | laermUndStrahlen
  /-- § 4 Abs 2 Z 3: Emissionen gemäß § 2 Z 2 in die Umwelt. Nach dem Wortlaut nur „in zeitlich aggregierter
      oder statistisch dargestellter Form“; die Einschränkung ist nach VwGH Ra 2020/07/0065 (L03) unanwendbar,
      das Modell folgt dem (siehe Spannungen). -/
  | emissionen
  /-- § 4 Abs 2 Z 4: Überschreitung von Emissionsgrenzwerten (auch einzeln, nicht aggregiert). -/
  | grenzwertUeberschreitung
  /-- § 4 Abs 2 Z 5: Verbrauch von Wasser, Luft oder Boden in aggregierter oder statistischer Form. -/
  | ressourcenAggregiert
  deriving DecidableEq, Repr

/-- Mitteilungsschranken des § 6 Abs 1 Z 1 bis 4 UIG (gelten für alle Umweltinformationen). -/
structure Abs1 where
  /-- § 6 Abs 1 Z 1: Interne Mitteilungen. -/
  interneMitteilung : Bool := false
  /-- § 6 Abs 1 Z 2: Offenbar missbräuchlich (VwGH Ro 2023/02/0016: wirtschaftliche Ziele oder
      erfolglose Akteneinsicht allein genügen nicht; VwGH Ra 2022/04/0089: Tatsachen, die dem Auskunftswerber
      aus eigener Wahrnehmung bekannt sind, sind als missbräuchlich anzusehen). -/
  offenbarMissbraeuchlich : Bool := false
  /-- § 6 Abs 1 Z 3: Zu allgemein geblieben (nach Präzisierungsauftrag nach § 5 Abs 1, VwGH 2010/03/0035). -/
  zuAllgemein : Bool := false
  /-- § 6 Abs 1 Z 4: Material in Vervollständigung, unabgeschlossene Schriftstücke, unaufbereitete
      Daten. -/
  unabgeschlossen : Bool := false
  /-- Zum Test der Rechtsprechung (VwGH Ro 2023/02/0016): Bloße Angabe wirtschaftlicher Ziele oder
      erfolgloser anderer Akteneinsicht; für sich kein Ablehnungsgrund. Das Feld hat im Modell absichtlich
      keine Wirkung (`erfuellt` liest es nicht). -/
  nurWirtschaftlicheZieleOderAkteneinsicht : Bool := false
  deriving DecidableEq, Repr

/-- Ist ein Tatbestand des § 6 Abs 1 erfüllt? -/
def Abs1.erfuellt (a : Abs1) : Bool :=
  a.interneMitteilung || a.offenbarMissbraeuchlich || a.zuAllgemein || a.unabgeschlossen

/-- Voraussetzungen für ein schutzwürdiges Geschäfts- und Betriebsgeheimnis nach § 6 Abs 2 Z 4 iVm
    Abs 3 UIG. -/
structure Geschaeftsgeheimnis where
  /-- § 6 Abs 2 Z 4: Durch innerstaatliches oder Unionsrecht geschütztes Geheimnis berührt. -/
  geschuetzt : Bool := false
  /-- § 6 Abs 3 Satz 1: Unmittelbare oder mittelbare Offenlegung durch Rückschlüsse möglich. -/
  rueckschlussMoeglich : Bool := false
  /-- § 6 Abs 3 Satz 1: Mehr als bloß geringfügiger wirtschaftlicher Nachteil droht. -/
  nichtGeringfuegigerNachteil : Bool := false
  /-- § 6 Abs 3 Satz 2: Der Nachteil beruht bloß auf Ansehensminderung wegen Bekanntwerdens
      umweltbelastender Tätigkeiten (dann kein schutzwürdiges Interesse). -/
  blossAnsehensminderung : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Z 4 iVm Abs 3 UIG: Schutzwürdiges Geschäfts- oder Betriebsgeheimnis. -/
def Geschaeftsgeheimnis.schutzwuerdig (g : Geschaeftsgeheimnis) : Bool :=
  g.geschuetzt && g.rueckschlussMoeglich && g.nichtGeringfuegigerNachteil && !g.blossAnsehensminderung

/-- § 6 Abs 2 Z 1 bis 7 UIG (gelten nur außerhalb von § 4 Abs 2). -/
structure Abs2 where
  /-- § 6 Abs 2 Z 1: Negative Auswirkungen auf internationale Beziehungen, öffentliche Sicherheit oder
      umfassende Landesverteidigung. -/
  z1SicherheitVerteidigung : Bool := false
  /-- § 6 Abs 2 Z 2: Negative Auswirkungen auf den Schutz betroffener Umweltbereiche. -/
  z2Umweltschutz : Bool := false
  /-- § 6 Abs 2 Z 3 iVm § 1 DSG: Vertraulichkeit personenbezogener Daten (`none`: keine
      personenbezogenen Daten betroffen). -/
  z3PersonenDaten : Option Grundrecht.Datum := none
  /-- § 6 Abs 2 Z 4 iVm Abs 3: Geschäfts- oder Betriebsgeheimnisse. -/
  z4Geschaeftsgeheimnis : Geschaeftsgeheimnis := {}
  /-- § 6 Abs 2 Z 5: Rechte an geistigem Eigentum. -/
  z5GeistigesEigentum : Bool := false
  /-- § 6 Abs 2 Z 6: Gesetzlich vorgesehene Vertraulichkeit der Beratungen. -/
  z6VertraulicheBeratung : Bool := false
  /-- § 6 Abs 2 Z 7: Negative Auswirkungen auf laufende Gerichtsverfahren, faires Verfahren oder
      strafrechtliche bzw. disziplinarrechtliche Untersuchungen. -/
  z7Gerichtsverfahren : Bool := false
  /-- Zum Test der Rechtsprechung (VwGH Ra 2023/03/0110 L08): Nur im Zivilprozess nach §§ 303 ff ZPO
      nicht erlangbar; begründet für sich keinen Z-7-Grund. Das Feld hat im Modell absichtlich keine Wirkung
      (`grundVorhanden` liest es nicht). -/
  nurZpoUnerlangbar : Bool := false
  deriving DecidableEq, Repr

/-- § 6 Abs 2 UIG (ohne § 4 Abs 2-Vorrang und ohne Abs-4-Abwägung): Liegt ein einschlägiger
    Ablehnungsgrund vor? -/
def Abs2.grundVorhanden (b : Abs2) : Bool :=
  b.z1SicherheitVerteidigung ||
  b.z2Umweltschutz ||
  (match b.z3PersonenDaten with
   | none => false
   | some d => Grundrecht.interesseBesteht d) ||
  b.z4Geschaeftsgeheimnis.schutzwuerdig ||
  b.z5GeistigesEigentum ||
  b.z6VertraulicheBeratung ||
  b.z7Gerichtsverfahren

/-- Gesamte Schrankenlage nach §§ 4 Abs 2 und 6 UIG. -/
structure SchrankenLage where
  /-- Liegen Informationen nach § 4 Abs 2 Z 1 bis 5 UIG vor? (`none`: nein). -/
  kern : Option KernKategorie := none
  /-- Mitteilungsschranken nach § 6 Abs 1. -/
  abs1 : Abs1 := {}
  /-- Ablehnungsgründe nach § 6 Abs 2. -/
  abs2 : Abs2 := {}
  /-- § 6 Abs 4: Überwiegt im Einzelfall das öffentliche Interesse an der Bekanntgabe (etwa
      Gesundheitsschutz, Schutz vor schwerwiegenden Umweltbelastungen) das Verweigerungsinteresse? -/
  oeffentlichesInteresseUeberwiegt : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Schrankenprüfung nach §§ 4 Abs 2, 6 UIG. -/
inductive SchrankenErgebnis where
  /-- Information ist mitzuteilen (kein anwendbarer Grund oder durch § 4 Abs 2 bzw. § 6 Abs 4
      überwunden). -/
  | frei
  /-- Mitteilung darf nach § 6 Abs 1 unterbleiben. -/
  | ablehnbarAbs1
  /-- Mitteilung darf nach § 6 Abs 2 unterbleiben (nur bei Nicht-Kerndaten). -/
  | ablehnbarAbs2
  deriving DecidableEq, Repr

/-- §§ 4 Abs 2, 6 UIG: Prüfung von Schranken und Abwägung (§ 6 Abs 4).
    Bei Informationen nach § 4 Abs 2 bleiben alle Gründe des § 6 Abs 2 außer Betracht
    (VwGH Ra 2023/03/0110 L06). Überwiegt das öffentliche Interesse nach § 6 Abs 4, ist die
    Information mitzuteilen. -/
def pruefeSchranken (l : SchrankenLage) : SchrankenErgebnis :=
  if l.oeffentlichesInteresseUeberwiegt then .frei
  else if l.abs1.erfuellt then .ablehnbarAbs1
  else match l.kern with
    | some _ => .frei
    | none => if l.abs2.grundVorhanden then .ablehnbarAbs2 else .frei

/-- Befund (VwGH Ra 2023/03/0110 L06): Informationen nach § 4 Abs 2 (z. B. Grenzwertüberschreitungen
    oder aggregierte Emissionen) sind trotz Geschäftsgeheimnis, Datenschutz, geistigem Eigentum oder
    laufendem Gerichtsverfahren frei, sofern kein § 6 Abs 1-Grund eingreift. -/
theorem kerndaten_verdraengen_abs2 (k : KernKategorie) (l : SchrankenLage)
    (hk : l.kern = some k) (h1 : l.abs1.erfuellt = false) :
    pruefeSchranken l = .frei := by
  unfold pruefeSchranken
  split
  · rfl
  · simp [h1, hk]

/-- Befund (VwGH Ra 2023/03/0110 L06): Die Gründe des § 6 Abs 1 (z. B. interne Mitteilung oder
    offenbarer Missbrauch) gelten dagegen auch für § 4 Abs 2-Kerndaten, solange kein überwiegendes
    öffentliches Interesse (§ 6 Abs 4) vorliegt. -/
theorem abs1_gilt_auch_fuer_kerndaten (l : SchrankenLage)
    (h1 : l.abs1.erfuellt = true) (h4 : l.oeffentlichesInteresseUeberwiegt = false) :
    pruefeSchranken l = .ablehnbarAbs1 := by
  simp [pruefeSchranken, h1, h4]

/-- Befund (§ 6 Abs 3 Satz 2): Beruht der wirtschaftliche Nachteil bloß auf einer Minderung des
    Ansehens wegen umweltbelastender Tätigkeiten, besteht kein schutzwürdiges Betriebsgeheimnis. -/
theorem ansehensminderung_kein_geheimnis (g : Geschaeftsgeheimnis)
    (h : g.blossAnsehensminderung = true) :
    g.schutzwuerdig = false := by
  simp [Geschaeftsgeheimnis.schutzwuerdig, h]

/-- Befund (VwGH Ro 2023/02/0016), Definitionssatz: Wirtschaftliche Ziele oder fehlgeschlagene Akteneinsicht
    allein schaffen ohne Vorliegen eines Abs-1-Tatbestands keinen Missbrauchsgrund. Der Satz zeigt, dass
    `Abs1.erfuellt` das Feld nicht liest. -/
theorem wirtschaftliche_ziele_allein_nicht_missbraeuchlich :
    ({ nurWirtschaftlicheZieleOderAkteneinsicht := true } : Abs1).erfuellt = false := by
  decide

/-- Befund (VwGH Ra 2023/03/0110 L08), Definitionssatz: Allein die Unerlangbarkeit im Zivilprozess nach
    §§ 303 ff ZPO begründet keinen Ablehnungsgrund nach § 6 Abs 2 Z 7. Der Satz zeigt, dass
    `Abs2.grundVorhanden` das Feld nicht liest. -/
theorem zpo_unerlangbarkeit_allein_kein_z7_grund :
    ({ nurZpoUnerlangbar := true } : Abs2).grundVorhanden = false := by
  decide

/-- Befund (§ 6 Abs 4): Überwiegt im Einzelfall das öffentliche Interesse (etwa Gesundheitsschutz),
    greift weder Abs 1 noch Abs 2. -/
theorem oeffentliches_interesse_bricht_schranke (l : SchrankenLage)
    (h : l.oeffentlichesInteresseUeberwiegt = true) :
    pruefeSchranken l = .frei := by
  simp [pruefeSchranken, h]

/-- § 7 Abs 1 UIG: Frist von zwei Wochen für die Äußerung des möglichen Geheimnisinhabers. Lesart: 14 Tage
    ab der Aufforderung (der Tag der Aufforderung zählt nicht mit); am 14. Tag noch fristgerecht, am 15. Tag
    verspätet. Eine Verschiebung bei freiem Tag (§ 33 Abs 2 AVG) ist nicht eingerechnet. -/
def aeusserungsfristRechtzeitig (tageSeitAufforderung : Nat) : Bool :=
  decide (tageSeitAufforderung ≤ 14)

/-- § 7 Abs 1 UIG: Beidseitige Grenzabsicherung der Äußerungsfrist nach der Lesart von 14 Tagen. -/
theorem geschaeftsgeheimnis_anhoerung_grenze :
    aeusserungsfristRechtzeitig 14 = true ∧ aeusserungsfristRechtzeitig 15 = false := by
  decide

/-- § 7 Abs 1 und 2 UIG: Verständigungs- und Äußerungspflichten bei Berührung eines möglichen
    Geschäftsgeheimnisses. -/
def betroffenenBeteiligung (geheimnisMoeglich mitgeteiltTrotzWiderspruch : Bool) : Bool × Bool :=
  (geheimnisMoeglich, geheimnisMoeglich && mitgeteiltTrotzWiderspruch)

/-- Nicht-Leerheit: Alle Ausgänge von `pruefeSchranken` und beide Komponenten der Beteiligung werden
    erreicht. -/
example :
    pruefeSchranken {} = .frei ∧
    pruefeSchranken { abs1 := { interneMitteilung := true } } = .ablehnbarAbs1 ∧
    pruefeSchranken { abs2 := { z7Gerichtsverfahren := true } } = .ablehnbarAbs2 ∧
    pruefeSchranken { kern := some .grenzwertUeberschreitung,
                      abs2 := { z4Geschaeftsgeheimnis :=
                        { geschuetzt := true, rueckschlussMoeglich := true,
                          nichtGeringfuegigerNachteil := true } } } = .frei ∧
    pruefeSchranken { kern := some .emissionen,
                      abs2 := { z4Geschaeftsgeheimnis :=
                        { geschuetzt := true, rueckschlussMoeglich := true,
                          nichtGeringfuegigerNachteil := true } } } = .frei ∧
    betroffenenBeteiligung true true = (true, true) := by
  decide

end AustrianLawLean.UIG.Schranken
