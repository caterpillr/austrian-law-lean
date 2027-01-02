import AustrianLawLean.AerzteG.Kammerzugehoerigkeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Österreichische Ärztekammer, Wirkungsbereiche, Daten, Amtshilfe, Bundessektionen (§§ 117 bis 117f, 119, 120, 129)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 117 (`NOR12142755`), § 117a (`NOR40114467`), § 117b (`NOR40260707`), § 117c (`NOR40260708`), § 117d (`NOR40215274`),
§ 117e (`NOR40114471`), § 117f (`NOR40258979`), § 119 (`NOR12142757`), § 120 (`NOR40260709`), § 129 (`NOR40260712`).

Zitate:
* **§ 117a Abs 2:** „Der Wirkungskreis gemäß Abs. 1 gliedert sich in einen eigenen und einen übertragenen Wirkungsbereich.“
* **§ 117c Abs 3:** „Über Beschwerden gegen Bescheide in den Verfahren gemäß Abs. 1 entscheidet das Bundesverwaltungsgericht.“
* **§ 117d Abs 4 Satz 2:** „Massensendungen an diesen Personenkreis, die der Erfüllung der gesetzlichen Aufgaben der
  Österreichischen Ärztekammer dienen, bedürfen keiner Einwilligung der Empfänger gemäß § 107 TKG 2003.“

## Rechtsprechung

RIS am 2. Jänner 2027 (Rechtssätze). Justiz: kein Treffer zu §§ 117 bis 117f, 129 unter „ÄrzteG 1998 §N“ und „ÄrzteG §N“
(abgefragt). VfGH zu § 117c: acht Treffer, VwGH acht; zu § 117f und § 117d keine. Nur Rechtssätze gelesen:
* **VwGH Ra 2023/11/0065** (`ECLI:AT:VWGH:2024:RA2023110065.L04`): Die Verfahren des § 117c Abs 1 Z 6 liegen im übertragenen
  Wirkungsbereich der Österreichischen Ärztekammer; über Anrechnungen nach § 14 entscheidet ihr Präsident.
* **VwGH Ro 2019/11/0004** (`ECLI:AT:VWGH:2019:RO2019110004.J01`): Auch Feststellung und Streichung nach § 59 Abs 3
  gehörten bis zum Außerkrafttreten der aufgehobenen Wortfolgen zum übertragenen Wirkungsbereich.
* **VfGH G237/2022 ua** (2023-03-06, `ECLI:AT:VFGH:2023:G237.2022`): Das ärztliche Disziplinarrecht dürfen berufsständische
  Organe im eigenen Wirkungsbereich vollziehen (§ 117b Abs 1 Z 23); aufgehoben wurde nur die damalige Bestellung der
  Disziplinarkommission (§ 140 Abs 3 alte Fassung).

## Spannungen

### Verweis auf das TKG 2003

**Art:** Wortlaut. **Wortlaut:** § 117d Abs 4 befreit Massensendungen von der Einwilligung „gemäß § 107 TKG 2003“. Dieses Gesetz
gilt seit 1. November 2021 nicht mehr (BGBl I Nr. 190/2021); § 174 TKG 2021 ist der Sache nach der Nachfolger
(vgl. `NO/Delegiertentag`).
**Modell:** `massensendungOhneEinwilligung` rechnet nur die Ausnahme.

## Annahmen

* Ob eine Aufgabe im eigenen oder übertragenen Wirkungsbereich liegt, folgt aus der Zuordnung in §§ 117b und 117c; nur die
  hier aufgezählten Aufgaben sind eingegeben.

## Nicht modelliert

* `@nicht-modelliert 10011138/p117/abs1: Einrichtung und Vertretungsauftrag der Österreichischen Ärztekammer, ohne Rechtsfolge im Einzelfall`
* `@nicht-modelliert 10011138/p117/abs2: Körperschaft öffentlichen Rechts`
* `@nicht-modelliert 10011138/p117/abs3: Bundeswappen`
* `@nicht-modelliert 10011138/p117/abs4/satz1: Rechtspersönlichkeit der Bundeskurien für die Angelegenheiten des § 126 Abs 3 bis 5; die Zuständigkeit rechnet Bundesorgane.kurieFuer`
* `@nicht-modelliert 10011138/p117/abs4/satz2: Wappenrecht der Bundeskurien`
* `@nicht-modelliert 10011138/p117a/abs1/z2: Aufgabenumschreibung`
* `@nicht-modelliert 10011138/p117a/abs1/z3: Aufgabenumschreibung (Standesansehen); Rechtsfolgen im Disziplinarrecht`
* `@nicht-modelliert 10011138/p117b/abs1/satz1: Aufgabenkatalog, nur soweit ein Wirkungsbereich folgt (wirkungsbereich)`
* `@nicht-modelliert 10011138/p117b/abs1/z21/lita: Qualitätssicherung der Fortbildung, organisatorisch`
* `@nicht-modelliert 10011138/p117b/abs1/z21/litb: Approbation von Veranstaltungen, organisatorisch`
* `@nicht-modelliert 10011138/p117b/abs1/z21/litd: Weiterbildungen, organisatorisch`
* `@nicht-modelliert 10011138/p117b/abs1/z21/lite: Berichterstattung alle zwei Jahre, organisatorisch`
* `@nicht-modelliert 10011138/p117b/abs1/z21/s1: Akademie der Ärzte als Hilfe, organisatorisch`
* `@nicht-modelliert 10011138/p117b/abs1/z21/satz1: Einleitung der Aufgaben zur ärztlichen Fortbildung, organisatorisch`
* `@nicht-modelliert 10011138/p117b/abs1/z3: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z4: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z5: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z6: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z8: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z9: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z10: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z11: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z12: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z14: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z15: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z16: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z21/litc: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z22: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z22a: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs1/z24: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/satz1: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z5: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z6: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z9/satz1: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z9/litc: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z9/litd: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z9/lite: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z9/litf: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z11: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z12: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs1/satz1: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs1/z2: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs1/z3: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs1/z5: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs1/z7: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs1/z9: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/satz1: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z2: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z3: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z4: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z5: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z6: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z10: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117c/abs2/z13: Katalogposten ohne eigenen Fall in Aufgabe (wirkungsbereich führt nur ausgewählte Aufgaben)`
* `@nicht-modelliert 10011138/p117b/abs2/z10: Honorarempfehlung, unverbindlich`
* `@nicht-modelliert 10011138/p117d/abs1/z1: Ermächtigung zur Verarbeitung; gerechnet wird nur die Übermittlung (uebermittlungErlaubt)`
* `@nicht-modelliert 10011138/p117d/abs4/satz1: Ermächtigung zu elektronischer Post an Kammerangehörige; gerechnet wird nur die Massensendung ohne Einwilligung`
* `@nicht-modelliert 10011138/p117e/abs1: Übermittlung von Entwürfen zur Begutachtung, ohne Rechtsfolge bei Unterlassung`
* `@nicht-modelliert 10011138/p117e/abs2/satz1: Unterrichtung über EU-Vorhaben`
* `@nicht-modelliert 10011138/p117e/abs2/satz2: Gelegenheit zur Stellungnahme`
* `@nicht-modelliert 10011138/p117f/abs1/satz1: allgemeine Amtshilfe der Behörden und Träger`
* `@nicht-modelliert 10011138/p117f/abs1/satz2: Amtshilfe der Österreichischen Ärztekammer`
* `@nicht-modelliert 10011138/p117f/abs4: Auskünfte in der Verwaltungszusammenarbeit der Richtlinie 2005/36/EG`
* `@nicht-modelliert 10011138/p119/t1: Mitglieder sind die Landesärztekammern, nicht die Ärzte`
* `@nicht-modelliert 10011138/p120/t1/satz1: Organekatalog („insbesondere“); die Organe rechnet Bundesorgane`
* `@nicht-modelliert 10011138/p120/z1-9: Organekatalog`
* `@nicht-modelliert 10011138/p129/abs1/satz1: Errichtung der Bundessektionen (kann)`
* `@nicht-modelliert 10011138/p129/abs1/z1: Bundessektion Turnusärzte`
* `@nicht-modelliert 10011138/p129/abs1/z2: Bundessektion Allgemeinmedizin und Familienmedizin`
* `@nicht-modelliert 10011138/p129/abs1/z3/satz1: Bundessektion Fachärzte`
* `@nicht-modelliert 10011138/p129/abs1/z3/satz2: Bundesfachgruppen`
* `@nicht-modelliert 10011138/p129/abs3/z2: je eine Obfrau der beiden anderen Bundessektionen, ebenfalls aus dem Vorstand`
* `@nicht-modelliert 10011138/p129/abs2/satz1: Mitglieder der Bundessektionen`
* `@nicht-modelliert 10011138/p129/abs2/satz2: Mitgliedschaft der Fachgruppenobmänner`
* `@nicht-modelliert 10011138/p129/abs2/satz3: Entsendung je Sonderfach`
* `@nicht-modelliert 10011138/p129/abs4/satz1: Satzungsvorbehalt`
* `@nicht-modelliert 10011138/p129/abs4/satz2: Inhalt der Satzung`
* `@nicht-modelliert 10011138/p129/abs4/z1-5: Inhalt der Satzung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 117 bis 117f, 129 ÄrzteG (Wirkungsbereiche, Datenweitergabe, Verständigungen im Strafverfahren) | `aerzteg_aerzteliste_ist_uebertragen`, `aerzteg_solidarfonds_ist_eigen`, `aerzteg_datenweitergabe_untersagt`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Bundeskammer

open AustrianLawLean.AerzteG.Kammerzugehoerigkeit (Kurie)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wirkungskreis und Wirkungsbereiche (§§ 117a bis 117c) -/

/-- @key 10011138/p117a/abs1/satz1, 10011138/p117a/abs1/z1
    § 117a Abs 1 Z 1: gemeinsame Interessen der Kammerangehörigen von zwei oder mehr Ärztekammern. Nein heißt nur: nicht nach
    Z 1. -/
def angelegenheitNachZ1 (betroffeneKammern : Nat) (gemeinsameInteressen : Wertung) : Wertung :=
  if betroffeneKammern < 2 then .nein else gemeinsameInteressen

/-- Der eigene oder der übertragene Wirkungsbereich. -/
inductive Bereich where
  /-- Eigener Wirkungsbereich (§ 117b). -/
  | eigen
  /-- Übertragener Wirkungsbereich (§ 117c). -/
  | uebertragen
  deriving DecidableEq, Repr

/-- Aufgaben und Verordnungen der §§ 117b und 117c. -/
inductive Aufgabe where
  /-- Gesamtverträge und Auflösung, zwei oder mehr Kammern (§ 117b Abs 1 Z 1). -/
  | vertraegeSozialversicherung
  /-- Kollektivverträge als Arbeitgeber (§ 117b Abs 1 Z 2). -/
  | kollektivvertrag
  /-- Solidarfonds (§ 117b Abs 1 Z 7). -/
  | solidarfonds
  /-- Begutachtung von Gesetzen und Verordnungen (§ 117b Abs 1 Z 13). -/
  | begutachtung
  /-- Disziplinarverfolgung und Disziplinarregister (§ 117b Abs 1 Z 23). -/
  | disziplinar
  /-- Satzung, Geschäftsordnung, Umlagenordnung, Voranschlag, Rechnungsabschluss (§ 117b Abs 2 Z 1 bis 3, 13, 14). -/
  | satzung
  /-- Verordnung über den Solidarfonds (§ 117b Abs 2 Z 4). -/
  | solidarfondsVerordnung
  /-- Verordnung über die ärztliche Fortbildung (§ 117b Abs 2 Z 9 lit a). -/
  | fortbildungsVerordnung
  /-- Verordnung über ärztliche Werbung (§ 117b Abs 2 Z 9 lit b, § 53 Abs 4). -/
  | werbeVerordnung
  /-- Bearbeitungsgebühren nach § 13b Z 1 (§ 117b Abs 2 Z 7). -/
  | gebuehrenEigen
  /-- Ärzteliste und Berufsberechtigung (§ 117c Abs 1 Z 6). -/
  | aerzteliste
  /-- Notarztdiplome (§ 117c Abs 1 Z 8). -/
  | notarztDiplom
  /-- Bearbeitungsgebühren nach § 13b Z 2 (§ 117c Abs 2 Z 1). -/
  | gebuehrenUebertragen
  /-- Verordnung über die Berufspflichten, besonders Aufklärung und Dokumentation (§ 117c Abs 2 Z 7). -/
  | berufspflichtenVerordnung
  /-- Deutschprüfung (§ 117c Abs 2 Z 11). -/
  | sprachpruefungsVerordnung
  /-- Spezialisierungen (§ 117c Abs 2 Z 12). -/
  | spezialisierungsVerordnung
  deriving DecidableEq, Repr

/-- @key 10011138/p117a/abs2, 10011138/p117b/abs1/z1, 10011138/p117b/abs1/z2, 10011138/p117b/abs1/z7, 10011138/p117b/abs1/z13, 10011138/p117b/abs1/z23
    @key 10011138/p117b/abs2/z1, 10011138/p117b/abs2/z2, 10011138/p117b/abs2/z3, 10011138/p117b/abs2/z13, 10011138/p117b/abs2/z14, 10011138/p117b/abs2/z4, 10011138/p117b/abs2/z7, 10011138/p117b/abs2/z9/lita, 10011138/p117b/abs2/z9/litb
    @key 10011138/p117c/abs1/z6, 10011138/p117c/abs1/z8, 10011138/p117c/abs2/z1, 10011138/p117c/abs2/z7, 10011138/p117c/abs2/z11, 10011138/p117c/abs2/z12
    § 117a Abs 2: Der Wirkungsbereich folgt aus der Zuweisung in § 117b (eigen) oder § 117c (übertragen). Er entscheidet über
    Weisungen, Verordnungsweg und Amtsenthebung (`Aufsicht`). -/
def wirkungsbereich : Aufgabe → Bereich
  | .aerzteliste | .notarztDiplom | .gebuehrenUebertragen | .berufspflichtenVerordnung | .sprachpruefungsVerordnung
  | .spezialisierungsVerordnung => .uebertragen
  | .vertraegeSozialversicherung | .kollektivvertrag | .solidarfonds | .begutachtung | .disziplinar | .satzung
  | .solidarfondsVerordnung | .fortbildungsVerordnung | .werbeVerordnung | .gebuehrenEigen => .eigen

/-- @key 10011138/p117c/abs3
    § 117c Abs 3: Beschwerden gegen Bescheide in Verfahren nach Abs 1 entscheidet das Bundesverwaltungsgericht; über andere
    Bescheide sagt der Satz nichts. -/
def bundesverwaltungsgericht (verfahrenNach117cAbs1 : Bool) : Wertung := if verfahrenNach117cAbs1 then .ja else .offen

/-! ## Daten und Massensendungen (§ 117d) -/

/-- Wer Daten von der Österreichischen Ärztekammer erhält. -/
inductive Empfaenger where
  /-- Sozialversicherungsträger, Krankenfürsorgeanstalten, Dienstgeber: Daten für die Einbehalte von Beiträgen und Umlagen. -/
  | einbehalteStelle
  /-- Sozialversicherungsanstalt der Selbständigen. -/
  | selbstaendigenVersicherung
  /-- Öffentlichkeit: öffentliche Daten der Ärzteliste und zur Veröffentlichung bekannt gegebene Daten. -/
  | oeffentlichkeit
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- @key 10011138/p117d/abs1/satz1, 10011138/p117d/abs1/z2, 10011138/p117d/abs1/s1,
    @key 10011138/p117d/abs2/satz1, 10011138/p117d/abs2/z1, 10011138/p117d/abs2/z2
    § 117d Abs 1 und 2: Darf die Österreichische Ärztekammer übermitteln? `zweckPasst`: die Daten sind für den genannten Zweck
    notwendig (Z 1) oder in der Ärzteliste enthalten (Z 2). Für andere Empfänger sagt die Stelle nichts. -/
def uebermittlungErlaubt (an : Empfaenger) (zweckPasst : Wertung) : Wertung :=
  match an with
  | .sonstige => .offen
  | _ => zweckPasst

/-- @key 10011138/p117d/abs3
    § 117d Abs 3: Empfänger nach Abs 2 dürfen die Daten nicht weitergeben. -/
def weitergabeVerboten (an : Empfaenger) : Wertung :=
  match an with
  | .einbehalteStelle | .selbstaendigenVersicherung => .ja
  | _ => .offen

/-- @key 10011138/p117d/abs4/satz2
    § 117d Abs 4: Massensendungen an Kammerangehörige, die gesetzlichen Aufgaben dienen, brauchen keine Einwilligung. Sonst
    richtet sich die Zulässigkeit nach anderem Recht. -/
def massensendungOhneEinwilligung (anKammerangehoerige dientGesetzlichenAufgaben : Bool) : Wertung :=
  if anKammerangehoerige && dientGesetzlichenAufgaben then .ja else .offen

/-- @key 10011138/p117d/abs5
    § 117d Abs 5: Bei Datenanwendungen der Österreichischen Ärztekammer und der Ärztekammern gilt § 31 Abs 11 letzter Satz ASVG
    sinngemäß; dessen Inhalt ist Eingabe. -/
def asvgSatzSinngemaess (datenanwendungEinerAerztekammer : Bool) : Wertung :=
  if datenanwendungEinerAerztekammer then .ja else .offen

/-! ## Amtshilfe im Strafverfahren (§ 117f) -/

/-- Ein Ereignis eines Verfahrens gegen eine Kammerangehörige. -/
inductive Ereignis where
  /-- Beginn oder Ende des Ermittlungsverfahrens. -/
  | ermittlungsverfahren
  /-- Verhängung oder Aufhebung der Untersuchungshaft. -/
  | untersuchungshaft
  /-- Ende eines Hauptverfahrens nach der StPO. -/
  | hauptverfahrenEnde
  /-- Einleitung oder Ende eines Verwaltungsstrafverfahrens. -/
  | verwaltungsstrafverfahren (mitBerufsausuebungZusammenhaengend : Bool)
  deriving DecidableEq, Repr

/-- Wer die Österreichische Ärztekammer verständigt. -/
inductive Melder where
  /-- Die Staatsanwaltschaft. -/
  | staatsanwaltschaft
  /-- Das Strafgericht. -/
  | strafgericht
  /-- Die Verwaltungsbehörde. -/
  | verwaltungsbehoerde
  deriving DecidableEq, Repr

/-- @key 10011138/p117f/abs2/satz1, 10011138/p117f/abs2/satz2, 10011138/p117f/abs3/satz1
    § 117f Abs 2 und 3: Wer verständigt die Österreichische Ärztekammer? `none`: keine Pflicht nach § 117f (Verwaltungsstrafe
    ohne Zusammenhang mit der Berufsausübung). Den Anschluss der Entscheidung (Abs 2) und die
    Ausfertigung des rechtskräftigen Straferkenntnisses (Abs 3) rechnet die Funktion nicht. -/
def melder : Ereignis → Option Melder
  | .ermittlungsverfahren => some .staatsanwaltschaft
  | .untersuchungshaft | .hauptverfahrenEnde => some .strafgericht
  | .verwaltungsstrafverfahren z => if z then some .verwaltungsbehoerde else none

/-- @key 10011138/p117f/abs2/satz3, 10011138/p117f/abs3/satz2
    § 117f Abs 2 und 3: Verständigt die Österreichische Ärztekammer unverzüglich Disziplinaranwalt und Kammer? Ja, wenn eine
    Verständigung nach Abs 2 oder 3 vorliegt. -/
def weitermeldenAnDisziplinaranwalt (e : Ereignis) : Wertung := if (melder e).isSome then .ja else .offen

/-- @key 10011138/p117f/abs2a
    § 117f Abs 2a: Kriminalpolizei, Staatsanwaltschaft und Gericht übermitteln nach § 76 Abs 4 StPO auf Ersuchen des
    Präsidenten, wenn die Daten zur Prüfung nach § 4 Abs 2 Z 2 oder 3 (§§ 27, 59) gebraucht werden. -/
def datenAnPraesidenten (pruefungNach27oder59 ersuchenDesPraesidenten benoetigt : Bool) : Wertung :=
  if !ersuchenDesPraesidenten then .nein
  else if pruefungNach27oder59 && benoetigt then .ja
  else .nein

/-! ## Bundessektionen (§ 129) -/

/-- @key 10011138/p129/abs3/satz1, 10011138/p129/abs3/z1
    § 129 Abs 3: Obleute der Bundessektionen wählt die Vollversammlung aus den Vorstandsmitgliedern; Obfrau und Stellvertreter
    der Bundessektion Fachärzte dürfen nicht derselben Bundeskurie angehören. -/
def obleuteFachaerzteZulaessig (obleuteVorstandsmitglieder : Bool) (obfrau stellvertreter : Kurie) : Bool :=
  obleuteVorstandsmitglieder && !(obfrau == stellvertreter)

/-! ## Sätze und Beispiele -/

/-- Ärzteliste und Aufklärungsverordnung liegen im übertragenen Wirkungsbereich. -/
theorem aerzteg_aerzteliste_ist_uebertragen :
    wirkungsbereich .aerzteliste = .uebertragen ∧ wirkungsbereich .berufspflichtenVerordnung = .uebertragen ∧
    wirkungsbereich .gebuehrenUebertragen = .uebertragen ∧ wirkungsbereich .gebuehrenEigen = .eigen := by decide

/-- Solidarfonds und Disziplinarverfolgung sind eigener Wirkungsbereich. -/
theorem aerzteg_solidarfonds_ist_eigen :
    wirkungsbereich .solidarfonds = .eigen ∧ wirkungsbereich .disziplinar = .eigen ∧
    wirkungsbereich .werbeVerordnung = .eigen := by decide

/-- Wer Daten zum Einbehalt bekommt, darf sie nicht weitergeben. -/
theorem aerzteg_datenweitergabe_untersagt :
    weitergabeVerboten .einbehalteStelle = .ja ∧ weitergabeVerboten .selbstaendigenVersicherung = .ja ∧
    weitergabeVerboten .oeffentlichkeit = .offen := by decide

example : angelegenheitNachZ1 2 .ja = .ja ∧ angelegenheitNachZ1 1 .ja = .nein ∧ angelegenheitNachZ1 2 .nein = .nein ∧
    angelegenheitNachZ1 3 .offen = .offen := by decide
example : wirkungsbereich .vertraegeSozialversicherung = .eigen ∧ wirkungsbereich .kollektivvertrag = .eigen ∧
    wirkungsbereich .satzung = .eigen ∧ wirkungsbereich .begutachtung = .eigen ∧ wirkungsbereich .solidarfondsVerordnung = .eigen ∧
    wirkungsbereich .fortbildungsVerordnung = .eigen ∧ wirkungsbereich .notarztDiplom = .uebertragen ∧
    wirkungsbereich .sprachpruefungsVerordnung = .uebertragen ∧ wirkungsbereich .spezialisierungsVerordnung = .uebertragen := by
  decide
example : bundesverwaltungsgericht true = .ja ∧ bundesverwaltungsgericht false = .offen := by decide
example : uebermittlungErlaubt .einbehalteStelle .ja = .ja ∧ uebermittlungErlaubt .oeffentlichkeit .nein = .nein ∧
    uebermittlungErlaubt .selbstaendigenVersicherung .offen = .offen ∧ uebermittlungErlaubt .sonstige .ja = .offen := by decide
example : massensendungOhneEinwilligung true true = .ja ∧ massensendungOhneEinwilligung true false = .offen ∧
    massensendungOhneEinwilligung false true = .offen ∧ asvgSatzSinngemaess true = .ja ∧ asvgSatzSinngemaess false = .offen := by
  decide
example : melder .ermittlungsverfahren = some .staatsanwaltschaft ∧ melder .untersuchungshaft = some .strafgericht ∧
    melder .hauptverfahrenEnde = some .strafgericht ∧
    melder (.verwaltungsstrafverfahren true) = some .verwaltungsbehoerde ∧ melder (.verwaltungsstrafverfahren false) = none ∧
    weitermeldenAnDisziplinaranwalt .untersuchungshaft = .ja ∧
    weitermeldenAnDisziplinaranwalt (.verwaltungsstrafverfahren false) = .offen := by decide
example : datenAnPraesidenten true true true = .ja ∧ datenAnPraesidenten true false true = .nein ∧
    datenAnPraesidenten false true true = .nein ∧ datenAnPraesidenten true true false = .nein := by decide
example : obleuteFachaerzteZulaessig true .angestellte .niedergelassene = true ∧
    obleuteFachaerzteZulaessig true .angestellte .angestellte = false ∧
    obleuteFachaerzteZulaessig false .angestellte .niedergelassene = false := by decide

end AustrianLawLean.AerzteG.Bundeskammer
